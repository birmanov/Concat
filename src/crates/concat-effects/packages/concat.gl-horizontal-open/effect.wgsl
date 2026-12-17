// SPDX-License-Identifier: MIT
// HorizontalOpen from gl-transitions (https://github.com/gl-transitions/gl-transitions),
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
    var regress: f32;
    var s: f32;

    uv_1 = uv;
    let _e6 = glt_progress;
    regress = (1f - _e6);
    let _e10 = uv_1;
    let _e14 = regress;
    let _e21 = regress;
    s = ((2f - abs(((_e10.y - 0.5f) / (_e14 - 1f)))) - (2f * _e21));
    let _e25 = uv_1;
    let _e26 = glt_getFromColor(_e25);
    let _e27 = uv_1;
    let _e28 = glt_getToColor(_e27);
    let _e31 = s;
    return mix(_e26, _e28, vec4(smoothstep(0f, 0.5f, _e31)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
