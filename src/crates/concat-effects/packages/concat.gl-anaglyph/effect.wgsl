// SPDX-License-Identifier: MIT
// Anaglyph from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_depth: f32 = 0.035f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_luma(c: vec3<f32>) -> f32 {
    var c_1: vec3<f32>;

    c_1 = c;
    let _e6 = c_1;
    return dot(_e6, vec3<f32>(0.299f, 0.587f, 0.114f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var look: f32;
    var d: f32;
    var l: vec2<f32>;
    var r: vec2<f32>;
    var sl: f32;
    var sr: f32;
    var L: vec4<f32>;
    var R: vec4<f32>;
    var red: f32;
    var cyan: vec3<f32>;

    uv_1 = uv;
    let _e6 = glt_progress;
    p_4 = _e6;
    let _e10 = p_4;
    let _e15 = p_4;
    look = (smoothstep(0f, 0.28f, _e10) * (1f - smoothstep(0.72f, 1f, _e15)));
    let _e20 = look;
    let _e24 = uv_1;
    let _e29 = glt_ratio;
    d = (((glt_depth * _e20) * (1.35f - (0.9f * _e24.y))) / _e29);
    let _e34 = uv_1;
    let _e35 = d;
    l = (vec2(1f) - abs((vec2(1f) - abs((_e34 + vec2<f32>(_e35, 0f))))));
    let _e48 = uv_1;
    let _e49 = d;
    r = (vec2(1f) - abs((vec2(1f) - abs((_e48 - vec2<f32>(_e49, 0f))))));
    let _e62 = p_4;
    sl = smoothstep(0.42f, 0.68f, _e62);
    let _e67 = p_4;
    sr = smoothstep(0.3f, 0.56f, _e67);
    let _e70 = l;
    let _e71 = glt_getFromColor(_e70);
    let _e72 = l;
    let _e73 = glt_getToColor(_e72);
    let _e74 = sl;
    L = mix(_e71, _e73, vec4(_e74));
    let _e78 = r;
    let _e79 = glt_getFromColor(_e78);
    let _e80 = r;
    let _e81 = glt_getToColor(_e80);
    let _e82 = sr;
    R = mix(_e79, _e81, vec4(_e82));
    let _e86 = L;
    let _e89 = L;
    let _e91 = glt_luma(_e89.xyz);
    let _e94 = look;
    red = mix(_e86.x, (1.1f * _e91), (0.9f * _e94));
    let _e98 = R;
    let _e100 = R;
    let _e102 = glt_luma(_e100.xyz);
    let _e110 = look;
    cyan = mix(_e98.xyz, (vec3(_e102) * vec3<f32>(0f, 1f, 1.05f)), vec3((0.85f * _e110)));
    let _e115 = red;
    let _e116 = cyan;
    let _e118 = cyan;
    let _e120 = L;
    let _e122 = R;
    return vec4<f32>(_e115, _e116.y, _e118.z, mix(_e120.w, _e122.w, 0.5f));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
