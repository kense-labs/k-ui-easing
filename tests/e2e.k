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
    print("E2E OK");
}
