# SaifAqqad's Homebrew tap

```bash
brew install --cask saifaqqad/tap/micmute
```

[MicMute](https://micmute.app/) isn't notarized, so the first time you open it, choose
**Open Anyway** in System Settings ▸ Privacy & Security, or run
`xattr -dr com.apple.quarantine /Applications/MicMute.app`.

The cask is updated by a workflow that checks for new MicMute releases every hour.
