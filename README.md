# Scrollio's Homebrew tap

[Scrollio](https://github.com/Scorpio3310/scrollio) is a menu bar app for macOS: smooth
scrolling and shortcuts for any mouse. It needs macOS 14 or later.

```bash
brew install --cask scorpio3310/tap/scrollio
```

The cask downloads the disk image of the GitHub release, signed and notarized by Apple.
Scrollio updates itself; `brew upgrade` brings a new version too.

```bash
brew uninstall --cask scrollio         # the app and its login item
brew uninstall --cask --zap scrollio   # its settings too
```

`Casks/scrollio.rb` is written by Scrollio's release script. Problems and wishes go to
[Scrollio's issues](https://github.com/Scorpio3310/scrollio/issues).
