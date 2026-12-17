// SPDX-License-Identifier: MIT
// Grisaille from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_warmth: f32 = 0.7f;

const glt_brushiness: f32 = 0.6f;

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
    let _e45 = glt_hash((_e40 + vec2<f32>(1f, 1f)));
    let _e46 = f;
    let _e49 = f;
    return mix(mix(_e24, _e30, _e31.x), mix(_e39, _e45, _e46.x), _e49.y);
}

fn glt_umber(l: f32) -> vec3<f32> {
    var l_1: f32;
    var dark: vec3<f32>;
    var light: vec3<f32>;

    l_1 = l;
    dark = mix(vec3<f32>(0.12f, 0.11f, 0.1f), vec3<f32>(0.2f, 0.1f, 0.05f), vec3(0.7f));
    light = mix(vec3<f32>(0.9f, 0.89f, 0.86f), vec3<f32>(0.96f, 0.86f, 0.66f), vec3(0.7f));
    let _e31 = dark;
    let _e32 = light;
    let _e35 = l_1;
    return mix(_e31, _e32, vec3(smoothstep(0f, 1f, _e35)));
}

fn glt_brush(q: vec2<f32>, a: f32, seed: f32) -> f32 {
    var q_1: vec2<f32>;
    var a_1: f32;
    var seed_1: f32;
    var d: vec2<f32>;
    var r: vec2<f32>;
    var broad: f32;
    var streak: f32;

    q_1 = q;
    a_1 = a;
    seed_1 = seed;
    let _e11 = a_1;
    let _e13 = a_1;
    d = vec2<f32>(cos(_e11), sin(_e13));
    let _e17 = q_1;
    let _e18 = d;
    let _e20 = q_1;
    let _e21 = d;
    let _e24 = d;
    r = vec2<f32>(dot(_e17, _e18), dot(_e20, vec2<f32>(-(_e21.y), _e24.x)));
    let _e30 = r;
    let _e35 = seed_1;
    let _e38 = glt_noise(((_e30 * vec2<f32>(1.2f, 2.5f)) + vec2(_e35)));
    broad = _e38;
    let _e40 = r;
    let _e45 = seed_1;
    let _e50 = glt_noise(((_e40 * vec2<f32>(3f, 90f)) + vec2((_e45 * 3f))));
    streak = _e50;
    let _e54 = broad;
    let _e60 = streak;
    return clamp(((0.15f + (0.7f * _e54)) + (0.15f * (_e60 - 0.5f))), 0f, 1f);
}

fn glt_brushPass(order: f32, t0_: f32, dur: f32) -> f32 {
    var order_1: f32;
    var t0_1: f32;
    var dur_1: f32;

    order_1 = order;
    t0_1 = t0_;
    dur_1 = dur;
    let _e13 = glt_progress;
    let _e14 = t0_1;
    let _e16 = dur_1;
    let _e20 = order_1;
    return smoothstep(0f, 0.12f, ((((_e13 - _e14) / _e16) * 1.2f) - _e20));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var q_2: vec2<f32>;
    var a_2: vec4<f32>;
    var b: vec4<f32>;
    var lw: vec3<f32> = vec3<f32>(0.299f, 0.587f, 0.114f);
    var la: f32;
    var lb: f32;
    var wash: f32;
    var tone: f32;
    var under: vec3<f32>;
    var hb: vec3<f32>;
    var warm: f32;
    var green: f32;
    var cool: f32;
    var sum: f32;
    var g1_: f32;
    var g2_: f32;
    var g3_: f32;
    var glazed: f32;
    var col: vec3<f32>;

    uv_1 = uv;
    let _e7 = uv_1;
    let _e9 = glt_ratio;
    let _e11 = uv_1;
    q_2 = vec2<f32>((_e7.x * _e9), _e11.y);
    let _e15 = uv_1;
    let _e16 = glt_getFromColor(_e15);
    a_2 = _e16;
    let _e18 = uv_1;
    let _e19 = glt_getToColor(_e18);
    b = _e19;
    let _e26 = a_2;
    let _e28 = lw;
    la = dot(_e26.xyz, _e28);
    let _e31 = b;
    let _e33 = lw;
    lb = dot(_e31.xyz, _e33);
    let _e36 = q_2;
    let _e39 = glt_brush(_e36, 0.5f, 1f);
    let _e42 = glt_brushPass(_e39, 0.02f, 0.3f);
    wash = _e42;
    let _e44 = q_2;
    let _e48 = glt_brush(_e44, -0.4f, 7f);
    let _e51 = glt_brushPass(_e48, 0.3f, 0.28f);
    tone = _e51;
    let _e53 = la;
    let _e54 = lb;
    let _e55 = tone;
    let _e57 = glt_umber(mix(_e53, _e54, _e55));
    under = _e57;
    let _e59 = b;
    let _e61 = lb;
    hb = (_e59.xyz - vec3(_e61));
    let _e65 = hb;
    let _e67 = hb;
    let _e73 = hb;
    let _e75 = hb;
    warm = (max((_e65.x - _e67.z), 0f) + (0.5f * max((_e73.x - _e75.y), 0f)));
    let _e83 = hb;
    let _e86 = hb;
    let _e88 = hb;
    green = max((_e83.y - (0.5f * (_e86.x + _e88.z))), 0f);
    let _e96 = hb;
    let _e98 = hb;
    cool = max((_e96.z - _e98.x), 0f);
    let _e104 = warm;
    let _e105 = green;
    let _e107 = cool;
    sum = (((_e104 + _e105) + _e107) + 0.0001f);
    let _e112 = q_2;
    let _e115 = glt_brush(_e112, 0.9f, 13f);
    let _e118 = glt_brushPass(_e115, 0.56f, 0.22f);
    g1_ = _e118;
    let _e120 = q_2;
    let _e124 = glt_brush(_e120, -0.2f, 19f);
    let _e127 = glt_brushPass(_e124, 0.66f, 0.2f);
    g2_ = _e127;
    let _e129 = q_2;
    let _e132 = glt_brush(_e129, 0.3f, 29f);
    let _e135 = glt_brushPass(_e132, 0.76f, 0.2f);
    g3_ = _e135;
    let _e137 = warm;
    let _e138 = g1_;
    let _e140 = green;
    let _e141 = g2_;
    let _e144 = cool;
    let _e145 = g3_;
    let _e148 = sum;
    glazed = ((((_e137 * _e138) + (_e140 * _e141)) + (_e144 * _e145)) / _e148);
    let _e151 = glazed;
    let _e152 = g3_;
    let _e155 = glt_progress;
    glazed = mix(_e151, _e152, smoothstep(0.85f, 1f, _e155));
    let _e158 = a_2;
    let _e160 = la;
    let _e161 = glt_umber(_e160);
    let _e162 = wash;
    col = mix(_e158.xyz, _e161, vec3(_e162));
    let _e166 = col;
    let _e167 = under;
    let _e168 = tone;
    col = mix(_e166, _e167, vec3(_e168));
    let _e171 = col;
    let _e172 = b;
    let _e174 = glazed;
    col = mix(_e171, _e172.xyz, vec3(_e174));
    let _e177 = col;
    let _e178 = a_2;
    let _e180 = b;
    let _e182 = tone;
    return vec4<f32>(_e177.x, _e177.y, _e177.z, mix(_e178.w, _e180.w, _e182));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
