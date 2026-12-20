import std;
import math;
import nn_dropout from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ps = [-0.1, 0.0, 0.5, 1.0];
    let x = [1.0, 2.0, 3.0, 4.0];
    for pi in 0..4 {
        let p = ps[pi];
        for tr in 0..2 {
            let res = nn_dropout::apply_mask(x[..], p, tr == 1, 13);
            let expected = p >= 0.0 && p < 1.0;
            let post = if expected {
                res.rc == 0 && res.kept >= 0 && res.kept <= 4 && (tr == 1 || (res.kept == 4 && abs(res.data[0] - 1.0) < 1.0e-12))
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
