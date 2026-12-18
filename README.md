# fheroes2+ — RetroFW 2.3+ Early Port (RS-97 Plus)

> **Status: Early Port** — Boots and runs natively via SDL 2 on the RS-97 Plus with custom gamepad pointer/shortcut controls and auto-discovered HoMM2 data directories, but still early in handheld tuning.

An early native **SDL 2** port of [**fheroes2 1.1.18**](https://github.com/ihhub/fheroes2) (the open-source reimplementation of *Heroes of Might and Magic II*) for the **Anbernic RS-97 Plus** (Ingenic JZ4760B).

---

## Requirements

- **Firmware:** **RetroFW 2.3+ with native SDL 2 (`libSDL2-2.0.so.0` + `retrofw` video driver)** — see [**RetroFW 2.3+**](https://github.com/madcatsowega/retrofw-2.3-plus).
  - *Will **not** run on stock RetroFW 2.3* (which lacks a working SDL 2 video backend).
- **Game Data (Not Included):** You must supply your own copy of *Heroes of Might and Magic II* (Gold Edition / GOG / original CD, or the official demo). Only fheroes2's open-source `resurrection.h2d`, community `.fh2m` maps, and TiMidity patches are bundled in the OPK.

---

## Install (Prebuilt OPK)

1. Download **`fheroes2-plus.opk`** from [**GitHub Releases**](https://github.com/madcatsowega/fheroes2-retrofw-plus/releases).
2. Copy `fheroes2-plus.opk` to your SD card's games folder (e.g. `/media/RETROFW/game/`).
3. Copy your *Heroes of Might and Magic II* `DATA/` (`HEROES2.AGG`, `HEROES2X.AGG`), `MAPS/`, and optional `ANIM/` / `MUSIC/` folders into **any** of these auto-detected paths on your handheld:
   - `/media/RETROFW/.fheroes2/` *(recommended — keeps large data on the external SD card)*
   - `/home/retrofw/.fheroes2/`
   - `/media/RETROFW/games/fheroes2/`
   - `/home/retrofw/games/fheroes2/`
4. Launch **fheroes2+** from GMenuNX+.

---

## Handheld Controls

The port maps the RS-97 Plus D-pad and shoulder buttons onto fheroes2's native controller cursor and keyboard shortcuts:

| Button | Action |
|---|---|
| **D-pad** | Move mouse cursor |
| **Hold R + D-pad** | Fast cursor movement (2× speed) |
| **Hold L + D-pad** | Pan adventure map |
| **A** | Left click |
| **B** | Right click / Inspect info popup |
| **X** | Continue hero movement / Revisit (`Space`) |
| **Y** | Cast spell (`C`) |
| **Tap L** | Next Hero (`H`) |
| **L + A** | Next Town (`T`) |
| **L + B** or **L + X** | End Turn (`E`) |
| **Start** | Enter / Confirm |
| **Select** / **Power** | Escape / System Menu |

---

## What This Port Adds

- `TARGET_RETROFW` input layer (`src/engine/localevent.cpp`) bridging RetroFW keyboard-style pad events to fheroes2's smooth cursor axes and `L`-modifier strategy shortcuts.
- RetroFW 2.3+ display/screen integration (`src/engine/screen.cpp`, `src/engine/system.cpp`) targeting native SDL 2.30.11.
- Auto-discovery launcher (`opk/fheroes2.sh`) that locates your HoMM2 `.AGG` data across internal and external SD paths while loading bundled `resurrection.h2d`, TiMidity patches, and open community maps directly from the OPK.

---

## Building from Source

Requires the RetroFW 2.3+ GCC 11.2 / SDL2 toolchain:

```bash
make -C src_repo/src/dist -f Makefile.retrofw -j$(nproc)
```

Package with `mksquashfs opk fheroes2-plus.opk -all-root -noappend -no-exports -no-xattrs -comp gzip`.

---

## Credits & License

- Upstream engine: [**ihhub/fheroes2**](https://github.com/ihhub/fheroes2), licensed under **GPL-2.0**.
- *Heroes of Might and Magic II* is a trademark of Ubisoft Entertainment; no copyrighted game assets are distributed here.

---

## About This Project

This is a personal hobby project built for my own RS-97 Plus using AI-assisted workflows, with all features and builds tested on real hardware. I'm sharing it as-is in case others find it useful, but I'm not accepting pull requests or providing ongoing support / issue triage. Feel free to fork the repository and adapt it however you like!
