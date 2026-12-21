namespace datafile_sav_core;

import std;

inline fn is_sav_magic(b: const u8[:]) -> bool {
    if b.len < 4 { return false; }
    return b[0] == 36 && b[1] == 70 && b[2] == 76 && (b[3] == 50 || b[3] == 51); // $FL2 or $FL3
}
