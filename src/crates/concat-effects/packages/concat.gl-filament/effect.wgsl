// SPDX-License-Identifier: MIT
// Filament from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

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
    let _e5 = c_1;
    return dot(_e5, vec3<f32>(0.299f, 0.587f, 0.114f));
}

fn glt_glow(c_2: vec3<f32>, l: f32, th: f32) -> vec3<f32> {
    var c_3: vec3<f32>;
    var l_1: f32;
    var th_1: f32;
    var t: f32;
    var bb: vec3<f32>;

    c_3 = c_2;
    l_1 = l;
    th_1 = th;
    let _e9 = l_1;
    let _e10 = th_1;
    let _e13 = th_1;
    t = clamp(((_e9 - _e10) / (1f - min(_e13, 0.8f))), 0f, 1f);
    let _e24 = t;
    let _e28 = t;
    let _e32 = t;
    let _e37 = t;
    let _e39 = t;
    bb = (vec3<f32>(smoothstep(0f, 0.35f, _e24), smoothstep(0.2f, 0.75f, _e28), smoothstep(0.5f, 1f, _e32)) * (0.5f + ((0.9f * _e37) * _e39)));
    let _e44 = bb;
    let _e49 = c_3;
    let _e51 = l_1;
    return (_e44 * mix(vec3(1f), (vec3(0.4f) + ((0.6f * _e49) / vec3(max(_e51, 0.05f)))), vec3(0.4f)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var la: f32;
    var lb: f32;
    var ca: f32;
    var cb: f32;
    var c_4: vec3<f32>;
    var s: f32;

    uv_1 = uv;
    let _e5 = glt_progress;
    p_4 = _e5;
    let _e7 = uv_1;
    let _e8 = glt_getFromColor(_e7);
    a = _e8;
    let _e10 = uv_1;
    let _e11 = glt_getToColor(_e10);
    b = _e11;
    let _e13 = a;
    let _e15 = glt_luma(_e13.xyz);
    la = _e15;
    let _e17 = b;
    let _e19 = glt_luma(_e17.xyz);
    lb = _e19;
    let _e22 = p_4;
    ca = (1.15f * clamp((_e22 / 0.75f), 0f, 1f));
    let _e32 = p_4;
    cb = (1.15f * clamp(((0.9f - _e32) / 0.7f), 0f, 1f));
    let _e41 = a;
    let _e43 = a;
    let _e45 = la;
    let _e46 = ca;
    let _e47 = glt_glow(_e43.xyz, _e45, _e46);
    let _e50 = p_4;
    let _e54 = b;
    let _e56 = lb;
    let _e57 = cb;
    let _e58 = glt_glow(_e54.xyz, _e56, _e57);
    c_4 = (mix(_e41.xyz, _e47, vec3(smoothstep(0f, 0.18f, _e50))) + _e58);
    let _e63 = p_4;
    s = smoothstep(0.76f, 1f, _e63);
    let _e66 = c_4;
    let _e70 = b;
    let _e72 = s;
    let _e74 = mix(min(_e66, vec3(1f)), _e70.xyz, vec3(_e72));
    let _e75 = a;
    let _e77 = b;
    let _e81 = p_4;
    return vec4<f32>(_e74.x, _e74.y, _e74.z, mix(_e75.w, _e77.w, smoothstep(0f, 1f, _e81)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
