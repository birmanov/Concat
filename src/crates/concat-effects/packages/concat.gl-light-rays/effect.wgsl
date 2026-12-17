// SPDX-License-Identifier: MIT
// LightRays from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_center: vec2<f32> = vec2<f32>(0.5f, 0.6f);

const glt_drift: f32 = 0.15f;

const glt_reach: f32 = 0.6f;

const glt_threshold: f32 = 0.65f;

const glt_intensity: f32 = 1.5f;

const glt_tint: vec3<f32> = vec3<f32>(1f, 0.82f, 0.55f);

const glt_TAPS: i32 = 20i;

const glt_SHAFTS: f32 = 23f;

const glt_PI: f32 = 3.1415927f;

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
    let _e14 = v_1;
    v3_ = fract((vec3<f32>(_e14.xyx) * 0.1031f));
    let _e21 = v3_;
    let _e22 = v3_;
    let _e23 = v3_;
    v3_ = (_e21 + vec3(dot(_e22, (_e23.yzx + vec3(33.33f)))));
    let _e31 = v3_;
    let _e33 = v3_;
    let _e36 = v3_;
    return fract(((_e31.x + _e33.y) * _e36.z));
}

fn glt_shaftNoise(t: f32, n: f32, seed: f32) -> f32 {
    var t_1: f32;
    var n_1: f32;
    var seed_1: f32;
    var x: f32;
    var i: f32;
    var f: f32;
    var a: f32;
    var b: f32;

    t_1 = t;
    n_1 = n;
    seed_1 = seed;
    let _e18 = t_1;
    let _e19 = n_1;
    x = (_e18 * _e19);
    let _e22 = x;
    i = floor(_e22);
    let _e25 = x;
    let _e26 = i;
    f = (_e25 - _e26);
    let _e29 = i;
    let _e30 = n_1;
    let _e35 = seed_1;
    let _e37 = glt_hash12_(vec2<f32>((_e29 - (floor((_e29 / _e30)) * _e30)), _e35));
    a = _e37;
    let _e39 = i;
    let _e41 = (_e39 + 1f);
    let _e42 = n_1;
    let _e47 = seed_1;
    let _e49 = glt_hash12_(vec2<f32>((_e41 - (floor((_e41 / _e42)) * _e42)), _e47));
    b = _e49;
    let _e51 = a;
    let _e52 = b;
    let _e53 = f;
    let _e54 = f;
    let _e58 = f;
    return mix(_e51, _e52, ((_e53 * _e54) * (3f - (2f * _e58))));
}

fn glt_mirror(v_2: vec2<f32>) -> vec2<f32> {
    var v_3: vec2<f32>;

    v_3 = v_2;
    let _e16 = v_3;
    let _e18 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e16 - (floor((_e16 / _e18)) * _e18)))));
}

fn glt_glow(c: vec4<f32>, knee: f32) -> vec3<f32> {
    var c_1: vec4<f32>;
    var knee_1: f32;
    var lum: f32;

    c_1 = c;
    knee_1 = knee;
    let _e16 = c_1;
    lum = dot(_e16.xyz, vec3<f32>(0.2126f, 0.7152f, 0.0722f));
    let _e24 = c_1;
    let _e26 = c_1;
    let _e29 = knee_1;
    let _e30 = knee_1;
    let _e33 = lum;
    return ((_e24.xyz * _e26.w) * smoothstep(_e29, (_e30 + 0.2f), _e33));
}

fn glt_light(st: vec2<f32>, knee_2: f32, m: f32) -> vec3<f32> {
    var st_1: vec2<f32>;
    var knee_3: f32;
    var m_1: f32;

    st_1 = st;
    knee_3 = knee_2;
    m_1 = m;
    let _e18 = m_1;
    if (_e18 <= 0f) {
        let _e21 = st_1;
        let _e22 = glt_getFromColor(_e21);
        let _e23 = knee_3;
        let _e24 = glt_glow(_e22, _e23);
        return _e24;
    }
    let _e25 = m_1;
    if (_e25 >= 1f) {
        let _e28 = st_1;
        let _e29 = glt_getToColor(_e28);
        let _e30 = knee_3;
        let _e31 = glt_glow(_e29, _e30);
        return _e31;
    }
    let _e32 = st_1;
    let _e33 = glt_getFromColor(_e32);
    let _e34 = knee_3;
    let _e35 = glt_glow(_e33, _e34);
    let _e36 = st_1;
    let _e37 = glt_getToColor(_e36);
    let _e38 = knee_3;
    let _e39 = glt_glow(_e37, _e38);
    let _e40 = m_1;
    return mix(_e35, _e39, vec3(_e40));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var local: f32;
    var amount: f32;
    var peak: f32;
    var m_2: f32;
    var fromColor: vec4<f32>;
    var toColor: vec4<f32>;
    var local_1: vec4<f32>;
    var origin: vec2<f32>;
    var len: f32;
    var knee_4: f32;
    var jitter: f32;
    var rays: vec3<f32> = vec3(0f);
    var total: f32 = 0f;
    var i_1: i32 = 0i;
    var s: f32;
    var w: f32;
    var hue: vec3<f32>;
    var d: vec2<f32>;
    var local_2: f32;
    var turn: f32;
    var shafts: f32;
    var c_2: vec4<f32>;
    var base: vec3<f32>;

    uv_1 = uv;
    let _e14 = glt_progress;
    p_4 = _e14;
    let _e16 = p_4;
    if (_e16 < 0.5f) {
        let _e21 = p_4;
        local = smoothstep(0f, 0.5f, _e21);
    } else {
        let _e26 = p_4;
        local = (1f - smoothstep(0.5f, 1f, _e26));
    }
    let _e30 = local;
    amount = _e30;
    let _e32 = amount;
    let _e33 = amount;
    let _e35 = amount;
    peak = ((_e32 * _e33) * _e35);
    let _e40 = p_4;
    m_2 = smoothstep(0.46f, 0.54f, _e40);
    let _e43 = uv_1;
    let _e44 = glt_getFromColor(_e43);
    fromColor = _e44;
    let _e46 = uv_1;
    let _e47 = glt_getToColor(_e46);
    toColor = _e47;
    let _e49 = amount;
    if (_e49 <= 0f) {
        let _e52 = m_2;
        if (_e52 < 0.5f) {
            let _e55 = fromColor;
            local_1 = _e55;
        } else {
            let _e56 = toColor;
            local_1 = _e56;
        }
        let _e58 = local_1;
        return _e58;
    }
    let _e59 = p_4;
    origin = (glt_center + vec2<f32>((glt_drift * (_e59 - 0.5f)), 0f));
    let _e67 = amount;
    len = (glt_reach * _e67);
    let _e73 = peak;
    knee_4 = mix(glt_threshold, 0.48749998f, _e73);
    let _e76 = uv_1;
    let _e77 = glt_ratio;
    let _e84 = glt_hash12_(floor(((_e76 * vec2<f32>(_e77, 1f)) * 997f)));
    jitter = _e84;
    loop {
        let _e93 = i_1;
        if !((_e93 < glt_TAPS)) {
            break;
        }
        {
            let _e99 = i_1;
            let _e101 = jitter;
            s = ((f32(_e99) + _e101) / 20f);
            let _e109 = s;
            w = exp((-2f * _e109));
            let _e117 = s;
            hue = mix(vec3(1f), glt_tint, vec3(smoothstep(0f, 0.6f, _e117)));
            let _e122 = rays;
            let _e123 = w;
            let _e124 = hue;
            let _e126 = uv_1;
            let _e127 = origin;
            let _e128 = s;
            let _e129 = len;
            let _e133 = glt_mirror(mix(_e126, _e127, vec2((_e128 * _e129))));
            let _e134 = knee_4;
            let _e135 = m_2;
            let _e136 = glt_light(_e133, _e134, _e135);
            rays = (_e122 + ((_e123 * _e124) * _e136));
            let _e139 = total;
            let _e140 = w;
            total = (_e139 + _e140);
        }
        continuing {
            let _e96 = i_1;
            i_1 = (_e96 + 1i);
        }
    }
    let _e142 = uv_1;
    let _e143 = origin;
    let _e145 = glt_ratio;
    d = ((_e142 - _e143) * vec2<f32>(_e145, 1f));
    let _e150 = d;
    if (length(_e150) > 0.000001f) {
        let _e154 = d;
        let _e156 = d;
        local_2 = ((atan2(_e154.y, _e156.x) / 6.2831855f) + 0.5f);
    } else {
        local_2 = 0f;
    }
    let _e167 = local_2;
    turn = _e167;
    let _e170 = turn;
    let _e172 = p_4;
    let _e177 = glt_shaftNoise(fract((_e170 + (0.03f * _e172))), glt_SHAFTS, 1f);
    let _e180 = turn;
    let _e182 = p_4;
    let _e192 = glt_shaftNoise(fract((_e180 - (0.05f * _e182))), 47f, 7f);
    shafts = ((0.6f * _e177) + (0.4f * _e192));
    let _e196 = rays;
    let _e202 = shafts;
    let _e207 = d;
    rays = (_e196 * mix(1f, mix(0.2f, 1.6f, smoothstep(0.15f, 0.85f, _e202)), smoothstep(0f, 0.3f, length(_e207))));
    let _e212 = rays;
    let _e213 = amount;
    let _e217 = peak;
    let _e221 = total;
    rays = (_e212 * (((glt_intensity * _e213) * (1f + (3f * _e217))) / _e221));
    let _e226 = rays;
    rays = (0.9f * (vec3(1f) - exp(-(_e226))));
    let _e232 = fromColor;
    let _e234 = fromColor;
    let _e236 = (_e232.xyz * _e234.w);
    let _e237 = fromColor;
    let _e243 = toColor;
    let _e245 = toColor;
    let _e247 = (_e243.xyz * _e245.w);
    let _e248 = toColor;
    let _e254 = m_2;
    c_2 = mix(vec4<f32>(_e236.x, _e236.y, _e236.z, _e237.w), vec4<f32>(_e247.x, _e247.y, _e247.z, _e248.w), vec4(_e254));
    let _e258 = c_2;
    if (_e258.w <= 0f) {
        return vec4(0f);
    }
    let _e264 = c_2;
    let _e266 = c_2;
    let _e272 = peak;
    base = min(((_e264.xyz / vec3(_e266.w)) * (1f + (0.2f * _e272))), vec3(1f));
    let _e280 = base;
    let _e281 = rays;
    let _e283 = base;
    let _e284 = rays;
    let _e286 = ((_e280 + _e281) - (_e283 * _e284));
    let _e287 = c_2;
    return vec4<f32>(_e286.x, _e286.y, _e286.z, _e287.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
