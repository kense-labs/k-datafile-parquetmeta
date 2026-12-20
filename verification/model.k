import std;
import datafile_parquetmeta from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let tails: const u8[2]  = [49, 50];
    let flens: const u8[4]  = [0, 2, 4, 8];
    let cols:  const i64[2] = [0, 3];
    for ti in 0..2 {
        for fi in 0..4 {
            for ci in 0..2 {
                let b: const u8[16] = [80, 65, 82, 49, 1, 2, 3, 4, flens[fi], 0, 0, 0, 80, 65, 82, tails[ti]];
                let exp = tails[ti] == 49 && flens[fi] >= 1 && flens[fi] <= 4 && cols[ci] > 0;
                let r = datafile_parquetmeta::inspect_columns(b[..], cols[ci]);
                let post = if exp { r.rc == 0 && r.footer_bytes == (flens[fi] as i64) } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
