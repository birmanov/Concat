// SPDX-License-Identifier: MIT
// PixelStretch from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: vec2<f32> = vec2<f32>(1f, 0f);

const glt_stretch: f32 = 0.45f;

const glt_chroma: f32 = 0.5f;

const glt_softness: f32 = 0.03f;

const glt_jitter: f32 = 0.5f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(n: f32) -> f32 {
    var n_1: f32;

    n_1 = n;
    let _e10 = n_1;
    n_1 = fract((_e10 * 0.1031f));
    let _e14 = n_1;
    let _e15 = n_1;
    n_1 = (_e14 * (_e15 + 33.33f));
    let _e19 = n_1;
    let _e20 = n_1;
    let _e21 = n_1;
    n_1 = (_e19 * (_e20 + _e21));
    let _e24 = n_1;
    return fract(_e24);
}

fn glt_smax(x: f32, y: f32, k: f32) -> f32 {
    var x_1: f32;
    var y_1: f32;
    var k_1: f32;
    var h: f32;

    x_1 = x;
    y_1 = y;
    k_1 = k;
    let _e14 = k_1;
    let _e15 = x_1;
    let _e16 = y_1;
    let _e22 = k_1;
    h = (max((_e14 - abs((_e15 - _e16))), 0f) / _e22);
    let _e25 = x_1;
    let _e26 = y_1;
    let _e28 = h;
    let _e29 = h;
    let _e31 = k_1;
    return (max(_e25, _e26) + (((_e28 * _e29) * _e31) * 0.25f));
}

fn glt_at(uv: vec2<f32>, s0_: f32, s: f32, d: vec2<f32>, ext: f32) -> vec2<f32> {
    var uv_1: vec2<f32>;
    var s0_1: f32;
    var s_1: f32;
    var d_1: vec2<f32>;
    var ext_1: f32;

    uv_1 = uv;
    s0_1 = s0_;
    s_1 = s;
    d_1 = d;
    ext_1 = ext;
    let _e18 = uv_1;
    let _e19 = d_1;
    let _e20 = s_1;
    let _e21 = s0_1;
    let _e24 = ext_1;
    return clamp((_e18 + ((_e19 * (_e20 - _e21)) * _e24)), vec2(0f), vec2(1f));
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var d_2: vec2<f32> = vec2<f32>(1f, 0f);
    var ext_2: f32;
    var s_2: f32;
    var n_2: vec2<f32>;
    var t: f32;
    var row: f32;
    var clump: f32;
    var rnd: f32;
    var p_4: f32;
    var k_2: f32 = 0.0301f;
    var margin: f32;
    var a: f32;
    var h_1: f32;
    var len: f32;
    var split: f32;
    var fr: vec4<f32>;
    var fg: vec4<f32>;
    var fb: vec4<f32>;
    var streak: vec4<f32>;
    var behind: f32;
    var w: f32;

    uv_3 = uv_2;
    let _e26 = d_2;
    let _e29 = d_2;
    ext_2 = (abs(_e26.x) + abs(_e29.y));
    let _e35 = uv_3;
    let _e39 = d_2;
    let _e41 = ext_2;
    s_2 = (0.5f + (dot((_e35 - vec2(0.5f)), _e39) / _e41));
    let _e45 = d_2;
    let _e48 = d_2;
    n_2 = vec2<f32>(-(_e45.y), _e48.x);
    let _e52 = uv_3;
    let _e56 = glt_ratio;
    let _e60 = n_2;
    t = dot(((_e52 - vec2(0.5f)) * vec2<f32>(_e56, 1f)), _e60);
    let _e63 = t;
    row = floor((_e63 * 540f));
    let _e68 = t;
    clump = floor((_e68 * 60f));
    let _e74 = row;
    let _e77 = glt_hash((_e74 + 17f));
    let _e80 = clump;
    let _e83 = glt_hash((_e80 + 311f));
    rnd = ((0.6f * _e77) + (0.4f * _e83));
    let _e87 = glt_progress;
    p_4 = _e87;
    let _e93 = k_2;
    margin = (_e93 + 0.002f);
    let _e97 = margin;
    let _e100 = margin;
    let _e102 = p_4;
    let _e103 = p_4;
    let _e104 = p_4;
    let _e108 = p_4;
    a = mix(-(_e97), (1f + _e100), mix(_e102, ((_e103 * _e104) * (3f - (2f * _e108))), 0.5f));
    let _e117 = a;
    let _e120 = a;
    h_1 = clamp(((4f * _e117) * (1f - _e120)), 0f, 1f);
    let _e127 = h_1;
    let _e133 = rnd;
    len = ((glt_stretch * _e127) * (1f - (0.3f * _e133)));
    let _e141 = h_1;
    split = (0.01f * _e141);
    let _e144 = uv_3;
    let _e145 = s_2;
    let _e146 = s_2;
    let _e147 = a;
    let _e148 = split;
    let _e150 = k_2;
    let _e151 = glt_smax(_e146, (_e147 + _e148), _e150);
    let _e152 = d_2;
    let _e153 = ext_2;
    let _e154 = glt_at(_e144, _e145, _e151, _e152, _e153);
    let _e155 = glt_getFromColor(_e154);
    fr = _e155;
    let _e157 = uv_3;
    let _e158 = s_2;
    let _e159 = s_2;
    let _e160 = a;
    let _e161 = k_2;
    let _e162 = glt_smax(_e159, _e160, _e161);
    let _e163 = d_2;
    let _e164 = ext_2;
    let _e165 = glt_at(_e157, _e158, _e162, _e163, _e164);
    let _e166 = glt_getFromColor(_e165);
    fg = _e166;
    let _e168 = uv_3;
    let _e169 = s_2;
    let _e170 = s_2;
    let _e171 = a;
    let _e172 = split;
    let _e174 = k_2;
    let _e175 = glt_smax(_e170, (_e171 - _e172), _e174);
    let _e176 = d_2;
    let _e177 = ext_2;
    let _e178 = glt_at(_e168, _e169, _e175, _e176, _e177);
    let _e179 = glt_getFromColor(_e178);
    fb = _e179;
    let _e181 = fr;
    let _e183 = fg;
    let _e185 = fb;
    let _e187 = fg;
    streak = vec4<f32>(_e181.x, _e183.y, _e185.z, _e187.w);
    let _e191 = s_2;
    let _e192 = a;
    behind = step(_e191, _e192);
    let _e195 = streak;
    let _e197 = streak;
    let _e203 = h_1;
    let _e205 = row;
    let _e210 = glt_hash(((_e205 * 3f) + 5f));
    let _e214 = behind;
    let _e217 = (_e197.xyz * (1f + (((0.03f * _e203) * (_e210 - 0.5f)) * _e214)));
    streak.x = _e217.x;
    streak.y = _e217.y;
    streak.z = _e217.z;
    let _e224 = len;
    let _e225 = k_2;
    let _e227 = len;
    let _e228 = k_2;
    let _e230 = a;
    let _e231 = s_2;
    w = smoothstep((_e224 - _e225), (_e227 + _e228), (_e230 - _e231));
    let _e235 = streak;
    let _e236 = uv_3;
    let _e237 = glt_getToColor(_e236);
    let _e238 = w;
    return mix(_e235, _e237, vec4(_e238));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
