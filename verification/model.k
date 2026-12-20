import std;
import pixels_thumbnail from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let sws: i64[2] = [400, 200];
    let shs: i64[2] = [200, 400];
    let mws: i64[2] = [0, 100];
    for si in 0..2 {
        for mwi in 0..2 {
            for cov in 0..2 {
                let sw = sws[si];
                let sh = shs[si];
                let mw = mws[mwi];
                var s = pixels_thumbnail::FitSpec { src_w: sw, src_h: sh, max_w: mw, max_h: 100, cover: cov == 1 };
                let res = pixels_thumbnail::fit_box(s);
                let exp = mw > 0;
                let post = if exp {
                    res.rc == 0 && res.out_w >= 1 && res.out_h >= 1 && (cov == 1 || (res.out_w <= mw && res.out_h <= 100))
                } else {
                    res.rc > 0 && res.out_w == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
