// SPDX-License-Identifier: MIT
// RandomSquares from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_size: vec2<i32> = vec2<i32>(10i, 10i);

const glt_smoothness: f32 = 0.5f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_rand(co: vec2<f32>) -> f32 {
    var co_1: vec2<f32>;

    co_1 = co;
    let _e7 = co_1;
    return fract((sin(dot(_e7.xy, vec2<f32>(12.9898f, 78.233f))) * 43758.547f));
}

fn glt_transition(p_4: vec2<f32>) -> vec4<f32> {
    var p_5: vec2<f32>;
    var r: f32;
    var m: f32;

    p_5 = p_4;
    let _e13 = p_5;
    let _e16 = glt_rand(floor((vec2<f32>(10f, 10f) * _e13)));
    r = _e16;
    let _e21 = r;
    let _e22 = glt_progress;
    m = smoothstep(0f, -0.5f, (_e21 - (_e22 * 1.5f)));
    let _e30 = p_5;
    let _e31 = glt_getFromColor(_e30);
    let _e32 = p_5;
    let _e33 = glt_getToColor(_e32);
    let _e34 = m;
    return mix(_e31, _e33, vec4(_e34));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
