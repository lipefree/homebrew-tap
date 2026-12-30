# Clutch for Homebrew

[Clutch](https://github.com/lipefree/clutch) adds a shortcut overlay and keyboard controls to [yabai](https://github.com/asmvik/yabai) on macOS. The release includes both Apple silicon and Intel code.

## Install

Start with Homebrew and a running copy of yabai. Quit any Clutch instance started from Terminal before starting the service.

```sh
brew install lipefree/tap/clutch
brew services start clutch
```

Hold **Option** to see the shortcuts. Clutch starts again at login. Run the commands as your normal user.

## Update

```sh
brew upgrade lipefree/tap/clutch
brew services restart clutch
```

## Remove

```sh
brew services stop clutch
brew uninstall lipefree/tap/clutch
```

See [Clutch's guide](https://github.com/lipefree/clutch#shortcuts) for shortcuts and troubleshooting.
