namespace datafile_sav;

import std;
import .internal.datafile_sav_core;

struct SavHeader {
    ok:          bool = false,
    rc:          i64  = 0,
    nvars:       i64  = 0,
    ncases:      i64  = 0,
    compression: i64  = 0,
}

inline fn sav_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_spss_sav_magic"; }
    if rc == 2 { return "unsupported_sav_compression"; }
    return "invalid_variable_or_case_count";
}

inline fn read_cases(magic: const u8[:], nvars: i64, ncases: i64, comp: i64) -> SavHeader {
    if !datafile_sav_core::is_sav_magic(magic) {
        return SavHeader { ok: false, rc: 1, .. };
    }
    if comp < 0 || comp > 2 {
        return SavHeader { ok: false, rc: 2, .. };
    }
    if nvars <= 0 || ncases < 0 {
        return SavHeader { ok: false, rc: 3, .. };
    }
    return SavHeader { ok: true, rc: 0, nvars: nvars, ncases: ncases, compression: comp };
}
