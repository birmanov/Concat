// SPDX-License-Identifier: MIT
// Curdle from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_size: f32 = 4f;

const glt_whey: vec4<f32> = vec4<f32>(0.97f, 0.95f, 0.85f, 0.35f);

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
    var q: vec3<f32>;

    p_5 = p_4;
    let _e7 = p_5;
    q = fract((_e7.xyx * 0.1031f));
    let _e13 = q;
    let _e14 = q;
    let _e15 = q;
    q = (_e13 + vec3(dot(_e14, (_e15.yzx + vec3(33.33f)))));
    let _e23 = q;
    let _e25 = q;
    let _e28 = q;
    return fract(((_e23.x + _e25.y) * _e28.z));
}

fn glt_noise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e7 = p_7;
    i = floor(_e7);
    let _e10 = p_7;
    f = fract(_e10);
    let _e13 = f;
    let _e14 = f;
    let _e18 = f;
    f = ((_e13 * _e14) * (vec2(3f) - (2f * _e18)));
    let _e23 = i;
    let _e24 = glt_hash(_e23);
    let _e25 = i;
    let _e30 = glt_hash((_e25 + vec2<f32>(1f, 0f)));
    let _e31 = f;
    let _e34 = i;
    let _e39 = glt_hash((_e34 + vec2<f32>(0f, 1f)));
    let _e40 = i;
    let _e44 = glt_hash((_e40 + vec2(1f)));
    let _e45 = f;
    let _e48 = f;
    return mix(mix(_e24, _e30, _e31.x), mix(_e39, _e44, _e45.x), _e48.y);
}

fn glt_field(p_8: vec2<f32>) -> f32 {
    var p_9: vec2<f32>;

    p_9 = p_8;
    let _e8 = p_9;
    let _e9 = glt_noise(_e8);
    let _e12 = p_9;
    let _e18 = glt_noise(((_e12 * 2.7f) + vec2(5.2f)));
    return ((0.85f * _e9) + (0.15f * _e18));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t: f32;
    var p_10: vec2<f32>;
    var n: f32;
    var e: vec2<f32> = vec2<f32>(0.02f, 0f);
    var g: vec2<f32>;
    var x: f32;
    var th: f32;
    var curd: f32;
    var q_1: vec2<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;

    uv_1 = uv;
    let _e7 = glt_progress;
    t = _e7;
    let _e9 = uv_1;
    let _e11 = glt_ratio;
    let _e13 = uv_1;
    p_10 = (vec2<f32>((_e9.x * _e11), _e13.y) * glt_size);
    let _e18 = p_10;
    let _e19 = glt_field(_e18);
    n = _e19;
    let _e25 = p_10;
    let _e26 = e;
    let _e29 = glt_field((_e25 + _e26.xy));
    let _e30 = n;
    let _e32 = p_10;
    let _e33 = e;
    let _e36 = glt_field((_e32 + _e33.yx));
    let _e37 = n;
    let _e40 = e;
    g = (vec2<f32>((_e29 - _e30), (_e36 - _e37)) / vec2(_e40.x));
    let _e46 = t;
    x = ((2f * _e46) - 1f);
    let _e54 = x;
    let _e57 = x;
    let _e59 = x;
    let _e61 = x;
    th = (0.5f + (0.58f * ((0.35f * _e54) + (((0.65f * _e57) * _e59) * _e61))));
    let _e67 = th;
    let _e70 = th;
    let _e73 = n;
    curd = smoothstep((_e67 - 0.02f), (_e70 + 0.02f), _e73);
    let _e76 = uv_1;
    let _e77 = g;
    let _e82 = glt_ratio;
    let _e91 = t;
    let _e97 = th;
    q_1 = (_e76 - (((((_e77 / vec2(4f)) * vec2<f32>((1f / _e82), 1f)) * 0.1f) * smoothstep(0f, 1f, _e91)) * (1f + (3f * max(0f, (_e97 - 0.3f))))));
    let _e106 = q_1;
    let _e107 = glt_getFromColor(_e106);
    a = _e107;
    let _e109 = a;
    let _e111 = a;
    let _e115 = t;
    let _e118 = th;
    let _e121 = th;
    let _e124 = n;
    let _e129 = (_e111.xyz * (1f + ((0.25f * _e115) * (1f - smoothstep((_e118 + 0.01f), (_e121 + 0.12f), _e124)))));
    a.x = _e129.x;
    a.y = _e129.y;
    a.z = _e129.z;
    let _e136 = uv_1;
    let _e137 = glt_getToColor(_e136);
    b = _e137;
    let _e139 = b;
    let _e141 = b;
    let _e155 = t;
    let _e159 = t;
    let _e163 = mix(_e141.xyz, vec3<f32>(0.97f, 0.95f, 0.85f), vec3(((0.35f * (1f - _e155)) * (1f - _e159))));
    b.x = _e163.x;
    b.y = _e163.y;
    b.z = _e163.z;
    let _e170 = b;
    let _e171 = a;
    let _e177 = curd;
    return mix(_e170, clamp(_e171, vec4(0f), vec4(1f)), vec4(_e177));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
