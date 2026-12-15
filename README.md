# SaifAqqad's Homebrew tap

```bash
brew install --cask saifaqqad/tap/micmute
```

| Cask | |
|---|---|
| `micmute` | [MicMute](https://micmute.app/): microphone mute control with hotkeys, push-to-talk, OSD and an overlay. macOS 13+. |

MicMute isn't notarized, so macOS blocks it the first time you open it. Allow it in
**System Settings ▸ Privacy & Security ▸ Open Anyway**, or run
`xattr -dr com.apple.quarantine /Applications/MicMute.app` once.
Details: [micmute.app/docs/install](https://micmute.app/docs/install/#homebrew).

The cask follows MicMute's latest release on its own: the *Update MicMute* workflow checks for a
new release every hour, tests the updated cask on macOS and commits it. Run it by hand from the
Actions tab to update right away.
