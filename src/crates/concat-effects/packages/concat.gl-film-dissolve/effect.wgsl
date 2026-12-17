// SPDX-License-Identifier: MIT
// FilmDissolve from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_overlap: f32 = 0.25f;

const glt_smoothness: f32 = 0.5f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_toLinear(c: vec3<f32>) -> vec3<f32> {
    var c_1: vec3<f32>;
    var lo: vec3<f32>;
    var hi: vec3<f32>;

    c_1 = c;
    let _e7 = c_1;
    lo = (_e7 / vec3(12.92f));
    let _e12 = c_1;
    hi = pow(((_e12 + vec3(0.055f)) / vec3(1.055f)), vec3(2.4f));
    let _e23 = lo;
    let _e24 = hi;
    let _e25 = c_1;
    return mix(_e23, _e24, select(vec3(0f), vec3(1f), (_e25 > vec3(0.04045f))));
}

fn glt_toSrgb(c_2: vec3<f32>) -> vec3<f32> {
    var c_3: vec3<f32>;
    var lo_1: vec3<f32>;
    var hi_1: vec3<f32>;

    c_3 = c_2;
    let _e7 = c_3;
    lo_1 = (_e7 * 12.92f);
    let _e12 = c_3;
    hi_1 = ((1.055f * pow(_e12, vec3(0.41666666f))) - vec3(0.055f));
    let _e23 = lo_1;
    let _e24 = hi_1;
    let _e25 = c_3;
    return mix(_e23, _e24, select(vec3(0f), vec3(1f), (_e25 > vec3(0.0031308f))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var t: f32;
    var la: vec3<f32>;
    var lb: vec3<f32>;
    var base: vec3<f32>;
    var alpha: f32;
    var extra: f32;
    var excess: vec3<f32>;
    var room: vec3<f32>;
    var color: vec3<f32>;

    uv_1 = uv;
    let _e7 = uv_1;
    let _e8 = glt_getFromColor(_e7);
    a = _e8;
    let _e10 = uv_1;
    let _e11 = glt_getToColor(_e10);
    b = _e11;
    let _e13 = glt_progress;
    let _e16 = glt_progress;
    t = mix(_e13, smoothstep(0f, 1f, _e16), glt_smoothness);
    let _e20 = a;
    let _e27 = glt_toLinear(clamp(_e20.xyz, vec3(0f), vec3(1f)));
    let _e28 = a;
    la = (_e27 * _e28.w);
    let _e32 = b;
    let _e39 = glt_toLinear(clamp(_e32.xyz, vec3(0f), vec3(1f)));
    let _e40 = b;
    lb = (_e39 * _e40.w);
    let _e44 = la;
    let _e45 = lb;
    let _e46 = t;
    base = mix(_e44, _e45, vec3(_e46));
    let _e50 = a;
    let _e52 = b;
    let _e54 = t;
    alpha = mix(_e50.w, _e52.w, _e54);
    let _e57 = t;
    let _e59 = t;
    extra = (glt_overlap * min(_e57, (1f - _e59)));
    let _e64 = extra;
    let _e65 = la;
    let _e66 = lb;
    excess = (_e64 * (_e65 + _e66));
    let _e70 = alpha;
    let _e72 = base;
    room = max((vec3(_e70) - _e72), vec3(0.00001f));
    let _e78 = base;
    let _e79 = room;
    let _e81 = excess;
    let _e83 = room;
    color = (_e78 + (_e79 * (vec3(1f) - exp((-(_e81) / _e83)))));
    let _e91 = alpha;
    if (_e91 <= 0f) {
        return vec4(0f);
    }
    let _e96 = color;
    let _e97 = alpha;
    let _e105 = glt_toSrgb(clamp((_e96 / vec3(_e97)), vec3(0f), vec3(1f)));
    let _e106 = alpha;
    return vec4<f32>(_e105.x, _e105.y, _e105.z, _e106);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
