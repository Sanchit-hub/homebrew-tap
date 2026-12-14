# Sanchit-hub/homebrew-tap

Homebrew formulae for [Sanchit-hub](https://github.com/Sanchit-hub) projects.

## Lingerless

List and quit the Mac apps Force Quit can't see. See [Sanchit-hub/lingerless](https://github.com/Sanchit-hub/lingerless).

```bash
brew install sanchit-hub/tap/lingerless
```

Homebrew builds it from source on your Mac, so there is no "Apple could not verify…" warning. It needs Xcode 16 or later.

## Board Reader

Identify, read and flash Arduino, STM32, ESP32/ESP8266 and Raspberry Pi Pico boards. See [boardreader.sanchitthareja.dev](https://boardreader.sanchitthareja.dev).

```bash
brew install sanchit-hub/tap/boardreader
boardreader
```

Installed through Homebrew, so there is no "Apple could not verify…" warning. Needs an Apple silicon Mac with macOS 11 or later.

## How updates work

A [scheduled workflow](.github/workflows/bump.yml) checks for a new Lingerless release every 6 hours. When it finds one, it points the formula at the new version, builds and tests it on a Mac runner, and only then pushes the change. After that, `brew upgrade lingerless` picks it up.

To update right away, open **Actions › Update Lingerless formula › Run workflow**, or run `scripts/bump-lingerless.sh` locally and commit the result.
