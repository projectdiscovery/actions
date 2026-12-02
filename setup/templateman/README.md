## Description

Install TemplateMan CLI

## Inputs

| name | description | required | default |
| --- | --- | --- | --- |
| `token` | <p>GitHub token that can read the private projectdiscovery/templateman repository</p> | `true` | `""` |
| `version` | <p>Setup with specific version</p> | `false` | `latest` |
| `go-version` | <p>Specify Go version</p> | `false` | `stable` |


## Runs

This action is a `composite` action.

## Usage

```yaml
- uses: projectdiscovery/actions/setup/templateman@v1
  with:
    token:
    # GitHub token that can read the private projectdiscovery/templateman repository
    #
    # Required: true
    # Default: ""

    version:
    # Setup with specific version
    #
    # Required: false
    # Default: latest

    go-version:
    # Specify Go version
    #
    # Required: false
    # Default: stable
```



