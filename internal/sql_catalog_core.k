namespace sql_catalog_core;

import std;

inline fn _k_at_i64(b: const i64[:], i: i64) -> i64 {
    return if i >= 0 && i < b.len { b[i] } else { 0 };
}
inline fn has_table(schemas: const i64[:], tables: const i64[:], n: i64, sid: i64, tid: i64) -> bool {
    for i in 0..n {
        if _k_at_i64(schemas[..], i) == sid && _k_at_i64(tables[..], i) == tid { return true; }
    }
    return false;
}
