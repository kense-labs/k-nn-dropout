namespace nn_dropout;

import std;
import .internal.nn_dropout_core;

struct DropoutOut {
    ok:    bool    = false,
    rc:    i64     = 0,
    kept:  i64     = 0,
    scale: f64     = 1.0,
    data:  f64[32] = [0.0; 32],
}

inline fn dropout_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid tensor length (1..32) or dropout p not in [0, 1)";
}

inline fn apply_mask(x: const f64[:], p: f64, training: bool, seed: i64) -> DropoutOut {
    let n = x.len;
    if n < 1 || n > 32 || p < 0.0 || p >= 1.0 {
        return DropoutOut { ok: false, rc: 1, .. };
    }
    if !training || p == 0.0 {
        var out = DropoutOut { ok: true, rc: 0, kept: n, scale: 1.0, .. };
        for i in 0..n { out.data[i] = x[i]; }
        return out;
    }
    let scale = 1.0 / (1.0 - p);
    var st = if seed <= 0 { 1 } else { seed & 2147483647 };
    var out = DropoutOut { ok: true, rc: 0, scale: scale, .. };
    for i in 0..n {
        if nn_dropout_core::lcg_u(st) >= p {
            out.data[i] = x[i] * scale;
            out.kept += 1;
        } else {
            out.data[i] = 0.0;
        }
    }
    return out;
}
