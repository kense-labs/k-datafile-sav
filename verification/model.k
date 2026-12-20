import std;
import datafile_sav from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let magics: const u8[:][2] = ["$FL2", "$FL9"];
    let comps:  const i64[4]   = [0, 1, 2, 4];
    let nvs:    const i64[2]   = [0, 5];
    for mi in 0..2 {
        for ci in 0..4 {
            for vi in 0..2 {
                let exp = mi == 0 && comps[ci] <= 2 && nvs[vi] > 0;
                let r = datafile_sav::read_cases(magics[mi], nvs[vi], 100, comps[ci]);
                let post = if exp { r.rc == 0 && r.nvars == 5 && r.ncases == 100 } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
