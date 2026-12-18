# Raster

Raster shows CPU, memory, disk and network activity on your Mac and on Linux or Windows devices over SSH. The Mac menu bar shows CPU and memory for the selected device.

## Install

Requires an Apple silicon Mac running macOS Monterey or later and [Homebrew](https://brew.sh/).

```sh
brew install --cask izadoesdev/tap/raster
open -a Raster
```

Raster is ad hoc signed and has no Apple notarization ticket. If macOS blocks the first launch, review [Apple’s guidance for opening downloaded apps](https://support.apple.com/en-us/102445). Only approve an app if you trust its source.

[Download the app and check its SHA-256 digest](https://github.com/izadoesdev/homebrew-tap/releases/latest).

## Connect a device

1. Verify the device’s SSH host key in Terminal and set up key-based login. Linux needs Python 3. Windows needs OpenSSH Server and PowerShell.
2. Press **⌘⇧D** in Raster. Choose Linux or Windows and enter an SSH alias or `user@host:port`.
3. Choose **Monitor only**, **Open SSH shell**, or, on Linux with tmux installed, **Resume tmux session**. Click **Connect**.

Press **⌘D** to switch devices and **⌘J** to switch between the terminal and the process list. Raster creates or rejoins the Linux tmux session named `raster`. Jobs in that session keep running while you disconnect, provided the host stays awake. A local VM pauses when its Mac sleeps.

## Update or remove

```sh
brew upgrade --cask raster
```

```sh
brew uninstall --cask raster
```
