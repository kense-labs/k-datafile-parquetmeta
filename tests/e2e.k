import std;
import datafile_parquetmeta from "..";

fn main() {
    let b: const u8[16] = [80, 65, 82, 49, 1, 2, 3, 4, 4, 0, 0, 0, 80, 65, 82, 49];
    let r = datafile_parquetmeta::inspect_columns(b[..], 3);
    assert(r.ok && r.footer_bytes == 4 && r.column_count == 3);

    let bad: const u8[16] = [80, 65, 82, 49, 1, 2, 3, 4, 4, 0, 0, 0, 80, 65, 82, 50];
    let rb = datafile_parquetmeta::inspect_columns(bad[..], 3);
    assert(!rb.ok && rb.rc == 2);
    assert(datafile_parquetmeta::parquetmeta_diagnostic(rb.rc) == "invalid_parquet_magic");

    let short_p: const u8[4] = [80, 65, 82, 49];
    let b1 = datafile_parquetmeta::inspect_columns(short_p[..], 3);
    assert(!b1.ok && b1.rc == 1);
    let bad_hdr: const u8[16] = [88, 65, 82, 49, 1, 2, 3, 4, 4, 0, 0, 0, 80, 65, 82, 49];
    let b2 = datafile_parquetmeta::inspect_columns(bad_hdr[..], 3);
    assert(!b2.ok && b2.rc == 2);
    let b3 = datafile_parquetmeta::inspect_columns(b[..], 0);
    assert(!b3.ok && b3.rc == 3);
    assert(datafile_parquetmeta::parquetmeta_diagnostic(0) == "ok");
    assert(datafile_parquetmeta::parquetmeta_diagnostic(1) == "truncated_parquet_file");
    assert(datafile_parquetmeta::parquetmeta_diagnostic(3) == "invalid_footer_length_or_columns");
    print("E2E OK");
}
