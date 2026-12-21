namespace sql_catalog;

import std;
import .internal.sql_catalog_core;

struct Catalog {
    count:     i64     = 0,
    schema_id: i64[32] = [0; 32],
    table_id:  i64[32] = [0; 32],
    col_count: i64[32] = [0; 32],
}

struct TableList {
    ok:         bool = false,
    rc:         i64  = 0,
    tables:     i64  = 0,
    total_cols: i64  = 0,
}

fn catalog_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid schema identifier"; }
    if rc == 2 { return "no tables in schema"; }
    return "duplicate or full catalog";
}

fn register_table(cat: Catalog&, sid: i64, tid: i64, cols: i64) -> bool {
    if sid <= 0 || tid <= 0 || cols <= 0 || cat.count >= 32 { return false; }
    if sql_catalog_core::has_table(cat.schema_id[..], cat.table_id[..], cat.count, sid, tid) { return false; }
    let i = cat.count;
    cat.schema_id[(i) & 31] = sid;
    cat.table_id[(i) & 31] = tid;
    cat.col_count[(i) & 31] = cols;
    cat.count = i + 1;
    return true;
}

fn list_tables(cat: Catalog&, schema_id: i64) -> TableList {
    if schema_id <= 0 {
        return TableList { ok: false, rc: 1, tables: 0, total_cols: 0 };
    }
    var cnt:  i64 = 0;
    var cols: i64 = 0;
    for i in 0..cat.count {
        if cat.schema_id[i] == schema_id {
            cnt += 1;
            cols += cat.col_count[(i) & 31];
        }
    }
    if cnt == 0 {
        return TableList { ok: false, rc: 2, tables: 0, total_cols: 0 };
    }
    return TableList { ok: true, rc: 0, tables: cnt, total_cols: cols };
}
