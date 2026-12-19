# Maze

## Where we are

The movement prototype runs in PICO-8. A lantern moves on a 15 × 11 grid.
The arrows move it and Z returns it to the center. There are no interior
walls, objectives, or win conditions yet.

**Next decision** — What should be interesting about choosing a path?
Pick one experience to test first.

| Possible direction | What the player decides |
| --- | --- |
| Exploration | Which dark passage should I light up next? |
| Puzzle | Which gate should I open with my only key? |
| Chase | Can I take a shortcut before the guard turns around? |

## Game brief

Fill this in together before building the first room.

- **Pitch** — What does the player do, and what makes it interesting?
- **Goal** — How does the player know they succeeded?
- **Challenge** — What makes the obvious route difficult?
- **Retry** — What happens after a mistake?

## Proposed milestones

These are working ideas. Revise them when we choose the direction.

1. **One playable room.** Build a small hand-drawn maze with a fork,
   a clear exit, and a restart. Check that walls block movement, the
   exit is reachable, and restarting restores the starting state.
2. **One interesting choice.** Add one mechanic from the brief. Play
   the same room with and without it. Ask what changed the player's route.
3. **A short game.** Make a few rooms that introduce, develop, and test
   that choice. Verify that a player can finish and play again.
4. **Polish and release.** Refine visual cues, sound, and controls.
   Check cartridge limits and play the exported build from start to finish.

## Development log

### 01 — Movement prototype

- **Built** — Grid movement, edge limits, and reset.
- **Verified** — Simulated input in PICO-8 passed movement, boundary,
  and reset checks. Live window inspection showed the centered lantern,
  grid, and control text.
- **Still open** — Try the controls in the live window and assess the
  repeat speed. Choose the experience for the first room.

For each new entry, record what changed, why, what we tested, what we
learned, and the next step. Include the reason when we drop an idea.
