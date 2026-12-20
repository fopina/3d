// Orbit Glasses Duo size mock-up. Dimensions in millimetres.

/* [Dimensions] */
length = 32;
width = 7.6;
height = 8.6;

module mockup() {
    assert(length > 0 && width > 0 && height > 0);
    // Straight sides and flat faces for a simple size check.
    translate([-length / 2, -width / 2, 0])
        cube([length, width, height]);
}

mockup();
