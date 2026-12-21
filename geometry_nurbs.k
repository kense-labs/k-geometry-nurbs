namespace geometry_nurbs;

import std;
import .internal.geometry_nurbs_core;

struct NurbsSample {
    ok: bool = false,
    rc: i64  = 0,
    x:  i64  = 0,
    y:  i64  = 0,
}

inline fn nurbs_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "parameter_out_of_unit_domain"; }
    return "non_positive_nurbs_weight";
}

inline fn sample_surface(x0: i64, y0: i64, x1: i64, y1: i64, x2: i64, y2: i64, w0: i64, w1: i64, w2: i64, t_e3: i64) -> NurbsSample {
    if t_e3 < 0 || t_e3 > 1000 {
        return NurbsSample { ok: false, rc: 1, .. };
    }
    if w0 <= 0 || w1 <= 0 || w2 <= 0 {
        return NurbsSample { ok: false, rc: 2, .. };
    }
    let sx = geometry_nurbs_core::quad_rational_e3(x0, x1, x2, w0, w1, w2, t_e3);
    let sy = geometry_nurbs_core::quad_rational_e3(y0, y1, y2, w0, w1, w2, t_e3);
    return NurbsSample { ok: true, rc: 0, x: sx, y: sy };
}
