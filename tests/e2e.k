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
    print("E2E OK");
}
