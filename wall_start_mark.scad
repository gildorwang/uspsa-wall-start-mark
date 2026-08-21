// =====================================================================
//  USPSA / IPSC  WALL START MARK  --  net-wall clip-on hand mark  (v2)
// ---------------------------------------------------------------------
//  X-shaped hand mark for net (mesh) walls.  Two printed parts:
//
//    PLATE   the X the shooter puts a fist on.  A single ratcheting
//            stem sticks out of the middle of its back.
//    BACKER  a toggle bar the same size as one arm of the X (105 x 26 mm)
//            that goes on the FAR side of the net and cannot pull back
//            through a mesh opening.  Its zip-tie slots line up with the
//            plate's, so a tie can lock the two together.
//
//  MOUNTING
//    Push the stem through any one opening in the net, drop the backer
//    bar over the stem from behind and push it down.  Four pawls on the
//    backer ratchet down the stem in 1.4 mm steps and clamp the net
//    between the two parts.  The two parts seat flat against each other,
//    so it works with any mesh size and any cord diameter from 0 to
//    ~6 mm - nothing to measure, nothing to match.
//
//    To release, splay the four pawls outward (they stick up above the
//    backer) and lift it off.  Fully reusable.
//
//  PRINTING
//    plate  : print FACE DOWN as modelled, stem pointing up. No supports.
//    backer : print as modelled, pawls pointing up. No supports.
//    Both fit any bed >= 100 x 100 mm.
// =====================================================================

/* [What to render] */
part = "all";   // ["plate","backer","all"]

/* [Plate / X shape] */
arm_len      = 105;  // tip-to-tip length of one arm of the X
arm_w        = 26;   // width of an arm
inner_fillet = 7;    // fillet radius in the re-entrant corners of the X
plate_t      = 6;    // plate thickness
face_chamfer = 1.2;  // chamfer around the front (hand) face
chamfer_steps= 6;

/* [Stem] */
stem_h       = 28;   // stem height above the back face of the plate
stem_r_max   = 6.6;  // stem radius at the bottom of each ratchet tooth
stem_r_min   = 5.2;  // stem radius at the top of each ratchet tooth
tooth_pitch  = 1.4;  // ratchet pitch = clamping resolution
// The root chamfer must stay INSIDE bar_neck_d so the backer can sit flat
// against the plate - do not grow base_cone_r past bar_neck_d/2 - 0.3.
base_cone_h  = 1.0;  // chamfer where the stem meets the plate
base_cone_r  = 7.0;
tip_taper_h  = 2.5;  // lead-in taper on top of the stem
tie_hole_d   = 2.5;  // cross hole near the tip for an optional zip tie
tie_hole_z   = 24;

/* [Grip ribs on the back of the plate] */
// The ribs lie ALONG the four arms and drop into matching grooves in the
// backer bar, so the two parts key together positively instead of just
// relying on friction.  Keep rib_h < groove_d.
rib_n     = 4;
rib_a0    = 45;    // ribs follow the arms of the X
rib_r0    = 24;
rib_r1    = 38;    // stops short of the strap slots at r = 40
rib_w     = 3.0;
rib_h     = 2.5;   // must clear the net cord AND still bite the groove;
                   // engagement into the groove = rib_h - cord diameter

/* [Backer bar] */
// The backer matches the plate's arm exactly: same length, same width, and
// its zip-tie slots line up with the plate's, so a tie can pass through both.
bar_l      = arm_len;   // = the plate's arm, tip to tip
bar_w      = arm_w;     // = the plate's arm width
bar_t      = 8;
bar_bore_d = 19;    // upper bore, gives the pawls room to flex outward.
                    // Sized to the pawls' real swept radius (~9.0) so the
                    // side finger grooves have wall left to cut into.
bar_neck_d = 14.6;  // lower hole; swallows the stem root chamfer so the
                    // backer seats FLAT on the plate
bar_neck_h = 2.5;   // shelf the pawls are rooted in
pawl_n     = 4;
pawl_len   = 18;    // measured from the underside of the bar
pawl_th    = 1.6;   // radial thickness
pawl_wid   = 7;     // tangential width
pawl_r_root= 7.5;   // inner radius where the pawl leaves the shelf
pawl_ri    = 6.4;   // inner radius at the tip - deliberately 0.2 mm INSIDE
                    // stem_r_max so the pawls sit preloaded on the stem
pawl_tooth = 1.1;   // how far the tooth reaches in past pawl_ri
pawl_ramp  = 1.6;   // height of the lead-in ramp under the tooth
groove_d   = 3.0;   // depth of the anti-rotation groove (> rib_h)
groove_c   = 0.5;   // total width clearance over rib_w

/* [Finger grips on the sides of the backer] */
// A single groove running the WHOLE length of each side of the bar, straight
// past the middle - that is where your hand actually grips when pulling the
// backer off.  The ceiling is flat and faces down, so a fingertip hooks under
// it and lifts straight off with nothing camming your finger back out.  The
// floor is a 45 deg lead-in so the cut still prints without supports.
grip_d     = 2.0;   // how far the ceiling reaches in from the side
grip_top   = 5.6;   // height of the ceiling above the bar underside
grip_x     = 42;    // half length; stops short of the zip-tie slots

/* [Strap slots at the arm tips] */
strap_r = 46;
strap_l = 12;
strap_w = 4;

/* [Label] */
label      = "";   // e.g. "START" - empty leaves a clean face
label_size = 9;
label_depth= 0.7;

/* [Quality] */
$fn = 64;

// ---------------------------------------------------------------------
arm_angles = [45, 135, 225, 315];
n_teeth    = floor((stem_h - base_cone_h - tip_taper_h) / tooth_pitch);

// =====================================================================
//  2D outline of the X
// =====================================================================
module x2d() {
    offset(r = -inner_fillet) offset(r = inner_fillet)
        for (a = arm_angles)
            rotate(a)
                hull() {
                    translate([-(arm_len - arm_w) / 2, 0]) circle(d = arm_w);
                    translate([ (arm_len - arm_w) / 2, 0]) circle(d = arm_w);
                }
}

// =====================================================================
//  Plate.  z = 0 is the FRONT (hand) face and sits on the print bed;
//  z = plate_t is the BACK face, which lies against the net.
// =====================================================================
module plate_body() {
    for (i = [0 : chamfer_steps - 1])
        translate([0, 0, i * face_chamfer / chamfer_steps])
            linear_extrude(face_chamfer / chamfer_steps + 0.02)
                offset(r = -face_chamfer * (1 - i / chamfer_steps))
                    x2d();
    translate([0, 0, face_chamfer])
        linear_extrude(plate_t - face_chamfer)
            x2d();
}

// Radial ribs that bite into the net cords so the mark cannot creep
module grip_ribs() {
    intersection() {
        translate([0, 0, plate_t - 1])
            linear_extrude(rib_h + 1)
                x2d();
        for (i = [0 : rib_n - 1])
            rotate(rib_a0 + i * 360 / rib_n)
                translate([(rib_r0 + rib_r1) / 2, 0, plate_t])
                    hull() {
                        linear_extrude(0.01)
                            square([rib_r1 - rib_r0, rib_w], center = true);
                        translate([0, 0, rib_h])
                            linear_extrude(0.01)
                                square([rib_r1 - rib_r0 - 2, rib_w - 1.6], center = true);
                    }
    }
}

// Ratcheting stem.  Each tooth is a cone that is WIDE at the bottom and
// narrow at the top, so its outer surface is self-supporting and every
// tooth ends in a downward-facing ledge for the backer pawls to catch.
module stem() {
    difference() {
        union() {
            translate([0, 0, plate_t])
                cylinder(h = base_cone_h, r1 = base_cone_r, r2 = stem_r_max);
            translate([0, 0, plate_t])
                cylinder(h = stem_h - tip_taper_h, r = stem_r_min - 0.1);
            for (i = [0 : n_teeth - 1])
                translate([0, 0, plate_t + base_cone_h + i * tooth_pitch])
                    cylinder(h = tooth_pitch + 0.01,
                             r1 = stem_r_max, r2 = stem_r_min);
            translate([0, 0, plate_t + stem_h - tip_taper_h])
                cylinder(h = tip_taper_h, r1 = stem_r_min, r2 = 3.2);
        }
        translate([0, 0, plate_t + tie_hole_z])
            rotate([90, 0, 0])
                cylinder(h = 40, d = tie_hole_d, center = true, $fn = 24);
    }
}

// One zip-tie / bungee slot, drawn at the origin, long axis across the arm.
// Shared by the plate and the backer so the two always line up.
module strap_slot_2d() {
    offset(r = strap_w / 2)
        square([0.01, strap_l - strap_w], center = true);
}

module strap_slots() {
    for (a = arm_angles)
        translate([strap_r * cos(a), strap_r * sin(a), -1])
            rotate(a)
                linear_extrude(plate_t + 2)
                    strap_slot_2d();
}

module label_cut() {
    if (label != "")
        translate([0, 0, -0.01])
            linear_extrude(label_depth + 0.01)
                rotate(45)
                    text(label, size = label_size, halign = "center",
                         valign = "center", font = "Liberation Sans:style=Bold");
}

module plate() {
    difference() {
        union() {
            plate_body();
            grip_ribs();
            stem();
        }
        strap_slots();
        label_cut();
    }
}

// =====================================================================
//  Backer bar.  z = 0 is the face that presses on the net.  The pawls
//  are rooted in a 2.5 mm shelf right at that face and reach UP through
//  a clearance bore, so the stem only has to be as long as the pawls.
//  Printed exactly as modelled - flat on the bed, pawls upward.
// =====================================================================
module bar_body() {
    linear_extrude(bar_t)
        hull()
            for (s = [-1, 1])
                translate([s * (bar_l - bar_w) / 2, 0])
                    circle(d = bar_w);
}

// One pawl, drawn on the +X side, rising from z = 0.
// The inner face leans INWARD from pawl_r_root at the shelf to pawl_ri at
// the tip: that keeps the root clear of the neck hole (and of the stem's
// root chamfer) while letting the tip sit preloaded against the stem.
module pawl() {
    ramp_z  = pawl_len - 1.0 - pawl_ramp;
    ramp_r  = pawl_r_root + (pawl_ri - pawl_r_root) * ramp_z / pawl_len;
    prof = [[pawl_r_root,            0],
            [pawl_r_root + pawl_th,  0],
            [pawl_ri + pawl_th,      pawl_len],
            [pawl_ri - pawl_tooth,   pawl_len],
            [pawl_ri - pawl_tooth,   pawl_len - 1.0],
            [ramp_r,                 ramp_z]];
    rotate([90, 0, 0])
        translate([0, 0, -pawl_wid / 2])
            linear_extrude(pawl_wid)
                polygon(prof);
}

// Full-length finger groove on the +Y side.  Cross-section is a triangle: a
// flat, down-facing ceiling to pull against, and a 45 deg floor that lets the
// cut print without support.
module grip_groove() {
    prof = [[bar_w / 2 + 1, grip_top],
            [bar_w / 2 - grip_d, grip_top],
            [bar_w / 2 + 1, grip_top - grip_d - 1]];
    translate([-grip_x, 0, 0])
        rotate([90, 0, 90])
            linear_extrude(2 * grip_x)
                polygon(prof);
}

module backer() {
    union() {
        difference() {
            bar_body();
            // stem clearance through the shelf
            translate([0, 0, -1])
                cylinder(h = bar_neck_h + 1, d = bar_neck_d);
            // bore above the shelf so the pawls can flex outward
            translate([0, 0, bar_neck_h])
                cylinder(h = bar_t, d = bar_bore_d);
            // anti-rotation grooves down the bar's axis; the plate's grip
            // ribs drop into them, keying the two parts together.  Rotate
            // the bar until it seats - it drops ~2 mm when it lines up.
            // Kept outboard of the bore so they never undercut a pawl root,
            // and stopped short of the zip-tie slots.
            for (s = [-1, 1])
                translate([0, 0, -0.01])
                    linear_extrude(groove_d)
                        translate([s * (bar_bore_d / 2 + 1 + rib_r1 + 2) / 2, 0])
                            square([rib_r1 + 2 - bar_bore_d / 2 - 1,
                                    rib_w + groove_c], center = true);
            // zip-tie slots, at the same radius as the plate's so a tie can
            // be threaded through both parts
            for (s = [-1, 1])
                translate([s * strap_r, 0, -1])
                    linear_extrude(bar_t + 2)
                        strap_slot_2d();
            // finger grooves running the full length of both long sides.
            // Pull up on the flat ceiling to lift the backer off the plate.
            for (sy = [-1, 1])
                scale([1, sy, 1])
                    grip_groove();
        }
        for (i = [0 : pawl_n - 1])
            rotate(i * 360 / pawl_n)
                pawl();
    }
}

// =====================================================================
if (part == "plate")
    plate();
else if (part == "backer")
    backer();
else if (part == "all") {          // exploded view, net omitted
    plate();
    // the backer lies along one arm of the X - that is the orientation in
    // which the ribs, grooves and zip-tie slots all line up
    translate([0, 0, plate_t + 5]) rotate([0, 0, rib_a0]) backer();
}
