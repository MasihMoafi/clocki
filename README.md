# Clocki ⏱️

> Keep today’s focus time beside your work. Click once to pause or resume.

![Clocki Banner](assets/banner.jpg)

<p align="center">
  <img src="assets/preview.png" alt="Clocki UI Overlay" width="200" />
</p>

![TypeScript](https://img.shields.io/badge/TypeScript-007ACC?style=flat&logo=typescript&logoColor=white)
![Electron](https://img.shields.io/badge/Electron-47848F?style=flat&logo=electron&logoColor=white)
[![Snap Store](https://snapcraft.io/clocki/badge.svg)](https://snapcraft.io/clocki)
![License](https://img.shields.io/badge/License-MIT-blue.svg)

[![Get it from the Snap Store](https://snapcraft.io/static/images/badges/en/snap-store-white.svg)](https://snapcraft.io/clocki)


---

## Quick Start

Install [Clocki from the Snap Store](https://snapcraft.io/clocki) with `sudo snap install clocki`,
or get the AppImage or Debian package from [GitHub releases](https://github.com/MasihMoafi/clocki/releases/latest).

### Try a short session

1. Drag the timer beside your editor. If the digits are pulsing, click once to start.
2. Work for 20 seconds. If you started at zero, the display should now read `0.01h`.
3. Click once to pause, then once more to resume. The digits pulse while paused. Each session adds to the same daily total.

Clocki 1.2.1 displays **decimal hours**. Each hundredth is 36 seconds. The
display rounds to the nearest hundredth, so the first change takes about
18 seconds. A reading of `1.50h` means one hour and 30 minutes.

**Double-clicking clears the whole day’s total.** Use a single click to pause.

## Controls

| Action | Mouse | Keyboard |
|---|---|---|
| Pause or resume | Click once | `Ctrl+Alt+T` |
| Clear today’s total | Double-click | `Ctrl+Alt+R` |
| Show the clock or return to the timer | Right-click and choose **Mode** | `Ctrl+Alt+C` |
| Hide the window | Right-click and choose **Hide** | `Ctrl+Alt+H` also brings it back |

The overlay starts at 90 × 32 pixels. Resize it to more than 120 pixels wide
to see the clock and its **Mode** menu. Moving the timer away from the screen
edge first gives you room to enlarge it.

Clocki saves your window position and session times on your computer. At local midnight
the new day starts at zero. If the timer was running, it continues counting
from midnight.

## Build from source

### Prerequisites

- Node.js 18+
- npm

```bash
npm install
npm run build
./clocki.sh
```

To clear today’s total from the terminal:

```bash
npm run reset
```

---

## Build a Snap

On Linux:

```bash
npm ci
npm run snap
```

The generated `.snap` is written to `release/`.

Install it locally for testing:

```bash
sudo snap install --dangerous release/clocki_*.snap
```

## Publish to the Snap Store

The [Clocki listing](https://snapcraft.io/clocki) is already live. Maintainers with publishing access can authenticate and upload:

```bash
sudo snap install snapcraft --classic
snapcraft login
snapcraft upload --release=stable release/clocki_*.snap
```

The Snap uses strict confinement and supports native Wayland through Electron's global-shortcut portal.

---

## License

MIT © Masih Moafi

<!-- more-projects:start -->
## More projects

- [Elpis](https://github.com/MasihMoafi/Elpis): a coding agent for the terminal and desktop, with explicit context control
- [Rustidian](https://github.com/MasihMoafi/rustidian): a native Markdown notebook for Linux that opens Obsidian-format vaults
- [rag-mcp](https://github.com/MasihMoafi/rag-mcp): local hybrid search over your documents, as a CLI and MCP server
- [Skills](https://github.com/MasihMoafi/skills): SKILL.md workflows for coding agents
- [WhisperType](https://github.com/MasihMoafi/WhisperType#recordings-and-privacy) for Linux dictation with online transcription
- [Read Aloud](https://github.com/MasihMoafi/read-aloud): select text, press Super+R, hear it in a local voice
- [Love Spot](https://github.com/MasihMoafi/love-spot): a shared drawing board where characters talk, draw and compete with you
- [SVG Studio](https://svg.masihmoafi.com): high-quality image vectorization
- [Pin](https://github.com/MasihMoafi/pin): an always-on-top priority note, saved as plain Markdown

All of them: [masihmoafi.com](https://masihmoafi.com/projects)
<!-- more-projects:end -->
