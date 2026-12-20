# Forsaken

## Where we are

**Prototype 60 — The next stone** starts against the back wall, facing the
distant amber Forsaken lettering. Dense green vines cover both walls, the low
ceiling and the entire floor. Movement here is forward and backward only.
Walk through the letters and into the
hall. Once the monk clears the tunnel, he hears “Follow the light.”
The tunnel vanishes, leaving eight walkable rows behind the monk.
The first landing and the rear alcove stay solid. The monk can rest there
or walk out into either gallery while the cathedral floor keeps moving.
In normal mode, stand at (14,37) facing east and look down with X.
The hatch at (15,37) opens ahead. Step into it to drop through, shoot up
beside light 12 and land facing it. That landing becomes the new checkpoint.
One step into the light still opens the altar. Hard Mode has no shortcut.
The cathedral is 35 tiles wide with its original depth and ceiling height.
Six straight rows of pillars run toward the altar.
Twelve lights guide the monk through the cathedral. A rising three-note
chime rings over the organ each time the monk reaches a new light.
The fixed route winds through both outer galleries. Each new light changes
both row and column, so the monk must turn at least once on every leg.
A glint points toward a light hidden behind a pillar or out of view. Each light
stops held movement. Release and press again to continue.
The floor changes every second by default. Press C or Z to switch
between one and two seconds without restarting the current cycle.
A gold play symbol briefly indicates two seconds and fast-forward indicates one.
Each moving stone has a 65% chance of being up.
Black vertical seams separate the exposed sides of the stones.
The illuminated stone stays raised and still until the light moves on.
Pillars stay fixed. The monk's stone and both ends of a step stay safe.
Tap X in the cathedral to glance down at the next stone, or hold X to
keep looking down while walking. The floor keeps moving.
The screen fades to red as the monk falls and stays red through the
third laugh and its echo. In normal mode the monk returns to the last
light or the nave entrance.
The last flat row before the altar stairs stays down from wall to wall
until the twelfth light raises the floor. The stairs and landing stay still.
On the first landing in the nave, the rose window flares white and gold
with the voice, then dims back to stained glass.
Four large ivory candles flicker above a plain velvet altar runner.
At the altar, his gaze slowly rises past the rose window toward the vaulted ceiling
as the screen fades to white over six seconds.
Yellow ripples spread continuously from the center of the white screen
behind the two choices, with “(no checkpoints)” under Hard Mode.
Press C or Z to restart in normal mode or X
for Hard Mode. The same twelve lights guide the monk, but a fall in Hard
Mode resets all progress and starts another hard attempt in the tunnel.
The pause menu offers “restart journey” in normal mode and “exit hard mode”
to start a normal journey during a hard attempt.

**Next decision** — Does the hatch feel like falling through one floor and emerging from another?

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
  cathedral hall by anticipating the movement of the floor.

## The cathedral walk

A low tunnel hides the height of the nave until the monk
crosses the threshold. The tunnel vanishes behind him, revealing the rear
arcade. A drone gives way to an organ hymn. He hears “Follow the light.”
The rose window shines above the altar.
At the altar he lifts his gaze and hears “Welcome home, my child.”
