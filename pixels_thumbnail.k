namespace pixels_thumbnail;

import std;
import .internal.pixels_thumbnail_core;

struct FitSpec {
    src_w: i64  = 400,
    src_h: i64  = 200,
    max_w: i64  = 100,
    max_h: i64  = 100,
    cover: bool = false,
}

struct FitResult {
    ok:    bool = false,
    rc:    i64  = 0,
    out_w: i64  = 0,
    out_h: i64  = 0,
}

inline fn thumbnail_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_source_dimensions"; }
    if rc == 2 { return "invalid_target_box"; }
    return "unknown_error";
}

inline fn fit_box(req: FitSpec&) -> FitResult {
    if req.src_w <= 0 || req.src_h <= 0 || req.src_w > 65536 || req.src_h > 65536 {
        return FitResult { ok: false, rc: 1, .. };
    }
    if req.max_w <= 0 || req.max_h <= 0 || req.max_w > 65536 || req.max_h > 65536 {
        return FitResult { ok: false, rc: 2, .. };
    }
    var ow: i64 = 0;
    var oh: i64 = 0;
    let width_limited = req.src_w * req.max_h >= req.src_h * req.max_w;
    if !req.cover {
        if req.src_w * req.max_h >= req.src_h * req.max_w {
            ow = req.max_w;
            oh = pixels_thumbnail_core::max1((req.src_h * req.max_w) / req.src_w);
        } else {
            oh = req.max_h;
            ow = pixels_thumbnail_core::max1((req.src_w * req.max_h) / req.src_h);
        }
    } else {
        if width_limited {
            oh = req.max_h;
            ow = pixels_thumbnail_core::max1((req.src_w * req.max_h) / req.src_h);
        } else {
            ow = req.max_w;
            oh = pixels_thumbnail_core::max1((req.src_h * req.max_w) / req.src_w);
        }
    }
    return FitResult { ok: true, rc: 0, out_w: ow, out_h: oh };
}
