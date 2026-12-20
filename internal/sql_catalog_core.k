namespace sql_catalog_core;

import std;

fn has_table(schemas: const i64[:], tables: const i64[:], n: i64, sid: i64, tid: i64) -> bool {
    for i in 0..n {
        if schemas[i] == sid && tables[i] == tid { return true; }
    }
    return false;
}
