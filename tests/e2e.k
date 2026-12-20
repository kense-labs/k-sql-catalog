import std;
import sql_catalog from "..";

fn main() {
    var cat = sql_catalog::Catalog { .. };
    assert(sql_catalog::register_table(cat, 1, 100, 4));
    assert(sql_catalog::register_table(cat, 1, 101, 6));
    assert(sql_catalog::register_table(cat, 2, 200, 3));
    assert(!sql_catalog::register_table(cat, 1, 100, 5));

    let r = sql_catalog::list_tables(cat, 1);
    assert(r.ok && r.tables == 2 && r.total_cols == 10);

    let bad = sql_catalog::list_tables(cat, 0);
    assert(!bad.ok && bad.rc == 1);
    assert(sql_catalog::catalog_diagnostic(bad.rc) == "invalid schema identifier");

    var cat2 = sql_catalog::Catalog { .. };
    assert(sql_catalog::register_table(cat2, 2, 10, 2));
    assert(sql_catalog::list_tables(cat2, 2).tables == 1 && cat.count == 3);
    // diagnostic coverage
    assert(sql_catalog::catalog_diagnostic(0) == "ok");
    assert(sql_catalog::catalog_diagnostic(1) == "invalid schema identifier");
    assert(sql_catalog::catalog_diagnostic(2) == "no tables in schema");
    assert(sql_catalog::catalog_diagnostic(99) == "duplicate or full catalog");
    assert(sql_catalog::catalog_diagnostic(-1) == "duplicate or full catalog");
    // edge coverage
    let miss = sql_catalog::list_tables(cat, 99);
    assert(!miss.ok && miss.rc == 2 && miss.tables == 0);
    print("E2E OK");
}
