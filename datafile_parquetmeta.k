namespace datafile_parquetmeta;

import std;
import .internal.datafile_parquetmeta_core;

struct ParquetMeta {
    ok:           bool = false,
    rc:           i64  = 0,
    footer_bytes: i64  = 0,
    column_count: i64  = 0,
}

inline fn parquetmeta_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "truncated_parquet_file"; }
    if rc == 2 { return "invalid_parquet_magic"; }
    return "invalid_footer_length_or_columns";
}

inline fn inspect_columns(buf: const u8[:], declared_cols: i64) -> ParquetMeta {
    // [0..4]="PAR1", ... footer ..., [len-8..len-4]=footer_len LE, [len-4..len]="PAR1"
    if buf.len < 12 {
        return ParquetMeta { ok: false, rc: 1, .. };
    }
    if !datafile_parquetmeta_core::is_par1(buf, 0) {
        return ParquetMeta { ok: false, rc: 2, .. };
    }
    if !datafile_parquetmeta_core::is_par1(buf, buf.len - 4) {
        return ParquetMeta { ok: false, rc: 2, .. };
    }
    let flen = datafile_parquetmeta_core::le_u32(buf, buf.len - 8);
    if flen <= 0 || flen > buf.len - 12 || declared_cols <= 0 {
        return ParquetMeta { ok: false, rc: 3, .. };
    }
    return ParquetMeta { ok: true, rc: 0, footer_bytes: flen, column_count: declared_cols };
}
