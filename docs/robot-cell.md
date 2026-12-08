# Robot cell notes

All values below are **example values** from one cell (a FANUC LR Mate 200iD with a pen holder on the flange). **Verify them in your own cell** before running anything.

## Frames

The program selects a user frame and a user tool at the top:

```
UFRAME_NUM=1 ;
UTOOL_NUM=1 ;
```

- **UFRAME 1** is the paper (table) frame. All X/Y/Z values in the `.LS` file are in this frame, in millimetres. Teach it so that X/Y lie in the paper plane and Z is perpendicular to it.
- **UTOOL 1** is the pen tip (tool centre point). Teach it with the pen installed; the writing height depends on how accurate it is.
- Other numbers: `--uframe N --utool M`. The points carry the same numbers (`UF : N, UT : M`).

## Pen heights

| Level | Example Z | Meaning |
| --- | --- | --- |
| `z_draw_mm` (`--z-draw`) | 75 mm | pen touches the paper |
| `z_safe_mm` (`--z-safe`) | 85 mm | pen lifted between strokes |

In the example cell the tool Z axis points so that these values (and not, say, 0 / 10 mm) put the pen on and just above the paper. If the tool Z axis points the other way in your cell, the "up" value must be the smaller one. Measure the real paper height first, then set `z_draw_mm` slightly above contact the first time and lower it step by step.

## Paper position

The text starts at `--start-x` / `--start-y` (example: 250, 150 mm) in UFRAME 1. Text runs along +X; additional lines go toward -Y, because Y is mirrored around the start line (`flip_y`, disable with `--no-flip-y`). The default workspace envelope is X 0–400, Y 0–300, Z 0–150 mm. Set the limits to the real paper size and the area that is safe for the arm; the tool refuses to write a program that leaves the envelope.

## Motion

- Between strokes: `L P[n] 100mm/sec CNT10` above the start point, then `FINE` when lowering and lifting.
- While writing: `20mm/sec CNT10` along the vertices.
- `CONFIG : 'N U T, 0, 0, 0'` and `W/P/R = 180/0/0` are placeholders that suit a downward-pointing tool. Compare them with a position recorded on your robot.

## Loading the file

The `.LS` file is a text program. Copy it to the controller (or import it into a ROBOGUIDE cell) and open it on the teach pendant. Position data is in the `/POS` section; check a few points by jogging before running the whole program.
