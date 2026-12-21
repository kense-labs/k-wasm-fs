namespace wasm_fs_core;

import std;

inline fn has_parent_escape(path: const u8[:]) -> bool {
    if path.len == 0 || path[0] == 47 { return true; } // leading '/'
    for i in 0..path.len {
        if i + 1 < path.len && path[i] == 46 && path[i + 1] == 46 {
            return true;
        }
    }
    return false;
}
