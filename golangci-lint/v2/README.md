## Description

Run GolangCI Lint v2

## Inputs

| name | description | required | default |
| --- | --- | --- | --- |
| `version` | <p>GolangCI Lint version. With <code>install-mode: binary</code>, use <code>v2.3</code>, <code>v2.3.4</code>, or <code>latest</code>; when empty, the version comes from the <code>github.com/golangci/golangci-lint/v2</code> requirement in go.mod, then from <code>version-file</code>, and is otherwise <code>latest</code>. With <code>goinstall</code>, use <code>v2.3.4</code>, <code>latest</code>, or a commit hash; empty means <code>latest</code>. Ignored with <code>none</code></p> | `false` | `""` |
| `version-file` | <p>Path to a <code>.golangci-lint-version</code> or <code>.tool-versions</code> file to read the version from, relative to the project root or <code>working-directory</code>. Used only with <code>install-mode: binary</code>, when <code>version</code> is empty and go.mod does not require <code>github.com/golangci/golangci-lint/v2</code></p> | `false` | `""` |
| `install-mode` | <p>How to install golangci-lint: <code>binary</code>, <code>goinstall</code>, or <code>none</code> to use the golangci-lint already in <code>PATH</code></p> | `false` | `binary` |
| `install-only` | <p>Install golangci-lint without running it</p> | `false` | `false` |
| `working-directory` | <p>Directory to run golangci-lint in. Defaults to the project root</p> | `false` | `""` |
| `github-token` | <p>Token used by <code>only-new-issues</code> to fetch the pull request or push diff</p> | `false` | `${{ github.token }}` |
| `verify` | <p>Validate the golangci-lint configuration file against its JSON schema</p> | `false` | `true` |
| `only-new-issues` | <p>On <code>pull_request</code>, <code>pull_request_target</code>, <code>push</code>, and <code>merge_group</code> events, report only new issues</p> | `false` | `false` |
| `args` | <p>Run with arguments</p> | `false` | `""` |
| `timeout` | <p>Value for the golangci-lint <code>--timeout</code> flag, such as <code>30m</code>. It overrides <code>run.timeout</code> from the configuration, and a <code>--timeout</code> in <code>args</code> overrides it. When empty, no flag is passed, so <code>run.timeout</code> applies; without either, golangci-lint v2 has no timeout</p> | `false` | `30m` |
| `skip-cache` | <p>Disable all caching, including the cache step of this action. Takes precedence over the other cache inputs</p> | `false` | `false` |
| `skip-save-cache` | <p>Restore the golangci-lint-action cache without saving it. The cache step of this action still saves when its key misses</p> | `false` | `false` |
| `cache-invalidation-interval` | <p>Number of days after which golangci-lint-action starts a new cache</p> | `false` | `7` |
| `problem-matchers` | <p>Use the problem matchers embedded in golangci-lint-action</p> | `false` | `false` |
| `debug` | <p>Comma-separated debug options: <code>cache</code>, <code>clean</code></p> | `false` | `""` |
| `experimental` | <p>Comma-separated experimental options: <code>automatic-module-directories</code>, <code>no-run-logs-group</code></p> | `false` | `""` |


## Runs

This action is a `composite` action.

## Usage

```yaml
- uses: projectdiscovery/actions/golangci-lint/v2@v1
  with:
    version:
    # GolangCI Lint version. With `install-mode: binary`, use `v2.3`, `v2.3.4`, or `latest`; when empty, the version comes from the `github.com/golangci/golangci-lint/v2` requirement in go.mod, then from `version-file`, and is otherwise `latest`. With `goinstall`, use `v2.3.4`, `latest`, or a commit hash; empty means `latest`. Ignored with `none`
    #
    # Required: false
    # Default: ""

    version-file:
    # Path to a `.golangci-lint-version` or `.tool-versions` file to read the version from, relative to the project root or `working-directory`. Used only with `install-mode: binary`, when `version` is empty and go.mod does not require `github.com/golangci/golangci-lint/v2`
    #
    # Required: false
    # Default: ""

    install-mode:
    # How to install golangci-lint: `binary`, `goinstall`, or `none` to use the golangci-lint already in `PATH`
    #
    # Required: false
    # Default: binary

    install-only:
    # Install golangci-lint without running it
    #
    # Required: false
    # Default: false

    working-directory:
    # Directory to run golangci-lint in. Defaults to the project root
    #
    # Required: false
    # Default: ""

    github-token:
    # Token used by `only-new-issues` to fetch the pull request or push diff
    #
    # Required: false
    # Default: ${{ github.token }}

    verify:
    # Validate the golangci-lint configuration file against its JSON schema
    #
    # Required: false
    # Default: true

    only-new-issues:
    # On `pull_request`, `pull_request_target`, `push`, and `merge_group` events, report only new issues
    #
    # Required: false
    # Default: false

    args:
    # Run with arguments
    #
    # Required: false
    # Default: ""

    timeout:
    # Value for the golangci-lint `--timeout` flag, such as `30m`. It overrides `run.timeout` from the configuration, and a `--timeout` in `args` overrides it. When empty, no flag is passed, so `run.timeout` applies; without either, golangci-lint v2 has no timeout
    #
    # Required: false
    # Default: 30m

    skip-cache:
    # Disable all caching, including the cache step of this action. Takes precedence over the other cache inputs
    #
    # Required: false
    # Default: false

    skip-save-cache:
    # Restore the golangci-lint-action cache without saving it. The cache step of this action still saves when its key misses
    #
    # Required: false
    # Default: false

    cache-invalidation-interval:
    # Number of days after which golangci-lint-action starts a new cache
    #
    # Required: false
    # Default: 7

    problem-matchers:
    # Use the problem matchers embedded in golangci-lint-action
    #
    # Required: false
    # Default: false

    debug:
    # Comma-separated debug options: `cache`, `clean`
    #
    # Required: false
    # Default: ""

    experimental:
    # Comma-separated experimental options: `automatic-module-directories`, `no-run-logs-group`
    #
    # Required: false
    # Default: ""
```



