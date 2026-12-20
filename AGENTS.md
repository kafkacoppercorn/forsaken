# Forsaken

## Creative collaboration
The director shapes the game by playing it. Your job is to turn each idea into something they can try while the idea is still fresh.

Use the conversation and the game itself to understand what the director wants the player to experience. Take ownership of the technical details, anticipate edge cases and preserve what already works. When the intent is clear, run with it. Ask when a choice would meaningfully change that experience.

Offer creative ideas when invited. Otherwise, save them for **Where we wander** and let the next playtest guide the conversation.

## Documentation
- `AGENTS.md` — How we work.
- `GAME.md` — What we are building.
- `PROTOTYPES.md` — How we got here. Created during release preparation.
- Git commit bodies — Why we made those decisions.
- `README.md` — How we introduce the game to the world.

### GAME.md
Start with the game title as a level-one heading, followed by exactly three level-two headings in this order.

- **Where we started** — Preserve the original creative vision agreed upon during the initial brainstorm. Keep this section unchanged once development begins.
- **Where we are** — Maintain a self-contained description of the current game. Record significant creative and technical decisions, including mechanics, controls, atmosphere, visual design, sound, timing and implementation techniques. Aim for enough detail that another agent could reconstruct a closely resembling game from this section alone. Revise outdated information as the game evolves.
- **Where we wander** — Write one short creative suggestion or open question inspired by the current prototype. Its purpose is to spark the director’s imagination when they return to the project.

## Setup
When starting a new game, complete these steps in order.

1. Invite the director to share a first idea, even a rough one. Offer specific feedback and invite them to explore it further, asking one creative question at a time. Continue the conversation until the director explicitly says they are ready to build.
2. Create `GAME.md` using the structure described above. Distill the director’s initial brainstorm into a concise description of the agreed creative vision in **Where we started**. Preserve the director’s intent, references and distinctive language. Use a working title if the game has no name yet.
3. Initialize a local Git repository if necessary.
4. Create `.gitignore` and exclude `/build/` and `.DS_Store`.
5. Create the `src/` directory and the main PICO-8 cartridge.
6. Update the **Files** and **PICO-8** sections of `AGENTS.md` to reflect the new project.
7. Build Prototype 01 following the workflow below.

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
- Whenever you update **Where we are**, also update **Where we wander**. Revise both sections in place.
- Skip automated tests.
- Launch the game after every numbered prototype commit. Skip launches for all other commits.

## Code organization
- Split Lua source files by function under `src/`. Keep startup and game flow in `main.lua`. Give each game system its own file, such as `player.lua` for movement, `audio.lua` for sound, and `renderer.lua` for drawing.

## Working with prototypes
- Use local Git for the prototype history and rollback.
- When the director asks to revert a game change, restore the requested behavior in the next numbered prototype. Preserve all earlier commits, including rejected experiments.
- Every commit that changes the game in any way creates a new prototype, even for a small fix. Determine the next sequential number from Git history and use `Prototype NN: Short title` as the Git commit subject. Documentation-only commits do not get a prototype number.
- Use the Git commit body to preserve the director’s creative reasoning, playtest observations and reasons for reverting changes when they emerge naturally in conversation. Never ask for justification or invent reasoning. Omit the body when there is nothing meaningful to add.

## Prepare for release
Start only when the director says the game is finished and asks to prepare it for release. Complete each step in order.

1. **Cover art** — Create and present the cover art to the director. Iterate based on their feedback until they explicitly approve it. Save the approved artwork as a PICO-8 cartridge label in `art/cover.p8`.

2. **Title font** — Ask the director whether they want to choose a font from [Google Fonts](https://fonts.google.com/) or provide their own font file. Wait for their choice before continuing.
   - If they choose Google Fonts, download the selected font and its license from the official Google Fonts repository.
   - If they provide their own font, use the supplied file and preserve any accompanying license.
   - Save the font and license in `build/release/fonts/`. Replace the previous pair when changing fonts. This folder is ignored by Git, so restore the files before building from a clean checkout. Use a single font file in `.woff2`, `.woff`, `.ttf` or `.otf` format.

3. **Prototype retrospective** — Generate `PROTOTYPES.md` from the complete Git history. Review each numbered prototype commit, its message and the actual changes it introduced. Write the document as a cohesive retrospective with a consistent voice throughout.
   - Begin with `# Game title prototypes`.
   - Give each prototype a heading in the format `## Prototype NN — Short title`, matching its Git commit subject.
   - Follow each heading with a blank line and one short, thoughtfully written paragraph describing what changed.
   - Keep the prose concise, evocative and accessible. Focus on the experience of playing the game. Leave the reasoning behind decisions in Git.
   - Include every numbered prototype in chronological order, including rejected experiments.
   - Present the document to the director for review. If they are dissatisfied, ask what they would like changed about the writing and revise accordingly. Continue until the director explicitly approves the document.

4. **README** — Create `README.md` for the public repository. Write in a voice that reflects the game’s character and avoid unnecessary spoilers.
   - Start with the game title as a level-one heading, followed by a short description.
   - Capture two screenshots and record two gameplay GIFs yourself. Choose visually interesting moments that show how the game is played. If useful, use a temporary copy of the cartridge to jump directly to those moments. Leave the project cartridge and source files unchanged.
   - Display all four captures together beneath the description in a two-column grid, with the screenshots in the first row and the GIFs in the second.
   - List the controls, then explain how to play the game. Finish with a link to `PROTOTYPES.md`.
   - Present the README to the director and revise it until explicitly approved.

5. **Build release** — Run `scripts/finalize/finalize`.

6. **Present release** — Share `build/release/index.html` with the director. Iterate based on their feedback and rebuild the release as necessary until the director explicitly approves publication.

7. **Publish release** — Run `scripts/publish/publish` to publish the contents of `build/release/` to the `gh-pages` branch. Verify that the deployment is successful and share the public URL with the director.

The release script reads the game title from `GAME.md`, matches each entry in `PROTOTYPES.md` to a numbered commit in Git and exports each cartridge into its own folder. It uses `art/cover.p8` as the cover and carries the font and license forward in `build/release/fonts/`. The page loads the font directly from that folder. The master HTML page displays the centered game title above the prototype dropdown, with a collapsible description and the playable game underneath. The entire release works offline. Previous releases are preserved in `build/previous-*/`.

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
