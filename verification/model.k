import std;
import sql_catalog from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for sid in 0..4 {
        for mask in 0..8 {
            var cat = sql_catalog::Catalog { .. };
            if (mask & 1) != 0 { sql_catalog::register_table(cat, 1, 10, 2); }
            if (mask & 2) != 0 { sql_catalog::register_table(cat, 1, 11, 3); }
            if (mask & 4) != 0 { sql_catalog::register_table(cat, 2, 20, 5); }
            var want_t: i64 = 0;
            var want_c: i64 = 0;
            if sid == 1 {
                if (mask & 1) != 0 { want_t += 1; want_c += 2; }
                if (mask & 2) != 0 { want_t += 1; want_c += 3; }
            } else if sid == 2 {
                if (mask & 4) != 0 { want_t += 1; want_c += 5; }
            }
            let exp = sid > 0 && want_t > 0;
            let r = sql_catalog::list_tables(cat, sid);
            let post = if exp { r.rc == 0 && r.tables == want_t && r.total_cols == want_c } else { r.rc > 0 && r.tables == 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
