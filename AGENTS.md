# Maze

This is a PICO-8 project. The playable cartridge is `maze.p8`.

## Planning and progress

Read `GAME.md` before gameplay changes. Treat proposals as ideas until
we agree on them. After a meaningful change or playtest, update the
current state and add a short entry with the result and next step.
Distinguish automated checks, live observation, and player feedback.

## Local tools

- App bundle at `$HOME/Software/pico-8/PICO-8.app`
- Executable at `$HOME/Software/pico-8/PICO-8.app/Contents/MacOS/pico8`
- Local manual for v0.2.7 at `$HOME/Software/pico-8/pico-8_manual.txt`

Consult the manual for PICO-8 Lua syntax, APIs, and cartridge limits.

## Editing

Keep the prototype in the cartridge's `__lua__` section. Preserve the header
and any sprite, map, sound, or music sections when editing code. Use two
spaces for indentation. Keep input and game state changes in `_update()`
and rendering in `_draw()`. Reload external edits before saving from the
PICO-8 editor so an older copy cannot overwrite the changes.

## Playtest

From the project directory, launch a fresh window with

```sh
open -n $HOME/Software/pico-8/PICO-8.app --args -windowed 1 -run "$PWD/maze.p8"
```

Check that the lantern starts in the center. Tap each arrow to move one
grid point, hold to reach the edges, and check that the lantern stays
inside the frame. Press Z to return to the center. Update this check
when controls or gameplay change.
