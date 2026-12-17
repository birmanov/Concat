// SPDX-License-Identifier: MIT
// DuotoneFade from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_shadowInk: vec4<f32> = vec4<f32>(0.11f, 0.09f, 0.46f, 1f);

const glt_highlightInk: vec4<f32> = vec4<f32>(1f, 0.45f, 0.62f, 1f);

const glt_contrast: f32 = 0.6f;

const glt_grain: f32 = 0.4f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_dfHash(v: vec2<f32>) -> f32 {
    var v_1: vec2<f32>;
    var v3_: vec3<f32>;

    v_1 = v;
    let _e9 = v_1;
    v3_ = fract((vec3<f32>(_e9.xyx) * 0.1031f));
    let _e16 = v3_;
    let _e17 = v3_;
    let _e18 = v3_;
    v3_ = (_e16 + vec3(dot(_e17, (_e18.yzx + vec3(33.33f)))));
    let _e26 = v3_;
    let _e28 = v3_;
    let _e31 = v3_;
    return fract(((_e26.x + _e28.y) * _e31.z));
}

fn glt_dfLuma(c: vec4<f32>) -> f32 {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e9 = c_1;
    return clamp(dot(_e9.xyz, vec3<f32>(0.299f, 0.587f, 0.114f)), 0f, 1f);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var la: f32;
    var lb: f32;
    var q: vec2<f32>;
    var g: f32;
    var inks: f32;
    var lift: f32;
    var amount: f32;
    var x: f32;
    var t: f32;
    var s: f32;
    var c_2: f32 = 0.24000001f;
    var tone: f32;
    var ink: vec4<f32>;
    var base: vec4<f32>;

    uv_1 = uv;
    let _e9 = uv_1;
    let _e10 = glt_getFromColor(_e9);
    a = _e10;
    let _e12 = uv_1;
    let _e13 = glt_getToColor(_e12);
    b = _e13;
    let _e15 = a;
    let _e16 = glt_dfLuma(_e15);
    la = _e16;
    let _e18 = b;
    let _e19 = glt_dfLuma(_e18);
    lb = _e19;
    let _e21 = uv_1;
    let _e24 = glt_ratio;
    let _e28 = glt_ratio;
    q = ((_e21 * 360f) * vec2<f32>(max(_e24, 1f), max((1f / _e28), 1f)));
    let _e35 = q;
    let _e37 = glt_dfHash(floor(_e35));
    g = (_e37 - 0.5f);
    let _e43 = glt_progress;
    inks = smoothstep(0f, 0.35f, _e43);
    let _e48 = glt_progress;
    lift = smoothstep(0.65f, 1f, _e48);
    let _e51 = inks;
    let _e55 = la;
    let _e62 = lift;
    let _e67 = lb;
    amount = min(clamp(((_e51 * 1.35f) - (0.35f * _e55)), 0f, 1f), clamp((((1f - _e62) * 1.35f) - (0.35f * _e67)), 0f, 1f));
    let _e75 = amount;
    let _e76 = amount;
    let _e80 = amount;
    amount = ((_e75 * _e76) * (3f - (2f * _e80)));
    let _e86 = glt_progress;
    x = ((smoothstep(0.25f, 0.75f, _e86) * 1.6f) - 0.3f);
    let _e93 = lb;
    let _e97 = g;
    t = (_e93 + (0.080000006f * _e97));
    let _e101 = t;
    let _e104 = t;
    let _e107 = x;
    s = smoothstep((_e101 - 0.15f), (_e104 + 0.15f), _e107);
    let _e114 = c_2;
    let _e118 = c_2;
    let _e120 = la;
    let _e121 = lb;
    let _e122 = s;
    let _e127 = g;
    tone = smoothstep((_e114 + 0.03f), (1.03f - _e118), (mix(_e120, _e121, _e122) + (0.032f * _e127)));
    let _e132 = tone;
    ink = mix(glt_shadowInk, glt_highlightInk, vec4(_e132));
    let _e136 = a;
    let _e138 = a;
    let _e140 = (_e136.xyz * _e138.w);
    let _e141 = a;
    let _e147 = b;
    let _e149 = b;
    let _e151 = (_e147.xyz * _e149.w);
    let _e152 = b;
    let _e158 = s;
    base = mix(vec4<f32>(_e140.x, _e140.y, _e140.z, _e141.w), vec4<f32>(_e151.x, _e151.y, _e151.z, _e152.w), vec4(_e158));
    let _e162 = base;
    if (_e162.w <= 0f) {
        return vec4(0f);
    }
    let _e168 = base;
    let _e170 = base;
    let _e174 = ink;
    let _e176 = amount;
    let _e177 = ink;
    let _e181 = mix((_e168.xyz / vec3(_e170.w)), _e174.xyz, vec3((_e176 * _e177.w)));
    let _e182 = base;
    return vec4<f32>(_e181.x, _e181.y, _e181.z, _e182.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
