namespace ui_easing_core;

inline fn quad_in(t: i64) -> i64 {
    return (t * t) / 1000;
}

inline fn quad_out(t: i64) -> i64 {
    let inv = 1000 - t;
    return 1000 - (inv * inv) / 1000;
}
