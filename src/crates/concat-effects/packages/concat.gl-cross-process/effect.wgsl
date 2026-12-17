// SPDX-License-Identifier: MIT
// CrossProcess from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_strength: f32 = 1f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_curves(c: vec3<f32>, k: f32) -> vec3<f32> {
    var c_1: vec3<f32>;
    var k_1: f32;
    var s: vec3<f32>;
    var x: vec3<f32>;

    c_1 = c;
    k_1 = k;
    let _e8 = c_1;
    let _e9 = c_1;
    let _e13 = c_1;
    s = ((_e8 * _e9) * (vec3(3f) - (2f * _e13)));
    let _e19 = c_1;
    let _e21 = s;
    let _e25 = k_1;
    let _e27 = c_1;
    let _e29 = s;
    let _e35 = k_1;
    let _e37 = c_1;
    let _e41 = c_1;
    let _e45 = k_1;
    x = vec3<f32>(mix(_e19.x, (_e21.x * 1.08f), _e25), mix(_e27.y, ((_e29.y * 1.05f) + 0.02f), _e35), mix(_e37.z, (0.22f + (0.55f * _e41.z)), _e45));
    let _e49 = x;
    return clamp(_e49, vec3(0f), vec3(1f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var look: f32;
    var tone: vec3<f32>;
    var order: vec3<f32>;
    var t: vec3<f32>;
    var w: vec3<f32>;
    var c_2: vec3<f32>;

    uv_1 = uv;
    let _e6 = glt_progress;
    p_4 = _e6;
    let _e8 = uv_1;
    let _e9 = glt_getFromColor(_e8);
    a = _e9;
    let _e11 = uv_1;
    let _e12 = glt_getToColor(_e11);
    b = _e12;
    let _e16 = p_4;
    let _e22 = p_4;
    look = ((glt_strength * smoothstep(0f, 0.22f, _e16)) * (1f - smoothstep(0.78f, 1f, _e22)));
    let _e28 = a;
    let _e30 = b;
    tone = (0.5f * (_e28.xyz + _e30.xyz));
    let _e36 = tone;
    let _e41 = tone;
    let _e48 = tone;
    order = clamp((((vec3<f32>((1f - _e36.x), (0.5f + (0.5f * abs((_e41.y - 0.5f)))), _e48.z) - vec3(0.5f)) * 1.8f) + vec3(0.5f)), vec3(0f), vec3(1f));
    let _e65 = p_4;
    let _e73 = order;
    t = (((vec3(_e65) * 2.6f) - vec3(0.25f)) - (1.4f * _e73));
    let _e79 = t;
    w = smoothstep(vec3(0f), vec3(0.3f), (_e79 + vec3<f32>(-0.075f, 0f, 0.075f)));
    let _e103 = a;
    let _e105 = b;
    let _e107 = w;
    c_2 = mix(_e103.xyz, _e105.xyz, _e107);
    let _e110 = c_2;
    let _e111 = look;
    let _e112 = glt_curves(_e110, _e111);
    let _e113 = a;
    let _e115 = b;
    let _e117 = w;
    return vec4<f32>(_e112.x, _e112.y, _e112.z, mix(_e113.w, _e115.w, _e117.y));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
