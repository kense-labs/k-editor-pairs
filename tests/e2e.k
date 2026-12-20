import std;
import editor_pairs from "..";

fn main() {
    let r = editor_pairs::match_pair("f((a)+b)", 1);
    assert(r.ok && r.close_pos == 7 && r.max_depth == 2);

    let unm = editor_pairs::match_pair("((a)", 0);
    assert(!unm.ok && unm.rc == 2);
    assert(editor_pairs::pairs_diagnostic(unm.rc) == "unmatched_bracket");

    let br = editor_pairs::match_pair("[x[y]]", 0);
    assert(br.ok && br.close_pos == 5 && br.max_depth == 2);
    assert(editor_pairs::pairs_diagnostic(0) == "ok");
    assert(editor_pairs::pairs_diagnostic(1) == "not_opening_bracket");
    assert(editor_pairs::pairs_diagnostic(2) == "unmatched_bracket");
    assert(editor_pairs::pairs_diagnostic(99) == "unknown_error");
    let cov_oob = editor_pairs::match_pair("()", 5);
    assert(!cov_oob.ok && cov_oob.rc == 1);
    let cov_nop = editor_pairs::match_pair("abc", 0);
    assert(!cov_nop.ok && cov_nop.rc == 1);
    let cov_cur = editor_pairs::match_pair("{a}", 0);
    assert(cov_cur.ok && cov_cur.close_pos == 2 && cov_cur.max_depth == 1);
    print("E2E OK");
}
