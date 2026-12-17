// SPDX-License-Identifier: MIT
// LeafWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by @Flexi23; license: MIT. Translated from GLSL to WGSL for Concat.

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
    var leaf_uv: vec2<f32>;
    var r: f32 = 0.18f;
    var o: f32;

    uv_1 = uv;
    let _e5 = uv_1;
    let _e12 = glt_progress;
    leaf_uv = (((_e5 - vec2(0.5f)) / vec2(10f)) / vec2(max(pow(_e12, 3.5f), 0.000001f)));
    let _e21 = leaf_uv;
    leaf_uv.y = (_e21.y + 0.35f);
    let _e27 = leaf_uv;
    let _e29 = leaf_uv;
    o = atan2(_e27.y, _e29.x);
    let _e33 = uv_1;
    let _e34 = glt_getFromColor(_e33);
    let _e35 = uv_1;
    let _e36 = glt_getToColor(_e35);
    let _e39 = leaf_uv;
    let _e42 = r;
    let _e44 = o;
    let _e51 = o;
    let _e60 = o;
    let _e69 = o;
    return mix(_e34, _e36, vec4((1f - step(((1f - length(_e39)) + ((((_e42 * (1f + sin(_e44))) * (1f + (0.9f * cos((8f * _e51))))) * (1f + (0.1f * cos((24f * _e60))))) * (0.9f + (0.05f * cos((200f * _e69)))))), 1f))));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
