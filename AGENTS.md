# Forsaken

## Workflow
- Keep replies brief and ask one creative question at a time.
- Check the current direction at the top of `GAME.md`.
- Let the director playtest. Skip automated tests.
- Launch the game with the PICO-8 command below after every local commit unless it changes only documentation.
- Revise `GAME.md` in place when the direction changes. Commit each prototype to local Git.
- When adding a prototype, read only the last entry in `prototypes.md` (`tail -n 4 prototypes.md`) to check numbering and format.
- For every new prototype, append `## Prototype NN — Short title` to `prototypes.md`, followed by a blank line and one short paragraph describing what changed. Include the entry in the prototype commit.
- Use Git for the prototype history and rollback.

## Files
- `forsaken.p8` loads the Lua files. Preserve its voice, graphics, map and music data.
- `src/main.lua` handles startup, game flow and prompts.
- `src/player.lua` handles movement and camera controls.
- `src/world.lua` builds and changes the cathedral.
- `src/renderer.lua`, `src/fog.lua` and `src/textures.lua` draw the scene.
- `src/audio.lua` decodes and plays speech before and during gameplay.
- Read only the files needed for the change. Use two-space indentation.

## PICO-8
- App directory `$HOME/Software/pico-8/`
- Manual `pico-8_manual.txt` in the app directory
- Launch with `open -n "$HOME/Software/pico-8/PICO-8.app" --args -windowed 1 -run "$PWD/forsaken.p8"`
