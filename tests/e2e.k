import std;
import pixels_thumbnail from "..";

fn main() {
    var s = pixels_thumbnail::FitSpec { src_w: 400, src_h: 200, max_w: 100, max_h: 100, cover: false };
    let r = pixels_thumbnail::fit_box(s);
    assert(r.ok && r.rc == 0 && r.out_w == 100 && r.out_h == 50);

    var bad = pixels_thumbnail::FitSpec { src_w: 400, src_h: 200, max_w: 0, max_h: 100, cover: false };
    let e = pixels_thumbnail::fit_box(bad);
    assert(!e.ok && e.rc == 2);
    assert(pixels_thumbnail::thumbnail_diagnostic(e.rc) == "invalid_target_box");

    var cov = pixels_thumbnail::FitSpec { src_w: 400, src_h: 200, max_w: 100, max_h: 100, cover: true };
    let r2 = pixels_thumbnail::fit_box(cov);
    assert(r2.ok && r2.out_w == 200 && r2.out_h == 100);
    assert(pixels_thumbnail::thumbnail_diagnostic(0) == "ok");
    assert(pixels_thumbnail::thumbnail_diagnostic(1) == "invalid_source_dimensions");
    assert(pixels_thumbnail::thumbnail_diagnostic(2) == "invalid_target_box");
    assert(pixels_thumbnail::thumbnail_diagnostic(99) == "unknown_error");
    var cov_s_1 = pixels_thumbnail::FitSpec { src_w: 0, src_h: 200, max_w: 100, max_h: 100, cover: false };
    let cov_r_1 = pixels_thumbnail::fit_box(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_tall = pixels_thumbnail::FitSpec { src_w: 100, src_h: 400, max_w: 100, max_h: 100, cover: false };
    let cov_rt = pixels_thumbnail::fit_box(cov_tall);
    assert(cov_rt.ok && cov_rt.out_w == 25 && cov_rt.out_h == 100);
    var cov_tc = pixels_thumbnail::FitSpec { src_w: 100, src_h: 400, max_w: 100, max_h: 100, cover: true };
    let cov_rtc = pixels_thumbnail::fit_box(cov_tc);
    assert(cov_rtc.ok && cov_rtc.out_w == 100 && cov_rtc.out_h == 400);
    print("E2E OK");
}
