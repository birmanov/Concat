// SPDX-License-Identifier: MIT
// Fold from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by nwoeanhinnogaehr; license: MIT. Translated from GLSL to WGSL for Concat.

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

    uv_1 = uv;
    let _e5 = glt_progress;
    let _e8 = uv_1;
    let _e10 = glt_progress;
    if ((_e5 == 0f) || (_e8.x > _e10)) {
        let _e13 = uv_1;
        let _e14 = glt_progress;
        let _e19 = glt_progress;
        let _e24 = glt_getFromColor(((_e13 - vec2<f32>(_e14, 0f)) / vec2<f32>((1f - _e19), 1f)));
        return _e24;
    }
    let _e25 = uv_1;
    let _e26 = glt_progress;
    let _e30 = glt_getToColor((_e25 / vec2<f32>(_e26, 1f)));
    return _e30;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
