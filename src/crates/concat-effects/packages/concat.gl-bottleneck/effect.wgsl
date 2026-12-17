// SPDX-License-Identifier: MIT
// Bottleneck from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_depth: f32 = 0.88f;

const glt_neck: f32 = 0.2f;

const glt_background: vec4<f32> = vec4<f32>(0.09f, 0.09f, 0.11f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_mirrorUv(uv: vec2<f32>) -> vec2<f32> {
    var uv_1: vec2<f32>;

    uv_1 = uv;
    let _e10 = uv_1;
    let _e12 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e10 - (floor((_e10 / _e12)) * _e12)))));
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var t: f32;
    var nk: f32 = 0.2f;
    var e: f32;
    var margin: f32;
    var dy: f32;
    var env: f32;
    var pinch: f32;
    var w: f32;
    var x: f32;
    var q: vec2<f32>;
    var c: vec4<f32>;
    var across: f32;
    var sx: f32;
    var inside: f32;
    var bg: vec4<f32> = glt_background;

    uv_3 = uv_2;
    let _e8 = glt_progress;
    t = _e8;
    let _e15 = t;
    let _e16 = t;
    let _e17 = t;
    let _e21 = t;
    e = mix(_e15, ((_e16 * _e17) * (3f - (2f * _e21))), 0.6f);
    let _e29 = nk;
    margin = (0.6f * _e29);
    let _e32 = uv_3;
    let _e35 = margin;
    let _e37 = margin;
    let _e39 = e;
    let _e42 = nk;
    dy = ((_e32.y - mix((1f + _e35), -(_e37), _e39)) / _e42);
    let _e47 = t;
    let _e52 = t;
    env = (smoothstep(0f, 0.25f, _e47) * (1f - smoothstep(0.75f, 1f, _e52)));
    let _e61 = env;
    let _e63 = dy;
    let _e65 = dy;
    pinch = ((0.88f * _e61) * exp((-(_e63) * _e65)));
    let _e71 = pinch;
    w = (1f - _e71);
    let _e74 = uv_3;
    let _e78 = w;
    x = ((_e74.x - 0.5f) / _e78);
    let _e81 = x;
    let _e84 = uv_3;
    let _e87 = nk;
    let _e89 = dy;
    let _e91 = pinch;
    let _e95 = glt_mirrorUv(vec2<f32>((_e81 + 0.5f), (_e84.y + (((0.25f * _e87) * _e89) * _e91))));
    q = _e95;
    let _e97 = q;
    let _e98 = glt_getFromColor(_e97);
    let _e99 = q;
    let _e100 = glt_getToColor(_e99);
    let _e104 = dy;
    c = mix(_e98, _e100, vec4(smoothstep(-0.15f, 0.15f, _e104)));
    let _e111 = x;
    let _e113 = x;
    across = sqrt(max((1f - ((4f * _e111) * _e113)), 0f));
    let _e120 = x;
    let _e125 = w;
    sx = ((_e120 + 0.17f) / max(0.07f, (0.004f / _e125)));
    let _e130 = c;
    let _e132 = c;
    let _e137 = across;
    let _e140 = pinch;
    let _e144 = pinch;
    let _e146 = sx;
    let _e148 = sx;
    let _e153 = ((_e132.xyz * mix(1f, (0.35f + (0.65f * _e137)), _e140)) + vec3(((0.3f * _e144) * exp((-(_e146) * _e148)))));
    c.x = _e153.x;
    c.y = _e153.y;
    c.z = _e153.z;
    let _e164 = w;
    let _e167 = x;
    inside = (1f - smoothstep(0.5f, (0.5f + (0.003f / _e164)), abs(_e167)));
    let _e173 = bg;
    let _e175 = bg;
    let _e179 = uv_3;
    let _e185 = w;
    let _e194 = (_e175.xyz * mix(0.55f, 1f, clamp(((abs((_e179.x - 0.5f)) - (0.5f * _e185)) / 0.06f), 0f, 1f)));
    bg.x = _e194.x;
    bg.y = _e194.y;
    bg.z = _e194.z;
    let _e201 = bg;
    let _e202 = c;
    let _e203 = inside;
    return mix(_e201, _e202, vec4(_e203));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
