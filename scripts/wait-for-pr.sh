#!/usr/bin/env bash
# Wait for something to happen on a pull request, polling GitHub with exponential backoff.
#
# Usage: scripts/wait-for-pr.sh <pr-number> <mode> [timeout-seconds]
#
# Modes:
#   coderabbit  Wait until CodeRabbit has posted a comment or review on the PR.
#               Prints "rate-limited" or "reviewing". Default timeout: 1800 seconds.
#   checks      Wait until no check is pending. Prints "pass", or "fail" and the names
#               of the failing checks. Default timeout: 3600 seconds.
#   change      Snapshot CodeRabbit's activity on the PR (its comments, reviews and
#               reactions, the unresolved thread count and the review decision), then wait
#               until the snapshot differs. Prints what changed. Default timeout: 3600 seconds.
#   ready       Wait until the PR passes the merge gate: no unresolved review threads,
#               review decision not CHANGES_REQUESTED, all checks passing and merge state
#               CLEAN. Prints "ready". Default timeout: 3600 seconds.
#
# Polling starts at 5 seconds, doubles after each poll and stops growing at 300 seconds.
# A short status line is printed to stderr on every poll; the result goes to stdout.
# Run it in the background so that other work can continue while it waits.
#
# Exit codes:
#   0  The awaited condition was met (checks: all pass or skipped).
#   1  A check failed or was cancelled (checks, ready), or the usage or a request was invalid.
#   2  The timeout elapsed first. Prints "timeout".
#   3  The branch is behind master (ready). Prints "behind". Rebase it; waiting cannot fix it.
#
# Requires only the GitHub CLI (`gh`), authenticated, plus POSIX utilities.

set -u

if [ "$#" -lt 2 ] || [ "$#" -gt 3 ]; then
  echo "usage: $0 <pr-number> <coderabbit|checks|change|ready> [timeout-seconds]" >&2
  exit 1
fi

PR=$1
MODE=$2
case $PR in
  '' | *[!0-9]*) echo "error: PR number must be numeric" >&2; exit 1 ;;
esac
case $MODE in
  coderabbit) DEFAULT_TIMEOUT=1800 ;;
  checks | change | ready) DEFAULT_TIMEOUT=3600 ;;
  *) echo "error: unknown mode '$MODE'" >&2; exit 1 ;;
esac
TIMEOUT=${3:-$DEFAULT_TIMEOUT}
case $TIMEOUT in
  '' | *[!0-9]*) echo "error: timeout must be a number of seconds" >&2; exit 1 ;;
esac

NWO=$(gh repo view --json nameWithOwner --jq .nameWithOwner) || exit 1
OWNER=${NWO%%/*}
REPO=${NWO#*/}

# shellcheck disable=SC2016  # The $ names are GraphQL and jq variables, not shell ones.
# One query serves every mode. The page sizes keep the query under GitHub's node limit.
QUERY='query($owner:String!,$repo:String!,$pr:Int!){
  repository(owner:$owner,name:$repo){
    pullRequest(number:$pr){
      reviewDecision
      mergeStateStatus
      comments(first:100){nodes{author{login} body}}
      reviews(first:100){nodes{author{login} body}}
      reviewThreads(first:100){nodes{
        isResolved
        comments(first:30){nodes{author{login} reactions(first:10){nodes{user{login}}}}}
      }}
    }
  }
}'

# Run a jq expression over the pull request data.
query_pr() {
  gh api graphql -f query="$QUERY" -f owner="$OWNER" -f repo="$REPO" -F pr="$PR" \
    --jq ".data.repository.pullRequest | $1"
}

# shellcheck disable=SC2016
# Prints "<number of CodeRabbit comments and reviews> <1 if any is a rate-limit notice, else 0>".
CODERABBIT_JQ='
  [(.comments.nodes[], .reviews.nodes[]) | select(.author.login == "coderabbitai")] as $mine
  | "\($mine | length) \([$mine[] | select((.body // "") | test("rate limit|review limit reached"; "i"))] | length | if . > 0 then 1 else 0 end)"'

# Prints a fingerprint of CodeRabbit activity and the thread and review state.
FINGERPRINT_JQ='
  "thread-comments=\([.reviewThreads.nodes[].comments.nodes[] | select(.author.login == "coderabbitai")] | length)"
  + " issue-comments=\([.comments.nodes[] | select(.author.login == "coderabbitai")] | length)"
  + " reviews=\([.reviews.nodes[] | select(.author.login == "coderabbitai")] | length)"
  + " reactions=\([.reviewThreads.nodes[].comments.nodes[].reactions.nodes[] | select(.user.login == "coderabbitai")] | length)"
  + " unresolved-threads=\([.reviewThreads.nodes[] | select(.isResolved | not)] | length)"
  + " review-decision=\(.reviewDecision // "NONE")"'

# Prints "<unresolved threads> <review decision> <merge state>".
GATE_JQ='"\([.reviewThreads.nodes[] | select(.isResolved | not)] | length) \(.reviewDecision // "NONE") \(.mergeStateStatus)"'

# Prints "<pending count> <fail count> <names of failing checks, comma separated>".
check_state() {
  gh pr checks "$PR" --json name,bucket --jq '
    "\([.[] | select(.bucket == "pending")] | length) \([.[] | select(.bucket == "fail" or .bucket == "cancel")] | length) \([.[] | select(.bucket == "fail" or .bucket == "cancel") | .name] | join(","))"' \
    2>/dev/null || true
}

DELAY=5
START=$SECONDS

log() {
  echo "[$(( SECONDS - START ))s] PR #$PR $MODE: $*" >&2
}

# Sleep for the current delay (at most the time left), then grow the delay up to 300 seconds.
# Returns 1 when the timeout has elapsed.
wait_next() {
  left=$(( TIMEOUT - (SECONDS - START) ))
  if [ "$left" -le 0 ]; then
    echo "timeout"
    return 1
  fi
  nap=$DELAY
  [ "$nap" -gt "$left" ] && nap=$left
  sleep "$nap"
  DELAY=$(( DELAY * 2 ))
  [ "$DELAY" -gt 300 ] && DELAY=300
  return 0
}

case $MODE in
  coderabbit)
    while :; do
      state=$(query_pr "$CODERABBIT_JQ") || state=""
      count=${state%% *}
      if [ -n "$state" ] && [ "$count" -gt 0 ]; then
        if [ "${state#* }" = "1" ]; then
          echo "rate-limited"
        else
          echo "reviewing"
        fi
        exit 0
      fi
      log "no CodeRabbit comment yet"
      wait_next || exit 2
    done
    ;;
  checks)
    while :; do
      state=$(check_state)
      pending=${state%% *}
      if [ -n "$state" ] && [ "$pending" = "0" ]; then
        rest=${state#* }
        fails=${rest%% *}
        if [ "$fails" != "0" ]; then
          echo "fail"
          echo "${rest#* }"
          exit 1
        fi
        echo "pass"
        exit 0
      fi
      log "checks pending or not yet reported"
      wait_next || exit 2
    done
    ;;
  change)
    before=$(query_pr "$FINGERPRINT_JQ") || { echo "error: could not read PR #$PR" >&2; exit 1; }
    log "watching: $before"
    while :; do
      wait_next || exit 2
      now=$(query_pr "$FINGERPRINT_JQ") || now=""
      if [ -n "$now" ] && [ "$now" != "$before" ]; then
        echo "changed"
        echo "before: $before"
        echo "after:  $now"
        exit 0
      fi
      log "no change"
    done
    ;;
  ready)
    while :; do
      gate=$(query_pr "$GATE_JQ") || gate=""
      checks=$(check_state)
      if [ -n "$gate" ] && [ -n "$checks" ]; then
        threads=${gate%% *}
        rest=${gate#* }
        decision=${rest%% *}
        merge_state=${rest#* }
        pending=${checks%% *}
        crest=${checks#* }
        fails=${crest%% *}
        if [ "$merge_state" = "BEHIND" ]; then
          echo "behind"
          exit 3
        fi
        if [ "$fails" != "0" ]; then
          echo "fail"
          echo "${crest#* }"
          exit 1
        fi
        if [ "$threads" = "0" ] && [ "$decision" != "CHANGES_REQUESTED" ] \
          && [ "$pending" = "0" ] && [ "$merge_state" = "CLEAN" ]; then
          echo "ready"
          exit 0
        fi
        log "unresolved-threads=$threads review-decision=$decision pending-checks=$pending merge-state=$merge_state"
      else
        log "could not read PR state"
      fi
      wait_next || exit 2
    done
    ;;
esac
