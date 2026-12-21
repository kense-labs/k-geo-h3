namespace geo_h3;

import std;
import .internal.geo_h3_core;

struct H3Cell {
    ok:    bool = false,
    rc:    i64  = 0,
    index: i64  = 0,
    face:  i64  = 0,
    res:   i64  = 0,
    q:     i64  = 0,
    r:     i64  = 0,
    s:     i64  = 0,
}

inline fn h3_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_wgs84_coordinate"; }
    return "resolution_out_of_range";
}

inline fn hex_index(lat_e4: i64, lon_e4: i64, res: i64) -> H3Cell {
    if lat_e4 < -900000 || lat_e4 > 900000 || lon_e4 < -1800000 || lon_e4 > 1800000 {
        return H3Cell { ok: false, rc: 1, .. };
    }
    if res < 0 || res > 15 {
        return H3Cell { ok: false, rc: 2, .. };
    }
    let face = geo_h3_core::base_face(lat_e4, lon_e4);
    let q, r, s = geo_h3_core::axial_cell(lat_e4, lon_e4, res);
    // Pack mode=1, res, face, and truncated axial hash into positive 63-bit cell id
    let packed = (1 * 1099511627776) + (res * 68719476736) + (face * 1073741824) + ((q % 32768) * 32768) + (r % 32768);
    return H3Cell { ok: true, rc: 0, index: packed, face: face, res: res, q: q, r: r, s: s };
}
