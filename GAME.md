# Forsaken

## Where we are

**Prototype 14 — Blackletter spacing** opens with Forsaken in hand-drawn Gothic
lettering suspended in darkness.
Walk forward through the letters, then follow the corridor into the hall.
Z restarts the journey.

**Next decision** — How does the monk recognize the right path?

## How we iterate

Double-click `Play Forsaken.command` in Finder to play the current cartridge.

1. Choose one change together.
2. Build it and commit the prototype to Git.
3. The director playtests and shares feedback.
4. Keep, revise, or revert the change.

## Game brief

- **Vision** — Navigate a maze with a strong sense of depth and the
  nostalgic feel of the early Ultima dungeons. Push PICO-8's graphics
  capabilities. Both simulated depth and software-rendered 3D are open
  for exploration.
- **Movement** — Animate one-tile steps and 90-degree turns in real time.
  Holding a direction chains actions. Keep the grid snap at the end of each action.
- **Atmosphere** — The player is alone. No monsters or other living
  creatures. The maze itself can feel eerie or suspenseful.
- **Premise** — A God-fearing monk is trying to find his way back to God.
- **Goal** — Find the right path to the altar at the far end of a single
  cathedral hall. The prototype currently leaves the direct path open.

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
- **Player feedback** — Smooth movement with grid snapping felt better.
  Keep it. The flat layout made exploration less appealing.

### 07 — The High Gallery

- **Built** — A low entry opens into a tall hall. The floor rises one
  storey over three tiles and levels off near the blue light. The camera
  follows the slope. All paths use the same height at a given north-south
  position. There are no stacked rooms or overlapping routes yet.
- **Technical checks** — All 82 open tiles connect. PICO-8 rendered 328
  resting views and passed simulated ascent, turning, collision, descent,
  and reset checks. Inspected frames from the foot, slope, and landing.
- **Next** — Find out whether the view from the landing encourages the
  player to explore a different route back.

### 08 — Visual baseline

The director liked the added height. We kept the High Gallery as a
fixed replay level covering the approach, climb, turns, descent, reset,
and collision. Ten snapshots track appearance and peak frame cost.
A one-pixel change in a temporary copy triggered the expected failure.
The next creative decision is still how to develop vertical exploration.

### 09 — Forsaken

- **Built** — A 21 by 31 tile interior with five pointed arches, a
  raised sanctuary, stepped side galleries and a seven-tile rose window.
  The low entrance frames the reveal. X shifts the view upward.
- **Checked** — Reviewed 13 PICO-8 snapshots and replayed the approach,
  ascent, turn, descent, reset and sanctuary route. All snapshots matched.
  Peak CPU on the recorded route was 94.6%. The High Gallery remains at
  Git commit e277b9d.
- **Next** — Ask where the director felt smallest before adding detail.

### 10 — The Cathedral Approach

The director liked how the low ceiling hid the height of the nave.
The new starting point is seven steps inside a dark tunnel. The opening
widens during the approach, with the full nave visible on step eight.
Checked the walk in both directions. Reoriented the map in memory so
the south wall and tunnel are clear of the shared sprite data.

### 11 — Look Up

The director chose to leave the upward view under player control.
A four-second prompt uses the native PICO-8 X button glyph when the
player emerges. Using X dismisses the hint. Z starts a new walk.
Verified the timing, reset, button dismissal and glyph in PICO-8.

### 12 — Cathedral Haze

The director wanted distance to be felt on entering the nave. A cool
haze reduces contrast and color with distance. The rose window slowly
regains its color as the player approaches. Rays still reach the walls.
Reviewed views from the tunnel, aisle, galleries and sanctuary. The
recorded route peaked at 93.8% CPU. Awaiting feedback on haze density.

### 13 — Under Stone / Daybreak

The director liked the faint silhouette of the rose window. Keep this
fog density. The tunnel score uses a low D drone, pulses and distant
bells. The nave answers in D major with a four-part organ hymn.
Patterns 0–2 loop in the tunnel and 3–10 loop in the cathedral.
Only crossing the central doorway changes the music. Z restarts the
tunnel theme. Listen for how the musical change lands with the reveal.

### 14 — Follow the Light

A synthesized line plays once after starting or resetting. The words
are provisional. The fog and the two musical loops are unchanged.
The recording uses macOS speech synthesis with a lower pitch and
short echoes for this experiment. Verified the mixed audio in a
PICO-8 desktop recording. Mobile playback remains untested.

### 15 — The monk and the altar

The director proposed a single hall with a spiritual destination. One
experiment to discuss is a repeating aisle where looking up reveals a
path through a side gallery. No route mechanic has been chosen yet.

### 16 — Homecoming

Only two sentences are spoken. “Follow the light.” opens the journey.
“Welcome home, my child.” marks the monk’s return to God. No enemies,
inventory, dialogue trees or written directions. The doorway disappears
on crossing. Verified both voices in a PICO-8 recording, and checked
the blocked return, altar and restart. Reset rebuilds the entrance map,
increasing its frame cost to about 56%.

### 17 — Forsaken

The opening frame holds the title in pale gold against black. The
first step reveals the tunnel behind it. The letters occupy a fixed
plane a step and a half from the monk. Walking through them leaves the
rest of the approach for the voice and the cathedral reveal.

### 18 — Blackletter

A flourished capital F leads seven narrow lowercase letters. Angular
strokes and diamond-shaped feet catch the gold light as the monk walks
through the title.

### 19 — Blackletter spacing

Tucked the o under the F flourish and brought the s closer to the
narrow r. Smaller adjustments around k and e even out the second half
of the word while preserving the original stroke width.

### 20 — A closer fit

Removed one more pixel of space between the a and k in Forsaken.
