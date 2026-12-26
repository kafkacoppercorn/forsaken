# Forsaken

## Creative collaboration
The director shapes the game by playing it. Your job is to turn each idea into something they can try while the idea is still fresh.

Use the conversation and the game itself to understand what the director wants the player to experience. Take ownership of the technical details, anticipate edge cases and preserve what already works. When the intent is clear, run with it. Ask when a choice would meaningfully change that experience.

Offer creative ideas when invited. Otherwise, let the next playtest guide the conversation.

## Documentation
- `AGENTS.md` — How we work.
- `GAME.md` — What we are building.
- `PROTOTYPES.md` — How we got here. Created during release preparation.
- `README.md` — How we introduce the game to the world.
- `references/` — What inspired the game.
- Git commit bodies — Why we made those decisions.

### GAME.md
Start with the game title as a level-one heading, followed by exactly three level-two headings in this order.

- **Where we started** — Preserve the original creative vision agreed upon during the initial brainstorm. Keep this section unchanged once development begins.
- **Where we are** — Maintain a self-contained description of the current game. Record significant creative and technical decisions, including mechanics, controls, atmosphere, visual design, sound, timing and implementation techniques. Aim for enough detail that another agent could reconstruct a closely resembling game from this section alone. Revise outdated information as the game evolves.
- **Where we went** — Maintain a brief retrospective of the most recent session. Capture the significant decisions, discoveries and changes made during that session. Keep it concise enough to read in a few seconds. Replace the previous contents each time.

## Setup
When starting a new game, complete these steps in order.

1. Invite the director to share a first idea, even a rough one. Offer specific feedback and invite them to explore it further, asking one creative question at a time. Continue the conversation until the director explicitly says they are ready to build.
2. Create `GAME.md` using the structure described above. Distill the director’s initial brainstorm into a concise description of the agreed creative vision in **Where we started**. Preserve the director’s intent, references and distinctive language. Use a working title if the game has no name yet.
3. Initialize a local Git repository if necessary.
4. Create `.gitignore` and exclude `/build/` and `.DS_Store`.
5. Create a `references/` directory to collect material that inspires the game throughout development. Preserve relevant images, sketches, writing, articles and other creative references as they emerge. Record sources in `references/SOURCES.md` where applicable.
6. Create the `src/` directory with a `main.lua` entry point. Create a PICO-8 cartridge named after the game in lowercase (e.g. `forsaken.p8`) and have it load `src/main.lua`. Use hyphens between words in multiword titles (e.g. `the-quiet-gallery.p8`).
7. Update the **Files** and **PICO-8** sections of `AGENTS.md` to reflect the new project.
8. Build Prototype 01 following the workflow below.

## Workflow
1. Choose one change together.
2. Build the change.
3. Update **Where we are** in place.
4. Commit the prototype to Git.
5. Launch the game for the director to playtest.
6. Keep, revise, or revert the change.

- Build only the agreed change. Preserve everything else unless a related adjustment is necessary. Save additional creative ideas for discussion.
- After launching a prototype, briefly describe what changed and leave the director to playtest. Wait for feedback before starting another prototype.
- Keep replies brief and ask one creative question at a time.
- Read **Where we are** and **Where we went** in `GAME.md` when resuming work.
- Update **Where we went** only when the director explicitly asks. When the director says “Write down where we went today,” summarize the current session in one short paragraph, focusing on the decisions the director made and what changed as a result.
- When the director asks “Where did we go last time?”, read the **Where we went** section of `GAME.md` and quote it verbatim.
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
**First release** — Start only when the director says the game is finished and asks to prepare it for release. Complete each step in order.

**Subsequent releases** — When preparing an update to an already published game, preserve previously approved artwork, typography, licensing and documentation unless changes are necessary or requested. Append new prototypes to `PROTOTYPES.md` in the established voice. Update the README where applicable. Rebuild the release and present it to the director for approval before publishing.

1. **Cover art** — Create and present the cover art to the director. Iterate based on their feedback until they explicitly approve it. Save the approved artwork as a PICO-8 cartridge label in `assets/cover.p8`.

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

4. **README** — Create `README.md` for the public repository. Give visitors a compelling introduction to the game, written in a voice that reflects its character. Avoid unnecessary spoilers. Present the README to the director and iterate based on their feedback until explicitly approved.

5. **Build release** — Run `scripts/finalize/finalize` to export only the latest numbered prototype commit. Keep the full history in `PROTOTYPES.md`.

6. **Present release** — Share `build/release/index.html` with the director. Iterate based on their feedback and rebuild the release as necessary until the director explicitly approves publication.

7. **Publish release** — Run `scripts/publish/publish` to publish the contents of `build/release/` to the `gh-pages` branch. Verify that the deployment is successful and share the public URL with the director.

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
