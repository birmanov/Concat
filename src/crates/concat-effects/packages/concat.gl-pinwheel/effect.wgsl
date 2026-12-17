// SPDX-License-Identifier: MIT
// Pinwheel from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Mr Speaker; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_speed: f32 = 2f;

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
    var circPos: f32;
    var modPos: f32;
    var signed: f32;

    uv_1 = uv;
    let _e6 = uv_1;
    p_4 = (_e6.xy / vec2(1f));
    let _e13 = p_4;
    let _e17 = p_4;
    let _e22 = glt_progress;
    circPos = (atan2((_e13.y - 0.5f), (_e17.x - 0.5f)) + (_e22 * glt_speed));
    let _e26 = circPos;
    modPos = (_e26 - (floor((_e26 / 0.785375f)) * 0.785375f));
    let _e35 = glt_progress;
    let _e44 = modPos;
    signed = sign((((_e35 * 0.795375f) - 0.01f) - _e44));
    let _e48 = p_4;
    let _e49 = glt_getToColor(_e48);
    let _e50 = p_4;
    let _e51 = glt_getFromColor(_e50);
    let _e52 = signed;
    return mix(_e49, _e51, vec4(step(_e52, 0.5f)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
