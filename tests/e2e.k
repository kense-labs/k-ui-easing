import std;
import ui_easing from "..";

fn main() {
    let r = ui_easing::ease_value(1, 500);
    assert(r.ok && r.out_milli == 250);

    let e = ui_easing::ease_value(1, 1200);
    assert(!e.ok && e.rc == 1);
    assert(ui_easing::easing_diagnostic(e.rc) == "progress_out_of_range");

    let r2 = ui_easing::ease_value(2, 500);
    assert(r2.ok && r2.out_milli == 750);
    assert(ui_easing::easing_diagnostic(0) == "ok");
    assert(ui_easing::easing_diagnostic(1) == "progress_out_of_range");
    assert(ui_easing::easing_diagnostic(2) == "unknown_easing_mode");
    assert(ui_easing::easing_diagnostic(99) == "unknown_error");
    let cov_r_1 = ui_easing::ease_value(-1, 500);
    assert(!cov_r_1.ok && cov_r_1.rc == 2);
    let cov_lin = ui_easing::ease_value(0, 400);
    assert(cov_lin.ok && cov_lin.out_milli == 400);
    let cov_s0 = ui_easing::ease_value(3, 500);
    assert(cov_s0.ok && cov_s0.out_milli == 0);
    let cov_s1 = ui_easing::ease_value(3, 1000);
    assert(cov_s1.ok && cov_s1.out_milli == 1000);
    print("E2E OK");
}
