// SPDX-License-Identifier: MIT
// NoiseDissolve from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by towrabbit; license: MIT. Translated from GLSL to WGSL for Concat.

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_random(st: vec2<f32>) -> f32 {
    var st_1: vec2<f32>;

    st_1 = st;
    let _e5 = st_1;
    return fract((sin(dot(_e5.xy, vec2<f32>(12.9898f, 78.233f))) * 43758.547f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var leftSide: vec4<f32>;
    var rightSide: vec4<f32>;
    var uvz: f32;

    uv_1 = uv;
    let _e5 = uv_1;
    let _e6 = glt_getFromColor(_e5);
    leftSide = _e6;
    let _e8 = uv_1;
    let _e9 = glt_getToColor(_e8);
    rightSide = _e9;
    let _e13 = uv_1;
    let _e14 = glt_random(_e13);
    let _e17 = glt_progress;
    uvz = step((0.001f + (0.998f * _e14)), _e17);
    let _e20 = leftSide;
    let _e21 = rightSide;
    let _e22 = uvz;
    return mix(_e20, _e21, vec4(_e22));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
