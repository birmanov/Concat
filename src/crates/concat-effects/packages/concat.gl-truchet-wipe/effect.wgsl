// SPDX-License-Identifier: MIT
// TruchetWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_cells: f32 = 8f;

const glt_outline: f32 = 0.6f;

const glt_spread: f32 = 0.75f;

const glt_AA: f32 = 0.0012f;

const glt_LINE: f32 = 0.003f;

const glt_SHADOW: f32 = 0.025f;

const glt_STROKE: f32 = 0.08f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash12_(v: vec2<f32>) -> f32 {
    var v_1: vec2<f32>;
    var v3_: vec3<f32>;

    v_1 = v;
    let _e12 = v_1;
    v3_ = fract((vec3<f32>(_e12.xyx) * 0.1031f));
    let _e19 = v3_;
    let _e20 = v3_;
    let _e21 = v3_;
    v3_ = (_e19 + vec3(dot(_e20, (_e21.yzx + vec3(33.33f)))));
    let _e29 = v3_;
    let _e31 = v3_;
    let _e34 = v3_;
    return fract(((_e29.x + _e31.y) * _e34.z));
}

fn glt_vnoise(v_2: vec2<f32>) -> f32 {
    var v_3: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    v_3 = v_2;
    let _e12 = v_3;
    i = floor(_e12);
    let _e15 = v_3;
    f = fract(_e15);
    let _e18 = f;
    let _e19 = f;
    let _e23 = f;
    f = ((_e18 * _e19) * (vec2(3f) - (2f * _e23)));
    let _e28 = i;
    let _e29 = glt_hash12_(_e28);
    let _e30 = i;
    let _e35 = glt_hash12_((_e30 + vec2<f32>(1f, 0f)));
    let _e36 = f;
    let _e39 = i;
    let _e44 = glt_hash12_((_e39 + vec2<f32>(0f, 1f)));
    let _e45 = i;
    let _e50 = glt_hash12_((_e45 + vec2<f32>(1f, 1f)));
    let _e51 = f;
    let _e54 = f;
    return mix(mix(_e29, _e35, _e36.x), mix(_e44, _e50, _e51.x), _e54.y);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var n: f32 = 8f;
    var p_4: vec2<f32>;
    var g: vec2<f32>;
    var cell: vec2<f32>;
    var q: vec2<f32>;
    var d: f32;
    var T: f32;
    var lag: f32 = 0.6f;
    var s: f32;
    var aa: f32;
    var k: f32;
    var w: f32;
    var e: f32;
    var band: f32;
    var gap: f32;
    var fall: f32;
    var edge: f32;
    var shade: f32;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var o: vec4<f32>;
    var local: vec4<f32>;

    uv_1 = uv;
    let _e19 = uv_1;
    let _e23 = glt_ratio;
    p_4 = ((_e19 - vec2(0.5f)) * vec2<f32>(_e23, 1f));
    let _e28 = p_4;
    let _e29 = n;
    g = ((_e28 * _e29) + vec2(0.5f));
    let _e35 = g;
    cell = floor(_e35);
    let _e38 = g;
    q = fract(_e38);
    let _e41 = cell;
    let _e45 = glt_hash12_((_e41 + vec2(17f)));
    if (_e45 > 0.5f) {
        let _e50 = q;
        q.x = (1f - _e50.x);
    }
    let _e53 = q;
    let _e58 = q;
    d = min(abs((length(_e53) - 0.5f)), abs((length((_e58 - vec2(1f))) - 0.5f)));
    let _e68 = p_4;
    let _e71 = glt_ratio;
    let _e78 = p_4;
    let _e84 = glt_vnoise(((_e78 * 3f) + vec2(4f)));
    T = clamp(((length(_e68) / (0.5f * length(vec2<f32>(_e71, 1f)))) + (0.4f * (_e84 - 0.5f))), 0f, 1f);
    let _e100 = glt_progress;
    let _e101 = lag;
    let _e102 = T;
    let _e106 = lag;
    s = clamp(((_e100 - (_e101 * _e102)) / (0.95f - _e106)), 0f, 1f);
    let _e113 = n;
    aa = (glt_AA * _e113);
    let _e116 = s;
    k = clamp(((_e116 - 0.25f) / 0.75f), 0f, 1f);
    let _e127 = s;
    let _e131 = n;
    let _e135 = aa;
    let _e139 = k;
    let _e141 = k;
    w = ((glt_STROKE * smoothstep(0f, 0.3f, _e127)) + (((((0.5f + (glt_LINE * _e131)) + (3f * _e135)) - glt_STROKE) * _e139) * _e141));
    let _e145 = d;
    let _e146 = w;
    e = (_e145 - _e146);
    let _e152 = aa;
    let _e155 = e;
    band = (1f - smoothstep((-2f * _e152), 0f, _e155));
    let _e159 = e;
    let _e160 = aa;
    gap = max((_e159 + _e160), 0f);
    let _e167 = n;
    let _e169 = gap;
    fall = (1f - smoothstep(0f, (glt_SHADOW * _e167), _e169));
    let _e175 = n;
    let _e177 = n;
    let _e180 = aa;
    let _e183 = gap;
    let _e188 = fall;
    let _e190 = fall;
    edge = max((0.8f * (1f - smoothstep((glt_LINE * _e175), ((glt_LINE * _e177) + (2f * _e180)), _e183))), ((0.4f * _e188) * _e190));
    let _e199 = w;
    let _e202 = edge;
    shade = ((0.6f * smoothstep(0f, glt_STROKE, _e199)) * _e202);
    let _e205 = uv_1;
    let _e206 = glt_getFromColor(_e205);
    a = _e206;
    let _e208 = a;
    let _e210 = a;
    let _e213 = shade;
    let _e215 = (_e210.xyz * (1f - _e213));
    a.x = _e215.x;
    a.y = _e215.y;
    a.z = _e215.z;
    let _e222 = uv_1;
    let _e223 = glt_getToColor(_e222);
    b = _e223;
    let _e225 = a;
    let _e227 = a;
    let _e229 = (_e225.xyz * _e227.w);
    let _e230 = a;
    let _e236 = b;
    let _e238 = b;
    let _e240 = (_e236.xyz * _e238.w);
    let _e241 = b;
    let _e247 = band;
    o = mix(vec4<f32>(_e229.x, _e229.y, _e229.z, _e230.w), vec4<f32>(_e240.x, _e240.y, _e240.z, _e241.w), vec4(_e247));
    let _e251 = o;
    if (_e251.w > 0f) {
        let _e255 = o;
        let _e257 = o;
        let _e260 = (_e255.xyz / vec3(_e257.w));
        let _e261 = o;
        local = vec4<f32>(_e260.x, _e260.y, _e260.z, _e261.w);
    } else {
        local = vec4(0f);
    }
    let _e270 = local;
    return _e270;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
