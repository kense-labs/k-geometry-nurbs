namespace geometry_nurbs_core;

import std;

inline fn quad_rational_e3(p0: i64, p1: i64, p2: i64, w0: i64, w1: i64, w2: i64, t_e3: i64) -> i64 {
    let om = 1000 - t_e3;
    let b0 = om * om * w0;
    let b1 = 2 * om * t_e3 * w1;
    let b2 = t_e3 * t_e3 * w2;
    let den = b0 + b1 + b2;
    return (b0 * p0 + b1 * p1 + b2 * p2) / den;
}
