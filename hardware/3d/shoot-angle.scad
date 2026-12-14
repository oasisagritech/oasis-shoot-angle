// Shoot Angle: tilting tray, fixed stops and protractor plate
// CAD drafted and rendered to STL. Not sliced or printed. Licence: CERN-OHL-P-2.0.
// The tray turns on two M4 screws and rests upright or at a measured tilt. Verify every angle against the printed protractor and a plumb line.
include <oasis_lib.scad>
part = "all";  // "all" or one of: tray, upright-a, upright-b, protractor
module tray() {
  difference() {
    rbox(120, 70, 14, 4);
    translate([3, 3, 3]) rbox(114, 64, 20, 2);
    for (x=[-1, 116]) translate([x, 35, 7]) rotate([0,90,0]) cylinder(d=4.3, h=6);
  }
}
tilts = [0, 15, 30, 45];    // stop-pin holes, degrees
module upright() {          // print two; M3 pin under the tray sets the angle
  difference() {
    union() { translate([-5, 0, 0]) cube([70, 8, 6]); translate([18, 0, 0]) cube([34, 8, 62]); }
    translate([25, -1, 52]) rotate([-90,0,0]) cylinder(d=4.3, h=12);
    // pin touches the tray floor, which sits 7 mm below the pivot
    for (a = tilts) translate([45, -1, 52 - 8.6/cos(a) - 20*tan(a)]) rotate([-90,0,0]) cylinder(d=3.2, h=12);
    for (x=[4, 59]) translate([x, 4, 0]) hole(4.3, 20);
  }
}
module protractor() {
  difference() {
    intersection() { cylinder(r=60, h=2); translate([-61, 0, -1]) cube([122, 61, 4]); }
    for (a=[0:10:180]) rotate(a) translate([a % 30 == 0 ? 46 : 52, -0.5, -1]) cube([20, 1, 4]);
    translate([0, 3, 0]) hole(2, 10);
  }
}

if (part == "tray") tray();
if (part == "upright-a") upright();
if (part == "upright-b") upright();
if (part == "protractor") protractor();
if (part == "all") {
  translate([0, 0, 0]) tray();
  translate([0, 90, 0]) upright();
  translate([80, 90, 0]) upright();
  translate([200, 10, 0]) protractor();
}
