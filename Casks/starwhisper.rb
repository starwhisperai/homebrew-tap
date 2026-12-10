cask "starwhisper" do
  version :latest
  sha256 :no_check

  url "https://starwhisper.ai/downloads/StarWhisper-mac-arm64.dmg"
  name "StarWhisper"
  desc "Local offline voice dictation using Parakeet v3 and Whisper"
  homepage "https://starwhisper.ai/mac.html"

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "StarWhisper.app"

  zap trash: [
    "~/Library/Application Support/StarWhisper",
    "~/Library/Caches/com.starwhisper.app",
    "~/Library/Logs/StarWhisper",
    "~/Library/Preferences/com.starwhisper.app.plist",
    "~/Library/Saved Application State/com.starwhisper.app.savedState",
  ]
end
