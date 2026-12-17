// SPDX-License-Identifier: MIT
// JetStreams from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_bands: f32 = 5f;

const glt_wind: f32 = 1f;

const glt_storm: f32 = 1f;

const glt_STEPS: i32 = 13i;

const glt_EYE: vec2<f32> = vec2<f32>(0.14f, -0.13f);

const glt_OVAL: vec2<f32> = vec2<f32>(0.2f, 0.105f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var q: vec3<f32>;

    p_5 = p_4;
    let _e11 = p_5;
    q = fract((vec3<f32>(_e11.xyx) * 0.1031f));
    let _e18 = q;
    let _e19 = q;
    let _e20 = q;
    q = (_e18 + vec3(dot(_e19, (_e20.yzx + vec3(33.33f)))));
    let _e28 = q;
    let _e30 = q;
    let _e33 = q;
    return fract(((_e28.x + _e30.y) * _e33.z));
}

fn glt_noise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e11 = p_7;
    i = floor(_e11);
    let _e14 = p_7;
    let _e15 = i;
    f = (_e14 - _e15);
    let _e18 = f;
    let _e19 = f;
    let _e23 = f;
    f = ((_e18 * _e19) * (vec2(3f) - (2f * _e23)));
    let _e28 = i;
    let _e29 = glt_hash(_e28);
    let _e30 = i;
    let _e35 = glt_hash((_e30 + vec2<f32>(1f, 0f)));
    let _e36 = f;
    let _e39 = i;
    let _e44 = glt_hash((_e39 + vec2<f32>(0f, 1f)));
    let _e45 = i;
    let _e49 = glt_hash((_e45 + vec2(1f)));
    let _e50 = f;
    let _e53 = f;
    return mix(mix(_e29, _e35, _e36.x), mix(_e44, _e49, _e50.x), _e53.y);
}

fn glt_mirrored(u: vec2<f32>) -> vec2<f32> {
    var u_1: vec2<f32>;

    u_1 = u;
    let _e13 = u_1;
    let _e15 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e13 - (floor((_e13 / _e15)) * _e15)))));
}

fn glt_pm(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e11 = c_1;
    let _e13 = c_1;
    let _e15 = (_e11.xyz * _e13.w);
    let _e16 = c_1;
    return vec4<f32>(_e15.x, _e15.y, _e15.z, _e16.w);
}

fn glt_flow(q_1: vec2<f32>) -> vec2<f32> {
    var q_2: vec2<f32>;
    var k: f32 = 15.707964f;
    var sk: f32;
    var ck: f32;
    var h: f32;
    var ph: f32;
    var sp: f32;
    var cp: f32;
    var f_1: f32;
    var g: vec2<f32>;
    var m: vec2<f32>;
    var s: vec2<f32>;
    var u_2: f32;
    var w: f32;

    q_2 = q_1;
    let _e15 = k;
    let _e16 = q_2;
    sk = sin((_e15 * _e16.y));
    let _e21 = k;
    let _e22 = q_2;
    ck = cos((_e21 * _e22.y));
    let _e30 = q_2;
    h = (10f * _e30.y);
    let _e35 = q_2;
    let _e39 = h;
    ph = ((13f * _e35.x) + (1.3f * sin(_e39)));
    let _e45 = ph;
    sp = (0.009f * sin(_e45));
    let _e50 = ph;
    cp = (0.009f * cos(_e50));
    let _e55 = k;
    let _e57 = sp;
    let _e59 = ck;
    f_1 = (((0.62f / _e55) + _e57) * _e59);
    let _e63 = cp;
    let _e65 = ck;
    let _e70 = h;
    let _e73 = cp;
    let _e75 = ck;
    let _e78 = k;
    let _e79 = sp;
    let _e82 = sk;
    g = vec2<f32>(((13f * _e63) * _e65), ((((13f * cos(_e70)) * _e73) * _e75) - ((0.62f + (_e78 * _e79)) * _e82)));
    let _e89 = q_2;
    let _e93 = q_2;
    let _e98 = q_2;
    let _e102 = q_2;
    m = (0.00175f * sin((vec2<f32>(((26f * _e89.x) - (29f * _e93.y)), ((20f * _e98.x) + (33f * _e102.y))) + vec2(0.7f))));
    let _e113 = g;
    let _e115 = m;
    let _e119 = m;
    let _e124 = m;
    let _e128 = m;
    g = (_e113 + vec2<f32>(((20f * _e115.y) - (26f * _e119.x)), ((29f * _e124.x) + (33f * _e128.y))));
    let _e134 = q_2;
    s = ((_e134 - glt_EYE) / glt_OVAL);
    let _e140 = s;
    let _e141 = s;
    u_2 = exp((-0.35f * dot(_e140, _e141)));
    let _e146 = u_2;
    let _e147 = u_2;
    w = ((_e146 * _e147) * 1f);
    let _e154 = g;
    let _e156 = w;
    let _e159 = f_1;
    let _e162 = w;
    let _e167 = u_2;
    let _e169 = u_2;
    let _e171 = u_2;
    let _e176 = s;
    g = ((_e154 * (1f - _e156)) + ((((((_e159 * 0.7f) * _e162) - (((0.1f * _e167) * _e169) * _e171)) * 2f) * _e176) / glt_OVAL));
    let _e180 = g;
    let _e182 = g;
    return vec2<f32>(_e180.y, -(_e182.x));
}

fn glt_carry(q_3: vec2<f32>, t: f32) -> vec2<f32> {
    var q_4: vec2<f32>;
    var t_1: f32;
    var dt: f32;
    var v: vec2<f32>;
    var i_1: i32 = 0i;

    q_4 = q_3;
    t_1 = t;
    let _e13 = t_1;
    dt = (_e13 / 13f);
    let _e18 = q_4;
    let _e19 = glt_flow(_e18);
    v = _e19;
    loop {
        let _e23 = i_1;
        if !((_e23 < glt_STEPS)) {
            break;
        }
        {
            let _e29 = q_4;
            let _e31 = dt;
            let _e33 = v;
            let _e36 = glt_flow((_e29 + ((0.5f * _e31) * _e33)));
            v = _e36;
            let _e37 = q_4;
            let _e38 = dt;
            let _e39 = v;
            q_4 = (_e37 + (_e38 * _e39));
        }
        continuing {
            let _e26 = i_1;
            i_1 = (_e26 + 1i);
        }
    }
    let _e42 = q_4;
    return _e42;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t_2: f32;
    var span: f32 = 2.6f;
    var asp: vec2<f32>;
    var x: vec2<f32>;
    var qa: vec2<f32>;
    var qb: vec2<f32>;
    var calm: f32;
    var smear: f32;
    var a: vec4<f32> = vec4(0f);
    var b: vec4<f32> = vec4(0f);
    var j: i32 = -4i;
    var o: vec2<f32>;
    var n: f32;
    var e: f32;
    var col: vec4<f32>;
    var local: vec4<f32>;

    uv_1 = uv;
    let _e11 = glt_progress;
    let _e14 = glt_progress;
    t_2 = mix(_e11, smoothstep(0f, 1f, _e14), 0.8f);
    let _e23 = glt_ratio;
    asp = vec2<f32>(_e23, 1f);
    let _e27 = uv_1;
    let _e31 = asp;
    x = ((_e27 - vec2(0.5f)) * _e31);
    let _e34 = x;
    let _e35 = span;
    let _e37 = t_2;
    let _e39 = glt_carry(_e34, (-(_e35) * _e37));
    qa = _e39;
    let _e41 = x;
    let _e42 = span;
    let _e44 = t_2;
    let _e47 = glt_carry(_e41, (_e42 * (1f - _e44)));
    qb = _e47;
    let _e50 = glt_progress;
    let _e53 = glt_progress;
    calm = ((4f * _e50) * (1f - _e53));
    let _e58 = calm;
    let _e60 = calm;
    smear = ((0.045f * _e58) * _e60);
    loop {
        let _e72 = j;
        if !((_e72 <= 4i)) {
            break;
        }
        {
            let _e79 = j;
            let _e81 = smear;
            o = vec2<f32>(((f32(_e79) * _e81) * 0.25f), 0f);
            let _e88 = a;
            let _e89 = qa;
            let _e90 = o;
            let _e92 = asp;
            let _e97 = glt_mirrored((((_e89 + _e90) / _e92) + vec2(0.5f)));
            let _e98 = glt_getFromColor(_e97);
            let _e99 = glt_pm(_e98);
            a = (_e88 + _e99);
            let _e101 = b;
            let _e102 = qb;
            let _e103 = o;
            let _e105 = asp;
            let _e110 = glt_mirrored((((_e102 + _e103) / _e105) + vec2(0.5f)));
            let _e111 = glt_getToColor(_e110);
            let _e112 = glt_pm(_e111);
            b = (_e101 + _e112);
        }
        continuing {
            let _e76 = j;
            j = (_e76 + 1i);
        }
    }
    let _e115 = qa;
    let _e120 = glt_noise((_e115 * vec2<f32>(2.2f, 17f)));
    let _e123 = qb;
    let _e131 = glt_noise(((_e123 * vec2<f32>(3f, 31f)) + vec2(9f)));
    n = ((0.65f * _e120) + (0.35f * _e131));
    let _e140 = glt_progress;
    e = mix(-0.25f, 1.25f, smoothstep(0.15f, 0.85f, _e140));
    let _e144 = a;
    let _e145 = b;
    let _e146 = n;
    let _e149 = n;
    let _e152 = e;
    col = (mix(_e144, _e145, vec4(smoothstep((_e146 - 0.22f), (_e149 + 0.22f), _e152))) / vec4(9f));
    let _e160 = col;
    if (_e160.w > 0f) {
        let _e164 = col;
        let _e166 = col;
        let _e169 = (_e164.xyz / vec3(_e166.w));
        let _e170 = col;
        local = vec4<f32>(_e169.x, _e169.y, _e169.z, _e170.w);
    } else {
        local = vec4(0f);
    }
    let _e179 = local;
    return _e179;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
