namespace wasm_fs;

import std;
import .internal.wasm_fs_core;

struct PreopenDir {
    fd:       i64  = 3,
    writable: bool = false,
}

struct OpenResult {
    ok:       bool = false,
    rc:       i64  = 0,
    fd:       i64  = 0,
    path_len: i64  = 0,
}

inline fn fs_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid preopen descriptor"; }
    if rc == 2 { return "path traversal or absolute escape denied"; }
    return "write access denied on read-only preopen directory";
}

inline fn preopen_directory(dir: const PreopenDir&, rel_path: const u8[:], want_write: bool) -> OpenResult {
    if dir.fd < 3 {
        return OpenResult { ok: false, rc: 1, .. };
    }
    if wasm_fs_core::has_parent_escape(rel_path) {
        return OpenResult { ok: false, rc: 2, .. };
    }
    if want_write && !dir.writable {
        return OpenResult { ok: false, rc: 3, .. };
    }
    return OpenResult { ok: true, rc: 0, fd: dir.fd, path_len: rel_path.len };
}
