// Orbit Glasses Duo size mock-up. Dimensions in millimetres.

/* [Dimensions] */
length = 32;
width = 7.6;
height = 8.6; // Maximum height at the raised end

/* [Shape estimates] */
body_height = 7.5;
upper_radius = 1.6;
bump_length = 8;
transition_length = 2;
end_rounding = 0.8;

/* [Hidden] */
$fn = 64;
slice = 0.01;

// Cross section in the YZ plane, with a flat bottom and rounded upper corners.
module section(w, h, r) {
    rotate([90, 0, 90])
        linear_extrude(slice)
            hull() {
                translate([-w / 2, 0]) square([w, slice]);
                for (side = [-1, 1])
                    translate([side * (w / 2 - r), h - r])
                        circle(r = r);
            }
}

module station(x, w, h, r) {
    translate([x, 0, 0]) section(w, h, r);
}

module mockup() {
    assert(length > 0 && width > 0 && height >= body_height);
    assert(upper_radius > end_rounding && end_rounding > 0);
    assert(2 * upper_radius < width && upper_radius < body_height);
    assert(bump_length > end_rounding && transition_length > 0);
    assert(length > bump_length + transition_length + end_rounding);

    // The raised end blends into the lower body. End rounding is approximate.
    union() {
        for (i = [0 : 7]) {
            a = i * 90 / 8;
            b = (i + 1) * 90 / 8;
            hull() {
                for (angle = [a, b])
                    let(inset = end_rounding * (1 - sin(angle)),
                        x = end_rounding * (1 - cos(angle)))
                        station(x, width - 2 * inset, height - inset,
                                upper_radius - inset);
            }
        }
        hull() {
            station(end_rounding, width, height, upper_radius);
            station(bump_length, width, height, upper_radius);
        }
        hull() {
            station(bump_length, width, height, upper_radius);
            station(bump_length + transition_length, width, body_height, upper_radius);
        }
        hull() {
            station(bump_length + transition_length, width, body_height, upper_radius);
            station(length - end_rounding, width, body_height, upper_radius);
        }
        for (i = [0 : 7]) {
            hull() {
                for (step = [i, i + 1])
                    let(angle = step * 90 / 8,
                        inset = end_rounding * (1 - cos(angle)),
                        x = length - end_rounding + end_rounding * sin(angle))
                        station(x - slice, width - 2 * inset, body_height - inset,
                                upper_radius - inset);
            }
        }
    }
}

mockup();
