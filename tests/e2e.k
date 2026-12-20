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
    print("E2E OK");
}
