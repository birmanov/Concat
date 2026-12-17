// SPDX-License-Identifier: MIT
// PlasmaDissolve from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_scale: f32 = 3f;

const glt_smoothness: f32 = 0.1f;

const glt_flow: f32 = 1f;

const glt_edgeColor: vec3<f32> = vec3<f32>(1f, 0.45f, 0.9f);

const glt_edgeStrength: f32 = 0.6f;

const glt_PI: f32 = 3.1415927f;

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
    var a: vec4<f32>;
    var b: vec4<f32>;
    var p_4: vec2<f32>;
    var t: f32;
    var v: f32;
    var s: f32 = 0.1f;
    var threshold: f32;
    var m: f32;
    var col: vec4<f32>;
    var glow: f32;

    uv_1 = uv;
    let _e11 = uv_1;
    let _e12 = glt_getFromColor(_e11);
    a = _e12;
    let _e14 = uv_1;
    let _e15 = glt_getToColor(_e14);
    b = _e15;
    let _e17 = uv_1;
    let _e21 = glt_ratio;
    p_4 = (((((_e17 - vec2(0.5f)) * vec2<f32>(_e21, 1f)) * 3f) * 2f) * glt_PI);
    let _e37 = glt_progress;
    t = ((1f * _e37) * 0.5f);
    let _e42 = p_4;
    let _e46 = t;
    let _e49 = p_4;
    let _e53 = t;
    let _e59 = p_4;
    let _e63 = p_4;
    let _e70 = t;
    let _e76 = p_4;
    let _e102 = t;
    v = (((sin(((_e42.x * 0.6f) + _e46)) + sin(((_e49.y * 0.8f) - (_e53 * 0.8f)))) + sin(((((_e59.x * 0.5f) + (_e63.y * 0.7f)) * 0.7f) + (_e70 * 0.6f)))) + sin(((length((_e76 - vec2<f32>(2.8274336f, -1.8849558f))) * 0.9f) - (_e102 * 1.2f))));
    let _e109 = v;
    v = abs(((fract(((_e109 * 0.25f) + 0.5f)) * 2f) - 1f));
    let _e124 = s;
    let _e127 = s;
    let _e129 = glt_progress;
    threshold = mix(-(_e124), (1f + _e127), _e129);
    let _e133 = threshold;
    let _e134 = s;
    let _e136 = threshold;
    let _e137 = s;
    let _e139 = v;
    m = (1f - smoothstep((_e133 - _e134), (_e136 + _e137), _e139));
    let _e143 = a;
    let _e145 = a;
    let _e147 = (_e143.xyz * _e145.w);
    let _e148 = a;
    let _e154 = b;
    let _e156 = b;
    let _e158 = (_e154.xyz * _e156.w);
    let _e159 = b;
    let _e165 = m;
    col = mix(vec4<f32>(_e147.x, _e147.y, _e147.z, _e148.w), vec4<f32>(_e158.x, _e158.y, _e158.z, _e159.w), vec4(_e165));
    let _e169 = col;
    if (_e169.w <= 0f) {
        return vec4(0f);
    }
    let _e176 = m;
    let _e179 = m;
    glow = (((4f * _e176) * (1f - _e179)) * 0.6f);
    let _e187 = col;
    let _e189 = col;
    let _e193 = glow;
    let _e195 = ((_e187.xyz / vec3(_e189.w)) + (glt_edgeColor * _e193));
    let _e196 = col;
    return vec4<f32>(_e195.x, _e195.y, _e195.z, _e196.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
