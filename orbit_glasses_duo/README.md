# Orbit Glasses Duo mock-up

Printable size mock-up for checking the fit and comfort of a tracker on glasses.
The default outer dimensions are **32 × 7.6 × 8.6 mm** (length × width × height),
as listed on the [Orbit product page](https://findorbit.com/en-eu/products/orbit-glasses-duo).
The mock-up has a flat bottom, rounded upper edges and a raised section at one
end, based on the product image. The body height, radii, bump length and blend
are visual estimates and can be adjusted in the Customizer. The overall height
includes the bump.

Open `mockup.scad` in OpenSCAD to adjust the dimensions in the Customizer.
The flat bottom sits on the print bed and can be attached to glasses with
double-sided tape. This is a solid dummy, with no electronics or internal cavity.
Tape adds to the installed thickness.

Render with F6 and export as STL, or use the command line from the repository root.

```sh
openscad -o orbit_glasses_duo.stl orbit_glasses_duo/mockup.scad
```
