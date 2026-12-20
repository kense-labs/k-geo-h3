import std;
import geo_h3 from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let lats: const i64[4] = [-900000, 0, 600000, 950000];
    let lons: const i64[2] = [-1800000, 1800000];
    let ress: const i64[4] = [-1, 0, 15, 16];
    for ai in 0..4 {
        for li in 0..2 {
            for ri in 0..4 {
                let lat = lats[ai];
                let lon = lons[li];
                let res = ress[ri];
                let exp = lat >= -900000 && lat <= 900000 && lon >= -1800000 && lon <= 1800000 && res >= 0 && res <= 15;
                let h = geo_h3::hex_index(lat, lon, res);
                let post = if exp {
                    h.rc == 0 && h.face >= 0 && h.face < 20 && (h.q + h.r + h.s == 0) && h.index > 0
                } else {
                    h.rc > 0 && h.index == 0
                };
                law(idx, exp, h.ok, post);
                idx += 1;
            }
        }
    }
}
