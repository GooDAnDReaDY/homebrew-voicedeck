class Voicedeck < Formula
  desc "Local-first voice-to-text for Windows and Linux"
  homepage "https://voicedeck.dev"
  version "0.2.12"
  license "GPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    odie "VoiceDeck macOS builds are not released yet."
  end

  on_linux do
    url "https://github.com/GooDAnDReaDY/VoiceDeck/releases/download/v#{version}/VoiceDeck_#{version}_amd64.AppImage"
    sha256 "7d5449f8eb52a6a8df8591382ee2b66074cabe5867cd4a97f63b2196f83cb084"

    def install
      bin.install "VoiceDeck_#{version}_amd64.AppImage" => "voicedeck"
      chmod 0755, bin/"voicedeck"
    end
  end

  test do
    assert_predicate bin/"voicedeck", :exist?
  end

  caveats <<~EOS
    VoiceDeck is a graphical desktop application. Start it from your
    application menu or run `voicedeck`. On systems without FUSE, run
    `voicedeck --appimage-extract-and-run`.
  EOS
end
