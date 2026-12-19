# Homebrew tap

## B-Side

[Native Spotify player for Mac](https://github.com/izadoesdev/b-side). Requires Apple silicon and macOS 13 or newer.

```sh
brew install --cask izadoesdev/tap/b-side
```

Homebrew installs Spotify Soloist as a dependency. Follow the [first-launch instructions](https://github.com/izadoesdev/b-side#first-launch) to set up your own key and pair the player.

## Raster

Raster shows CPU, memory, disk and network activity on your Mac and on Linux or Windows devices over SSH. The Mac menu bar shows CPU and memory for the selected device.

Raster is [open source under the MIT License](https://github.com/izadoesdev/raster). See the [build instructions](https://github.com/izadoesdev/raster#build-from-source) to run a local copy.

## Install

Requires an Apple silicon Mac running macOS Monterey or later and [Homebrew](https://brew.sh/).

```sh
brew install --cask izadoesdev/tap/raster
open -a Raster
raster status
```

Raster is ad hoc signed and has no Apple notarization ticket. If macOS blocks the first launch, review [Apple’s guidance for opening downloaded apps](https://support.apple.com/en-us/102445). Only approve an app if you trust its source.

[Download the app and check its SHA-256 digest](https://github.com/izadoesdev/homebrew-tap/releases/tag/raster-v0.3.0).

## Command line

Homebrew installs the bundled client as `raster`. Use `raster --help` for the [CLI guide](https://github.com/izadoesdev/raster/blob/v0.3.0/CLI.md) or give a coding agent the [Raster skill](https://github.com/izadoesdev/raster/blob/v0.3.0/skills/raster/SKILL.md).

```sh
raster top --since 5m --fields name,cpu_pct,peak_at --limit 3
raster top --name . --fields path,memory_bytes,processes
raster run --max-memory 2GB --json -- bun test
raster diff before.json after.json
```

Only `--since` and `raster query` need the desktop open. Use `--since` to read up to five minutes of app totals held in memory. Check `complete` for gaps. For repeated requests, `raster query` accepts one JSON array of arguments per line and reuses a single dashboard connection.

The memory budget checks the launched program after it exits. Use `raster devices` to list saved hosts offline and `raster status --all` to contact all of them.

## Inspect a spike

Click a graph to see which apps increased their usage most over the preceding 10 seconds, or less when fewer readings are available. Drag across the graph or use **←** and **→** to move through time. Click **Live** to return. Click a card heading to sort the process list.

The chart keeps the last 60 detailed readings for each device in memory until you quit. Switching devices leaves a gap in the chart. When you hide or minimize Raster, the menu bar refreshes every three seconds and per-app recording pauses.

## Connect a device

1. Verify the device’s SSH host key in Terminal and set up key-based login. Linux needs Python 3. Windows needs OpenSSH Server and PowerShell.
2. Press **⌘⇧D** in Raster. Choose Linux or Windows and enter an SSH alias or `user@host:port`.
3. Choose **Monitor only**, **Open SSH shell**, or, on Linux with tmux installed, **Resume tmux session**. Click **Connect**.

Press **⌘D** to switch devices and **⌘J** to switch between the terminal and the process list. Raster creates or rejoins the Linux tmux session named `raster`. Jobs in that session keep running while you disconnect, provided the host stays awake. A local VM pauses when its Mac sleeps.

## Update or remove

Use **Raster → Check for Updates…** to check manually. Homebrew users can turn on **Automatically install updates on quit** there. Raster then checks daily while running and asks Homebrew to upgrade when you quit. Closing the window keeps Raster running in the menu bar.

For an earlier version or a manual upgrade, quit Raster and run

```sh
brew update && brew upgrade --cask izadoesdev/tap/raster
```

To uninstall Raster, run

```sh
brew uninstall --cask raster
```
