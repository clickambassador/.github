# clickambassador/.github

Organization-wide files for [Click Ambassador](https://github.com/clickambassador) on GitHub.

| File | Purpose |
| --- | --- |
| [`profile/README.md`](profile/README.md) | The organization's profile page: the map of the developer platform |
| [`SECURITY.md`](SECURITY.md), [`SUPPORT.md`](SUPPORT.md), [`CONTRIBUTING.md`](CONTRIBUTING.md), [`CODE_OF_CONDUCT.md`](CODE_OF_CONDUCT.md) | Defaults for every repository that has no file of its own |
| [`.github/ISSUE_TEMPLATE/`](.github/ISSUE_TEMPLATE), [`.github/PULL_REQUEST_TEMPLATE.md`](.github/PULL_REQUEST_TEMPLATE.md) | Default issue forms and pull request template |
| [`scripts/org-hygiene.sh`](scripts/org-hygiene.sh) | Applies the standard repository settings, security features and the `main` ruleset to every repository. Run it after creating one |

The SDK table in the profile is kept by hand: when a package reaches its registry, change its install line and status
there. CI checks that every repository the profile links to exists and that the public API links answer.

MIT licensed. Copyright Click Ambassador.
