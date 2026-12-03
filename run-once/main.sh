#!/bin/bash
#
# Writes skip=true to GITHUB_OUTPUT when this run repeats the work of an older
# run of the same workflow. Two runs repeat each other when the same tree
# triggered one by push and one by pull_request. Runs under the env: block of
# action.yaml, which supplies GH_TOKEN, and reads the runner's default GITHUB_*
# variables.

set -euo pipefail

finish() {
    echo "skip=${1}" >> "${GITHUB_OUTPUT}"
    exit 0
}

# Fail open. If this job failed, the jobs that need it would be skipped, and
# GitHub counts a skipped job as passing a required check (actions/runner#2566).
lookup_failed() {
    echo "::error::The workflow run lookup failed, so the jobs that need this one will run. See the gh error above; a 403 usually means the token lacks \`actions: read\` or \`contents: read\`"
    finish false
}

# A push run ignores pull_request runs from own_branch: they tested the branch
# merged with base, which can differ from the branch this run tests. Runs from
# other branches still count. After a merge, base's tree equaling the PR head's
# tree means base was already in the head, so the PR run tested that tree.
# Accepted limit: a push of the same commit to a different branch can still
# defer to a PR run whose merge tree differed, because the runs API does not
# expose a PR run's merge tree.
case "${GITHUB_EVENT_NAME}" in
push)
    other='pull_request'
    own_branch="${GITHUB_REF_NAME}"
    ;;
pull_request)
    other='push'
    own_branch=''
    ;;
*) finish false ;;
esac

# A re-run is a request to do the work, possibly for a run this action skipped.
if [[ "${GITHUB_RUN_ATTEMPT}" -gt 1 ]]; then
    finish false
fi

if ! this_run="$(gh api "repos/${GITHUB_REPOSITORY}/actions/runs/${GITHUB_RUN_ID}" \
    --jq '"\(.workflow_id) \(.head_commit.tree_id)"')"; then
    lookup_failed
fi
read -r workflow_id tree_id <<< "${this_run}"

# The API reports the tree of the pull request head, but a pull_request run
# checks out the merge commit. When the branch is behind base, the two trees
# differ and no push run tested this code, so there is nothing to defer to.
if [[ "${GITHUB_EVENT_NAME}" == 'pull_request' ]]; then
    if ! merge_tree="$(gh api "repos/${GITHUB_REPOSITORY}/git/commits/${GITHUB_SHA}" --jq .tree.sha)"; then
        lookup_failed
    fi
    if [[ "${merge_tree}" != "${tree_id}" ]]; then
        finish false
    fi
fi

# A run that skips its jobs still concludes success, so a run's conclusion
# says nothing about whether the work happened. The oldest listed run on this
# tree did not skip, unless it deferred to a run past the 100 listed, so its
# status decides.
# Skip only when that run is still running or succeeded and a run of the other
# event is among the older ones. The filter takes its values from the
# environment so that none is spliced into the program text.
if ! older_url="$(RUN_NUMBER="${GITHUB_RUN_NUMBER}" TREE_ID="${tree_id}" \
    OTHER_EVENT="${other}" OWN_BRANCH="${own_branch}" gh api \
    "repos/${GITHUB_REPOSITORY}/actions/workflows/${workflow_id}/runs?per_page=100" \
    --jq '[.workflow_runs[]
        | select((.event == "push" or .event == "pull_request")
            and .run_number < (env.RUN_NUMBER | tonumber)
            and .head_commit.tree_id == env.TREE_ID
            and (.event != "pull_request" or .head_branch != env.OWN_BRANCH))]
        | if any(.event == env.OTHER_EVENT) then
            min_by(.run_number)
            | select(.status != "completed" or .conclusion == "success")
            | .html_url
          else empty end')"; then
    lookup_failed
fi

if [[ -n "${older_url}" ]]; then
    echo "::notice::Skipping: ${older_url} ran this workflow on the same tree"
    finish true
fi
finish false
