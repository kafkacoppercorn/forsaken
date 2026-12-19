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

Walk forward five steps through the amber lights. Check that the view
rises smoothly, then levels out. Turn twice to see the ramp from above.
Check that the camera descends on the return trip. Z resets position
and heading even during movement.

Keep iterations small. Ask one playtest question at a time and choose
the next experiment together after player feedback.

## Working with the director

Keep updates brief. Handle engineering choices independently. Bring the
director one meaningful creative decision at a time, with a playable
example when possible. Give technical detail only when requested.

## Regression checks

Run `make test` after gameplay or rendering changes. Prefer recorded
inputs and visible results over tests tied to implementation details.
The frozen gallery in `tests/gallery.lua` overrides the production map
only in a temporary cartridge. Test new maps separately in play.

Inspect `tests/out/index.html` for reference, current, and changed pixels.
`make review` regenerates the report without failing on differences.
Investigate any pixel change, CPU increase over 10 percentage points, or
frame at or above 100% CPU. Keep the replay deterministic. Only after
reviewing and accepting an intentional change, update specific snapshots
with e.g. `make approve SCENES="ramp landing"` and rerun `make test`.
Never refresh baselines just to clear a failing test.
