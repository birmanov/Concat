// SPDX-License-Identifier: MIT
// WindowSlices from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_count: f32 = 10f;

const glt_smoothness: f32 = 0.5f;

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
    var pr: f32;
    var s: f32;

    p_5 = p_4;
    let _e10 = p_5;
    let _e12 = glt_progress;
    pr = smoothstep(-0.5f, 0f, (_e10.x - (_e12 * 1.5f)));
    let _e20 = pr;
    let _e21 = p_5;
    s = step(_e20, fract((glt_count * _e21.x)));
    let _e27 = p_5;
    let _e28 = glt_getFromColor(_e27);
    let _e29 = p_5;
    let _e30 = glt_getToColor(_e29);
    let _e31 = s;
    return mix(_e28, _e30, vec4(_e31));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
