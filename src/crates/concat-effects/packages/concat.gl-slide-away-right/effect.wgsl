// SPDX-License-Identifier: MIT
// SlideAwayRight from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by lizhongjian; license: MIT. Translated from GLSL to WGSL for Concat.

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var newUV: vec2<f32>;

    uv_1 = uv;
    let _e5 = uv_1;
    newUV = _e5;
    let _e8 = newUV;
    let _e10 = glt_progress;
    newUV.x = (_e8.x - _e10);
    let _e12 = uv_1;
    let _e14 = glt_progress;
    if (_e12.x >= _e14) {
        {
            let _e16 = newUV;
            let _e17 = glt_getFromColor(_e16);
            return _e17;
        }
    }
    let _e18 = uv_1;
    let _e19 = glt_getFromColor(_e18);
    let _e20 = uv_1;
    let _e21 = glt_getToColor(_e20);
    let _e22 = glt_progress;
    return mix(_e19, _e21, vec4(_e22));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
