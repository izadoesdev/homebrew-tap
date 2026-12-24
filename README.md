# Homebrew tap

## Strata

Strata shows the largest files and folders on your Mac or other drives, plus totals for builds, dependencies and caches. It finds Git worktrees and identical files in any folder.

<a href="https://www.izadoesdev.com/projects/strata"><img src="https://www.izadoesdev.com/screens/strata.webp" width="640" alt="Strata showing 47.2 GB by category and the largest projects, folders and files in nine locations"></a>

Requires Apple silicon and macOS Monterey or later. One install includes the Mac app and the `strata` command.

```sh
brew install --cask izadoesdev/tap/strata
open -a Strata
```

[Strata 0.2.0](https://github.com/izadoesdev/homebrew-tap/releases/tag/strata-v0.2.0) is ad hoc signed and hasn’t been notarized by Apple. If macOS blocks first launch, review [Apple’s guidance](https://support.apple.com/en-us/102445).

Once the app opens, use `strata cleanup ~/Dev` to review generated files or `strata duplicates ~/Downloads` to find identical copies. Both reports leave files untouched. Run `strata --help` for all commands.

## B-Side

[Native Spotify player for Mac](https://github.com/izadoesdev/b-side). Requires Apple silicon and macOS 13 or newer.

```sh
brew install --cask izadoesdev/tap/b-side
```

Homebrew installs Spotify Soloist as a dependency. Follow the [first-launch instructions](https://github.com/izadoesdev/b-side#first-launch) to set up your own key and pair the player.

## Raster

Raster shows CPU, memory, disk and network activity on your Mac and on Linux or Windows devices over SSH. The Mac menu bar shows CPU and memory for the selected device.

Command-click individual rows or Shift-click a range. Right-click the selection or an entire group to suspend, resume, terminate or kill its processes. **⌘Delete** asks for confirmation before killing the selection. Press **⌘/** for the shortcut guide. [Process controls](https://github.com/izadoesdev/raster/tree/v0.6.0#control-a-process) require a live local reading and macOS support for identity-checked signals.

Raster is [open source under the MIT License](https://github.com/izadoesdev/raster). See the [build instructions](https://github.com/izadoesdev/raster#build-from-source) to run a local copy.

## Install

Requires an Apple silicon Mac running macOS Monterey or later and [Homebrew](https://brew.sh/).

```sh
brew install --cask izadoesdev/tap/raster
open -a Raster
raster status
```

Raster is ad hoc signed and has no Apple notarization ticket. If macOS blocks the first launch, review [Apple’s guidance for opening downloaded apps](https://support.apple.com/en-us/102445). Only approve an app if you trust its source.

[Download the app and check its SHA-256 digest](https://github.com/izadoesdev/homebrew-tap/releases/tag/raster-v0.6.0).

## Command line

Homebrew installs the bundled client as `raster`. Use `raster --help` for the [CLI guide](https://github.com/izadoesdev/raster/blob/v0.6.0/CLI.md) or give a coding agent the [Raster skill](https://github.com/izadoesdev/raster/blob/v0.6.0/skills/raster/SKILL.md).

```sh
raster top --since 5m --fields name,cpu_pct,peak_at --limit 3
raster top --since 1m --fields name,gpu_pct,peak_at --limit 5
raster top --name . --fields path,memory_bytes,processes
raster run --max-memory 2GB --json -- bun test
raster diff before.json after.json
```

Only `--since` and `raster query` require the desktop app to be running. Use `--since` to read up to five minutes of app totals held in memory. Check `complete` for gaps. For repeated requests, `raster query` accepts one JSON array of arguments per line and reuses a single dashboard connection.

The memory budget checks the launched program after it exits. Use `raster devices` to list saved hosts offline and `raster status --all` to contact all of them.

## Inspect a spike

Click a graph to see which apps increased their usage most over the preceding 10 seconds, or less when fewer readings are available. Drag across the graph or use **←** and **→** to move through time. Click **Live** to return. Click a card heading to sort the process list.

Option-click a chart in **Processes** to inspect its peak. **⌥⌘1–5** jump to the CPU, memory, disk, network and GPU peaks.

On Apple silicon, press **⌘5** to rank local apps by GPU time. The GPU chart shows device utilization. GPU work can overlap, so the app percentages may add up to a different number.

On **This Mac**, press **⌘I** to open [Hardware](https://github.com/izadoesdev/raster/tree/v0.6.0#hardware-tab). Drag across the CPU heatmap, temperature charts or fan speeds, then switch back to **Processes** to see which apps were active at that moment. Available readings depend on your Mac.

Raster keeps recording the selected device once a second while the dashboard is hidden or minimized. Click the menu bar reading to return. The charts hold the last 60 detailed readings per device. Press **⌘P** while live to pause. Pausing or switching devices leaves a gap.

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
