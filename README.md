# Homebrew tap

```bash
brew install --cask baol/tap/7m
```

Installs [7m: Parking Lot Drift](https://github.com/baol/7m) (macOS, Apple Silicon).

The app is not signed with an Apple Developer ID, so macOS blocks its first start. After
installing, allow it once:

```bash
xattr -dr com.apple.quarantine /Applications/7m.app
```

or try to open it, then use System Settings > Privacy & Security > Open Anyway.

To remove it: `brew uninstall --cask 7m` (add `--zap` to also delete bindings, setups and
recordings).
