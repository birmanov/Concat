// SPDX-License-Identifier: MIT
// SlideProjector from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_bounce: f32 = 0.5f;

const glt_defocus: f32 = 0.5f;

const glt_flicker: f32 = 0.5f;

const glt_lampColor: vec4<f32> = vec4<f32>(1f, 0.95f, 0.84f, 1f);

const glt_PI: f32 = 3.1415927f;

const glt_MOUNT: f32 = 0.07f;

const glt_CLEAR: f32 = 1.07f;

const glt_TAPS: i32 = 16i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(n: f32) -> f32 {
    var n_1: f32;
    var p3_: vec3<f32>;

    n_1 = n;
    let _e13 = n_1;
    p3_ = fract((vec3(_e13) * 0.1031f));
    let _e19 = p3_;
    let _e20 = p3_;
    let _e21 = p3_;
    p3_ = (_e19 + vec3(dot(_e20, (_e21.yzx + vec3(33.33f)))));
    let _e29 = p3_;
    let _e31 = p3_;
    let _e34 = p3_;
    return fract(((_e29.x + _e31.y) * _e34.z));
}

fn glt_liftOut(p_4: f32) -> f32 {
    var p_5: f32;
    var u: f32;
    var d: f32;
    var s: f32;

    p_5 = p_4;
    let _e13 = p_5;
    u = clamp(((_e13 - 0.05f) / 0.3f), 0f, 1f);
    let _e22 = p_5;
    d = clamp((_e22 / 0.12f), 0f, 1f);
    let _e29 = d;
    s = sin((glt_PI * _e29));
    let _e33 = u;
    let _e35 = u;
    let _e39 = u;
    let _e48 = s;
    let _e50 = s;
    return ((((glt_CLEAR * _e33) * _e35) * (0.6f + (0.4f * _e39))) - ((0.01f * _e48) * _e50));
}

fn glt_dropIn(p_6: f32) -> f32 {
    var p_7: f32;
    var v: f32;
    var y: f32;
    var w: f32;
    var h: f32 = 0.03f;
    var s1_: f32;
    var s2_: f32;

    p_7 = p_6;
    let _e13 = p_7;
    v = clamp(((_e13 - 0.37f) / 0.19f), 0f, 1f);
    let _e23 = v;
    let _e24 = v;
    y = (glt_CLEAR * (1f - (_e23 * _e24)));
    let _e29 = p_7;
    w = clamp(((_e29 - 0.56f) / 0.22f), 0f, 1f);
    let _e42 = w;
    s1_ = clamp((_e42 / 0.72f), 0f, 1f);
    let _e49 = w;
    s2_ = clamp(((_e49 - 0.72f) / 0.28f), 0f, 1f);
    let _e58 = y;
    let _e59 = h;
    let _e62 = s1_;
    let _e65 = s1_;
    let _e69 = h;
    let _e74 = s2_;
    let _e77 = s2_;
    return ((_e58 + (((_e59 * 4f) * _e62) * (1f - _e65))) + ((((_e69 * 0.15f) * 4f) * _e74) * (1f - _e77)));
}

fn glt_blurAmount(p_8: f32) -> f32 {
    var p_9: f32;
    var s_1: f32;
    var k: f32;
    var hunt: f32;
    var local: f32;

    p_9 = p_8;
    let _e13 = p_9;
    s_1 = clamp(((_e13 - 0.56f) / 0.4f), 0f, 1f);
    let _e23 = s_1;
    k = (1f - _e23);
    let _e26 = s_1;
    let _e32 = k;
    hunt = (abs(cos(((_e26 * glt_PI) * 1.5f))) * _e32);
    let _e37 = p_9;
    let _e39 = p_9;
    if (_e39 < 0.56f) {
        local = 1f;
    } else {
        let _e43 = hunt;
        local = _e43;
    }
    let _e45 = local;
    return (smoothstep(0.04f, 0.3f, _e37) * _e45);
}

fn glt_band(y_1: f32, a: f32, b: f32, aa: f32) -> f32 {
    var y_2: f32;
    var a_1: f32;
    var b_1: f32;
    var aa_1: f32;

    y_2 = y_1;
    a_1 = a;
    b_1 = b;
    aa_1 = aa;
    let _e19 = y_2;
    let _e20 = a_1;
    let _e22 = b_1;
    let _e23 = y_2;
    let _e26 = aa_1;
    return clamp(((min((_e19 - _e20), (_e22 - _e23)) / _e26) + 0.5f), 0f, 1f);
}

fn glt_gate(q: vec2<f32>, yf: f32, yt: f32, light: f32, shade: f32) -> vec4<f32> {
    var q_1: vec2<f32>;
    var yf_1: f32;
    var yt_1: f32;
    var light_1: f32;
    var shade_1: f32;
    var af: f32;
    var at: f32;
    var c: vec4<f32>;
    var mf: f32;
    var mt: f32;
    var pf: f32;
    var t: vec4<f32>;
    var pt: f32;
    var t_1: vec4<f32>;

    q_1 = q;
    yf_1 = yf;
    yt_1 = yt;
    light_1 = light;
    shade_1 = shade;
    let _e22 = yf_1;
    af = ((0.0015f * min((abs(_e22) * 400f), 1f)) + 0.000001f);
    let _e33 = yt_1;
    at = ((0.0015f * min((abs(_e33) * 400f), 1f)) + 0.000001f);
    let _e59 = light_1;
    let _e60 = (vec3<f32>(1f, 0.95f, 0.84f) * _e59);
    c = vec4<f32>(_e60.x, _e60.y, _e60.z, 1f);
    let _e71 = q_1;
    let _e73 = yf_1;
    let _e75 = yf_1;
    let _e79 = af;
    let _e80 = glt_band(_e71.y, (_e73 - glt_MOUNT), ((_e75 + 1f) + glt_MOUNT), _e79);
    mf = _e80;
    let _e82 = q_1;
    let _e84 = yt_1;
    let _e86 = yt_1;
    let _e90 = at;
    let _e91 = glt_band(_e82.y, (_e84 - glt_MOUNT), ((_e86 + 1f) + glt_MOUNT), _e90);
    mt = _e91;
    let _e93 = c;
    let _e95 = c;
    let _e99 = mf;
    let _e100 = mt;
    let _e104 = (_e95.xyz * (1f - (0.96f * max(_e99, _e100))));
    c.x = _e104.x;
    c.y = _e104.y;
    c.z = _e104.z;
    let _e111 = q_1;
    let _e113 = yf_1;
    let _e114 = yf_1;
    let _e117 = af;
    let _e118 = glt_band(_e111.y, _e113, (_e114 + 1f), _e117);
    pf = _e118;
    let _e120 = pf;
    if (_e120 > 0f) {
        {
            let _e123 = q_1;
            let _e125 = q_1;
            let _e127 = yf_1;
            let _e130 = glt_getFromColor(vec2<f32>(_e123.x, (_e125.y - _e127)));
            t = _e130;
            let _e132 = c;
            let _e133 = t;
            let _e135 = t;
            let _e138 = shade_1;
            let _e139 = ((_e133.xyz * _e135.w) * _e138);
            let _e140 = t;
            let _e146 = pf;
            c = mix(_e132, vec4<f32>(_e139.x, _e139.y, _e139.z, _e140.w), vec4(_e146));
        }
    }
    let _e149 = q_1;
    let _e151 = yt_1;
    let _e152 = yt_1;
    let _e155 = at;
    let _e156 = glt_band(_e149.y, _e151, (_e152 + 1f), _e155);
    pt = _e156;
    let _e158 = pt;
    if (_e158 > 0f) {
        {
            let _e161 = q_1;
            let _e163 = q_1;
            let _e165 = yt_1;
            let _e168 = glt_getToColor(vec2<f32>(_e161.x, (_e163.y - _e165)));
            t_1 = _e168;
            let _e170 = c;
            let _e171 = t_1;
            let _e173 = t_1;
            let _e176 = shade_1;
            let _e177 = ((_e171.xyz * _e173.w) * _e176);
            let _e178 = t_1;
            let _e184 = pt;
            c = mix(_e170, vec4<f32>(_e177.x, _e177.y, _e177.z, _e178.w), vec4(_e184));
        }
    }
    let _e187 = c;
    return _e187;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_10: f32;
    var yf_2: f32;
    var yt_2: f32;
    var dp: f32 = 0.004f;
    var vf: f32;
    var vt: f32;
    var smear: f32;
    var b_2: f32;
    var radius: f32;
    var zoom: f32;
    var c0_: vec2<f32>;
    var env: f32;
    var fc: f32;
    var fl: f32;
    var d_1: vec2<f32>;
    var light_2: f32;
    var shade_2: f32;
    var c_1: vec4<f32>;
    var local_1: vec4<f32>;
    var i: i32 = 0i;
    var fi: f32;
    var a_2: f32;
    var o: vec2<f32>;
    var q_2: vec2<f32>;
    var local_2: vec4<f32>;

    uv_1 = uv;
    let _e13 = glt_progress;
    p_10 = _e13;
    let _e15 = p_10;
    let _e16 = glt_liftOut(_e15);
    yf_2 = _e16;
    let _e18 = p_10;
    let _e19 = glt_dropIn(_e18);
    yt_2 = _e19;
    let _e23 = p_10;
    let _e24 = dp;
    let _e26 = glt_liftOut((_e23 + _e24));
    let _e27 = p_10;
    let _e28 = dp;
    let _e30 = glt_liftOut((_e27 - _e28));
    let _e33 = dp;
    vf = ((_e26 - _e30) / (2f * _e33));
    let _e37 = p_10;
    let _e38 = dp;
    let _e40 = glt_dropIn((_e37 + _e38));
    let _e41 = p_10;
    let _e42 = dp;
    let _e44 = glt_dropIn((_e41 - _e42));
    let _e47 = dp;
    vt = ((_e40 - _e44) / (2f * _e47));
    let _e51 = vf;
    let _e53 = vt;
    smear = min((max(abs(_e51), abs(_e53)) * 0.012f), 0.07f);
    let _e61 = p_10;
    let _e62 = glt_blurAmount(_e61);
    b_2 = _e62;
    let _e67 = b_2;
    radius = (0.01f * _e67);
    let _e74 = b_2;
    zoom = (1f + (0.0125f * _e74));
    let _e78 = uv_1;
    let _e82 = zoom;
    c0_ = (((_e78 - vec2(0.5f)) / vec2(_e82)) + vec2(0.5f));
    let _e91 = p_10;
    let _e96 = p_10;
    env = (smoothstep(0f, 0.12f, _e91) * (1f - smoothstep(0.72f, 1f, _e96)));
    let _e101 = p_10;
    fc = (_e101 * 30f);
    let _e105 = fc;
    let _e107 = glt_hash(floor(_e105));
    let _e108 = fc;
    let _e112 = glt_hash((floor(_e108) + 1f));
    let _e115 = fc;
    fl = mix(_e107, _e112, smoothstep(0.3f, 0.7f, fract(_e115)));
    let _e120 = uv_1;
    let _e124 = glt_ratio;
    let _e129 = glt_ratio;
    let _e130 = glt_ratio;
    d_1 = (((_e120 - vec2(0.5f)) * vec2<f32>(_e124, 1f)) / vec2((0.5f * sqrt(((_e129 * _e130) + 1f)))));
    let _e141 = d_1;
    let _e142 = d_1;
    let _e150 = fl;
    let _e152 = env;
    light_2 = ((1f - (0.3f * dot(_e141, _e142))) * (1f - ((0.15f * _e150) * _e152)));
    let _e159 = light_2;
    let _e161 = env;
    shade_2 = mix(1f, (0.92f * _e159), _e161);
    let _e165 = radius;
    let _e166 = smear;
    if ((_e165 + _e166) < 0.0001f) {
        {
            let _e170 = c0_;
            let _e171 = yf_2;
            let _e172 = yt_2;
            let _e173 = light_2;
            let _e174 = shade_2;
            let _e175 = glt_gate(_e170, _e171, _e172, _e173, _e174);
            c_1 = _e175;
            let _e176 = c_1;
            if (_e176.w > 0f) {
                let _e180 = c_1;
                let _e182 = c_1;
                let _e185 = (_e180.xyz / vec3(_e182.w));
                let _e186 = c_1;
                local_1 = vec4<f32>(_e185.x, _e185.y, _e185.z, _e186.w);
            } else {
                local_1 = vec4(0f);
            }
            let _e195 = local_1;
            return _e195;
        }
    }
    c_1 = vec4(0f);
    loop {
        let _e200 = i;
        if !((_e200 < glt_TAPS)) {
            break;
        }
        {
            let _e206 = i;
            fi = f32(_e206);
            let _e209 = fi;
            a_2 = (_e209 * 2.39996f);
            let _e213 = fi;
            let _e220 = a_2;
            let _e222 = glt_ratio;
            let _e224 = a_2;
            let _e228 = radius;
            o = ((sqrt(((_e213 + 0.5f) / 16f)) * vec2<f32>((cos(_e220) / _e222), sin(_e224))) * _e228);
            let _e232 = o;
            let _e234 = fi;
            let _e242 = smear;
            o.y = (_e232.y + ((((_e234 + 0.5f) / 16f) - 0.5f) * _e242));
            let _e247 = c0_;
            let _e248 = o;
            q_2 = (vec2(1f) - abs((vec2(1f) - abs((_e247 + _e248)))));
            let _e257 = c_1;
            let _e258 = q_2;
            let _e259 = yf_2;
            let _e260 = yt_2;
            let _e261 = light_2;
            let _e262 = shade_2;
            let _e263 = glt_gate(_e258, _e259, _e260, _e261, _e262);
            c_1 = (_e257 + _e263);
        }
        continuing {
            let _e203 = i;
            i = (_e203 + 1i);
        }
    }
    let _e265 = c_1;
    c_1 = (_e265 / vec4(16f));
    let _e270 = c_1;
    if (_e270.w > 0f) {
        let _e274 = c_1;
        let _e276 = c_1;
        let _e279 = (_e274.xyz / vec3(_e276.w));
        let _e280 = c_1;
        local_2 = vec4<f32>(_e279.x, _e279.y, _e279.z, _e280.w);
    } else {
        local_2 = vec4(0f);
    }
    let _e289 = local_2;
    return _e289;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
