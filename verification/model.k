import std;
import ui_easing from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for mode in 0..5 {
        for t_i in 0..6 {
            let t = if t_i == 0 { -1 } else if t_i == 1 { 0 } else if t_i == 2 { 250 } else if t_i == 3 { 500 } else if t_i == 4 { 1000 } else { 1050 };
            let exp = t >= 0 && t <= 1000 && mode >= 0 && mode <= 3;
            let r = ui_easing::ease_value(mode, t);
            let exp_v = if !exp { 0 } else if mode == 0 { t } else if mode == 1 { (t * t) / 1000 } else if mode == 2 { 1000 - ((1000 - t) * (1000 - t)) / 1000 } else if t >= 1000 { 1000 } else { 0 };
            let post = if exp {
                r.rc == 0 && r.out_milli == exp_v && r.out_milli >= 0 && r.out_milli <= 1000
            } else {
                r.rc > 0 && r.out_milli == 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
