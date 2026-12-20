import std;
import geo_h3 from "..";

fn main() {
    let h = geo_h3::hex_index(377749, -1224194, 7);
    assert(h.ok && h.res == 7 && h.face >= 0 && h.face < 20 && h.q + h.r + h.s == 0 && h.index > 0);

    let bad = geo_h3::hex_index(0, 0, 16);
    assert(!bad.ok && bad.rc == 2);
    assert(geo_h3::h3_diagnostic(bad.rc) == "resolution_out_of_range");

    let h2 = geo_h3::hex_index(-890000, 1790000, 0);
    assert(h2.ok && h2.q + h2.r + h2.s == 0 && h2.index != h.index);

    let b1 = geo_h3::hex_index(950000, 0, 5);
    assert(!b1.ok && b1.rc == 1);
    assert(geo_h3::h3_diagnostic(0) == "ok");
    assert(geo_h3::h3_diagnostic(1) == "invalid_wgs84_coordinate");
    print("E2E OK");
}
