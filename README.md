# cødy for Homebrew

A native code editor with built-in AI agents, for Apple Silicon Macs (macOS 11+).

```sh
brew install --cask asctheone/cody/cody
```

This installs `cødy.app` in `/Applications` and a `cody` command (`cody .` opens the current folder).

Update with `brew upgrade --cask cody`; remove with `brew uninstall --cask cody` (add `--zap` to also delete its settings and state in `~/Library/Application Support/cody`).

The app isn't notarized yet, so the cask clears macOS's quarantine flag after installing.
