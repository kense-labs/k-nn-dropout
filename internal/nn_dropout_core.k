namespace nn_dropout_core;

import std;

inline fn lcg_u(st: i64&) -> f64 {
    st = (st * 1103515245 + 12345) & 2147483647;
    return (st * 1.0) / 2147483648.0;
}
