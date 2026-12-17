// SPDX-License-Identifier: MIT
// ZoomInOut from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by OllyOllyOlly; license: MIT. Translated from GLSL to WGSL for Concat.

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
    let _e8 = uv_1;
    let _e13 = amount_1;
    return (vec2(0.5f) + ((_e8 - vec2(0.5f)) * (1f - _e13)));
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var zoomFrom: f32;
    var zoomTo: f32;
    var crossfade: f32;

    uv_3 = uv_2;
    let _e7 = glt_progress;
    zoomFrom = smoothstep(0f, 1f, (_e7 * 2f));
    let _e15 = glt_progress;
    zoomTo = smoothstep(0f, 1f, ((1f - _e15) * 2f));
    let _e23 = glt_progress;
    crossfade = smoothstep(0.4f, 0.6f, _e23);
    let _e26 = uv_3;
    let _e27 = zoomFrom;
    let _e28 = glt_zoom(_e26, _e27);
    let _e29 = glt_getFromColor(_e28);
    let _e30 = uv_3;
    let _e31 = zoomTo;
    let _e32 = glt_zoom(_e30, _e31);
    let _e33 = glt_getToColor(_e32);
    let _e34 = crossfade;
    return mix(_e29, _e33, vec4(_e34));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
