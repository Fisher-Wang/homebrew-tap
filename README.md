# Fisher-Wang Homebrew Tap

Official Homebrew Tap for **Oh My Meeting** (`oh-my-meeting` / `omm`) — bot-free macOS meeting workbench with built-in isolated WebView, CoreAudio silent recording, local Apple Silicon `Qwen3-ASR` transcription & cross-meeting speaker voiceprints (macOS 14.2+ / Apple Silicon).

## Install

```bash
brew tap Fisher-Wang/tap
brew trust Fisher-Wang/tap   # required once on Homebrew 7+
brew install --cask oh-my-meeting
```

### Optional: Enable 1-Click Mid-Meeting Speaking

```bash
brew install --cask blackhole-2ch
```

## Upgrade & Uninstall

*(Users who previously installed `iso-zoom` are automatically migrated to `oh-my-meeting` on upgrade.)*

```bash
brew trust Fisher-Wang/tap   # required once on Homebrew 7+
brew upgrade --cask oh-my-meeting
brew uninstall --cask oh-my-meeting
```
