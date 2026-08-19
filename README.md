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

## Dimensions

| | |
|---|---|
| Plate envelope | **81.8 × 81.8 mm** (105 mm tip-to-tip along an arm) |
| Plate thickness | 6 mm, arms 26 mm wide |
| Stem | 13.2 mm dia, 28 mm long (total plate print height 34 mm) |
| Backer bar | **90 × 28 × 8 mm** (3.5" — well over the 2" minimum) |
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

The bar is 90 mm long, so once clamped flat it cannot pull back through a 2"
(or even 3") mesh opening. During install you just angle it through the opening
edge-first. Only the stem tip and the four pawl ends stand proud of the bar, so
the whole thing sits about 18 mm behind the net.

Anti-rotation comes from four ribs on the back of the plate that drop into two
grooves in the backer's underside, so the parts are positively keyed rather than
just clamped. There is also a 2.5 mm cross hole near the tip of the stem — run a
zip tie through it and over the bar if you want a permanent, tamper-proof lock.

**Removal:** the four pawls stick up above the bar. Splay them outward with
your fingers and lift the bar off. Fully reusable.

**Fallback:** each arm tip has a 12 × 4 mm slot for a zip tie or bungee, if
you'd rather lace it on or you're mounting to chain-link.

## Printing

**Plate** — front face on the bed, stem pointing up, exactly as modelled.
No supports. 0.2 mm layers, 4 perimeters, ≥ 25 % infill. Print it in a
high-visibility colour.

**Backer** — flat on the bed, pawls pointing up, exactly as modelled.
No supports. 3 perimeters, 40 % infill.

**Material:** PETG, PLA+, ASA or a PC blend. Plain PLA works but the ratchet
pawls are more brittle and it doesn't love a hot day in a black range case.

Push-on force is roughly 12 lbf by hand; pull-off is blocked by flat ledges,
so it won't back off on its own.

## Tuning

Parameters are all at the top of the `.scad`:

- `arm_len` / `arm_w` — overall size of the X.
- `bar_l` — **increase past 90 mm if your net has openings bigger than ~85 mm**
  (a 4" mesh needs a longer bar, and arguably a bigger plate too).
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
