# Raster

A small macOS activity monitor. See CPU, memory, disk and network usage across your Mac or by app.

## Install

Requires an Apple silicon Mac running macOS Monterey or later and [Homebrew](https://brew.sh/).

```sh
brew install --cask izadoesdev/tap/raster
open -a Raster
```

Raster 0.1.0 is ad hoc signed and has no Apple notarization ticket. If macOS blocks the first launch, review [Apple’s guidance for opening downloaded apps](https://support.apple.com/en-us/102445). Only approve an app if you trust its source.

[Download the app and check its SHA-256 digest](https://github.com/izadoesdev/homebrew-tap/releases/latest).

## Update or remove

```sh
brew upgrade --cask raster
```

```sh
brew uninstall --cask raster
```
