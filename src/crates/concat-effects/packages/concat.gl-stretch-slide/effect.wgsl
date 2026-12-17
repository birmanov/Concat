// SPDX-License-Identifier: MIT
// StretchSlide from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: vec2<f32> = vec2<f32>(-1f, 0f);

const glt_stretch: f32 = 0.6f;

const glt_bounce: f32 = 0.6f;

const glt_PI: f32 = 3.1415927f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e11 = v_1;
    let _e13 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e11 - (floor((_e11 / _e13)) * _e13)))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var dl: f32 = 1f;
    var local: vec2<f32>;
    var d: vec2<f32>;
    var n: vec2<f32>;
    var ext: f32;
    var q: vec2<f32>;
    var s: f32;
    var t: f32;
    var land: f32;
    var m: f32 = 1.8000001f;
    var x: f32;
    var e: f32;
    var w: f32 = 7.853982f;
    var u: f32;
    var osc: f32;
    var len: f32;
    var bulge: f32;
    var g: f32;
    var pt: vec2<f32>;
    var b: vec4<f32>;
    var l: f32;
    var k: f32;
    var y: f32;
    var v_2: f32;
    var a: vec4<f32>;
    var local_1: vec4<f32>;

    uv_1 = uv;
    let _e15 = dl;
    if (_e15 > 0.000001f) {
        let _e18 = dl;
        local = (glt_direction / vec2(_e18));
    } else {
        local = vec2<f32>(-1f, 0f);
    }
    let _e26 = local;
    d = _e26;
    let _e28 = d;
    let _e31 = d;
    n = vec2<f32>(-(_e28.y), _e31.x);
    let _e35 = d;
    let _e38 = d;
    ext = (abs(_e35.x) + abs(_e38.y));
    let _e43 = uv_1;
    q = (_e43 - vec2(0.5f));
    let _e49 = q;
    let _e50 = d;
    let _e52 = ext;
    s = (0.5f + (dot(_e49, _e50) / _e52));
    let _e56 = glt_progress;
    t = _e56;
    land = mix(1f, 0.5f, glt_bounce);
    let _e67 = t;
    let _e68 = land;
    x = clamp((_e67 / _e68), 0f, 1f);
    let _e74 = x;
    let _e75 = x;
    let _e79 = x;
    let _e83 = m;
    let _e84 = x;
    let _e86 = x;
    let _e88 = x;
    e = (((_e74 * _e75) * (3f - (2f * _e79))) + (((_e83 * _e84) * _e86) * (_e88 - 1f)));
    let _e98 = t;
    let _e99 = land;
    let _e102 = land;
    u = clamp(((_e98 - _e99) / max((1f - _e102), 0.0001f)), 0f, 1f);
    let _e111 = m;
    let _e113 = land;
    let _e116 = land;
    let _e117 = w;
    let _e120 = u;
    let _e124 = w;
    let _e125 = u;
    let _e130 = u;
    let _e134 = u;
    osc = ((((((_e111 * (1f - _e113)) / (_e116 * _e117)) * exp(-(_e120))) * sin((_e124 * _e125))) * (1f - _e130)) * (1f - _e134));
    let _e138 = e;
    let _e139 = osc;
    len = (_e138 + max(_e139, 0f));
    let _e145 = e;
    let _e148 = osc;
    bulge = ((1f - _e145) + (3f * max(-(_e148), 0f)));
    let _e159 = bulge;
    g = (1f + (0.36f * _e159));
    let _e163 = q;
    let _e164 = d;
    let _e165 = s;
    let _e166 = len;
    let _e170 = s;
    let _e173 = ext;
    pt = (_e163 + ((_e164 * ((_e165 / max(_e166, 0.0001f)) - _e170)) * _e173));
    let _e177 = pt;
    let _e178 = n;
    let _e179 = pt;
    let _e180 = n;
    let _e185 = g;
    pt = (_e177 - ((_e178 * dot(_e179, _e180)) * (1f - (1f / _e185))));
    let _e190 = pt;
    let _e194 = glt_mirror((_e190 + vec2(0.5f)));
    let _e195 = glt_getToColor(_e194);
    b = _e195;
    let _e201 = e;
    l = (1f + (2.4f * _e201));
    let _e208 = e;
    k = clamp((0.96000004f * _e208), 0f, 0.8f);
    let _e214 = s;
    let _e215 = e;
    let _e219 = l;
    y = (max((_e214 - _e215), 0f) / _e219);
    let _e223 = y;
    let _e226 = k;
    let _e229 = k;
    let _e232 = k;
    let _e236 = k;
    let _e238 = y;
    v_2 = ((2f * _e223) / ((1f + _e226) + sqrt((((1f + _e229) * (1f + _e232)) - ((4f * _e236) * _e238)))));
    let _e245 = q;
    let _e246 = d;
    let _e247 = v_2;
    let _e248 = s;
    let _e251 = ext;
    let _e257 = glt_mirror(((_e245 + ((_e246 * (_e247 - _e248)) * _e251)) + vec2(0.5f)));
    let _e258 = glt_getFromColor(_e257);
    a = _e258;
    let _e260 = s;
    let _e261 = len;
    let _e263 = t;
    let _e264 = land;
    if ((_e260 < _e261) || (_e263 >= _e264)) {
        let _e267 = b;
        local_1 = _e267;
    } else {
        let _e268 = a;
        local_1 = _e268;
    }
    let _e270 = local_1;
    return _e270;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
