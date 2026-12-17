// SPDX-License-Identifier: MIT
// Wind from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_size: f32 = 0.2f;

const glt_reversed: bool = false;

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

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var local: f32;
    var x: f32;
    var r: f32;
    var m: f32;

    uv_1 = uv;
    if glt_reversed {
        let _e8 = uv_1;
        local = (1f - _e8.x);
    } else {
        let _e11 = uv_1;
        local = _e11.x;
    }
    let _e14 = local;
    x = _e14;
    let _e17 = uv_1;
    let _e21 = glt_rand(vec2<f32>(0f, _e17.y));
    r = _e21;
    let _e26 = x;
    let _e31 = r;
    let _e34 = glt_progress;
    m = smoothstep(0f, -0.2f, (((_e26 * 0.8f) + (glt_size * _e31)) - (_e34 * 1.2f)));
    let _e42 = uv_1;
    let _e43 = glt_getFromColor(_e42);
    let _e44 = uv_1;
    let _e45 = glt_getToColor(_e44);
    let _e46 = m;
    return mix(_e43, _e45, vec4(_e46));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
