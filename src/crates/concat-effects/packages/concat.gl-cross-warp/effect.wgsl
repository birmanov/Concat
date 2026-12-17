// SPDX-License-Identifier: MIT
// CrossWarp from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Eke Péter <peterekepeter@gmail.com>; license: MIT. Translated from GLSL to WGSL for Concat.

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_transition(p_4: vec2<f32>) -> vec4<f32> {
    var p_5: vec2<f32>;
    var x: f32;

    p_5 = p_4;
    let _e5 = glt_progress;
    x = _e5;
    let _e9 = x;
    let _e12 = p_5;
    x = smoothstep(0f, 1f, (((_e9 * 2f) + _e12.x) - 1f));
    let _e18 = p_5;
    let _e23 = x;
    let _e29 = glt_getFromColor((((_e18 - vec2(0.5f)) * (1f - _e23)) + vec2(0.5f)));
    let _e30 = p_5;
    let _e34 = x;
    let _e39 = glt_getToColor((((_e30 - vec2(0.5f)) * _e34) + vec2(0.5f)));
    let _e40 = x;
    return mix(_e29, _e39, vec4(_e40));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
