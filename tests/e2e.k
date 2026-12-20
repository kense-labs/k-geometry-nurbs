import std;
import geometry_nurbs from "..";

fn main() {
    let s0 = geometry_nurbs::sample_surface(0, 0, 50, 100, 100, 0, 1, 1, 1, 0);
    assert(s0.ok && s0.x == 0 && s0.y == 0);
    let sm = geometry_nurbs::sample_surface(0, 0, 50, 100, 100, 0, 1, 1, 1, 500);
    assert(sm.ok && sm.x == 50 && sm.y == 50);

    let bad = geometry_nurbs::sample_surface(0, 0, 50, 100, 100, 0, 1, 0, 1, 500);
    assert(!bad.ok && bad.rc == 2);
    assert(geometry_nurbs::nurbs_diagnostic(bad.rc) == "non_positive_nurbs_weight");

    let b1 = geometry_nurbs::sample_surface(0, 0, 50, 100, 100, 0, 1, 1, 1, 1001);
    assert(!b1.ok && b1.rc == 1);
    assert(geometry_nurbs::nurbs_diagnostic(0) == "ok");
    assert(geometry_nurbs::nurbs_diagnostic(1) == "parameter_out_of_unit_domain");
    print("E2E OK");
}
