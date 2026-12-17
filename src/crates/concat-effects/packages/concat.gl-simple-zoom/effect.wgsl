// SPDX-License-Identifier: MIT
// SimpleZoom from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by 0gust1; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_zoom_quickness: f32 = 0.8f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_zoom(uv: vec2<f32>, amount: f32) -> vec2<f32> {
    var uv_1: vec2<f32>;
    var amount_1: f32;

    uv_1 = uv;
    amount_1 = amount;
    let _e9 = uv_1;
    let _e14 = amount_1;
    return (vec2(0.5f) + ((_e9 - vec2(0.5f)) * (1f - _e14)));
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var nQuick: f32 = 0.8f;

    uv_3 = uv_2;
    let _e11 = uv_3;
    let _e13 = nQuick;
    let _e14 = glt_progress;
    let _e16 = glt_zoom(_e11, smoothstep(0f, _e13, _e14));
    let _e17 = glt_getFromColor(_e16);
    let _e18 = uv_3;
    let _e19 = glt_getToColor(_e18);
    let _e20 = nQuick;
    let _e24 = glt_progress;
    return mix(_e17, _e19, vec4(smoothstep((_e20 - 0.2f), 1f, _e24)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
