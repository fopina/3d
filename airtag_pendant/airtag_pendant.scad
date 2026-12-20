// Glasses chain AirTag pendant. Dimensions in mm.
// Front face rests on the build plate at z = 0.
$fn = 160;
body_diameter = 35.85;
total_height = 39.95;
thickness = 10.75;
airtag_diameter = 31.9;
airtag_thickness = 8;
diametral_clearance = 0.5;
front_thickness = 1.4;
lip_opening = 30.8;
lip_depth = 0.85;
cord_diameter = 3;
cord_clearance = 0.3;
star_radius = 8.5;
engrave_depth = 0.3;

body_r = body_diameter / 2;
lug_r = 3.525;
lug_y = total_height - body_r - lug_r;
// Move the lug center slightly inward to blend into the body.
cord_y = lug_y;
rear_start = front_thickness + airtag_thickness + 0.15;
cavity_r = (airtag_diameter + diametral_clearance) / 2;
eps = 0.02;
assert(rear_start < thickness - lip_depth, "Increase thickness or reduce front thickness");
assert(lip_opening < airtag_diameter, "Lip must overlap AirTag");

module star(r, inner_ratio = 0.45) {
    polygon([for (i = [0:9])
        let(a = 90 + i * 36, rad = i % 2 == 0 ? r : r * inner_ratio)
        [rad * cos(a), rad * sin(a)]]);
}

module outline() {
    union() {
        circle(r = body_r);
        hull() {
            translate([0, lug_y]) circle(r = lug_r);
            translate([0, lug_y - 2]) circle(r = lug_r);
        }
    }
}

module pendant() {
    difference() {
        linear_extrude(thickness) outline();
        // Rear pocket and tapered entry to the flexible retaining lip.
        translate([0, 0, front_thickness])
            cylinder(h = rear_start - front_thickness + eps, r = cavity_r);
        translate([0, 0, rear_start])
            cylinder(h = thickness - lip_depth - rear_start + eps, r = cavity_r);
        translate([0, 0, thickness - lip_depth])
            cylinder(h = lip_depth / 2, r = lip_opening / 2);
        translate([0, 0, thickness - lip_depth / 2])
            cylinder(h = lip_depth / 2 + eps, r1 = lip_opening / 2, r2 = cavity_r);
        // Sound opening and shallow circular engraving on the front.
        translate([0, 0, -eps]) linear_extrude(front_thickness + 2 * eps) star(star_radius);
        translate([0, 0, -eps]) linear_extrude(engrave_depth + eps)
            difference() {
                circle(r = body_r - 1.3);
                circle(r = body_r - 1.65);
            }
        // Horizontal passage through the lug for the glasses chain.
        translate([0, cord_y, thickness / 2])
            rotate([0, 90, 0])
                cylinder(h = body_diameter + 2, center = true,
                         d = cord_diameter + cord_clearance);
    }
}

pendant();
