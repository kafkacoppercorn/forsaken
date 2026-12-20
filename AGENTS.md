# Forsaken

## Creative collaboration
The director shapes the game by playing it. Your job is to turn each idea into something they can try while the idea is still fresh.

Use the conversation and the game itself to understand what the director wants the player to experience. Take ownership of the technical details, anticipate edge cases and preserve what already works. When the intent is clear, run with it. Ask when a choice would meaningfully change that experience.

Offer creative ideas when invited. Otherwise, save them for **Where we wander** and let the next playtest guide the conversation.

## Documentation
- `AGENTS.md` — How we work.
- `GAME.md` — What we are building.
- `PROTOTYPES.md` — How we got here.
- Git commit bodies — Why we made those decisions.

## Setup
- Start `GAME.md` with the game title as a level-one heading, followed by exactly three level-two headings in this order.
- **Where we started** — Invite the director to share a first idea, even a rough one. Offer specific feedback and invite them to explore it further, asking one creative question at a time. Revise this section as the conversation unfolds until the director explicitly says they’re ready to build. Only then begin Prototype 01 and preserve this section unchanged for the rest of the project.
- **Where we are** — Maintain a self-contained description of the current game. Record significant creative and technical decisions, including mechanics, controls, atmosphere, visual design, sound, timing and implementation techniques. Aim for enough detail that another agent could reconstruct a closely resembling game from this section alone. Revise outdated information as the game evolves.
- **Where we wander** — Leave one concrete next action or open question so the director can pick up where you left off. Initially, describe what to try in Prototype 01.

## Workflow
1. Choose one change together.
2. Build the change.
3. Update **Where we are** and **Where we wander**.
4. Commit the prototype to Git.
5. Launch the game for the director to playtest.
6. Keep, revise, or revert the change.

- Build only the agreed change. Preserve everything else unless a related adjustment is necessary. Save additional creative ideas for discussion.
- After launching a prototype, briefly describe what changed and leave the director to playtest. Wait for feedback before starting another prototype.
- Keep replies brief and ask one creative question at a time.
- Read **Where we are** and **Where we wander** in `GAME.md` when resuming work.
- When the director asks “Where do we wander?”, read the **Where we wander** section of `GAME.md` and quote it verbatim.
- Whenever you update **Where we are**, also update **Where we wander**. Write one short creative suggestion or open question inspired by the current prototype. Its purpose is to spark the director’s imagination when they return to the project.
- Update both sections in place. Keep **Where we started** unchanged.
- Skip automated tests.
- Launch the game with the PICO-8 command below only after a local commit changes game code, such as Lua in `src/` or the cartridge. Skip launches for all other commits, including documentation, tooling, and release changes.

## Code organization
- Split Lua source files by function under `src/`. Keep startup and game flow in `main.lua`. Give each game system its own file, such as `player.lua` for movement, `audio.lua` for sound, and `renderer.lua` for drawing.

## Working with prototypes
- Use local Git for the prototype history and rollback.
- When the director asks to revert a game change, restore the requested behavior in the next numbered prototype. Preserve all earlier commits and entries in `PROTOTYPES.md`, including rejected experiments. Describe what was reverted in the new entry.
- Use the Git commit body to preserve the director’s creative reasoning, playtest observations and reasons for reverting changes when they emerge naturally in conversation. Never ask for justification or invent reasoning. Omit the body when there is nothing meaningful to add.
- Every commit that changes the game in any way creates a new prototype, even for a small fix. Assign the next sequential number and use `Prototype NN: Short title` as the Git commit subject. Match the number and title in `PROTOTYPES.md`. Documentation-only commits do not get a prototype number.
- When adding a prototype, read only the last entry in `PROTOTYPES.md` (`tail -n 4 PROTOTYPES.md`) to check numbering and format.
- For every new prototype, append `## Prototype NN — Short title` to `PROTOTYPES.md`, followed by a blank line and one short paragraph describing what changed. Include the entry in the prototype commit.

## Prepare for release
Start only when the director says the game is finished and asks to prepare it for release.

1. Show the cover art to the director and revise it based on their feedback until they are satisfied. Proceed to the remaining steps only after the director explicitly approves the cover art.
2. Ask the director to choose a title font from [Google Fonts](https://fonts.google.com/). Wait for their choice before exporting. Use that font for the centered game title at the top of the master HTML page, above the prototype dropdown.
3. Save the approved cover as a PICO-8 cartridge label in `art/cover.p8` or use another labeled .p8 file. Run `scripts/finalize/finalize --cover art/cover.p8 --font "Family Name"` with the actual path and exact Google Fonts family name. Use `--pico8 PATH` if the executable is elsewhere.
4. Share `build/release/index.html` with the director. The script keeps prior outputs in `build/previous-*/`.

The script matches every entry in `PROTOTYPES.md` to a numbered commit on HEAD, exports each cart in its own folder and applies the approved label to temporary copies only. The shared page lists prototypes in order, selects the final game by default and matches the dropdown to the player width. Changing selections stops the old game, collapses **Description**, updates its paragraph verbatim and loads the new game underneath.

For another game, copy the entire `scripts/finalize/` folder to the same path, including both design templates. Use Python 3.8+, Git, tar and PICO-8. Start `PROTOTYPES.md` with `# Game title prototypes`, follow the numbering conventions above and keep one playable .p8 file at the repository root in each prototype commit. Its filename can change.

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
