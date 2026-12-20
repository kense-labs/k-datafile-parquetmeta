namespace datafile_parquetmeta_core;

import std;

fn is_par1(b: const u8[:], off: i64) -> bool {
    if off < 0 || off + 4 > b.len { return false; }
    return b[off] == 80 && b[off + 1] == 65 && b[off + 2] == 82 && b[off + 3] == 49;
}

fn le_u32(b: const u8[:], off: i64) -> i64 {
    return (b[off] as i64) + (b[off + 1] as i64) * 256 + (b[off + 2] as i64) * 65536 + (b[off + 3] as i64) * 16777216;
}
