cask "voicedeck" do
  arch arm: "aarch64"

  version "0.2.13"
  sha256 "a3f0a32a6fded49c62375131c3c94e358ca7d56ff510894a7e0479d2c90bccdc"

  url "https://github.com/GooDAnDReaDY/VoiceDeck/releases/download/v#{version}/VoiceDeck_#{version}_#{arch}.dmg",
      verified: "github.com/GooDAnDReaDY/VoiceDeck/"
  name "VoiceDeck"
  desc "Local-first offline voice-to-text, text polishing, and meeting transcription"
  homepage "https://voicedeck.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "VoiceDeck.app"

  caveats <<~EOS
    VoiceDeck macOS builds are currently ad-hoc signed (not notarized).
    If macOS Gatekeeper blocks first launch, run:
      xattr -dr com.apple.quarantine "/Applications/VoiceDeck.app"
  EOS
end
