// SPDX-License-Identifier: MIT
// Fisheye from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_strength: f32 = 0.8f;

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
    var h: f32;
    var k: f32;
    var aspect: vec2<f32>;
    var c: vec2<f32>;
    var r: f32;
    var q: vec2<f32>;

    uv_1 = uv;
    let _e10 = glt_progress;
    h = smoothstep(0f, 1f, (1f - abs(((2f * _e10) - 1f))));
    let _e24 = h;
    k = (1f - pow(0.19999999f, _e24));
    let _e28 = glt_ratio;
    aspect = vec2<f32>(_e28, 1f);
    let _e32 = uv_1;
    let _e36 = aspect;
    c = ((_e32 - vec2(0.5f)) * _e36);
    let _e39 = c;
    let _e42 = aspect;
    r = (length(_e39) / length((0.5f * _e42)));
    let _e48 = uv_1;
    let _e53 = k;
    let _e55 = k;
    let _e56 = r;
    let _e58 = r;
    q = (vec2(0.5f) + ((_e48 - vec2(0.5f)) * ((1f - _e53) + ((_e55 * _e56) * _e58))));
    let _e65 = q;
    let _e66 = glt_getFromColor(_e65);
    let _e67 = q;
    let _e68 = glt_getToColor(_e67);
    let _e71 = glt_progress;
    return mix(_e66, _e68, vec4(smoothstep(0.38f, 0.62f, _e71)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
