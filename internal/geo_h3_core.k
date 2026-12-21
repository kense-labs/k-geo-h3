namespace geo_h3_core;

import std;

inline fn base_face(lat_e4: i64, lon_e4: i64) -> i64 {
    let lon_bin = (lon_e4 + 1800000) / 720000;
    let clamped_lon = if lon_bin >= 5 { 4 } else if lon_bin < 0 { 0 } else { lon_bin };
    let lat_band = if lat_e4 > 450000 { 0 } else if lat_e4 > 0 { 1 } else if lat_e4 > -450000 { 2 } else { 3 };
    return lat_band * 5 + clamped_lon;
}

inline fn axial_cell(lat_e4: i64, lon_e4: i64, res: i64) -> i64, i64, i64 {
    let step = if res <= 2 { 100000 } else if res <= 6 { 10000 } else { 1000 };
    let q = (lon_e4 + 1800000) / step;
    let r = (lat_e4 + 900000) / step;
    let s = -q - r;
    return q, r, s;
}
