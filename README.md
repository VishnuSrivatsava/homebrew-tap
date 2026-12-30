# Homebrew Tap for SocketSweep

Official Homebrew tap for [SocketSweep](https://github.com/VishnuSrivatsava/SocketSweep) (universal macOS build for Apple Silicon and Intel, macOS 13.3+).

## Install

```bash
brew install --cask vishnusrivatsava/tap/socketsweep
```

Or tap first:

```bash
brew tap vishnusrivatsava/tap
brew install --cask socketsweep
```

## Upgrade / Uninstall

```bash
brew upgrade --cask socketsweep
brew uninstall --cask socketsweep
```

To also remove saved local scan history and preferences, add `--zap`.

## First launch on macOS

SocketSweep is signed ad hoc (not notarized with an Apple Developer ID). On first launch, macOS shows a Gatekeeper warning. Verify the checksum against `SHA256SUMS` on the [latest release](https://github.com/VishnuSrivatsava/SocketSweep/releases/latest), then either:

1. Click **Done**, open **System Settings → Privacy & Security**, and click **Open Anyway** next to SocketSweep.
2. Or run:

```bash
xattr -cr /Applications/SocketSweep.app
```

If macOS asks for **Local Network** permission, you can choose **Don't Allow** for USB use.
