// SPDX-License-Identifier: MIT
// HeartWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_center: vec2<f32> = vec2<f32>(0.5f, 0.5f);

const glt_smoothness: f32 = 0.006f;

const glt_pulse: f32 = 0.5f;

const glt_glowColor: vec3<f32> = vec3<f32>(1f, 0.85f, 0.9f);

const glt_glow: f32 = 0.3f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_dot2_(v: vec2<f32>) -> f32 {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e10 = v_1;
    let _e11 = v_1;
    return dot(_e10, _e11);
}

fn glt_sdHeart(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e11 = p_5;
    p_5.x = abs(_e11.x);
    let _e14 = p_5;
    let _e16 = p_5;
    if ((_e14.x + _e16.y) > 1f) {
        let _e21 = p_5;
        let _e26 = glt_dot2_((_e21 - vec2<f32>(0.25f, 0.75f)));
        return (sqrt(_e26) - 0.35355338f);
    }
    let _e30 = p_5;
    let _e35 = glt_dot2_((_e30 - vec2<f32>(0f, 1f)));
    let _e36 = p_5;
    let _e38 = p_5;
    let _e40 = p_5;
    let _e48 = glt_dot2_((_e36 - vec2((0.5f * max((_e38.x + _e40.y), 0f)))));
    let _e51 = p_5;
    let _e53 = p_5;
    return (sqrt(min(_e35, _e48)) * sign((_e51.x - _e53.y)));
}

fn glt_heartScale(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var l: f32;
    var d: vec2<f32>;
    var m: vec2<f32> = vec2<f32>(-0.25f, -0.19999999f);
    var b: f32;
    var tDisk: f32;
    var local: f32;
    var tSide: f32;
    var local_1: f32;
    var tTop: f32;

    p_7 = p_6;
    let _e10 = p_7;
    l = length(_e10);
    let _e13 = l;
    if (_e13 < 0.000001f) {
        return 0f;
    }
    let _e17 = p_7;
    let _e20 = p_7;
    let _e23 = l;
    d = (vec2<f32>(abs(_e17.x), _e20.y) / vec2(_e23));
    let _e39 = m;
    let _e40 = d;
    b = dot(_e39, _e40);
    let _e43 = b;
    let _e45 = b;
    let _e46 = b;
    let _e48 = m;
    let _e49 = glt_dot2_(_e48);
    tDisk = (-(_e43) + sqrt((((_e45 * _e46) - _e49) + 0.12499999f)));
    let _e58 = d;
    let _e60 = d;
    if (_e58.x > _e60.y) {
        let _e66 = d;
        let _e68 = d;
        local = (0.55f / (_e66.x - _e68.y));
    } else {
        local = 1000000f;
    }
    let _e74 = local;
    tSide = _e74;
    let _e76 = d;
    let _e78 = d;
    if ((_e76.x + _e78.y) > 0f) {
        let _e88 = d;
        let _e90 = d;
        local_1 = (0.45f / (_e88.x + _e90.y));
    } else {
        local_1 = 1000000f;
    }
    let _e96 = local_1;
    tTop = _e96;
    let _e98 = l;
    let _e99 = tDisk;
    let _e100 = tSide;
    let _e101 = tTop;
    return (_e98 / max(_e99, min(_e100, _e101)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a: vec4<f32>;
    var b_1: vec4<f32>;
    var asp: vec2<f32>;
    var c: vec2<f32>;
    var cx: f32;
    var full: f32;
    var sm: f32 = 0.006f;
    var p_8: f32;
    var e: f32;
    var env: f32;
    var beat: f32;
    var s: f32;
    var q: vec2<f32>;
    var d_1: f32;
    var m_1: f32;
    var col: vec4<f32>;
    var light: f32;

    uv_1 = uv;
    let _e10 = uv_1;
    let _e11 = glt_getFromColor(_e10);
    a = _e11;
    let _e13 = uv_1;
    let _e14 = glt_getToColor(_e13);
    b_1 = _e14;
    let _e16 = glt_ratio;
    asp = vec2<f32>(_e16, 1f);
    let _e20 = asp;
    c = (glt_center * _e20);
    let _e29 = glt_ratio;
    cx = (0.5f * _e29);
    let _e35 = c;
    let _e37 = glt_heartScale((vec2<f32>(0f, 0f) - _e35));
    let _e38 = glt_ratio;
    let _e41 = c;
    let _e43 = glt_heartScale((vec2<f32>(_e38, 0f) - _e41));
    let _e48 = c;
    let _e50 = glt_heartScale((vec2<f32>(0f, 1f) - _e48));
    let _e51 = glt_ratio;
    let _e54 = c;
    let _e56 = glt_heartScale((vec2<f32>(_e51, 1f) - _e54));
    let _e59 = cx;
    let _e62 = c;
    let _e64 = glt_heartScale((vec2<f32>(_e59, 1f) - _e62));
    full = max(max(max(_e37, _e43), max(_e50, _e56)), _e64);
    let _e71 = full;
    let _e73 = sm;
    full = (_e71 + (4f * _e73));
    let _e76 = glt_progress;
    p_8 = _e76;
    let _e78 = p_8;
    let _e79 = p_8;
    let _e82 = p_8;
    e = ((_e78 * _e79) * (2f - _e82));
    let _e87 = p_8;
    env = max(sin((3.1415927f * _e87)), 0f);
    let _e96 = p_8;
    let _e99 = env;
    let _e101 = env;
    beat = ((sin((12.566371f * _e96)) * _e99) * _e101);
    let _e104 = full;
    let _e105 = e;
    let _e109 = beat;
    s = (_e104 * clamp((_e105 + (0.045f * _e109)), 0f, 1f));
    let _e117 = s;
    if (_e117 <= 0f) {
        let _e120 = a;
        return _e120;
    }
    let _e121 = uv_1;
    let _e122 = asp;
    let _e124 = c;
    q = ((_e121 * _e122) - _e124);
    let _e127 = s;
    let _e128 = q;
    let _e129 = s;
    let _e136 = glt_sdHeart(((_e128 / vec2(_e129)) + vec2<f32>(0f, 0.55f)));
    d_1 = (_e127 * _e136);
    let _e140 = sm;
    let _e141 = d_1;
    m_1 = smoothstep(0f, _e140, -(_e141));
    let _e145 = a;
    let _e146 = b_1;
    let _e147 = m_1;
    col = mix(_e145, _e146, vec4(_e147));
    let _e151 = d_1;
    let _e156 = sm;
    let _e161 = m_1;
    let _e167 = env;
    light = (((exp((-(max(_e151, 0f)) / (0.008f + _e156))) * (1f - _e161)) * glt_glow) * min(1f, (4f * _e167)));
    let _e172 = col;
    let _e173 = light;
    let _e174 = (glt_glowColor * _e173);
    return (_e172 + vec4<f32>(_e174.x, _e174.y, _e174.z, 0f));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
