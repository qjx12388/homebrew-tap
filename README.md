# qjx12388 Homebrew Tap

Official Homebrew tap for [`agent-guardrails`](https://github.com/qjx12388/agent-guardrails) (`aguard`) and [`sync-safe-vault`](https://github.com/qjx12388/sync-safe-vault) (`ssv`).

## Install

```bash
# On newer Homebrew versions, trust the tap once:
brew tap qjx12388/tap && brew trust qjx12388/tap

# agent-guardrails CLI (macOS & Linux)
brew install qjx12388/tap/aguard

# AgentGuardrails Desktop App + aguard CLI (macOS arm64 & x86_64)
brew install --cask qjx12388/tap/agent-guardrails

# SyncSafeVault Desktop App + ssv CLI (macOS arm64 & x86_64)
brew install --cask qjx12388/tap/sync-safe-vault

# sync-safe-vault CLI & daemon (Linux x86_64)
brew install qjx12388/tap/ssv
```

## Notes

- All checksums match the signed/checksummed `SHA256SUMS.txt` published with each GitHub Release.
- Unsigned/ad-hoc signed macOS apps may require right-click → Open or `xattr -cr /Applications/<App>.app` on first launch until Developer ID notarization is enabled.
