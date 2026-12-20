import std;
import wasm_fs from "..";

fn main() {
    let ro = wasm_fs::PreopenDir { fd: 3, writable: false };
    let ok = wasm_fs::preopen_directory(ro, "data/config.json", false);
    assert(ok.ok && ok.fd == 3 && ok.path_len == 16);

    let esc = wasm_fs::preopen_directory(ro, "../etc/passwd", false);
    assert(!esc.ok && esc.rc == 2);
    assert(wasm_fs::fs_diagnostic(esc.rc) == "path traversal or absolute escape denied");

    let wr = wasm_fs::preopen_directory(ro, "out.txt", true);
    assert(!wr.ok && wr.rc == 3);
    print("E2E OK");
}
