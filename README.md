# jauharibill/homebrew-tap

Homebrew formulae for [tokmon](https://github.com/jauharibill/tokmon), a terminal
dashboard and MCP server for AI token usage, cost and limits.

```bash
brew install jauharibill/tap/tokmon
brew upgrade jauharibill/tap/tokmon
```

The formula installs the prebuilt release binary for macOS or Linux (arm64, amd64).

## Releasing a new tokmon version

1. In the tokmon repo, tag the release and run `sh scripts/release.sh vX.Y.Z`.
2. Create the GitHub release with `dist/*.tar.gz` and `dist/checksums.txt`.
3. Here, update `version` and each `url` and `sha256` in `Formula/tokmon.rb` from
   `checksums.txt`.
4. Run `brew audit --strict jauharibill/tap/tokmon` and
   `brew install --formula jauharibill/tap/tokmon && brew test tokmon`.
