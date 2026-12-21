# jauharibill/homebrew-tap

Homebrew formulae for:

- [hx](https://github.com/jauharibill/hx): lean multi-model agent harness in Rust with CLI and chat channels.
- [tokmon](https://github.com/jauharibill/tokmon): terminal dashboard and MCP server for AI token usage, cost and limits.
- [aswap](https://github.com/jauharibill/aswap): moves a Claude Code session to your next account when one hits its usage limit.

```bash
brew install jauharibill/tap/hx
brew install jauharibill/tap/tokmon
brew install jauharibill/tap/aswap
brew upgrade jauharibill/tap/hx       # likewise for tokmon and aswap
```

Each formula installs a prebuilt release binary. `tokmon` and `aswap` support
macOS or Linux (arm64, amd64); `hx` currently ships a Linux x86_64 build.

## Releasing a new hx, tokmon or aswap version

1. In the tool's repo, tag the release and run `sh scripts/release.sh vX.Y.Z`.
2. Create the GitHub release with `dist/*.tar.gz` (plus `dist/hx-linux-x86_64`
   for hx) and `dist/checksums.txt`.
3. Here, update each `url` and `sha256` in `Formula/<tool>.rb` from
   `checksums.txt`.
4. Run `brew audit --strict jauharibill/tap/<tool>` and
   `brew install --formula jauharibill/tap/<tool> && brew test <tool>`.
