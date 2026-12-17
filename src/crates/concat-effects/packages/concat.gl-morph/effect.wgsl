// SPDX-License-Identifier: MIT
// Morph from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by paniq; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_strength: f32 = 0.1f;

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
    var ca: vec4<f32>;
    var cb: vec4<f32>;
    var oa: vec2<f32>;
    var ob: vec2<f32>;
    var oc: vec2<f32>;
    var w0_: f32;
    var w1_: f32;

    p_5 = p_4;
    let _e6 = p_5;
    let _e7 = glt_getFromColor(_e6);
    ca = _e7;
    let _e9 = p_5;
    let _e10 = glt_getToColor(_e9);
    cb = _e10;
    let _e12 = ca;
    let _e14 = ca;
    oa = ((((_e12.xy + vec2(_e14.z)) * 0.5f) * 2f) - vec2(1f));
    let _e26 = cb;
    let _e28 = cb;
    ob = ((((_e26.xy + vec2(_e28.z)) * 0.5f) * 2f) - vec2(1f));
    let _e40 = oa;
    let _e41 = ob;
    oc = (mix(_e40, _e41, vec2(0.5f)) * glt_strength);
    let _e47 = glt_progress;
    w0_ = _e47;
    let _e50 = w0_;
    w1_ = (1f - _e50);
    let _e53 = p_5;
    let _e54 = oc;
    let _e55 = w0_;
    let _e58 = glt_getFromColor((_e53 + (_e54 * _e55)));
    let _e59 = p_5;
    let _e60 = oc;
    let _e61 = w1_;
    let _e64 = glt_getToColor((_e59 - (_e60 * _e61)));
    let _e65 = glt_progress;
    return mix(_e58, _e64, vec4(_e65));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
