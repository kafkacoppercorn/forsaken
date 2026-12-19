# Maze

This is a PICO-8 project. The playable cartridge is `maze.p8`.

## Planning and progress

Read `GAME.md` before gameplay changes. Treat proposals as ideas until
we agree on them. After a meaningful change or playtest, update the
current state and add a short entry with the result and next step.
Distinguish automated checks, live observation, and player feedback.

Commit each completed prototype to local Git as a separate rollback point.
Include the prototype number and a short description in the commit message.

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

Preserve both compressed voice samples in `__gfx__` and `__map__`.
At startup the game decodes them to 0x8000 before generating textures.
The PCM channel is undocumented. Check actual recorded audio on target
platforms when changing playback. Z restarts the spoken line.

## Playtest

From the project directory, launch a fresh window with

```sh
open -n $HOME/Software/pico-8/PICO-8.app --args -windowed 1 -run "$PWD/maze.p8"
```

Take eight steps through the dark tunnel into the nave. Check that the
button prompt appears on exit and the camera stays level until X is pressed.
Turn right and climb the side stairs, then turn around to look across
the nave. Listen for the hymn at the doorway, turn back to check the fog, and walk north to the altar. Z restores the start, heading, view and music.

Keep iterations small. Ask one playtest question at a time and choose
the next experiment together after player feedback.

## Working with the director

Keep updates brief. Handle engineering choices independently. Bring the
director one meaningful creative decision at a time, with a playable
example when possible. Give technical detail only when requested.

## Regression checks

Run `make test` for significant gameplay or renderer milestones. Prefer recorded
inputs and visible results over tests tied to implementation details.
The replay in `tests/gallery.lua` walks through the current cathedral in
a temporary cartridge. Adapt it when the prototype changes.

Inspect `tests/out/index.html` for reference, current, and changed pixels.
`make review` regenerates the report without failing on differences.
Investigate any pixel change, CPU increase over 10 percentage points, or
frame at or above 100% CPU. Keep the replay deterministic. Only after
reviewing and accepting an intentional change, update specific snapshots
with e.g. `make approve SCENES="nave landing"` and rerun `make test`.
Never refresh baselines just to clear a failing test.
