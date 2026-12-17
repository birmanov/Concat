// SPDX-License-Identifier: MIT
// SpotlightWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_center: vec2<f32> = vec2<f32>(0.5f, 0.5f);

const glt_size: f32 = 0.3f;

const glt_darkness: f32 = 0.85f;

const glt_warmth: vec3<f32> = vec3<f32>(1f, 0.93f, 0.8f);

const glt_FLAT: f32 = 0.72f;

const glt_LIT: f32 = 0.74f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_path(t: f32, c: vec2<f32>) -> vec2<f32> {
    var t_1: f32;
    var c_1: vec2<f32>;
    var a: vec2<f32> = vec2<f32>(0.08f, 0.3f);
    var b: vec2<f32> = vec2<f32>(0.35f, 1.15f);
    var d: vec2<f32> = vec2<f32>(1.05f, 0.95f);
    var s: f32;

    t_1 = t;
    c_1 = c;
    let _e26 = t_1;
    s = (1f - _e26);
    let _e29 = s;
    let _e30 = s;
    let _e32 = s;
    let _e34 = a;
    let _e37 = s;
    let _e39 = s;
    let _e41 = t_1;
    let _e43 = b;
    let _e47 = s;
    let _e49 = t_1;
    let _e51 = t_1;
    let _e53 = d;
    let _e56 = t_1;
    let _e57 = t_1;
    let _e59 = t_1;
    let _e61 = c_1;
    return ((((((_e29 * _e30) * _e32) * _e34) + ((((3f * _e37) * _e39) * _e41) * _e43)) + ((((3f * _e47) * _e49) * _e51) * _e53)) + (((_e56 * _e57) * _e59) * _e61));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var asp: vec2<f32>;
    var p_4: f32;
    var t_2: f32;
    var c_2: vec2<f32>;
    var far: vec2<f32>;
    var full: f32;
    var g: f32;
    var radius: f32;
    var q: vec2<f32>;
    var r: f32;
    var core: f32;
    var ring: f32;
    var spot: f32;
    var s_1: f32;
    var light: vec3<f32>;
    var lit: f32;
    var col: vec4<f32>;

    uv_1 = uv;
    let _e11 = glt_ratio;
    asp = vec2<f32>(_e11, 1f);
    let _e15 = glt_progress;
    p_4 = _e15;
    let _e17 = p_4;
    t_2 = clamp((_e17 / 0.5f), 0f, 1f);
    let _e24 = t_2;
    let _e25 = t_2;
    let _e29 = t_2;
    t_2 = ((_e24 * _e25) * (3f - (2f * _e29)));
    let _e33 = t_2;
    let _e34 = glt_path(_e33, glt_center);
    c_2 = _e34;
    let _e54 = asp;
    far = (vec2<f32>(0.5f, 0.5f) * _e54);
    let _e57 = far;
    let _e59 = far;
    full = (length(vec2<f32>(_e57.x, (_e59.y / glt_FLAT))) / glt_LIT);
    let _e68 = p_4;
    g = smoothstep(0.44f, 1f, _e68);
    let _e74 = full;
    let _e75 = g;
    let _e78 = g;
    radius = mix(0.15f, _e74, (_e75 * (0.3f + (0.7f * _e78))));
    let _e84 = uv_1;
    let _e85 = c_2;
    let _e87 = asp;
    q = ((_e84 - _e85) * _e87);
    let _e90 = q;
    let _e92 = q;
    let _e97 = radius;
    r = (length(vec2<f32>(_e90.x, (_e92.y / glt_FLAT))) / _e97);
    let _e103 = r;
    core = (1f - smoothstep(0.72f, 1.08f, _e103));
    let _e107 = r;
    ring = ((_e107 - 0.9f) / 0.09f);
    let _e113 = core;
    let _e116 = r;
    let _e118 = r;
    let _e126 = r;
    let _e132 = ring;
    let _e134 = ring;
    spot = (max((_e113 * (1f - ((0.1f * _e116) * _e118))), (0.12f * (1f - smoothstep(0.9f, 2.4f, _e126)))) + (0.16f * exp((-(_e132) * _e134))));
    let _e142 = p_4;
    let _e148 = p_4;
    s_1 = ((glt_darkness * smoothstep(0f, 0.18f, _e142)) * (1f - smoothstep(0.72f, 1f, _e148)));
    let _e154 = s_1;
    let _e156 = s_1;
    let _e157 = spot;
    light = (vec3((1f - _e154)) + ((_e156 * _e157) * glt_warmth));
    let _e165 = p_4;
    let _e169 = r;
    lit = (smoothstep(0.42f, 0.58f, _e165) * (1f - smoothstep(glt_LIT, 1f, _e169)));
    let _e174 = uv_1;
    let _e175 = glt_getFromColor(_e174);
    let _e176 = uv_1;
    let _e177 = glt_getToColor(_e176);
    let _e178 = lit;
    col = mix(_e175, _e177, vec4(_e178));
    let _e182 = col;
    let _e184 = light;
    let _e185 = (_e182.xyz * _e184);
    let _e186 = col;
    return vec4<f32>(_e185.x, _e185.y, _e185.z, _e186.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
