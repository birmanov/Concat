// SPDX-License-Identifier: MIT
// DarkAdapt from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_darkness: f32 = 0.9f;

const glt_grain: f32 = 0.35f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e7 = p_5;
    p3_ = fract((vec3<f32>(_e7.xyx) * 0.1031f));
    let _e14 = p3_;
    let _e15 = p3_;
    let _e16 = p3_;
    p3_ = (_e14 + vec3(dot(_e15, (_e16.yzx + vec3(33.33f)))));
    let _e24 = p3_;
    let _e26 = p3_;
    let _e29 = p3_;
    return fract(((_e24.x + _e26.y) * _e29.z));
}

fn glt_seen(c: vec3<f32>, d: f32, rodOnly: f32, n: f32) -> vec3<f32> {
    var c_1: vec3<f32>;
    var d_1: f32;
    var rodOnly_1: f32;
    var n_1: f32;
    var cone: vec3<f32>;
    var rod: f32;
    var moon: vec3<f32>;

    c_1 = c;
    d_1 = d;
    rodOnly_1 = rodOnly;
    n_1 = n;
    let _e13 = c_1;
    let _e15 = d_1;
    cone = (_e13 * (vec3(1f) - (_e15 * vec3<f32>(0.95f, 0.55f, 0.15f))));
    let _e25 = c_1;
    rod = max(dot(_e25, vec3<f32>(-0.08f, 0.62f, 0.46f)), 0f);
    let _e39 = rod;
    let _e42 = n_1;
    moon = ((vec3<f32>(0.66f, 0.84f, 1.2f) * _e39) * (1f + _e42));
    let _e46 = cone;
    let _e47 = moon;
    let _e48 = rodOnly_1;
    return mix(_e46, _e47, vec3(_e48));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_6: f32;
    var d_2: f32;
    var rodOnly_2: f32;
    var m: f32;
    var q: vec2<f32>;
    var frame: f32;
    var n_2: f32;
    var c_2: vec4<f32>;
    var col: vec3<f32>;
    var fovea: f32;

    uv_1 = uv;
    let _e7 = glt_progress;
    p_6 = _e7;
    let _e10 = p_6;
    d_2 = (glt_darkness * sin((3.1415927f * _e10)));
    let _e17 = d_2;
    rodOnly_2 = smoothstep(0.35f, 0.85f, _e17);
    let _e22 = p_6;
    m = smoothstep(0.38f, 0.62f, _e22);
    let _e25 = uv_1;
    let _e29 = glt_ratio;
    q = ((_e25 - vec2(0.5f)) * vec2<f32>(_e29, 1f));
    let _e34 = p_6;
    frame = floor((_e34 * 48f));
    let _e39 = rodOnly_2;
    let _e41 = q;
    let _e48 = frame;
    let _e53 = glt_hash((floor(((_e41 + vec2(0.5f)) * 260f)) + vec2((_e48 * 17f))));
    n_2 = (((glt_grain * _e39) * (_e53 - 0.5f)) * 1.6f);
    let _e60 = uv_1;
    let _e61 = glt_getFromColor(_e60);
    let _e62 = uv_1;
    let _e63 = glt_getToColor(_e62);
    let _e64 = m;
    c_2 = mix(_e61, _e63, vec4(_e64));
    let _e68 = c_2;
    let _e70 = d_2;
    let _e71 = rodOnly_2;
    let _e72 = n_2;
    let _e73 = glt_seen(_e68.xyz, _e70, _e71, _e72);
    col = _e73;
    let _e77 = q;
    fovea = smoothstep(0.03f, 0.22f, length(_e77));
    let _e81 = col;
    let _e85 = fovea;
    let _e87 = rodOnly_2;
    col = (_e81 * mix(1f, mix(0.7f, 1f, _e85), _e87));
    let _e90 = col;
    let _e93 = d_2;
    let _e95 = d_2;
    col = (_e90 * (1f - ((0.2f * _e93) * _e95)));
    let _e99 = col;
    let _e104 = clamp(_e99, vec3(0f), vec3(1f));
    let _e105 = c_2;
    return vec4<f32>(_e104.x, _e104.y, _e104.z, _e105.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
