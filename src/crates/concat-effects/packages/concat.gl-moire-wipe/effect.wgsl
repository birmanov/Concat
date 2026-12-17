// SPDX-License-Identifier: MIT
// MoireWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_density: f32 = 36f;

const glt_bands: f32 = 3f;

const glt_drift: f32 = 0.25f;

const glt_lines: f32 = 0.5f;

const glt_PI: f32 = 3.1415927f;

const glt_AA: f32 = 0.0012f;

const glt_LINE: f32 = 0.1f;

const glt_EDGE: f32 = 0.05f;

const glt_START: f32 = 0.35f;

const glt_INK: f32 = 0.7f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_ringLines(r: f32, f: f32) -> f32 {
    var r_1: f32;
    var f_1: f32;
    var q: f32;
    var aa: f32;
    var c: f32;

    r_1 = r;
    f_1 = f;
    let _e17 = r_1;
    let _e18 = f_1;
    q = abs((fract(((_e17 * _e18) + 0.5f)) - 0.5f));
    let _e27 = f_1;
    aa = (glt_AA * _e27);
    let _e30 = q;
    let _e33 = aa;
    c = clamp((((glt_LINE - _e30) / (2f * _e33)) + 0.5f), 0f, 1f);
    let _e42 = c;
    let _e47 = aa;
    return mix(_e42, 0.2f, clamp(((10f * _e47) - 0.5f), 0f, 1f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var t: f32;
    var f_2: f32 = 36f;
    var p_4: vec2<f32>;
    var ang: f32;
    var k: f32;
    var axis: vec2<f32>;
    var r1_: f32;
    var r2_: f32;
    var f2_: f32;
    var beat: f32;
    var grad: vec2<f32>;
    var s: f32;
    var w: f32;
    var m: f32;
    var c_1: vec4<f32>;
    var o: f32;
    var l: f32;
    var local: vec4<f32>;

    uv_1 = uv;
    let _e15 = uv_1;
    let _e16 = glt_getFromColor(_e15);
    a = _e16;
    let _e18 = uv_1;
    let _e19 = glt_getToColor(_e18);
    b = _e19;
    let _e21 = glt_progress;
    let _e22 = glt_progress;
    let _e26 = glt_progress;
    t = ((_e21 * _e22) * (3f - (2f * _e26)));
    let _e35 = uv_1;
    let _e39 = glt_ratio;
    p_4 = ((_e35 - vec2(0.5f)) * vec2<f32>(_e39, 1f));
    let _e49 = t;
    ang = ((1.5707964f * _e49) + glt_START);
    let _e58 = t;
    k = (3f * (1f - (0.75f * _e58)));
    let _e63 = ang;
    let _e65 = ang;
    let _e70 = k;
    let _e72 = f_2;
    axis = (((vec2<f32>(cos(_e63), sin(_e65)) * 0.5f) * _e70) / vec2(_e72));
    let _e76 = p_4;
    let _e77 = axis;
    r1_ = length((_e76 - _e77));
    let _e81 = p_4;
    let _e82 = axis;
    r2_ = length((_e81 + _e82));
    let _e86 = f_2;
    let _e88 = k;
    f2_ = (_e86 + (1.2f * _e88));
    let _e92 = f2_;
    let _e93 = r2_;
    let _e95 = f_2;
    let _e96 = r1_;
    beat = abs((fract((((_e92 * _e93) - (_e95 * _e96)) + 0.5f)) - 0.5f));
    let _e106 = f2_;
    let _e107 = p_4;
    let _e108 = axis;
    let _e111 = r2_;
    let _e115 = f_2;
    let _e116 = p_4;
    let _e117 = axis;
    let _e120 = r1_;
    grad = (((_e106 * (_e107 + _e108)) / vec2(max(_e111, glt_AA))) - ((_e115 * (_e116 - _e117)) / vec2(max(_e120, glt_AA))));
    let _e126 = grad;
    s = min(((glt_AA * length(_e126)) + 0.004f), glt_EDGE);
    let _e138 = t;
    w = mix(-0.05f, 0.55f, _e138);
    let _e142 = w;
    let _e143 = s;
    let _e145 = w;
    let _e146 = s;
    let _e148 = beat;
    m = (1f - smoothstep((_e142 - _e143), (_e145 + _e146), _e148));
    let _e152 = a;
    let _e154 = a;
    let _e156 = (_e152.xyz * _e154.w);
    let _e157 = a;
    let _e163 = b;
    let _e165 = b;
    let _e167 = (_e163.xyz * _e165.w);
    let _e168 = b;
    let _e174 = m;
    c_1 = mix(vec4<f32>(_e156.x, _e156.y, _e156.z, _e157.w), vec4<f32>(_e167.x, _e167.y, _e167.z, _e168.w), vec4(_e174));
    let _e184 = t;
    o = (0.35f * sin((glt_PI * _e184)));
    let _e191 = o;
    let _e192 = r1_;
    let _e193 = f_2;
    let _e194 = glt_ringLines(_e192, _e193);
    let _e198 = o;
    let _e199 = r2_;
    let _e200 = f2_;
    let _e201 = glt_ringLines(_e199, _e200);
    l = (1f - ((1f - (_e191 * _e194)) * (1f - (_e198 * _e201))));
    let _e207 = c_1;
    let _e209 = c_1;
    let _e211 = c_1;
    let _e213 = m;
    let _e216 = l;
    let _e218 = mix(_e209.xyz, vec3((_e211.w * _e213)), vec3(_e216));
    c_1.x = _e218.x;
    c_1.y = _e218.y;
    c_1.z = _e218.z;
    let _e225 = c_1;
    if (_e225.w > 0f) {
        let _e229 = c_1;
        let _e231 = c_1;
        let _e234 = (_e229.xyz / vec3(_e231.w));
        let _e235 = c_1;
        local = vec4<f32>(_e234.x, _e234.y, _e234.z, _e235.w);
    } else {
        local = vec4(0f);
    }
    let _e244 = local;
    return _e244;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
