# Maze

## Where we are

**Prototype 02 — The Quiet Gallery in Motion** is ready for player feedback.
Explore a small first-person maze. Try finding the blue light and returning
to the amber one. There's no required route, puzzle, timer, or ending.

**Playtest question** — Do the animated turns feel natural, or would you prefer to stop at any angle?

## How we iterate

1. Agree on one question about how the game feels.
2. Build the smallest playable change that lets us test it.
3. Check it in PICO-8 and hand it over for a short play.
4. Record the player's reaction separately from technical checks.
5. Together, keep, revise, or drop the idea and pick one next experiment.
   Save useful milestones in Git.

## Game brief

- **Vision** — Navigate a maze with a strong sense of depth and the
  nostalgic feel of the early Ultima dungeons. Push PICO-8's graphics
  capabilities. Both simulated depth and software-rendered 3D are open
  for exploration.
- **Movement** — Animate one-tile steps and 90-degree turns in real time.
  Holding a direction chains actions. Free movement is still open for discussion.
- **Atmosphere** — The player is alone. No monsters or other living
  creatures. The maze itself can feel eerie or suspenseful.
- **Play** — Begin with pure exploration. Leave puzzles, objectives,
  and any changes to the rules of space for later discussion.

## Development log

### 01 — Movement prototype

- **Built** — Grid movement, edge limits, and reset.
- **Verified** — Simulated input in PICO-8 passed movement, boundary,
  and reset checks. Live window inspection showed the centered lantern,
  grid, and control text.
- **Still open** — Try the controls in the live window and assess the
  repeat speed. Choose the experience for the first room.

### 02 — Design direction

The first design conversation established a 3D maze as the goal. The
top-down grid remains a movement test. Decide how the player moves and
turns before choosing a rendering technique.

### 03 — Instant movement for the first prototype

We chose instant steps and turns for their nostalgic rhythm and the
chance to spend more time drawing each view. The first playtest will
tell us whether that rhythm makes exploration enjoyable. Animated
transitions remain an option.

### 04 — Solitude

We ruled out creature encounters and pursuit. Explore whether noticing
something new about a familiar corridor is rewarding in its own right.

### 05 — The Quiet Gallery

We chose to play before settling more design questions. The first
experiment uses raycasting, instant movement, and two colored landmarks
in a looping stone maze. The name and visual treatment are provisional.

- **Technical checks** — All 75 open tiles connect to the start. PICO-8
  rendered all 300 tile and facing combinations without a runtime error.
  Simulated controls passed movement, collision, turning, and reset checks.
- **Player feedback** — The first playtest prompted a move away from instant
  steps and turns. Try option B in the same maze.

### 06 — The Quiet Gallery in Motion

- **Built** — The camera moves through each step over eight frames and
  eases through each quarter turn over nine. Walls and floor are projected
  from the moving viewpoint. A quick tap during motion queues one action.
- **Technical checks** — PICO-8 simulated input passed held steps, blocked
  movement, buffered turns, a full rotation, and reset mid-turn. Inspected
  captured frames partway through a step and turn.
- **Next** — Play the same route and decide together whether to keep
  fixed stopping points or try free movement.
