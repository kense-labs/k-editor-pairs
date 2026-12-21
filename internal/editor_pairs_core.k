namespace editor_pairs_core;

inline fn close_for(b: u8) -> u8 {
    if b == 40 { return 41; } // ()
    if b == 91 { return 93; } // []
    if b == 123 { return 125; } // {}
    return 0;
}
