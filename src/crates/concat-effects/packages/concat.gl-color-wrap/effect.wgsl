// SPDX-License-Identifier: MIT
// ColorWrap from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Yoni Maltsman @friendlyspinach; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_r_strength: f32 = 1f;

const glt_g_strength: f32 = 1f;

const glt_b_strength: f32 = 1f;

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
    var from_: vec4<f32>;
    var to: vec4<f32>;
    var c: vec3<f32>;

    uv_1 = uv;
    let _e8 = uv_1;
    let _e9 = glt_getFromColor(_e8);
    from_ = _e9;
    let _e11 = uv_1;
    let _e12 = glt_getToColor(_e11);
    to = _e12;
    let _e14 = from_;
    let _e20 = glt_progress;
    c = (_e14.xyz + (vec3<f32>(1f, 1f, 1f) * _e20));
    let _e24 = from_;
    let _e26 = from_;
    let _e28 = c;
    let _e30 = vec3(1f);
    let _e37 = glt_progress;
    let _e40 = mix(_e26.xyz, (_e28 - (floor((_e28 / _e30)) * _e30)), vec3(smoothstep(0f, 0.1f, _e37)));
    from_.x = _e40.x;
    from_.y = _e40.y;
    from_.z = _e40.z;
    let _e47 = from_;
    let _e48 = to;
    let _e49 = glt_progress;
    return mix(_e47, _e48, vec4(_e49));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
