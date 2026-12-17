// SPDX-License-Identifier: MIT
// Anodize from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_voltage: f32 = 1.2f;

const glt_relief: f32 = 0.6f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_anFilm(d: f32) -> vec3<f32> {
    var d_1: f32;
    var c: vec3<f32>;

    d_1 = d;
    let _e12 = d_1;
    c = (vec3(0.5f) + (0.5f * cos(((vec3((12.5664f * _e12)) / vec3<f32>(0.62f, 0.54f, 0.46f)) + vec3(3.1416f)))));
    let _e32 = c;
    let _e35 = d_1;
    return mix(vec3<f32>(0.62f, 0.6f, 0.57f), _e32, vec3(smoothstep(0f, 0.12f, _e35)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var p_4: f32;
    var lw: vec3<f32> = vec3<f32>(0.299f, 0.587f, 0.114f);
    var la: f32;
    var lb: f32;
    var sw: f32;
    var l: f32;
    var env: f32;
    var d_2: f32;
    var metal: vec3<f32>;
    var base: vec3<f32>;
    var col: vec3<f32>;

    uv_1 = uv;
    let _e7 = uv_1;
    let _e8 = glt_getFromColor(_e7);
    a = _e8;
    let _e10 = uv_1;
    let _e11 = glt_getToColor(_e10);
    b = _e11;
    let _e13 = glt_progress;
    p_4 = _e13;
    let _e20 = a;
    let _e22 = lw;
    la = dot(_e20.xyz, _e22);
    let _e25 = b;
    let _e27 = lw;
    lb = dot(_e25.xyz, _e27);
    let _e32 = p_4;
    sw = smoothstep(0.35f, 0.65f, _e32);
    let _e35 = la;
    let _e36 = lb;
    let _e37 = sw;
    l = mix(_e35, _e36, _e37);
    let _e41 = p_4;
    env = sin((3.14159f * _e41));
    let _e47 = env;
    env = smoothstep(0f, 1f, min((_e47 * 1.6f), 1f));
    let _e56 = p_4;
    let _e61 = l;
    let _e63 = env;
    d_2 = ((0.54f * _e56) + ((0.192f * _e61) * _e63));
    let _e67 = d_2;
    let _e68 = glt_anFilm(_e67);
    let _e76 = l;
    let _e81 = l;
    let _e83 = l;
    metal = ((mix(_e68, vec3(1f), vec3(0.15f)) * (0.55f + (0.6f * _e76))) + vec3(((0.1f * _e81) * _e83)));
    let _e88 = a;
    let _e90 = b;
    let _e92 = sw;
    base = mix(_e88.xyz, _e90.xyz, vec3(_e92));
    let _e96 = base;
    let _e97 = metal;
    let _e98 = env;
    col = mix(_e96, _e97, vec3(_e98));
    let _e102 = col;
    let _e107 = clamp(_e102, vec3(0f), vec3(1f));
    let _e108 = a;
    let _e110 = b;
    let _e112 = sw;
    return vec4<f32>(_e107.x, _e107.y, _e107.z, mix(_e108.w, _e110.w, _e112));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
