// SPDX-License-Identifier: MIT
// RadialWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Xaychru; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_smoothness: f32 = 1f;

const glt_PI: f32 = 3.1415927f;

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
    var rp: vec2<f32>;

    p_5 = p_4;
    let _e7 = p_5;
    rp = ((_e7 * 2f) - vec2(1f));
    let _e14 = p_5;
    let _e15 = glt_getToColor(_e14);
    let _e16 = p_5;
    let _e17 = glt_getFromColor(_e16);
    let _e19 = rp;
    let _e21 = rp;
    let _e26 = glt_progress;
    return mix(_e15, _e17, vec4(smoothstep(0f, glt_smoothness, (((atan2(_e19.y, _e21.x) + glt_PI) + glt_smoothness) - (_e26 * 7.2831855f)))));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
