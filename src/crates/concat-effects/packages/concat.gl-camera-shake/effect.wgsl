// SPDX-License-Identifier: MIT
// CameraShake from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_strength: f32 = 0.5f;

const glt_jolts: f32 = 12f;

const glt_blur: f32 = 0.5f;

const glt_split: f32 = 0.5f;

const glt_TAPS: i32 = 10i;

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
    let _e10 = v_1;
    v3_ = fract((vec3<f32>(_e10.xyx) * 0.1031f));
    let _e17 = v3_;
    let _e18 = v3_;
    let _e19 = v3_;
    v3_ = (_e17 + vec3(dot(_e18, (_e19.yzx + vec3(33.33f)))));
    let _e27 = v3_;
    let _e29 = v3_;
    let _e32 = v3_;
    return fract(((_e27.x + _e29.y) * _e32.z));
}

fn glt_mirror(v_2: vec2<f32>) -> vec2<f32> {
    var v_3: vec2<f32>;

    v_3 = v_2;
    let _e12 = v_3;
    let _e14 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e12 - (floor((_e12 / _e14)) * _e14)))));
}

fn glt_jolt(k: f32) -> vec3<f32> {
    var k_1: f32;
    var a: f32;
    var m: f32;

    k_1 = k;
    let _e11 = k_1;
    let _e14 = k_1;
    let _e17 = glt_hash12_(vec2<f32>(_e14, 11f));
    a = ((2.4f * _e11) + (1.2f * _e17));
    let _e23 = k_1;
    let _e26 = glt_hash12_(vec2<f32>(_e23, 23f));
    m = (0.55f + (0.45f * _e26));
    let _e30 = m;
    let _e31 = a;
    let _e34 = m;
    let _e35 = a;
    let _e39 = k_1;
    let _e42 = glt_hash12_(vec2<f32>(_e39, 37f));
    return vec3<f32>((_e30 * cos(_e31)), (_e34 * sin(_e35)), ((2f * _e42) - 1f));
}

fn glt_envelope(t: f32) -> f32 {
    var t_1: f32;
    var h: f32;

    t_1 = t;
    let _e13 = t_1;
    h = clamp((1.6f * (1f - abs(((2f * _e13) - 1f)))), 0f, 1f);
    let _e24 = h;
    let _e25 = h;
    let _e29 = h;
    return ((_e24 * _e25) * (3f - (2f * _e29)));
}

fn glt_shot(uv: vec2<f32>, t_2: f32, incoming: bool) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t_3: f32;
    var incoming_1: bool;
    var env: f32;
    var s: f32;
    var k_2: f32;
    var g: f32;
    var e: f32;
    var j: vec3<f32>;
    var omax: f32;
    var rmax: f32;
    var off: vec2<f32>;
    var roll: f32;
    var zoom: f32;
    var q: vec2<f32>;
    var p_4: vec2<f32>;
    var local: vec4<f32>;
    var c: vec4<f32>;

    uv_1 = uv;
    t_3 = t_2;
    incoming_1 = incoming;
    let _e14 = t_3;
    let _e15 = glt_envelope(_e14);
    env = _e15;
    let _e17 = t_3;
    s = ((_e17 - 0.5f) * glt_jolts);
    let _e22 = s;
    k_2 = floor(_e22);
    let _e26 = s;
    let _e27 = k_2;
    g = (1f - (_e26 - _e27));
    let _e32 = g;
    let _e33 = g;
    let _e35 = g;
    e = (1f - ((_e32 * _e33) * _e35));
    let _e39 = k_2;
    let _e40 = glt_jolt(_e39);
    let _e41 = k_2;
    let _e44 = glt_jolt((_e41 + 1f));
    let _e45 = e;
    let _e48 = env;
    j = (mix(_e40, _e44, vec3(_e45)) * _e48);
    let _e54 = env;
    omax = (0.07f * _e54);
    let _e60 = env;
    rmax = (0.035f * _e60);
    let _e63 = j;
    let _e65 = omax;
    off = (_e63.xy * _e65);
    let _e68 = j;
    let _e70 = rmax;
    roll = (_e68.z * _e70);
    let _e73 = rmax;
    let _e75 = rmax;
    let _e77 = glt_ratio;
    let _e79 = glt_ratio;
    let _e86 = omax;
    zoom = ((cos(_e73) + (sin(_e75) * max(_e77, (1f / _e79)))) / (1f - (2f * _e86)));
    let _e91 = uv_1;
    let _e95 = glt_ratio;
    q = ((_e91 - vec2(0.5f)) * vec2<f32>(_e95, 1f));
    let _e100 = roll;
    let _e102 = roll;
    let _e104 = roll;
    let _e107 = roll;
    let _e112 = q;
    let _e114 = zoom;
    q = ((mat2x2<f32>(vec2<f32>(cos(_e100), sin(_e102)), vec2<f32>(-(sin(_e104)), cos(_e107))) * _e112) / vec2(_e114));
    let _e117 = q;
    let _e118 = glt_ratio;
    let _e125 = off;
    let _e127 = glt_mirror((((_e117 / vec2<f32>(_e118, 1f)) + vec2(0.5f)) + _e125));
    p_4 = _e127;
    let _e129 = incoming_1;
    if _e129 {
        let _e130 = p_4;
        let _e131 = glt_getToColor(_e130);
        local = _e131;
    } else {
        let _e132 = p_4;
        let _e133 = glt_getFromColor(_e132);
        local = _e133;
    }
    let _e135 = local;
    c = _e135;
    let _e137 = c;
    let _e139 = c;
    let _e141 = (_e137.xyz * _e139.w);
    let _e142 = c;
    return vec4<f32>(_e141.x, _e141.y, _e141.z, _e142.w);
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var open: f32;
    var shutter: f32;
    var lag: f32;
    var sumR: vec2<f32> = vec2(0f);
    var sumG: vec2<f32> = vec2(0f);
    var sumB: vec2<f32> = vec2(0f);
    var wsum: f32 = 0f;
    var i: i32 = 0i;
    var u: f32;
    var t_4: f32;
    var w: f32;
    var incoming_2: bool;
    var r: vec4<f32>;
    var c_1: vec4<f32>;
    var b: vec4<f32>;
    var alpha: f32;
    var color: vec3<f32>;

    uv_3 = uv_2;
    let _e10 = glt_progress;
    let _e11 = glt_envelope(_e10);
    open = _e11;
    let _e18 = open;
    shutter = (0.033333335f * _e18);
    let _e26 = open;
    lag = (0.008333334f * _e26);
    loop {
        let _e42 = i;
        if !((_e42 < glt_TAPS)) {
            break;
        }
        {
            let _e48 = i;
            u = (((f32(_e48) + 0.5f) / 10f) - 0.5f);
            let _e58 = glt_progress;
            let _e59 = u;
            let _e60 = shutter;
            t_4 = (_e58 + (_e59 * _e60));
            let _e66 = u;
            w = (1f - (1.4f * abs(_e66)));
            let _e71 = t_4;
            incoming_2 = (_e71 >= 0.5f);
            let _e75 = uv_3;
            let _e76 = t_4;
            let _e77 = lag;
            let _e79 = incoming_2;
            let _e80 = glt_shot(_e75, (_e76 + _e77), _e79);
            r = _e80;
            let _e82 = uv_3;
            let _e83 = t_4;
            let _e84 = incoming_2;
            let _e85 = glt_shot(_e82, _e83, _e84);
            c_1 = _e85;
            let _e87 = uv_3;
            let _e88 = t_4;
            let _e89 = lag;
            let _e91 = incoming_2;
            let _e92 = glt_shot(_e87, (_e88 - _e89), _e91);
            b = _e92;
            let _e94 = sumR;
            let _e95 = w;
            let _e96 = r;
            sumR = (_e94 + (_e95 * _e96.xw));
            let _e100 = sumG;
            let _e101 = w;
            let _e102 = c_1;
            sumG = (_e100 + (_e101 * _e102.yw));
            let _e106 = sumB;
            let _e107 = w;
            let _e108 = b;
            sumB = (_e106 + (_e107 * _e108.zw));
            let _e112 = wsum;
            let _e113 = w;
            wsum = (_e112 + _e113);
        }
        continuing {
            let _e45 = i;
            i = (_e45 + 1i);
        }
    }
    let _e115 = sumR;
    let _e117 = sumG;
    let _e120 = sumB;
    let _e124 = wsum;
    alpha = (((_e115.y + _e117.y) + _e120.y) / (3f * _e124));
    let _e128 = alpha;
    if (_e128 <= 0f) {
        return vec4(0f);
    }
    let _e133 = sumR;
    let _e135 = sumR;
    let _e140 = sumG;
    let _e142 = sumG;
    let _e147 = sumB;
    let _e149 = sumB;
    color = vec3<f32>((_e133.x / max(_e135.y, 0.00001f)), (_e140.x / max(_e142.y, 0.00001f)), (_e147.x / max(_e149.y, 0.00001f)));
    let _e156 = color;
    let _e157 = alpha;
    return vec4<f32>(_e156.x, _e156.y, _e156.z, _e157);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
