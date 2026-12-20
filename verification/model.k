import std;
import geometry_nurbs from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ts: const i64[4] = [-1, 0, 500, 1001];
    let ws: const i64[4] = [-1, 0, 1, 3];
    for ti in 0..4 {
        for wi in 0..4 {
            let exp = ts[ti] >= 0 && ts[ti] <= 1000 && ws[wi] > 0;
            let r = geometry_nurbs::sample_surface(0, 0, 50, 100, 100, 0, 1, ws[wi], 1, ts[ti]);
            let post = if exp { r.rc == 0 && r.x >= 0 && r.x <= 100 && r.y >= 0 && r.y <= 100 } else { r.rc > 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
