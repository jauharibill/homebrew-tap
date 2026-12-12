# jauharibill/homebrew-tap

Homebrew formulae for:

- [tokmon](https://github.com/jauharibill/tokmon): terminal dashboard and MCP server for AI token usage, cost and limits.
- [aswap](https://github.com/jauharibill/aswap): moves a Claude Code session to your next account when one hits its usage limit.

```bash
brew install jauharibill/tap/tokmon
brew install jauharibill/tap/aswap
brew upgrade jauharibill/tap/aswap   # likewise for tokmon
```

Each formula installs the prebuilt release binary for macOS or Linux (arm64, amd64).

## Releasing a new tokmon or aswap version

1. In the tool's repo, tag the release and run `sh scripts/release.sh vX.Y.Z`.
2. Create the GitHub release with `dist/*.tar.gz` and `dist/checksums.txt`.
3. Here, update each `url` and `sha256` in `Formula/<tool>.rb` from
   `checksums.txt`.
4. Run `brew audit --strict jauharibill/tap/<tool>` and
   `brew install --formula jauharibill/tap/<tool> && brew test <tool>`.
