// SPDX-License-Identifier: MIT
// DitherDissolve from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_dotSize: f32 = 0.02f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_bayer(c: vec2<f32>) -> f32 {
    var c_1: vec2<f32>;
    var v: f32 = 0f;
    var scale: f32 = 16f;
    var i: i32 = 0i;
    var bit: vec2<f32>;

    c_1 = c;
    loop {
        let _e12 = i;
        if !((_e12 < 3i)) {
            break;
        }
        {
            let _e19 = c_1;
            let _e20 = floor(_e19);
            let _e22 = vec2(2f);
            bit = (_e20 - (floor((_e20 / _e22)) * _e22));
            let _e28 = v;
            let _e29 = scale;
            let _e31 = bit;
            let _e33 = bit;
            let _e38 = bit;
            v = (_e28 + (_e29 * ((2f * abs((_e31.x - _e33.y))) + _e38.y)));
            let _e43 = c_1;
            c_1 = (_e43 * 0.5f);
            let _e46 = scale;
            scale = (_e46 * 0.25f);
        }
        continuing {
            let _e16 = i;
            i = (_e16 + 1i);
        }
    }
    let _e49 = v;
    return ((_e49 + 0.5f) / 64f);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var cell: vec2<f32>;
    var local: vec4<f32>;

    uv_1 = uv;
    let _e6 = uv_1;
    let _e7 = glt_ratio;
    cell = floor(((_e6 * vec2<f32>(_e7, 1f)) / vec2(0.02f)));
    let _e16 = glt_progress;
    let _e17 = cell;
    let _e18 = glt_bayer(_e17);
    if (_e16 < _e18) {
        let _e20 = uv_1;
        let _e21 = glt_getFromColor(_e20);
        local = _e21;
    } else {
        let _e22 = uv_1;
        let _e23 = glt_getToColor(_e22);
        local = _e23;
    }
    let _e25 = local;
    return _e25;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
