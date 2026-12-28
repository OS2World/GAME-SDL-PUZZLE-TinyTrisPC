# TinyTris 2.3 Release 1 for OS/2 (ArcaOS)

A compact Tetris-style game rendered like a classic 128x64 OLED screen,
ported to ArcaOS / OS/2 with SDL 2.

* **Upstream project & official URL:** <https://sites.google.com/view/tinytris>
* **ArcaOS Port:** <https://github.com/OS2World/GAME-SDL-PUZZLE-TinyTrisPC>
* **Original developer:** Daniel Champagne (phoenixbozo), 2019-2021
* **License:** GNU GPL v3 or later (see `COPYING.txt`)
* **This release:** 2.3 Release 2 - OS/2 (ArcaOS) SDL3 port

![TinyTris ScreenShot](/doc/TinyTris.png)

---

## Requirements

* ArcaOS 5.x with the kLIBC runtime (`libcn0`, `libgcc1`)
* SDL3 and SDL3 mixer: `sdl3.dll` and `sdl3mix.dll`, included in the release zip
* A display of at least 1024x768

## 2.3 Release 3 (SDL3)

* The game can also be started with Space or Enter, not only Left Ctrl.

## 2.3 Release 2 (SDL3)

* Moved from SDL 2 to SDL 3 and SDL 3 mixer (`src/sdl3_mixer_compat.c` maps the
  mixer calls).  SDL3 for OS/2 is still an alpha port.
* Built with `compile.cmd`; it expects the SDL3 build tree in `../../LIBs/LIB-SDL3`
  (set `SDL3DIR` to change it).
* Tried only in an ArcaOS virtual machine; sound and joystick are not verified.

## Running

Start `tinytris.exe` from its folder (double-click in the WPS or from a
command prompt).  The `SND\` subfolder with the sound files and the
`CONTROL.bmp` file must remain next to the executable - the game keeps
its high score inside `CONTROL.bmp`.

## Game keys

| Key | Action |
| --- | --- |
| Left / Right arrows | Move the falling piece (hold to repeat) |
| Down arrow | Fast drop |
| Left Ctrl | Rotate the piece |
| Left Ctrl, Space or Enter (title screen) | Start the game |
| Esc | Quit the current game back to the end screen |
| **Alt+Enter** | Toggle fullscreen / window *(new in Release 1)* |
| **Ctrl+X** | Exit the program immediately *(new in Release 1)* |

A joystick is supported if one is connected: hat / d-pad moves, any
button rotates or starts.

Sound effects play through SDL3 mixer; the background track
(`SND\Eternam2.wav`) loops during play.

## What's new in 2.3 Release 1

This is the first OS/2 release, based on upstream TinyTris PC v2.3:

* **Migrated from SDL 1.2 to SDL 2** - window/surface handling, event
  model and keyboard input (scancode based) were converted; rendering
  still uses direct surface drawing for the authentic chunky-pixel look.
* **Alt+Enter toggles fullscreen** using the desktop-fullscreen
  technique (no display mode switch - reliable in VMs).  The setting is
  remembered across sessions.
* **Ctrl+X exits immediately** through the normal shutdown path, so
  sounds are freed cleanly.
* **Minimum resolution of 1024x768** - smaller configured resolutions
  are raised automatically; the board scales to whatever the actual
  window/fullscreen surface is.
* **PM application** - `tinytris.def` gives it a proper OS/2 identity
  (WINDOWAPI, version string visible via `bldlevel`, no console window).
* **User configuration follows the XDG Base Directory Specification** -
  `Config.ini` lives in `$XDG_CONFIG_HOME\tinytris\` or, by default,
  `%HOME%\.config\tinytris\`.  The directory is created automatically;
  the file stores the fullscreen flag and resolution.
* Sound and music run through **SDL2_mixer** (the original already used
  SDL_mixer - the calls were carried over to the SDL2 version).

## Configuration

`Config.ini` (in the XDG directory above) contains three settings:

```
FullScreen=0        0 = windowed, 1 = fullscreen (also set by Alt+Enter)
resx=1024           window width  (minimum 1024 is enforced)
resy=768            window height (minimum 768 is enforced)
```

Deleting the file restores the defaults.

## Building from source

On an ArcaOS VM with the GCC 9 / kLIBC toolchain and the SDL2 +
SDL2_mixer development packages installed:

```
compile.cmd          full rebuild -> tinytris.exe, log in compile.log
make -f makefile.os2 DEBUG=1     debug build
```

`compile.cmd` links through WLINK (OMF build); the environment
variables it sets (`EMXOMFLD_*`) are required.
