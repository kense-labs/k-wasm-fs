import std;
import wasm_fs from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let paths = ["a.txt", "sub/b.txt", "../c.txt", "/abs.txt", ""];
    for wr_cap in 0..2 {
        for want_w in 0..2 {
            for pi in 0..5 {
                let d = wasm_fs::PreopenDir { fd: 3, writable: wr_cap == 1 };
                let safe = pi == 0 || pi == 1;
                let perm = want_w == 0 || wr_cap == 1;
                let exp = safe && perm;
                let r = wasm_fs::preopen_directory(d, paths[pi], want_w == 1);
                let post = if exp { r.rc == 0 && r.fd == 3 && r.path_len > 0 } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
