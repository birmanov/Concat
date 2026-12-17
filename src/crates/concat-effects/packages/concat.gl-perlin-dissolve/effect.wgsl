// SPDX-License-Identifier: MIT
// PerlinDissolve from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Rich Harris; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_scale: f32 = 4f;

const glt_smoothness: f32 = 0.01f;

const glt_seed: f32 = 12.9898f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_random(co: vec2<f32>) -> f32 {
    var co_1: vec2<f32>;
    var a: f32 = glt_seed;
    var b: f32 = 78.233f;
    var c: f32 = 43758.547f;
    var dt: f32;
    var sn: f32;

    co_1 = co;
    let _e13 = co_1;
    let _e15 = a;
    let _e16 = b;
    dt = dot(_e13.xy, vec2<f32>(_e15, _e16));
    let _e20 = dt;
    sn = (_e20 - (floor((_e20 / 3.14f)) * 3.14f));
    let _e27 = sn;
    let _e29 = c;
    return fract((sin(_e27) * _e29));
}

fn glt_noise(st: vec2<f32>) -> f32 {
    var st_1: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;
    var a_1: f32;
    var b_1: f32;
    var c_1: f32;
    var d: f32;
    var u: vec2<f32>;

    st_1 = st;
    let _e8 = st_1;
    i = floor(_e8);
    let _e11 = st_1;
    f = fract(_e11);
    let _e14 = i;
    let _e15 = glt_random(_e14);
    a_1 = _e15;
    let _e17 = i;
    let _e22 = glt_random((_e17 + vec2<f32>(1f, 0f)));
    b_1 = _e22;
    let _e24 = i;
    let _e29 = glt_random((_e24 + vec2<f32>(0f, 1f)));
    c_1 = _e29;
    let _e31 = i;
    let _e36 = glt_random((_e31 + vec2<f32>(1f, 1f)));
    d = _e36;
    let _e38 = f;
    let _e39 = f;
    let _e43 = f;
    u = ((_e38 * _e39) * (vec2(3f) - (2f * _e43)));
    let _e49 = a_1;
    let _e50 = b_1;
    let _e51 = u;
    let _e54 = c_1;
    let _e55 = a_1;
    let _e57 = u;
    let _e61 = u;
    let _e66 = d;
    let _e67 = b_1;
    let _e69 = u;
    let _e72 = u;
    return ((mix(_e49, _e50, _e51.x) + (((_e54 - _e55) * _e57.y) * (1f - _e61.x))) + (((_e66 - _e67) * _e69.x) * _e72.y));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var from_: vec4<f32>;
    var to: vec4<f32>;
    var n: f32;
    var p_4: f32;
    var lower: f32;
    var higher: f32;
    var q: f32;

    uv_1 = uv;
    let _e8 = uv_1;
    let _e9 = glt_getFromColor(_e8);
    from_ = _e9;
    let _e11 = uv_1;
    let _e12 = glt_getToColor(_e11);
    to = _e12;
    let _e14 = uv_1;
    let _e16 = glt_noise((_e14 * glt_scale));
    n = _e16;
    let _e23 = glt_progress;
    p_4 = mix(-0.01f, 1.01f, _e23);
    let _e26 = p_4;
    lower = (_e26 - glt_smoothness);
    let _e29 = p_4;
    higher = (_e29 + glt_smoothness);
    let _e32 = lower;
    let _e33 = higher;
    let _e34 = n;
    q = smoothstep(_e32, _e33, _e34);
    let _e37 = from_;
    let _e38 = to;
    let _e40 = q;
    return mix(_e37, _e38, vec4((1f - _e40)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
