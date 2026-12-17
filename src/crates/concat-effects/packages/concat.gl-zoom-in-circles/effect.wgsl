// SPDX-License-Identifier: MIT
// ZoomInCircles from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by dycm8009; license: MIT. Translated from GLSL to WGSL for Concat.

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_zoom(uv: vec2<f32>, amount: f32) -> vec2<f32> {
    var uv_1: vec2<f32>;
    var amount_1: f32;

    uv_1 = uv;
    amount_1 = amount;
    let _e8 = uv_1;
    let _e12 = amount_1;
    return (vec2(0.5f) + ((_e8 - vec2(0.5f)) * _e12));
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var ratio2_: vec2<f32>;
    var r: vec2<f32>;
    var pro: f32;
    var z: f32;
    var t: f32 = 0f;

    uv_3 = uv_2;
    let _e7 = glt_ratio;
    ratio2_ = vec2<f32>(1f, (1f / _e7));
    let _e12 = uv_3;
    let _e18 = ratio2_;
    r = (2f * ((vec2<f32>(_e12.xy) - vec2(0.5f)) * _e18));
    let _e22 = glt_progress;
    pro = (_e22 / 0.8f);
    let _e26 = pro;
    z = (_e26 * 0.2f);
    let _e32 = pro;
    if (_e32 > 1f) {
        {
            let _e36 = pro;
            z = (0.2f + ((_e36 - 1f) * 5f));
            let _e42 = glt_progress;
            t = clamp(((_e42 - 0.8f) / 0.07f), 0f, 1f);
        }
    }
    let _e50 = r;
    let _e53 = z;
    if (length(_e50) < (0.5f + _e53)) {
        {
        }
    } else {
        let _e56 = r;
        let _e59 = z;
        if (length(_e56) < (0.8f + (_e59 * 1.5f))) {
            {
                let _e64 = uv_3;
                let _e67 = pro;
                let _e70 = glt_zoom(_e64, (1f - (0.15f * _e67)));
                uv_3 = _e70;
                let _e71 = t;
                t = (_e71 * 0.5f);
            }
        } else {
            let _e74 = r;
            let _e77 = z;
            if (length(_e74) < (1.2f + (_e77 * 2.5f))) {
                {
                    let _e82 = uv_3;
                    let _e85 = pro;
                    let _e88 = glt_zoom(_e82, (1f - (0.2f * _e85)));
                    uv_3 = _e88;
                    let _e89 = t;
                    t = (_e89 * 0.2f);
                }
            } else {
                {
                    let _e92 = uv_3;
                    let _e95 = pro;
                    let _e98 = glt_zoom(_e92, (1f - (0.25f * _e95)));
                    uv_3 = _e98;
                }
            }
        }
    }
    let _e99 = uv_3;
    let _e100 = glt_getFromColor(_e99);
    let _e101 = uv_3;
    let _e102 = glt_getToColor(_e101);
    let _e103 = t;
    return mix(_e100, _e102, vec4(_e103));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
