// SPDX-License-Identifier: MIT
// Ripple from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_amplitude: f32 = 100f;

const glt_speed: f32 = 50f;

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
    var dir: vec2<f32>;
    var dist: f32;
    var offset: vec2<f32>;

    uv_1 = uv;
    let _e7 = uv_1;
    dir = (_e7 - vec2(0.5f));
    let _e12 = dir;
    dist = length(_e12);
    let _e15 = dir;
    let _e16 = glt_progress;
    let _e17 = dist;
    let _e20 = glt_progress;
    let _e30 = glt_progress;
    offset = (((_e15 * (sin((((_e16 * _e17) * glt_amplitude) - (_e20 * glt_speed))) + 0.5f)) / vec2(30f)) * _e30);
    let _e33 = uv_1;
    let _e34 = offset;
    let _e36 = glt_getFromColor((_e33 + _e34));
    let _e37 = uv_1;
    let _e38 = glt_getToColor(_e37);
    let _e41 = glt_progress;
    return mix(_e36, _e38, vec4(smoothstep(0.2f, 1f, _e41)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
