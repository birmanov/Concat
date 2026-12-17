// SPDX-License-Identifier: MIT
// Overexposure from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Ben Zhang; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_strength: f32 = 0.6f;

const glt_PI: f32 = 3.1415927f;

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
    var from_: vec4<f32>;
    var to: vec4<f32>;
    var from_m: f32;
    var to_m: f32;

    uv_1 = uv;
    let _e7 = uv_1;
    let _e8 = glt_getFromColor(_e7);
    from_ = _e8;
    let _e10 = uv_1;
    let _e11 = glt_getToColor(_e10);
    to = _e11;
    let _e14 = glt_progress;
    let _e16 = glt_progress;
    from_m = ((1f - _e14) + (sin((glt_PI * _e16)) * glt_strength));
    let _e22 = glt_progress;
    let _e23 = glt_progress;
    to_m = (_e22 + (sin((glt_PI * _e23)) * glt_strength));
    let _e29 = from_;
    let _e31 = from_;
    let _e34 = from_m;
    let _e36 = to;
    let _e38 = to;
    let _e41 = to_m;
    let _e44 = from_;
    let _e46 = from_;
    let _e49 = from_m;
    let _e51 = to;
    let _e53 = to;
    let _e56 = to_m;
    let _e59 = from_;
    let _e61 = from_;
    let _e64 = from_m;
    let _e66 = to;
    let _e68 = to;
    let _e71 = to_m;
    let _e74 = from_;
    let _e76 = to;
    let _e78 = glt_progress;
    return vec4<f32>((((_e29.x * _e31.w) * _e34) + ((_e36.x * _e38.w) * _e41)), (((_e44.y * _e46.w) * _e49) + ((_e51.y * _e53.w) * _e56)), (((_e59.z * _e61.w) * _e64) + ((_e66.z * _e68.w) * _e71)), mix(_e74.w, _e76.w, _e78));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
