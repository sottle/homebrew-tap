# homebrew-tap

Official Homebrew Tap for [Sottle](https://sottle.app) — local-first knowledge archive & MCP memory layer for macOS (Apple Silicon, macOS 15+).

## Install

```bash
brew install --cask sottle/tap/sottle
```

Or tap first:

```bash
brew tap sottle/tap
brew install --cask sottle
```

## Upgrade

Sottle includes built-in automatic updates via Sparkle 2. You can also upgrade via Homebrew:

```bash
brew upgrade --cask sottle
```

## Uninstall

```bash
brew uninstall --cask sottle
```

To also remove local application data, preferences, and caches:

```bash
brew uninstall --cask --zap sottle
```

> **Note on Beta Builds**: Pre-release beta builds are currently ad-hoc signed while Apple Developer ID notarization is being finalized. The cask automatically clears the `com.apple.quarantine` attribute during installation so Sottle launches cleanly on macOS Sequoia+.

## Links

- Website: https://sottle.app
- Releases & Issue Tracker: https://github.com/sottle/sottle
