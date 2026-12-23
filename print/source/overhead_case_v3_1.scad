// radome_case v3: wedge desk case for the 5" DSI touchscreen (800x480,
// 120 x 76 mm board) + Raspberry Pi 3 A+ mounted on its back.
//
// Same idea as v2: the screen leans back 20 deg, flat bottom, 45 deg roof
// behind the top edge, steep back, 4 visible M2.5 x 10 screws through the bezel
// corners into hex standoffs set into the shell. Changes for the new screen:
//   * pocket + window resized for the DSI board (active area 108 x 64.8)
//   * no HDMI ribbon / USB-C cable: one DSI ribbon, the screen is powered
//     by the Pi through it, so the only cable out is the Pi's micro-USB
//   * screen is clamped (bezel pocket in front, 4 corner pads behind),
//     so its own corner holes aren't needed
//   * no OSD buttons to cover
//   * v3.1: corner screws go into 6 mm F-F hex standoffs set into the shell
//     (no loose nuts), deeper + wider counterbores for M2.5 x 10, teardrop
//     screw holes, and lower top screws so nothing breaks through the roof
//
// Parts (set `part`):
//   "assembly" preview with ghost screen + Pi
//   "shell"    print upright as-is, no supports
//   "bezel"    already flipped face-down for the textured plate
//   "export_shell" / "export_bezel" / "export_mesh" / "export_screen":
//              each part in its assembled position, for exporting a
//              paintable model (not for printing)
//   "pocket_check" left side wall only, seen from inside (shows the mesh pocket)
//   "mesh"     vent screen behind the side honeycomb: print 2, flat, black
//   "art"      back-art inlay, only for a two-colour print
//   "test"     front 3 mm of the bezel: check window + pocket outline
//              over the lit screen before the full print
//   "corner"   one corner of the shell + the matching bezel corner, each in
//              its print orientation, to test screws + standoffs in a short print.
//              Set test_corner to "top" (default, the tricky one under the
//              roof) or "bottom"
//
// Values marked MEASURE are from the listing photos / Waveshare-style
// specs, not calipers. Check them when the screen is in hand.

// Font for the back text is Liberation Sans Bold, which ships with OpenSCAD,
// so no font file is needed. To use Obel Mono instead (the radar screen's font):
// copy ObelMono-ExtraBold.ttf (radar/assets/fonts in the overhead repo, OFL
// licence) next to this file, uncomment the next line and swap art_font.
// use <ObelMono-ExtraBold.ttf>

part = "assembly";
test_corner = "top";       // for part "corner": "top" or "bottom" left corner

$fn = 48;
lean = 20;                 // screen leans back from vertical

// ---------- screen ----------
// From the panel's datasheet drawing (V1.4)
scr_w   = 121.11;          // PCB width
scr_h   = 77.93;           // PCB height (glass is 120.5 x 75.65, flush with the PCB's top edge)
scr_t   = 7.7;             // lens front to PCB back: 11.70 total minus the 4.00 nuts. Check with calipers
scr_clr = 0.3;             // clearance around the board in the pocket
act_w   = 109.2;           // lens visible area (VA)
act_h   = 66.05;
act_dx  = 0.0;             // VA centre offset from PCB centre, + = right (VA is centred side to side)
act_dy  = 3.24;            // + = up: VA starts 2.70 below the top, border is 6.90 at the bottom
win_margin = 0.2;          // window bigger than the VA by this much per side (shows a hair of black border, never hides picture)

// ---------- bezel ----------
side   = 9.0;              // frame width left/right of the pocket (room for the corner screws)
chin   = 10.0;             // below the pocket
top    = 9.0;              // above the pocket (also gives the Pi's top ports room under the roof)
face_t = 2.0;              // front wall in front of the glass
win_chamfer = 1.5;         // window flares out toward the viewer
squeeze = 0.2;             // pocket is this much shallower than scr_t so screws clamp the screen

// ---------- screws (M2.5 x 10) into F-F hex standoffs ----------
// Each shell boss holds a 6 mm female-female M2.5 hex standoff, dropped in
// from the FRONT (open end flush with the shell's front plane) and glued
// with CA/epoxy, or heat-set. The bezel screw threads into its front end.
screw_in     = 4.75;       // screw centre from the bezel's outer edge
screw_in_top = 7.5;        // top screws sit lower so the standoff pockets stay under the 45 deg roof
hole_d    = 2.8;
cb_d      = 5.8;           // counterbore for the head: button/pan heads are ~4.7-5, plus first-layer squish
cb_depth  = 4.5;           // deep, so an M2.5 x 10 screw reaches 5 mm into the standoff
so_af     = 5.0;           // standoff across flats. MEASURE yours
so_clr    = 0.6;           // printed pockets come out small; this leaves a snug fit
so_len    = 6.0;           // F-F standoff length
boss      = 9.0;           // bigger than v3's 7 to leave ~1.2 mm of plastic around the hex
boss_depth = so_len + 1.0; // 1 mm of boss behind the standoff

// ---------- shell ----------
wall  = 2.4;
depth = 78;                // footprint depth (front of shell to back)
// The panel has 4 mm tall nuts soldered on the back at its 4 corner holes
// (5 mm in from each edge). Brackets in the shell press on those nut ends.
nut_post_h  = 4.0;         // datasheet: 4.00 NUT
nut_post_in = 5.0;         // corner hole centre from the PCB edges (111.11 x 67.93 pattern)
pad_t = 2.5;               // bracket thickness behind the nut ends

// ---------- vents ----------
hex_back   = false;        // honeycomb across the back wall (off: the back carries the art)
hex_sides  = true;         // honeycomb on both side walls, behind the screen
roof_slits = false;        // slits in the 45 deg roof. Off: the honeycomb is plenty, and slits next to the power slot leave thin, fragile strips
hex_r      = 3.5;          // hex cell circumradius (6.1 mm across flats)
hex_rib    = 1.6;          // material between cells
hex_edge   = 5;            // keep cells this far from floor, roof and back edges
hex_front  = 14;           // side cells start this far behind the front plane (clears bosses + pads)

// ---------- vent mesh (part "mesh", print 2 in black) ----------
// A thin printed screen that sits in a shallow pocket on the inside of each
// side wall, behind the honeycomb. Keeps out crumbs, bugs and paper clips
// (not fine dust). Print flat; the same piece fits either side, just flip it.
// Hold it with 2-3 dots of CA or hot glue.
vent_mesh   = true;
show_mesh   = true;        // draw the meshes in the "assembly" and "pocket_check" views
mesh_t      = 0.8;         // 4 layers at 0.2: two layers of lines each way
mesh_line   = 0.5;         // strand width (one 0.4 nozzle line)
mesh_pitch  = 1.6;         // strand spacing -> ~1.1 mm openings, ~47% open
mesh_frame  = 2.0;         // solid border
mesh_margin = 2.5;         // panel extends this far past the outermost cells
mesh_clr    = 0.2;         // clearance around the panel in its pocket

// ---------- back art ----------
// Half radar scope, centred, with "AIRPLANE MODE: ON" above it, sunk into
// the back wall. Single colour: prints as a recess (reads well in wood PLA).
// Two colours (AMS): export part "art" too, load both as one object in
// Bambu Studio and give the art black. Note: on a vertical wall that's a
// filament swap on every layer the art covers (~150 layers), so expect
// purge waste and a longer print.
back_art  = true;
art_depth = 0.8;           // recess depth (wall is 2.4)
art_lw    = 1.4;           // radar line width; keep >= 1.0 for wood PLA
art_text  = "AIRPLANE MODE: ON";   // "" for none
art_font  = "Liberation Sans:style=Bold";    // or "Obel Mono:style=ExtraBold" (see the note at the top)
art_size  = 8.5;           // font size; capitals come out ~0.7 of this (~6 mm), line ~87 mm wide
art_bold  = 0.1;           // extra stroke weight added to the text, mm per side
art_space = 1.0;           // letter spacing (it's monospaced, so 1.0 already reads open)
scope_r   = 17;            // radar radius
scope_y   = 9;             // radar baseline height on the wall
text_y    = 32;            // text baseline height on the wall
blips     = [[1, 86], [0.75, 40], [0.75, 162]];   // radar blips: [ring (fraction of radius), angle]
blip_d    = 3.0;           // blip dot diameter (rings are art_lw wide)

// ---------- Pi 3 A+ ----------
// Pi sits on the screen's 58 x 49 posts, rotated so its DISPLAY connector
// is next to the screen's DSI connector. That puts its micro-USB power
// on the TOP edge, ~27 mm from the board's left edge seen from the front.
pi_pwr_x    = 27.1;        // power port centre from the PCB's left edge (front view): Pi posts at 20.0 / 78.0  VERIFY
standoff_h  = 8.0;         // PCB back to Pi underside: 4 mm nut on the panel + 4 mm body of the kit's M2.5x4+4 standoff
pwr_slot_w  = 12;          // plug overmold is ~11 wide
pwr_slot_d  = 18;          // how far back from the front plane the slot reaches (plug sits ~7.5-14.5 mm back)

// ---------- derived ----------
pocket_w = scr_w + 2*scr_clr;
pocket_h = scr_h + 2*scr_clr;
pocket_d = scr_t - squeeze;
W  = pocket_w + 2*side;
H  = pocket_h + chin + top;
bt = pocket_d + face_t;              // bezel thickness
apex = [H*sin(lean), H*cos(lean)];   // top front edge of the shell, [y, z]
back_z = apex[1] - (depth - apex[0]); // 45 deg roof meets the back wall here
pwr_x = side + scr_clr + pi_pwr_x;
vent_y1 = apex[0] + 8;                       // roof slits span
vent_y2 = depth - 8;
vent_z0 = apex[1] - (vent_y2 - apex[0]) - 3;

screw_len = bt - cb_depth + so_len - 1;    // tip stops 1 mm short of the standoff's far end
echo(str("Case ", W, " W x ", depth, " D x ", apex[1], " H mm; bezel ", bt, " mm thick"));
echo(str("Screws: 4x M2.5 x ", floor(screw_len), " (max ", screw_len, "), 4x M2.5 x ", so_len, " F-F standoffs"));
assert(back_z > 25, "roof runs into the floor: increase depth or H");

corners = [[screw_in, screw_in], [W-screw_in, screw_in],
           [screw_in, H-screw_in_top], [W-screw_in, H-screw_in_top]];

// Round hole with a 45 deg peak toward the top of the face. The shell prints
// upright, so these holes run almost sideways; the peak stops the top of the
// hole from sagging into loose strands.
module teardrop_hole(d, h) linear_extrude(h) hull() { circle(d = d); rotate(45) square(d/2); }

// Face frame: X across, Y up the face from its bottom edge, Z toward the
// viewer. Z = 0 is the shell's front plane = back of the bezel = PCB back.
module F() rotate([90-lean, 0, 0]) children();

// 2D side profile in [y (back), z (up)], extruded across X.
module profile() polygon([[0,0], apex, [depth, back_z], [depth, 0]]);
module across(w) rotate([90, 0, 90]) linear_extrude(w) children();

// ---------- bezel (face frame) ----------
module bezel() {
    wx = side + scr_clr + scr_w/2 + act_dx;
    wy = chin + scr_clr + scr_h/2 + act_dy;
    ww = act_w + 2*win_margin;
    wh = act_h + 2*win_margin;
    difference() {
        cube([W, H, bt]);
        translate([side, chin, -1]) cube([pocket_w, pocket_h, pocket_d + 1]);
        translate([wx, wy, pocket_d - 0.01]) hull() {
            linear_extrude(0.01) square([ww, wh], center = true);
            translate([0, 0, face_t + 0.01])
                linear_extrude(0.02) square([ww + 2*win_chamfer, wh + 2*win_chamfer], center = true);
        }
        for (c = corners) {
            translate([c[0], c[1], -1]) cylinder(d = hole_d, h = bt + 2);
            translate([c[0], c[1], bt - cb_depth]) cylinder(d = cb_d, h = cb_depth + 1);
        }
    }
}

// ---------- honeycomb ----------
// Pointy-top cells: the ceiling of each cell is two short 30 deg edges, which
// print fine in a vertical wall. Only whole cells are kept: a cell is used
// when its centre is at least (hex_r + margin) inside every edge of the area.
hex_p = hex_r*sqrt(3) + hex_rib;          // centre-to-centre across a row
hex_rowh = hex_p*sqrt(3)/2;               // row height

// cell centres around [cx, cz], odd rows offset half a cell (symmetric about cx)
function hex_grid(cx, cz, n = 40) =
    [for (j = [-n : n]) for (i = [-n : n])
        [cx + (i + (abs(j) % 2)/2)*hex_p, cz + j*hex_rowh]];

// half-planes as [point, inward unit normal, margin]
function inside(p, planes) =
    min([for (h = planes) (p - h[0]) * h[1] - h[2]]) >= 0;

module honeycomb(cells) for (c = cells) translate(c) rotate(90) circle(r = hex_r, $fn = 6);

// back wall, centred across X
back_planes = [[[0, 0], [1, 0], wall + 10 + hex_r], [[W, 0], [-1, 0], wall + 10 + hex_r],
               [[0, 0], [0, 1], hex_edge + hex_r], [[0, back_z], [0, -1], hex_edge + hex_r]];
back_cells = [for (c = hex_grid(W/2, back_z/2)) if (inside(c, back_planes)) c];

// side walls, in the profile's [y, z]
side_planes = [[[0, 0], [0, 1], hex_edge + hex_r],                                   // floor
               [[depth, 0], [-1, 0], hex_edge + hex_r],                              // back
               [apex, [-1, -1]/sqrt(2), hex_edge + hex_r],                           // roof
               [[0, 0], [cos(lean), -sin(lean)], hex_front + hex_r]];               // front
side_cells = [for (c = hex_grid(depth*0.62, back_z*0.62)) if (inside(c, side_planes)) c];

// outline of the vent mesh panel, in the side wall's [y, z]
module mesh_outline(grow = 0) offset(r = mesh_margin + grow, $fn = 24) hull() honeycomb(side_cells);

// both meshes placed in their pockets (for the preview views)
module meshes_in_place(sides = [0, 1]) if (hex_sides && vent_mesh) color("black") {
    if (search(0, sides) != []) translate([wall - mesh_t, 0, 0]) rotate([90, 0, 90]) vent_mesh_part();
    if (search(1, sides) != []) translate([W - wall, 0, 0]) rotate([90, 0, 90]) vent_mesh_part();
}

module vent_mesh_part() {
    linear_extrude(mesh_t) difference() { mesh_outline(); offset(delta = -mesh_frame) mesh_outline(); }
    intersection() {
        linear_extrude(mesh_t) offset(delta = -mesh_frame + 0.3) mesh_outline();
        union() {
            for (y = [-10 : mesh_pitch : depth + 10])        // first two layers: one direction
                translate([y, -10, 0]) cube([mesh_line, 120, mesh_t/2]);
            for (z = [-10 : mesh_pitch : 110])               // top two layers: the other
                translate([-10, z, mesh_t/2]) cube([depth + 20, mesh_line, mesh_t/2]);
        }
    }
}
echo(str("Honeycomb cells: ", len(back_cells), " on the back, ", len(side_cells), " per side"));

// ---------- back art (2D, as seen from behind, origin bottom-left) ----------
module line2d(p0, p1, lw = art_lw) hull() { translate(p0) circle(d = lw, $fn = 16); translate(p1) circle(d = lw, $fn = 16); }
module ring2d(r, lw = art_lw) difference() { circle(r = r + lw/2, $fn = 120); circle(r = r - lw/2, $fn = 120); }
function arcpts(r, a0, a1, n = 60) = [for (i = [0 : n]) let(a = a0 + (a1 - a0)*i/n) r*[cos(a), sin(a)]];
// arc with round ends
module arc2d(r, a0, a1, lw = art_lw) {
    polygon(concat(arcpts(r + lw/2, a0, a1), arcpts(r - lw/2, a1, a0)));
    for (a = [a0, a1]) translate(r*[cos(a), sin(a)]) circle(d = lw, $fn = 16);
}

module radar2d(R) {
    sweep = 132;
    for (k = [0.25, 0.5, 0.75, 1]) arc2d(k*R, 0, sweep);                       // rings run into the sweep
    for (k = [0.5, 0.75, 1]) arc2d(k*R, sweep + 14 + 10*(1 - k), 180);          // echoes past it
    line2d([0, 0], (R + 1)*[cos(sweep), sin(sweep)]);                           // sweep line
    for (b = blips) translate(b[0]*R*[cos(b[1]), sin(b[1])]) circle(d = blip_d, $fn = 32);
}

module art2d() {
    translate([W/2, scope_y]) radar2d(scope_r);
    if (art_text != "")
        translate([W/2, text_y]) offset(delta = art_bold)
            text(art_text, size = art_size, font = art_font, halign = "center", spacing = art_space);
}

// art placed on the back wall, reading correctly from behind, recessed d
module back_art3d(d) translate([W, depth + 0.01, 0]) rotate([90, 0, 0]) mirror([1, 0, 0])
    linear_extrude(d + 0.01) art2d();

assert(!(hex_back && back_art), "turn off hex_back or back_art: they share the back wall");

// ---------- shell ----------
module outer() across(W) profile();

module corner_features() {
    for (c = corners) let(is_top = c[1] > H/2,
                          // nut on the screen's back nearest this corner
                          nx = c[0] < W/2 ? side + scr_clr + nut_post_in : W - side - scr_clr - nut_post_in,
                          ny = c[1] < H/2 ? chin + scr_clr + nut_post_in : chin + scr_clr + scr_h - nut_post_in,
                          bx = c[0] < W/2 ? 0 : nx - 3.5,
                          by = c[1] < H/2 ? 0 : ny - 3.5,
                          bw = c[0] < W/2 ? nx + 3.5 : W - bx,
                          bh = c[1] < H/2 ? ny + 3.5 : H - by,
                          wx = c[0] < W/2 ? 0 : W - wall) {            // the side wall this corner hangs from
        // screw boss; top ones get a 45-deg-or-steeper underside so they print without support
        // (top ones: underside slopes down to the side wall, so printing never
        // starts in mid-air: a knife edge would be a floating cantilever)
        hull() {
            translate([c[0]-boss/2, c[1]-boss/2, -boss_depth]) cube([boss, boss, boss_depth]);
            if (is_top) translate([wx, c[1]-boss/2-14, -boss_depth]) cube([wall, 0.01, boss_depth]);
        }
        // bracket from the walls to the panel's corner nut; its front face presses the nut end
        // top ones get a gusset down the side wall (~49 deg underside)
        hull() {
            translate([bx, by, -nut_post_h - pad_t]) cube([bw, bh, pad_t]);
            if (is_top) translate([wx, by - 19, -nut_post_h - pad_t]) cube([wall, 0.01, pad_t]);
        }
    }
}

module shell() {
    difference() {
        union() {
            difference() {
                outer();
                translate([wall, 0, 0]) across(W - 2*wall) offset(delta = -wall) profile();
                // open front
                F() translate([wall, wall + 2, -wall - 1]) cube([W - 2*wall, H - 2*wall - 2, wall + 2]);
            }
            intersection() { outer(); F() corner_features(); }
        }
        // screw holes + standoff pockets. The pocket opens at the front plane, so the
        // standoff drops in from the front and ends flush with it. A point of the hex
        // faces up (rotate 30), so the pocket's ceiling prints without support.
        for (c = corners) F() {
            translate([c[0], c[1], -boss_depth - 1]) teardrop_hole(hole_d, boss_depth + 2);
            translate([c[0], c[1], -so_len]) rotate(30) cylinder(d = (so_af + so_clr)/cos(30), h = so_len + 1, $fn = 6);
        }
        // power cable slot: sits straight above the Pi's micro-USB, so the cable
        // plugs in and out from outside; open at the front rim for assembly
        F() translate([pwr_x - pwr_slot_w/2, H - top - 6, -pwr_slot_d]) cube([pwr_slot_w, top + 40, pwr_slot_d + 1]);
        // exhaust slits in the roof
        if (roof_slits)
            for (x = [wall + 14 : 5 : W - wall - 14])
                translate([x - 1, vent_y1, vent_z0]) cube([2, vent_y2 - vent_y1, 200]);
        // honeycomb on the back: [x, z] on the wall
        if (hex_back)
            translate([0, depth + 1, 0]) rotate([90, 0, 0]) linear_extrude(wall + 2)
                honeycomb(back_cells);
        if (back_art) back_art3d(art_depth);
        // honeycomb on both sides: [y, z] on the wall
        if (hex_sides)
            for (x0 = [-1, W - wall - 1]) translate([x0, 0, 0]) across(wall + 2)
                honeycomb(side_cells);
        // pockets on the inside of the side walls for the vent mesh
        if (hex_sides && vent_mesh) {
            translate([wall - mesh_t - 0.1, 0, 0]) across(mesh_t + 0.11) mesh_outline(mesh_clr);
            translate([W - wall - 0.01, 0, 0])      across(mesh_t + 0.11) mesh_outline(mesh_clr);
        }
    }
}

// ---------- corner test pieces ----------
// Left corners only (the right ones are mirror images). Cut with flat,
// axis-aligned boxes so each piece sits flat on the plate.
module corner_shell() {
    if (test_corner == "top") {
        // everything above z0: from below the boss's sloped underside up to the apex.
        // The cut runs the full depth so the roof reaches down to the plate, exactly
        // like the full shell; cutting the roof short leaves it starting in mid-air.
        z0 = (H - screw_in_top - boss/2 - 18) * cos(lean);
        translate([0, 0, -z0]) intersection() {
            shell();
            translate([-1, -1, z0]) cube([21, depth + 2, 200]);
        }
    } else {
        intersection() { shell(); translate([-1, -1, -1]) cube([21, 30, 24]); }
    }
}

module corner_bezel() {
    flipped_y0 = test_corner == "top" ? 0 : H - 21;   // the top edge lands at y = 0 once flipped
    translate([0, -flipped_y0, 0]) intersection() {
        translate([0, H, bt]) rotate([180, 0, 0]) bezel();
        translate([-1, flipped_y0 - 1, -1]) cube([21, 22, bt + 2]);
    }
}

// ---------- ghosts for the preview ----------
module ghost_stack() {
    // screen
    color("dimgray") translate([side + scr_clr, chin + scr_clr, -squeeze]) cube([scr_w, scr_h, scr_t]);
    // Pi 3 A+ (65 x 56), top edge 3.93 mm below the PCB's top edge (posts 7.43 down)
    pi_l = side + scr_clr + pi_pwr_x - 10.6;   // power port is 10.6 mm in from the Pi's edge
    pi_t = chin + scr_clr + scr_h - 3.93;
    color("green") translate([pi_l, pi_t - 56, -standoff_h - 1.4 - squeeze]) cube([65, 56, 1.4]);
    color("silver") translate([pi_l + 25, pi_t - 35, -standoff_h - 1.4 - 9 - squeeze]) cube([14, 14, 9]);  // heatsink
    color("black") translate([pwr_x - 4, pi_t, -standoff_h - 1.4 - 5 - squeeze]) cube([8, 18, 7]);   // plug
}

if (part == "assembly") {
    color("#8B5A2B") shell();                 // preview colour only
    if (show_mesh) meshes_in_place();
    color("#222") F() bezel();
    %F() ghost_stack();
} else if (part == "shell") {
    shell();
} else if (part == "bezel") {
    translate([0, H, bt]) rotate([180, 0, 0]) bezel();
} else if (part == "export_shell") {        // the export_* parts sit where they go in the
    shell();                                 // assembled case, so they line up as one model
} else if (part == "export_bezel") {
    F() bezel();
} else if (part == "export_mesh") {
    meshes_in_place();
} else if (part == "export_screen") {
    F() translate([side + scr_clr, chin + scr_clr, -squeeze]) cube([scr_w, scr_h, scr_t]);
} else if (part == "pocket_check") {
    // just the left side wall, seen from inside: the mesh pocket is the
    // shallow recess around the honeycomb
    rotate([0, 0, 180]) translate([-W/2, -depth/2, 0])
        { intersection() { shell(); translate([-1, -1, -1]) cube([wall + 3, depth + 2, 200]); }
          if (show_mesh) meshes_in_place([0]); }
} else if (part == "mesh") {
    vent_mesh_part();
} else if (part == "art") {
    // inlay for a second colour: fills the recess exactly
    translate([0, -0.01, 0]) back_art3d(art_depth - 0.01);
} else if (part == "corner") {
    corner_shell();                          // prints upright, like the full shell
    translate([30, 0, 0]) corner_bezel();    // prints face-down, like the full bezel
} else if (part == "test") {
    intersection() {
        translate([0, H, bt]) rotate([180, 0, 0]) bezel();
        translate([-1, -1, 0]) cube([W + 2, H + 2, face_t + 1]);
    }
}
