import std;
import datafile_sav from "..";

fn main() {
    let r = datafile_sav::read_cases("$FL2", 12, 500, 1);
    assert(r.ok && r.nvars == 12 && r.ncases == 500 && r.compression == 1);

    let bad = datafile_sav::read_cases("$FL2", 12, 500, 4);
    assert(!bad.ok && bad.rc == 2);
    assert(datafile_sav::sav_diagnostic(bad.rc) == "unsupported_sav_compression");
    print("E2E OK");
}
