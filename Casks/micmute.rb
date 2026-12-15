cask "micmute" do
  version "2.0.0-beta.16"
  sha256 "82203f5a351f8f9c8e072daff421ca530bfef32d821b757a19655ea88e0249bc"

  url "https://github.com/SaifAqqad/MicMute/releases/download/v#{version}/micmute-#{version}-osx-universal.zip",
      verified: "github.com/SaifAqqad/MicMute/"
  name "MicMute"
  desc "Microphone mute control with hotkeys, push-to-talk, OSD and an overlay"
  homepage "https://micmute.app/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-[\w.]+)?)$/i)
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "MicMute.app"
  binary "#{appdir}/MicMute.app/Contents/MacOS/MicMute", target: "micmute"

  uninstall signal: ["TERM", "io.github.SaifAqqad.MicMute"]

  zap trash: [
    "~/Library/Application Support/MicMute",
    "~/Library/Logs/MicMute",
    "~/Library/Preferences/io.github.SaifAqqad.MicMute.plist",
    "~/Library/Saved Application State/io.github.SaifAqqad.MicMute.savedState",
  ]

  caveats <<~EOS
    MicMute isn't notarized by Apple, so macOS blocks it the first time you open it.
    To allow it, either:

      • Open MicMute and close the warning. Then go to System Settings ▸ Privacy & Security,
        scroll down to Security and choose "Open Anyway" next to MicMute.

      • Or run this once in Terminal:
          xattr -dr com.apple.quarantine "#{appdir}/MicMute.app"

    MicMute needs Input Monitoring to see your hotkeys, and Accessibility if a hotkey
    should be hidden from other apps. macOS turns both off again after every
    `brew upgrade`: switch them back on in System Settings ▸ Privacy & Security.
  EOS
end
