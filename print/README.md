# Overhead OH-1 case - print files

The case for [Overhead](https://github.com/foghound/overhead). It's a wedge that leans a 5" DSI touchscreen back 20°, w/ a Raspberry Pi 3 A+ on the back of the screen. About 140 W x 78 D x 92 H mm.

![The printed case w/ the radar running](images/case-front-angle.jpg)

| | |
|---|---|
| ![Front, weather radar up](images/case-front.jpg) | ![Back, AIRPLANE MODE: ON](images/case-back.jpg) |

Mine's brown for the shell + black for the bezel.

## What's in here

1. `stl/overhead-oh1-shell.stl` - the body. Print 1, upright as-is, no supports.
2. `stl/overhead-oh1-bezel.stl` - the face frame. Print 1, face down (already flipped). Textured plate makes the front look nice.
3. `stl/overhead-oh1-vent-mesh.stl` - screen that sits behind the honeycomb on each side. Print 2, flat, in black. Needs 0.2 mm layers (it's only 4 layers thick).
4. `stl/overhead-oh1-back-art-inlay.stl` - fills in the AIRPLANE MODE: ON radar art on the back. Optional, only for 2 colors.
5. `overhead-oh1-shell-with-inlay.3mf` - shell + inlay lined up in one file, for AMS. Load it as one object w/ 2 parts & give the inlay your 2nd color.
6. `source/overhead_case_v3_1.scad` - the OpenSCAD file. Change `part` to export any piece. Back text is Liberation Sans Bold, which comes w/ OpenSCAD (notes at the top of the file if you want Obel Mono instead).

Only have 1 color? Skip the inlay. The art prints as a 0.8 mm recess + still reads fine (esp in wood PLA).

## Hardware

* 4x M2.5 x 10 screws (button or pan head)
* 4x M2.5 x 6 mm female-female hex standoffs (5 mm across flats)
* CA glue or 5 min epoxy
* The Pi mounts on the screen's own posts w/ the standoffs from the screen's box
* Optional: right angle micro USB cable. Sits tidier in the power slot

## Putting it together

1. Glue the standoffs into the shell's corner pockets from the front, flush. Glue goes on the pocket walls, not the threads. Let it cure before you screw anything in.
2. Glue the vent meshes into the shallow pockets inside each side wall (2-3 dots of CA or hot glue).
3. Mount the Pi on the back of the screen, connect the DSI ribbon + plug in the micro USB.
4. Drop the screen & Pi into the shell, power cable through the slot up top.
5. Screw the bezel on. The screws clamp the screen in, no other hardware needed.

## Before you print

Screen sizes are from the datasheet, not calipers. If yours is different, change `scr_t`, `scr_w` & `scr_h` in the .scad. Not sure? Print `part = "test"` (front 3 mm of the bezel) and hold it over the lit screen, or `part = "corner"` w/ `test_corner = "bottom"` to check the screw + standoff fit in a quick print.

## License

Case files are MIT, same as Overhead.
