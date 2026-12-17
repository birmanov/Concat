// SPDX-License-Identifier: MIT
// CrazyParametricFun from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by mandubian; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_a: f32 = 4f;

const glt_b: f32 = 1f;

const glt_amplitude: f32 = 120f;

const glt_smoothness: f32 = 0.1f;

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
    var p_4: vec2<f32>;
    var dir: vec2<f32>;
    var dist: f32;
    var x: f32;
    var y: f32;
    var offset: vec2<f32>;

    uv_1 = uv;
    let _e9 = uv_1;
    p_4 = (_e9.xy / vec2(1f));
    let _e16 = p_4;
    dir = (_e16 - vec2(0.5f));
    let _e21 = dir;
    dist = length(_e21);
    let _e27 = glt_progress;
    let _e30 = glt_progress;
    x = ((3f * cos(_e27)) + (glt_b * cos((_e30 * 3f))));
    let _e44 = glt_progress;
    let _e47 = glt_progress;
    y = ((3f * sin(_e44)) - (glt_b * sin((_e47 * 3f))));
    let _e58 = dir;
    let _e59 = glt_progress;
    let _e60 = dist;
    let _e63 = x;
    let _e66 = glt_progress;
    let _e67 = dist;
    let _e70 = y;
    offset = ((_e58 * vec2<f32>(sin((((_e59 * _e60) * glt_amplitude) * _e63)), sin((((_e66 * _e67) * glt_amplitude) * _e70)))) / vec2(0.1f));
    let _e79 = p_4;
    let _e80 = offset;
    let _e82 = glt_getFromColor((_e79 + _e80));
    let _e83 = p_4;
    let _e84 = glt_getToColor(_e83);
    let _e87 = glt_progress;
    return mix(_e82, _e84, vec4(smoothstep(0.2f, 1f, _e87)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
