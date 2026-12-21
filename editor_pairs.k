namespace editor_pairs;

import std;
import .internal.editor_pairs_core;

struct PairMatch {
    ok:        bool = false,
    rc:        i64  = 0,
    close_pos: i64  = -1,
    max_depth: i64  = 0,
}

inline fn pairs_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "not_opening_bracket"; }
    if rc == 2 { return "unmatched_bracket"; }
    return "unknown_error";
}

inline fn match_pair(src: const u8[:], open_pos: i64) -> PairMatch {
    if open_pos < 0 || open_pos >= src.len {
        return PairMatch { ok: false, rc: 1, .. };
    }
    let open_ch = src[open_pos];
    let close_ch = editor_pairs_core::close_for(open_ch);
    if close_ch == 0 {
        return PairMatch { ok: false, rc: 1, .. };
    }
    var depth: i64 = 0;
    var max_d: i64 = 0;
    for i in open_pos..src.len {
        if src[i] == open_ch {
            depth += 1;
            if depth > max_d { max_d = depth; }
        } else if src[i] == close_ch {
            depth -= 1;
            if depth == 0 {
                return PairMatch { ok: true, rc: 0, close_pos: i, max_depth: max_d };
            }
        }
    }
    return PairMatch { ok: false, rc: 2, .. };
}
