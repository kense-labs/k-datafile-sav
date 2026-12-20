import std;
import datafile_sav from "..";

fn main() {
    let r = datafile_sav::read_cases("$FL2", 12, 500, 1);
    assert(r.ok && r.nvars == 12 && r.ncases == 500 && r.compression == 1);

    let bad = datafile_sav::read_cases("$FL2", 12, 500, 4);
    assert(!bad.ok && bad.rc == 2);
    assert(datafile_sav::sav_diagnostic(bad.rc) == "unsupported_sav_compression");

    let b1 = datafile_sav::read_cases("XXXX", 12, 500, 1);
    assert(!b1.ok && b1.rc == 1);
    let b3 = datafile_sav::read_cases("$FL2", 0, 500, 1);
    assert(!b3.ok && b3.rc == 3);
    assert(datafile_sav::sav_diagnostic(0) == "ok");
    assert(datafile_sav::sav_diagnostic(1) == "invalid_spss_sav_magic");
    assert(datafile_sav::sav_diagnostic(3) == "invalid_variable_or_case_count");
    print("E2E OK");
}
