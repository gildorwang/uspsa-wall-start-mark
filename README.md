# USPSA Net-Wall Start Mark

X-shaped hand mark that clips onto a net (mesh) wall for "hands on marks" start positions.

Two printed parts, no hardware, no tools. Works with any mesh size and any cord
diameter — nothing to measure, nothing to match.

![assembly](preview_assembly.png)

## Files

| File | What it is |
|---|---|
| `wall_start_mark.scad` | Parametric source. Set `part` to `plate`, `backer` or `all`. |
| `wall_start_mark_plate.stl` | The X — print 1 per mark, face down, no supports. |
| `wall_start_mark_backer.stl` | Toggle bar for behind the net — print 1 per mark, no supports. |
| `wall_start_mark.3mf` | Bambu Studio project with both parts laid out on one plate. |

## Dimensions

| | |
|---|---|
| Plate envelope | **81.8 × 81.8 mm** (105 mm tip-to-tip along an arm) |
| Plate thickness | 6 mm, arms 26 mm wide |
| Stem | 13.2 mm dia, 28 mm long (total plate print height 34 mm) |
| Backer bar | **105 × 26 × 8 mm** — same footprint as one arm of the X |
| Net thickness range | 0 – 6 mm, in 1.4 mm steps (sized for single-layer mesh) |

## How it mounts

One clip, dead centre. The plate has a single ratcheting **stem** on its back.

1. Push the stem through **any one opening** in the net, face out.
2. From behind, drop the **backer bar** over the stem and push it down.
   Four preloaded pawls ratchet down the stem and clamp the net between the two
   parts. The stem root chamfer tucks inside the backer's hole, so the two
   parts pull flat against each other with only the net in between.
3. **Rotate the backer until it drops.** Four ribs on the plate line up with
   two grooves in the backer's underside and key the parts together so the
   mark cannot twist on the wall. There are four valid orientations, so you
   never turn it more than 45 degrees to find one — you feel it seat.
4. Done. Mesh size and cord diameter are irrelevant — nothing to measure.

The bar is 105 mm long, so once clamped flat it cannot pull back through a 2"
(or even 3") mesh opening. During install you just angle it through the opening
edge-first. Only the stem tip and the four pawl ends stand proud of the bar, so
the whole thing sits about 18 mm behind the net.

Anti-rotation comes from four ribs on the back of the plate that drop into two
grooves in the backer's underside, so the parts are positively keyed rather than
just clamped. There is also a 2.5 mm cross hole near the tip of the stem — run a
zip tie through it and over the bar if you want a permanent, tamper-proof lock.

**Removal:** the four pawls stick up above the bar. Splay them outward with
your fingers and lift the bar off. A single unbroken groove runs the full length
of each long side of the backer — including the middle, where your hand actually
grips — with a flat, downward-facing ledge. Hook a fingertip under it anywhere
along the bar and pull straight off. Fully reusable.

**Fallback / permanent lock:** the backer is exactly the same size as one arm
of the X and its two slots line up with the plate's, so a zip tie can pass
straight through both parts and lock them together. The other two arm tips
still take a tie or bungee if you'd rather lace the mark on, or you're
mounting to chain-link.

## Printing

`wall_start_mark.3mf` has both parts already oriented and laid out for a Bambu
printer. The tested prototype was PETG on a P2S, 0.4 mm nozzle, 0.24 mm layers,
2 walls, 10 % infill, **no supports** — so this is not a demanding print.

If you're slicing the STLs yourself:

**Plate** — front face on the bed, stem pointing up, exactly as modelled.
Print it in a high-visibility colour.

**Backer** — flat on the bed, pawls pointing up, exactly as modelled. Every
overhang (ratchet teeth, pawl ramps, the finger-groove ceiling) is designed to
be self-supporting in that orientation. Bump to 3–4 walls if you want a stiffer
ratchet.

**Material:** PETG, PLA+, ASA or a PC blend. Plain PLA works but the ratchet
pawls are more brittle and it doesn't love a hot day in a black range case.

Push-on force is roughly 12 lbf by hand; pull-off is blocked by flat ledges,
so it won't back off on its own.

## Tuning

Parameters are all at the top of the `.scad`:

- `arm_len` / `arm_w` — overall size of the X.
- `bar_l` / `bar_w` — the backer. They default to `arm_len` / `arm_w` so the
  backer tracks the plate's arm and the zip-tie slots stay aligned; set them to
  a number if you want the backer sized independently.
- `grip_d` / `grip_top` — the finger groove running the full length of the
  backer's sides. Keep at least ~2.4 mm of wall above `grip_top`, and keep
  `bar_w/2 - grip_d - bar_bore_d/2` at ~1.5 mm or more so the groove doesn't
  break through into the pawl bore at the center of the bar.
- `stem_h` / `pawl_len` — raise both together for a thicker net; the stem only needs to be a little longer than the pawls.
- `pawl_len` / `pawl_th` — longer or thinner pawls = easier push-on, softer hold.
- `tooth_pitch` — clamping resolution.
- `rib_h` / `groove_d` — anti-rotation engagement. Keep `groove_d > rib_h`, and
  keep `rib_h` above your cord diameter or the ribs won't reach the grooves.
- `label = "START"` — engraves text on the front face (empty by default).

## Recommendations

- Print the plate in **fluorescent orange** — these disappear against a berm.
- Two marks per wall at about shoulder width, ~1.4 m up.
- Print a couple of spare backers; they're quick and easy to lose behind a wall.
