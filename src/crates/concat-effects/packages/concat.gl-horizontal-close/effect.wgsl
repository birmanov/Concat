// SPDX-License-Identifier: MIT
// HorizontalClose from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by martiniti; license: MIT. Translated from GLSL to WGSL for Concat.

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
    var s: f32;

    uv_1 = uv;
    let _e6 = uv_1;
    let _e10 = glt_progress;
    let _e17 = glt_progress;
    s = ((2f - abs(((_e6.y - 0.5f) / (_e10 - 1f)))) - (2f * _e17));
    let _e21 = uv_1;
    let _e22 = glt_getFromColor(_e21);
    let _e23 = uv_1;
    let _e24 = glt_getToColor(_e23);
    let _e27 = s;
    return mix(_e22, _e24, vec4(smoothstep(0.5f, 0f, _e27)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
