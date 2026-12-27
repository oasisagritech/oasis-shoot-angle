// Shoot Angle: tilting tray, fixed stops and protractor plate (revision 3: rounded, ribbed, lighter parts)
// CAD drafted and rendered to STL. Not sliced or printed. Licence: CERN-OHL-P-2.0.
// The tray turns on two M4 screws and rests upright or at a measured tilt. Verify every angle against the printed protractor and a plumb line.
// Revision 3 (2026-12-18): pivot and stop-pin holes, tray floor underside, angles and overall sizes are
// unchanged; checked with parts_check.json.
include <oasis_lib.scad>
part = "all";  // "all" or one of: tray, upright-a, upright-b, protractor
// Tray: soft outer shell; floor 2.4 mm (underside unchanged, so the floor still sits 7 mm below the
// pivots); walls taper from 3 mm at the floor to 2.4 mm at the rim.
module tray() {
  difference() {
    rbox_soft(120, 70, 14, 4, top=1);
    hull() {
      translate([3, 3, 2.4]) rbox(114, 64, eps, 2);
      translate([2.4, 2.4, 14 - eps]) rbox(115.2, 65.2, 1, 1.6);
    }
    for (x=[-1, 116]) translate([x, 35, 7]) rotate([0,90,0]) cylinder(d=4.3, h=6);
  }
}
tilts = [0, 15, 30, 45];    // stop-pin holes, degrees
function pin_z(a) = 52 - 8.6/cos(a) - 20*tan(a);
// Upright: tapered column round the pivot, filleted into a rounded foot, with a pointed-arch window
// (no bridging) between the pivot and the stop-pin column.
module upright_2d() {
  difference() {
    offset(r=-4) offset(r=4) union() {
      hull() { translate([-5, 0]) square([70, 3]); for (x=[-2, 62]) translate([x, 3]) circle(r=3); }  // foot, 70 x 6
      hull() {
        translate([18, 0]) square([34, 6]);
        translate([25, 55]) circle(r=7);                                         // top stays at z 62
        translate([45, pin_z(0)]) circle(r=4.6);
      }
    }
    offset(r=1.2) offset(delta=-1.2)                                             // rounded window
      polygon([[23.2, 12], [40.8, 12], [40.8, 27], [32, 27 + 8.8 * tan(52)], [23.2, 27]]);
  }
}
module upright() {          // print two; M3 pin under the tray sets the angle
  difference() {
    translate([0, 8, 0]) rotate([90, 0, 0]) linear_extrude(height=8) upright_2d();
    for (y=[0, 8]) translate([30, y, 0]) rotate([45, 0, 0]) cube([90, 0.85, 0.85], center=true);  // bed chamfer
    translate([25, -1, 52]) rotate([-90,0,0]) cylinder(d=4.3, h=12);
    // pin touches the tray floor, which sits 7 mm below the pivot
    for (a = tilts) translate([45, -1, pin_z(a)]) rotate([-90,0,0]) cylinder(d=3.2, h=12);
    for (x=[4, 59]) translate([x, 4, 0]) hole(4.3, 20);
  }
}
// Protractor: open centre (a ring carrying the ticks, a base bar and three spokes to the plumb-line
// hub); tick slots, the hole and the outline are unchanged.
module protractor() {
  difference() {
    intersection() { cylinder(r=60, h=2); translate([-61, 0, -1]) cube([122, 61, 4]); }
    translate([0, 0, -1]) linear_extrude(height=4) difference() {
      offset(r=3) offset(delta=-3) intersection() { circle(r=38); translate([-40, 0]) square([80, 40]); }
      translate([-40, 0]) square([80, 8]);                      // base bar
      circle(r=8);                                              // hub
      for (a=[45, 90, 135]) rotate(a) translate([0, -2]) square([40, 4]);   // spokes
    }
    for (a=[0:10:180]) rotate(a) translate([a % 30 == 0 ? 46 : 52, -0.5, -1]) cube([20, 1, 4]);
    translate([0, 3, 0]) hole(2, 10);
  }
}

mat_scale() if (part == "tray") tray();
mat_scale() if (part == "upright-a") upright();
mat_scale() if (part == "upright-b") upright();
mat_scale() if (part == "protractor") protractor();
mat_scale() if (part == "all") {
  translate([0, 0, 0]) tray();
  translate([0, 90, 0]) upright();
  translate([80, 90, 0]) upright();
  translate([200, 10, 0]) protractor();
}
