// 4 chaos stars, 1.5 mm thick, laid out for a 256 x 256 mm plate (Bambu P2S).
use <chaos_star.scad>

count     = 4;
star_size = 25;   // longest side, mm, including bolden
bolden    = 0.15; // mm added after scaling so thin parts print
thickness = 1.5;  // mm
pitch     = 30;   // centre to centre, mm

for (i = [0 : count-1])
  translate([(i % 2 - 0.5) * pitch, (0.5 - floor(i / 2)) * pitch, 0])
    linear_extrude(thickness, convexity = 20)
      offset(r = bolden) scale((star_size - 2*bolden) / 100.6) star_2d();
