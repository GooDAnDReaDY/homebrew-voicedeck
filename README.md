# VoiceDeck Homebrew tap

Homebrew tap for [VoiceDeck](https://voicedeck.dev), a local-first offline voice-to-text, text polishing, and meeting transcription app for Windows, Linux, and macOS.

## macOS (Apple Silicon)

```sh
brew tap GooDAnDReaDY/voicedeck
brew install --cask voicedeck
```

> macOS builds are currently ad-hoc signed (not notarized). If Gatekeeper blocks first launch:
> ```sh
> xattr -dr com.apple.quarantine "/Applications/VoiceDeck.app"
> ```

## Linux (x86_64)

```sh
brew tap GooDAnDReaDY/voicedeck
brew install voicedeck
```

Installs the official AppImage as `voicedeck`.

Source: https://github.com/GooDAnDReaDY/VoiceDeck
