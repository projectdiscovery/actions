## Description

Skip a run whose work an older run of the same workflow already does

## Inputs

| name | description | required | default |
| --- | --- | --- | --- |
| `token` | <p>Token with <code>actions: read</code> and <code>contents: read</code> permissions, used to list workflow runs and read the merge commit of a <code>pull_request</code> run. Defaults to <code>github.token</code></p> | `false` | `""` |


## Outputs

| name | description |
| --- | --- |
| `skip` | <p>Whether to skip this run. <code>true</code> when this workflow has older runs (lower <code>run_number</code>) on the same git tree, triggered by <code>push</code> or <code>pull_request</code>, at least one of them by the other event, and the oldest of them is still running or concluded <code>success</code>. A <code>pull_request</code> run behind its base branch is <code>false</code>, because no <code>push</code> run tested its merge commit. A <code>push</code> run ignores <code>pull_request</code> runs from its own branch, because those tested the branch merged with base. Gate jobs with <code>needs.&lt;job&gt;.outputs.skip != 'true'</code>, and gate only jobs that run the same way on both events: a fork PR run has no secrets, so it can stand in for a push run that would run more. The job that runs the action needs <code>permissions: actions: read, contents: read</code>. When the action can't query the API, it reports an error and outputs <code>false</code>. The output is also <code>false</code> for other events and for re-runs</p> |


## Runs

This action is a `composite` action.

## Usage

```yaml
- uses: projectdiscovery/actions/run-once@v1
  with:
    token:
    # Token with `actions: read` and `contents: read` permissions, used to list workflow runs and read the merge commit of a `pull_request` run. Defaults to `github.token`
    #
    # Required: false
    # Default: ""
```



