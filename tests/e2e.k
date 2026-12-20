import std;
import math;
import nn_dropout from "..";

fn main() {
    let x = [2.0, 4.0, 6.0, 8.0];
    let ev = nn_dropout::apply_mask(x[..], 0.5, false, 42);
    assert(ev.ok && ev.kept == 4 && abs(ev.data[3] - 8.0) < 1.0e-12);
    let tr = nn_dropout::apply_mask(x[..], 0.5, true, 42);
    assert(tr.ok && abs(tr.scale - 2.0) < 1.0e-12 && tr.kept <= 4);

    let bad = nn_dropout::apply_mask(x[..], 1.0, true, 42);
    assert(!bad.ok && bad.rc == 1);
    assert(nn_dropout::dropout_diagnostic(bad.rc) == "invalid tensor length (1..32) or dropout p not in [0, 1)");
    print("E2E OK");
}
