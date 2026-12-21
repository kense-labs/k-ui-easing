namespace ui_easing;

import std;
import .internal.ui_easing_core;

struct EaseResult {
    ok:        bool = false,
    rc:        i64  = 0,
    out_milli: i64  = 0,
}

inline fn easing_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "progress_out_of_range"; }
    if rc == 2 { return "unknown_easing_mode"; }
    return "unknown_error";
}

// mode: 0=linear, 1=quad_in, 2=quad_out, 3=step_end
inline fn ease_value(mode: i64, t_milli: i64) -> EaseResult {
    if t_milli < 0 || t_milli > 1000 {
        return EaseResult { ok: false, rc: 1, .. };
    }
    if mode < 0 || mode > 3 {
        return EaseResult { ok: false, rc: 2, .. };
    }
    if mode == 0 {
        return EaseResult { ok: true, rc: 0, out_milli: t_milli };
    }
    if mode == 1 {
        return EaseResult { ok: true, rc: 0, out_milli: ui_easing_core::quad_in(t_milli) };
    }
    if mode == 2 {
        return EaseResult { ok: true, rc: 0, out_milli: ui_easing_core::quad_out(t_milli) };
    }
    let s = if t_milli >= 1000 { 1000 } else { 0 };
    return EaseResult { ok: true, rc: 0, out_milli: s };
}
