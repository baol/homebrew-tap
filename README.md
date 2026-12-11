# Homebrew tap

```bash
brew install --cask baol/tap/7m
```

Installs [7m: Parking Lot Drift](https://github.com/baol/7m) (macOS, Apple Silicon).

The app is not signed with an Apple Developer ID. The cask removes the quarantine flag
after installing so that macOS opens it.

To remove it: `brew uninstall --cask 7m` (add `--zap` to also delete bindings, setups and
recordings).
