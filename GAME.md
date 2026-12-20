# Forsaken

## Where we are

**Prototype 42 — The altar crossing** starts against the back wall, facing the
distant amber Forsaken lettering. Dense green vines cover both walls, the low
ceiling and the entire floor. Movement here is forward and backward only.
Walk through the letters and into the
hall. Once the monk clears the tunnel, he hears “Follow the light.”
The cathedral is 35 tiles wide with its original depth and ceiling height.
A new arcade on each side opens onto a walkable outer gallery.
Twelve lights guide the monk through the cathedral. A rising three-note
chime rings over the organ each time the monk reaches a new light.
Follow the left gallery, double back through the center toward the
entrance, then climb the right gallery and return to the central aisle.
A glint at the edge of the view suggests which way to turn. Each light
stops held movement. Release and press again to continue.
Every two seconds, each free floor stone has a 65% chance of being up.
Black vertical seams separate the exposed sides of the stones.
The illuminated stone stays raised and still until the light moves on.
Pillars stay fixed. The monk's stone and both ends of a step stay safe.
Tap X in the cathedral to glance down at the next stone, or hold X to
keep looking down while walking. The floor keeps moving.
A fall returns the monk to the last light or the nave entrance.
A sunken row cuts off the altar from wall to wall, including both outer
galleries. Reaching the twelfth light raises the entire floor and opens
the way to the altar.
Select “floor: timed” in the pause menu to change the pattern on each
step or turn instead. Select “floor: steps” to switch back.
On the first landing in the nave, the rose window flares white and gold
with the voice, then dims back to stained glass.
Four large ivory candles flicker above a plain velvet altar runner.
At the altar, his gaze slowly rises past the rose window toward the vaulted ceiling
as the screen fades to white over six seconds.
Z restarts the journey.

**Next decision** — Is it clear when the final light opens the crossing?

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
crosses the threshold. The entrance closes behind him and a drone gives way
to an organ hymn. He hears “Follow the light.” The rose window shines above the altar.
At the altar he lifts his gaze and hears “Welcome home, my child.”
