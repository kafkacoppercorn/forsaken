# Forsaken

## Workflow
- Keep replies brief and ask one creative question at a time.
- Check the current direction at the top of `GAME.md`.
- Let the director playtest. Skip automated tests.
- Launch the game with the PICO-8 command below after every local commit unless it changes only documentation.
- Revise `GAME.md` in place when the direction changes. Commit each prototype to local Git.
- Every commit that changes the game in any way creates a new prototype, even for a small fix. Assign the next sequential number and use `Prototype NN: Short title` as the Git commit subject. Match the number and title in `prototypes.md`. Documentation-only commits do not get a prototype number.
- When adding a prototype, read only the last entry in `prototypes.md` (`tail -n 4 prototypes.md`) to check numbering and format.
- For every new prototype, append `## Prototype NN — Short title` to `prototypes.md`, followed by a blank line and one short paragraph describing what changed. Include the entry in the prototype commit.
- Use Git for the prototype history and rollback.

## Prepare for release

Start only when the director says the game is finished and asks to prepare it for release.

1. Show the cover art to the director and revise it based on their feedback until they are satisfied. Proceed to the remaining steps only after the director explicitly approves the cover art.
2. Read the full `prototypes.md` and match each entry to its playable revision in Git. Export each revision with PICO-8 as HTML, starting with Prototype 01 and ending with the final game. Keep each export and its supporting files in a separate directory.
3. Create one master `index.html`. At the top, place a dropdown exactly as wide as the PICO-8 game window. List every prototype by number and title in chronological order, with the final game last.
4. Directly below the dropdown, add a collapsible section labeled **Description**. Start it collapsed. Expanding it reveals the selected prototype’s paragraph verbatim from `prototypes.md`.
5. Display the selected game below **Description**. On each selection, stop the previous game, update and collapse the description, and load the chosen export immediately. The game stays visible whether the description is open or closed.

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
