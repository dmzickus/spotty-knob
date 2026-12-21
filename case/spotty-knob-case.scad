// Spotty Knob case v0.1 — ESP32 DevKit (30-pin) + KY-040 encoder + DHT11
// Parametric: measure your parts with calipers and fix the numbers below.
// Render one part at a time:  openscad -D 'part="base"' -o base.stl spotty-knob-case.scad
// part = "base" | "lid" | "knob" | "all" (preview layout)

part = "all";

/* ---------- parts (assumed, measure yours) ---------- */
devkit_l   = 51.5;   // PCB length
devkit_w   = 28.5;   // PCB width
devkit_h   = 13;     // total height lying flat, header pins down
usb_w      = 12;     // USB port cutout width
usb_h      = 8;      // USB port cutout height
usb_z      = 6.5;    // USB cutout centre above floor (pins-down DevKit)

enc_below_lid = 11;  // KY-040 depth hanging under the lid (body + PCB + pins)
enc_bushing_d = 7.4; // M7 bushing hole
enc_shaft_d   = 6.0; // D-shaft
enc_shaft_flat= 4.5; // across the flat
enc_x_off     = 0;   // encoder offset from DevKit centre (+ toward sensor end)

dht_l = 16; dht_w = 13; // DHT11 (or SHT40/AHT20 board) pocket

/* ---------- case ---------- */
wall   = 2.0;
floor_t= 2.4;
lid_t  = 2.5;
gap    = 1.0;        // air around the DevKit
r      = 5;          // corner radius
fit    = 0.2;        // lid lip clearance (raise if too tight on your printer)
lip_h  = 3;

strip_l = 70; strip_w = 19; strip_d = 0.6; // 3M Command medium strip recess

in_l = gap + devkit_l + gap + wall + dht_l + gap;
in_w = max(devkit_w, dht_w) + 2*gap;
in_h = devkit_h + enc_below_lid + 1;
out_l = in_l + 2*wall;
out_w = in_w + 2*wall;
out_h = floor_t + in_h;

dev_cx = wall + gap + devkit_l/2;          // DevKit centre (x)
div_x  = wall + gap + devkit_l + gap;      // divider wall start (x)
dht_cx = div_x + wall + gap/2 + dht_l/2;   // sensor pocket centre (x)

$fn = 64;

module rbox(l, w, h, rr) {
  hull() for (x = [rr, l-rr], y = [rr, w-rr]) translate([x, y, 0]) cylinder(r=rr, h=h);
}

module vents(len, n, sl=1.6, depth=10) {
  for (i = [0:n-1]) translate([i*(len/n), 0, 0]) cube([sl, depth, 8]);
}

module base() {
  difference() {
    rbox(out_l, out_w, out_h, r);
    // cavity
    translate([wall, wall, floor_t]) rbox(in_l, in_w, in_h + 1, max(r-wall, 0.5));
    // USB cutout (DevKit end)
    translate([-1, out_w/2 - usb_w/2, floor_t + usb_z - usb_h/2]) cube([wall + 2, usb_w, usb_h]);
    // side vents on the sensor pocket only (keeps ESP32 heat away from it)
    for (y = [-1, out_w - wall - 1])
      translate([div_x + wall + 2, y, floor_t + 3]) vents(dht_l - 2, 5, 1.6, wall + 2);
    // Command-strip recess on the bottom
    translate([out_l/2 - strip_l/2, out_w/2 - strip_w/2, -0.01]) cube([strip_l, strip_w, strip_d]);
    // FCC label recess on the bottom (under the strip area edge)
    translate([out_l/2 - 15, 2.5, -0.01]) cube([30, 4, 0.4]);
  }
  // divider wall between DevKit and sensor pocket, with a notch for wires
  difference() {
    translate([div_x, wall, floor_t]) cube([wall, in_w, in_h - lip_h - 0.5]);
    translate([div_x - 1, out_w/2 - 4, floor_t + 4]) cube([wall + 2, 8, 6]);
  }
  // DevKit end stops (keep the board from sliding)
  for (y = [wall, out_w - wall - 2])
    translate([wall + gap + devkit_l + 0.2, y, floor_t]) cube([0.8, 2, 3]);
}

module lid() {
  difference() {
    union() {
      rbox(out_l, out_w, lid_t, r);
      // lip that friction-fits inside the walls
      translate([wall + fit, wall + fit, -lip_h])
        difference() {
          rbox(in_l - 2*fit, in_w - 2*fit, lip_h, max(r-wall-fit, 0.5));
          translate([1.6, 1.6, -1]) rbox(in_l - 2*fit - 3.2, in_w - 2*fit - 3.2, lip_h + 2, 0.5);
        }
    }
    // encoder bushing hole, over the DevKit
    translate([dev_cx + enc_x_off, out_w/2, -5]) cylinder(d=enc_bushing_d, h=20);
    // top vents over the sensor pocket
    for (i = [0:2]) translate([dht_cx - dht_l/2 + 3.5 + i*4, out_w/2 - 6, -1]) cube([1.8, 12, lid_t + 2]);
  }
}

module knob() {
  kd = 32; kh = 16; bore = 12;
  difference() {
    union() {
      cylinder(d=kd - 2, h=kh);
      translate([0, 0, 1]) cylinder(d=kd, h=kh - 2);
    }
    // grip ridges
    for (a = [0:10:350]) rotate(a) translate([kd/2 + 0.2, 0, 2]) cylinder(d=1.6, h=kh, $fn=12);
    // D-shaft bore from the bottom
    translate([0, 0, -0.01]) intersection() {
      cylinder(d=enc_shaft_d + 0.25, h=bore);
      translate([-(enc_shaft_d+1)/2, -(enc_shaft_d+1)/2 + (enc_shaft_d - enc_shaft_flat), 0])
        cube([enc_shaft_d + 1, enc_shaft_d + 1, bore]);
    }
    // clearance for the bushing nut
    translate([0, 0, -0.01]) cylinder(d=12, h=2.5);
    // indicator dimple on top
    translate([kd/2 - 5, 0, kh - 0.8]) cylinder(d=2.5, h=2);
  }
}

if (part == "base") base();
else if (part == "lid") translate([0, 0, lid_t]) rotate([180, 0, 0]) translate([0, -out_w, 0]) lid();
else if (part == "knob") knob();
else {
  color("#2b2f36") base();
  color("#3a404a") translate([0, out_w + 10, lid_t]) rotate([180, 0, 0]) translate([0, -out_w, 0]) lid();
  color("#f2c14e") translate([out_l + 25, out_w/2, 0]) knob();
  echo(str("Outer size: ", out_l, " x ", out_w, " x ", out_h + lid_t, " mm"));
}
