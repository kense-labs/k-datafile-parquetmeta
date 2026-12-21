namespace datafile_parquetmeta_core;

import std;

inline fn is_par1(b: const u8[:], off: i64) -> bool {
    if off < 0 || off + 4 > b.len { return false; }
    return b[off] == 80 && b[off + 1] == 65 && b[off + 2] == 82 && b[off + 3] == 49;
}

inline fn le_u32(b: const u8[:], off: i64) -> i64 {
    let i0 = off; let i1 = off + 1; let i2 = off + 2; let i3 = off + 3; let b0: i64 = if i0 >= 0 && i0 < b.len { b[i0] } else { 0 }; let b1: i64 = if i1 >= 0 && i1 < b.len { b[i1] } else { 0 }; let b2: i64 = if i2 >= 0 && i2 < b.len { b[i2] } else { 0 }; let b3: i64 = if i3 >= 0 && i3 < b.len { b[i3] } else { 0 }; return b0 | (b1 << 8) | (b2 << 16) | (b3 << 24);
}
