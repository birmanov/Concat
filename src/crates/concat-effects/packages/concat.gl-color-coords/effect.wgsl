// SPDX-License-Identifier: MIT
// ColorCoords from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by haiyoucuv; license: MIT. Translated from GLSL to WGSL for Concat.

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
    var coordTo: vec4<f32>;
    var coordFrom: vec4<f32>;

    uv_1 = uv;
    let _e5 = uv_1;
    let _e6 = glt_getToColor(_e5);
    coordTo = _e6;
    let _e8 = uv_1;
    let _e9 = glt_getFromColor(_e8);
    coordFrom = _e9;
    let _e11 = uv_1;
    let _e12 = coordTo;
    let _e14 = glt_progress;
    let _e17 = glt_getFromColor(mix(_e11, _e12.xy, vec2(_e14)));
    let _e18 = coordFrom;
    let _e20 = uv_1;
    let _e21 = glt_progress;
    let _e24 = glt_getToColor(mix(_e18.xy, _e20, vec2(_e21)));
    let _e25 = glt_progress;
    return mix(_e17, _e24, vec4(_e25));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
