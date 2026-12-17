// SPDX-License-Identifier: MIT
// Directional from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Gaëtan Renaudeau; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: vec2<f32> = vec2<f32>(0f, 1f);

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
    var f: vec2<f32>;

    uv_1 = uv;
    let _e6 = uv_1;
    let _e7 = glt_progress;
    p_4 = (_e6 + (_e7 * vec2<f32>(0f, 1f)));
    let _e18 = p_4;
    f = fract(_e18);
    let _e21 = f;
    let _e22 = glt_getToColor(_e21);
    let _e23 = f;
    let _e24 = glt_getFromColor(_e23);
    let _e26 = p_4;
    let _e29 = p_4;
    let _e35 = p_4;
    let _e39 = p_4;
    return mix(_e22, _e24, vec4((((step(0f, _e26.y) * step(_e29.y, 1f)) * step(0f, _e35.x)) * step(_e39.x, 1f))));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
