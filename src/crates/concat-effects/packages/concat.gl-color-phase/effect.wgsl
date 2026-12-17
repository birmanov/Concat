// SPDX-License-Identifier: MIT
// ColorPhase from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_fromStep: vec4<f32> = vec4<f32>(0f, 0.2f, 0.4f, 0f);

const glt_toStep: vec4<f32> = vec4<f32>(0.6f, 0.8f, 1f, 1f);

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
    var a: vec4<f32>;
    var b: vec4<f32>;

    uv_1 = uv;
    let _e7 = uv_1;
    let _e8 = glt_getFromColor(_e7);
    a = _e8;
    let _e10 = uv_1;
    let _e11 = glt_getToColor(_e10);
    b = _e11;
    let _e13 = a;
    let _e14 = b;
    let _e15 = glt_progress;
    return mix(_e13, _e14, smoothstep(glt_fromStep, glt_toStep, vec4(_e15)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
