# homebrew-tap
Homebrew tap for Jordan Glasner's tools

## tsk

- `Formula/tsk.rb` installs the latest stable `vX.Y.Z` release of `tsk`.
- `Formula/tsk-rc.rb` installs the latest release candidate, `vX.Y.Z-rc.N`.
  `TSK/release` publishes and installs it on macOS before every stable release.

Both formulae install the same `tsk` binary, conflict with each other and
download private release assets through `lib/private_strategy.rb`, which reads
`HOMEBREW_GITHUB_API_TOKEN` at fetch time:

```sh
HOMEBREW_GITHUB_API_TOKEN=$(gh auth token) brew install glasner/tap/tsk
brew unlink tsk && HOMEBREW_GITHUB_API_TOKEN=$(gh auth token) brew install glasner/tap/tsk-rc
brew uninstall glasner/tap/tsk-rc && brew link tsk
```

`TSK/release` writes both formula files from its verified release receipts. See
`ops/docs/cli-release.md` in the tsk repository.
