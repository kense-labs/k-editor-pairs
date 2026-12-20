import std;
import editor_pairs from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for k in 0..24 {
        let m = k % 8;
        let s: const u8[:] = if m == 0 { "()" }
            else if m == 1 { "(())" }
            else if m == 2 { "[a[b]]" }
            else if m == 3 { "{x}" }
            else if m == 4 { "((a)" }
            else if m == 5 { "abc" }
            else if m == 6 { "" }
            else { "{[}" };
        let exp = m <= 3 || m == 7;
        let exp_pos = if m == 0 { 1 } else if m == 1 { 3 } else if m == 2 { 5 } else if m == 3 { 2 } else if m == 7 { 2 } else { -1 };
        let r = editor_pairs::match_pair(s, 0);
        let post = if exp {
            r.rc == 0 && r.close_pos == exp_pos && r.max_depth >= 1
        } else {
            r.rc > 0 && r.close_pos == -1
        };
        law(idx, exp, r.ok, post);
        idx += 1;
    }
}
