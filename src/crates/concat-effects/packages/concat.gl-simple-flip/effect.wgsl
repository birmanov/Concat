// SPDX-License-Identifier: MIT
// SimpleFlip from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by nwoeanhinnogaehr; license: MIT. Translated from GLSL to WGSL for Concat.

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
    var q: vec2<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;

    uv_1 = uv;
    let _e5 = uv_1;
    q = _e5;
    let _e8 = uv_1;
    let _e12 = glt_progress;
    uv_1.x = ((((_e8.x - 0.5f) / abs((_e12 - 0.5f))) * 0.5f) + 0.5f);
    let _e21 = uv_1;
    let _e22 = glt_getFromColor(_e21);
    a = _e22;
    let _e24 = uv_1;
    let _e25 = glt_getToColor(_e24);
    b = _e25;
    let _e27 = a;
    let _e28 = b;
    let _e30 = glt_progress;
    let _e34 = q;
    let _e39 = glt_progress;
    return (mix(_e27, _e28, vec4(step(0.5f, _e30))) * step(abs((_e34.x - 0.5f)), abs((_e39 - 0.5f))));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
