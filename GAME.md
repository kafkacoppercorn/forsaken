# Forsaken

## Where we started

- **Vision** — Navigate a maze with a strong sense of depth and the
  nostalgic feel of the early Ultima dungeons. Push PICO-8's graphics
  capabilities. Both simulated depth and software-rendered 3D are open
  for exploration.
- **Movement** — Start in first person with instant one-tile steps and
  90-degree turns. Keep the controls responsive as scene detail grows.
- **Atmosphere** — The player is alone. No monsters or other living
  creatures. The maze itself can feel eerie or suspenseful.
- **Play** — Begin with pure exploration. Leave puzzles, objectives,
  and any changes to the rules of space for later discussion.

## Where we are

**Prototype 68 — One title from entrance to ending** follows a monk trying to find his way back to God.
Follow twelve lights across a shifting cathedral floor to reach the altar.
The monk moves one tile at a time and turns 90 degrees. Hold a direction to
chain movements. Each animated step or turn ends aligned to the grid.

**Entrance** — The monk starts against the back wall, facing the
distant amber Forsaken lettering. The tunnel and end screen share the same
73 × 12 Jacquard 12 lettering. In the tunnel it spans the passage at y=35,
with a gold top, orange middle and brown base. It starts at native pixel size
and grows in perspective as the monk approaches. Dense green vines cover both walls, the low
ceiling and the entire floor. Movement here is forward and backward only.
Walk through the letters and into the hall. A drone gives way to an organ hymn. Once the monk clears the tunnel, he hears “Follow the light.”
On the first landing in the nave, the rose window flares white and gold
with the voice, then dims back to stained glass.
The tunnel vanishes, leaving eight walkable rows behind the monk.
The first landing and the rear alcove stay solid. The monk can rest there
or walk out into either gallery while the cathedral floor keeps moving.

**Hidden hatch** — In normal mode, stand at (14,37) facing east and look down with X.
The hatch at (15,37) opens ahead. Step into it to drop through, shoot up
beside light 12 and land facing it. That landing becomes the new checkpoint.
One step into the light still opens the altar. Hard Mode has no shortcut.

**Light route** — The cathedral is 35 tiles wide with its original depth and ceiling height.
Six straight rows of pillars run toward the altar.
Twelve lights guide the monk through the cathedral. A rising three-note
chime rings over the organ each time the monk reaches a new light.
The fixed route winds through both outer galleries. Each new light changes
both row and column, so the monk must turn at least once on every leg.
A glint points toward a light hidden behind a pillar or out of view. Each light
stops held movement. Release and press again to continue.

**Moving floor** — The floor changes every second by default. Turn on “Slow floor”
in the pause menu for a two-second interval. The menu stays open to show the
new setting. Switching preserves progress through the current cycle, and
the setting carries over between journeys until the cartridge restarts.
Each moving stone has a 65% chance of being up.
Black vertical seams separate the exposed sides of the stones.
The illuminated stone stays raised and still until the light moves on.
Pillars stay fixed. The monk's stone and both ends of a step stay safe.
Tap X in the cathedral to glance down at the next stone, or hold X to
keep looking down while walking. The floor keeps moving.

**Falling** — The screen fades to black as the monk falls and stays black through the
third laugh and its echo. In normal mode the monk returns to the last
light or the nave entrance.

**Altar** — The last flat row before the altar stairs stays down from wall to wall
until the twelfth light raises the floor. The stairs and landing stay still.
Four large ivory candles flicker above a plain velvet altar runner.
He hears “Welcome home, my child.” His gaze slowly rises past the rose window toward the vaulted ceiling
as the screen fades to white over six seconds.

**End title** — After one second of white, “Forsaken” appears centered above
“KAFKA COPPERCORN” for six seconds. The black Jacquard 12 title spans 73 × 12
pixels starting at (27,48). The credit uses the standard PICO-8 uppercase
font in dark gray at (32,72), leaving twelve white rows between the lines.
The lettering fades to white over 16 frames. The replay choices fade in
over the next 16 frames, then the ripples begin and the buttons become active.

**Replay** — Yellow ripples spread continuously from the center of the white screen
behind the two choices, with “(no checkpoints)” under Hard Mode.
Press C or Z to restart in normal mode or X
for Hard Mode. The same twelve lights guide the monk, but a fall in Hard
Mode resets all progress and starts another hard attempt in the tunnel.
Slow floor is the only custom pause option in either mode. PICO-8’s built-in
“Restart cart” starts a new journey in normal mode with Slow floor off.

## Where we went
