// SPDX-License-Identifier: MIT
// LightStreaks from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_reach: f32 = 0.6f;

const glt_threshold: f32 = 0.7f;

const glt_intensity: f32 = 1.5f;

const glt_tint: vec3<f32> = vec3<f32>(0.45f, 0.7f, 1f);

const glt_blur: f32 = 0.1f;

const glt_vertical: bool = false;

const glt_BLUR_TAPS: i32 = 6i;

const glt_STREAK_TAPS: i32 = 11i;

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
    let _e13 = v_1;
    v3_ = fract((vec3<f32>(_e13.xyx) * 0.1031f));
    let _e20 = v3_;
    let _e21 = v3_;
    let _e22 = v3_;
    v3_ = (_e20 + vec3(dot(_e21, (_e22.yzx + vec3(33.33f)))));
    let _e30 = v3_;
    let _e32 = v3_;
    let _e35 = v3_;
    return fract(((_e30.x + _e32.y) * _e35.z));
}

fn glt_mirror(v_2: vec2<f32>) -> vec2<f32> {
    var v_3: vec2<f32>;

    v_3 = v_2;
    let _e15 = v_3;
    let _e17 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e15 - (floor((_e15 / _e17)) * _e17)))));
}

fn glt_frame(st: vec2<f32>, m: f32) -> vec4<f32> {
    var st_1: vec2<f32>;
    var m_1: f32;

    st_1 = st;
    m_1 = m;
    let _e15 = m_1;
    if (_e15 <= 0f) {
        let _e18 = st_1;
        let _e19 = glt_getFromColor(_e18);
        return _e19;
    }
    let _e20 = m_1;
    if (_e20 >= 1f) {
        let _e23 = st_1;
        let _e24 = glt_getToColor(_e23);
        return _e24;
    }
    let _e25 = st_1;
    let _e26 = glt_getFromColor(_e25);
    let _e27 = st_1;
    let _e28 = glt_getToColor(_e27);
    let _e29 = m_1;
    return mix(_e26, _e28, vec4(_e29));
}

fn glt_glow(c: vec4<f32>, knee: f32) -> vec3<f32> {
    var c_1: vec4<f32>;
    var knee_1: f32;
    var lum: f32;

    c_1 = c;
    knee_1 = knee;
    let _e15 = c_1;
    lum = dot(_e15.xyz, vec3<f32>(0.2126f, 0.7152f, 0.0722f));
    let _e23 = c_1;
    let _e25 = c_1;
    let _e28 = knee_1;
    let _e29 = knee_1;
    let _e32 = lum;
    return ((_e23.xyz * _e25.w) * smoothstep(_e28, (_e29 + 0.2f), _e32));
}

fn glt_light(st_2: vec2<f32>, m_2: f32, incoming: bool) -> vec4<f32> {
    var st_3: vec2<f32>;
    var m_3: f32;
    var incoming_1: bool;
    var local: vec4<f32>;

    st_3 = st_2;
    m_3 = m_2;
    incoming_1 = incoming;
    let _e17 = m_3;
    if (_e17 <= 0f) {
        let _e20 = st_3;
        let _e21 = glt_getFromColor(_e20);
        return _e21;
    }
    let _e22 = m_3;
    if (_e22 >= 1f) {
        let _e25 = st_3;
        let _e26 = glt_getToColor(_e25);
        return _e26;
    }
    let _e27 = incoming_1;
    if _e27 {
        let _e28 = st_3;
        let _e29 = glt_getToColor(_e28);
        local = _e29;
    } else {
        let _e30 = st_3;
        let _e31 = glt_getFromColor(_e30);
        local = _e31;
    }
    let _e33 = local;
    return _e33;
}

fn glt_lightWeight(m_4: f32, incoming_2: bool) -> f32 {
    var m_5: f32;
    var incoming_3: bool;
    var local_1: f32;

    m_5 = m_4;
    incoming_3 = incoming_2;
    let _e15 = m_5;
    let _e18 = m_5;
    if ((_e15 <= 0f) || (_e18 >= 1f)) {
        return 1f;
    }
    let _e23 = incoming_3;
    if _e23 {
        let _e25 = m_5;
        local_1 = (2f * _e25);
    } else {
        let _e29 = m_5;
        local_1 = (2f * (1f - _e29));
    }
    let _e33 = local_1;
    return _e33;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var local_2: f32;
    var amount: f32;
    var peak: f32;
    var m_6: f32;
    var local_3: vec2<f32>;
    var axis: vec2<f32>;
    var jitter: f32;
    var smear: f32;
    var base: vec3<f32> = vec3(0f);
    var alpha: f32 = 0f;
    var total: f32 = 0f;
    var i: i32 = 0i;
    var t: f32;
    var w: f32;
    var incoming_4: bool;
    var c_2: vec4<f32>;
    var falloff: f32;
    var knee_2: f32;
    var streak: vec3<f32>;
    var weights: f32 = 1f;
    var k: i32 = 1i;
    var d: f32;
    var span: f32;
    var hue: vec3<f32>;
    var w_1: f32;
    var incoming_5: bool;
    var ahead: vec4<f32>;
    var behind: vec4<f32>;
    var color: vec3<f32>;
    var a: f32;

    uv_1 = uv;
    let _e13 = glt_progress;
    p_4 = _e13;
    let _e15 = p_4;
    if (_e15 < 0.5f) {
        let _e20 = p_4;
        local_2 = smoothstep(0f, 0.5f, _e20);
    } else {
        let _e24 = p_4;
        local_2 = pow((2f - (2f * _e24)), 3f);
    }
    let _e30 = local_2;
    amount = _e30;
    let _e32 = amount;
    let _e33 = amount;
    let _e35 = amount;
    peak = ((_e32 * _e33) * _e35);
    let _e40 = p_4;
    m_6 = smoothstep(0.44f, 0.56f, _e40);
    if glt_vertical {
        local_3 = vec2<f32>(0f, 1f);
    } else {
        local_3 = vec2<f32>(1f, 0f);
    }
    let _e50 = local_3;
    axis = _e50;
    let _e52 = uv_1;
    let _e53 = glt_ratio;
    let _e60 = glt_hash12_(floor(((_e52 * vec2<f32>(_e53, 1f)) * 997f)));
    jitter = (_e60 - 0.5f);
    let _e64 = amount;
    smear = (glt_blur * _e64);
    loop {
        let _e76 = i;
        if !((_e76 < glt_BLUR_TAPS)) {
            break;
        }
        {
            let _e82 = i;
            let _e86 = jitter;
            t = ((((f32(_e82) + 0.5f) + _e86) / 6f) - 0.5f);
            let _e95 = t;
            w = (1f - abs(_e95));
            let _e99 = total;
            let _e100 = w;
            total = (_e99 + _e100);
            let _e102 = i;
            let _e103 = f32(_e102);
            incoming_4 = ((_e103 - (floor((_e103 / 2f)) * 2f)) > 0.5f);
            let _e112 = w;
            let _e113 = m_6;
            let _e114 = incoming_4;
            let _e115 = glt_lightWeight(_e113, _e114);
            w = (_e112 * _e115);
            let _e117 = uv_1;
            let _e118 = axis;
            let _e119 = t;
            let _e121 = smear;
            let _e124 = glt_mirror((_e117 + ((_e118 * _e119) * _e121)));
            let _e125 = m_6;
            let _e126 = incoming_4;
            let _e127 = glt_light(_e124, _e125, _e126);
            c_2 = _e127;
            let _e129 = base;
            let _e130 = w;
            let _e131 = c_2;
            let _e134 = c_2;
            base = (_e129 + ((_e130 * _e131.xyz) * _e134.w));
            let _e138 = alpha;
            let _e139 = w;
            let _e140 = c_2;
            alpha = (_e138 + (_e139 * _e140.w));
        }
        continuing {
            let _e79 = i;
            i = (_e79 + 1i);
        }
    }
    let _e144 = base;
    let _e145 = total;
    base = (_e144 / vec3(_e145));
    let _e148 = alpha;
    let _e149 = total;
    alpha = (_e148 / _e149);
    let _e154 = amount;
    falloff = (0.15f * _e154);
    let _e160 = peak;
    knee_2 = mix(glt_threshold, 0.56f, _e160);
    let _e163 = uv_1;
    let _e164 = m_6;
    let _e165 = glt_frame(_e163, _e164);
    let _e166 = knee_2;
    let _e167 = glt_glow(_e165, _e166);
    streak = _e167;
    loop {
        let _e173 = k;
        if !((_e173 <= glt_STREAK_TAPS)) {
            break;
        }
        {
            let _e180 = k;
            let _e183 = jitter;
            d = (exp((0.14f * (f32(_e180) + (0.8f * _e183)))) - 1f);
            let _e192 = d;
            span = (0.14f * (_e192 + 1f));
            let _e201 = d;
            hue = mix(vec3(1f), glt_tint, vec3(smoothstep(0f, 0.8f, _e201)));
            let _e206 = hue;
            let _e207 = d;
            hue = (_e206 * exp((-(_e207) * vec3<f32>(0.6f, 0.2f, -0.15f))));
            let _e217 = d;
            let _e220 = span;
            w_1 = ((exp(-(_e217)) * _e220) * 4f);
            let _e225 = k;
            let _e226 = f32(_e225);
            incoming_5 = ((_e226 - (floor((_e226 / 2f)) * 2f)) > 0.5f);
            let _e235 = uv_1;
            let _e236 = axis;
            let _e237 = d;
            let _e239 = falloff;
            let _e242 = glt_mirror((_e235 + ((_e236 * _e237) * _e239)));
            let _e243 = m_6;
            let _e244 = incoming_5;
            let _e245 = glt_light(_e242, _e243, _e244);
            ahead = _e245;
            let _e247 = uv_1;
            let _e248 = axis;
            let _e249 = d;
            let _e251 = falloff;
            let _e254 = glt_mirror((_e247 - ((_e248 * _e249) * _e251)));
            let _e255 = m_6;
            let _e256 = incoming_5;
            let _e258 = glt_light(_e254, _e255, !(_e256));
            behind = _e258;
            let _e260 = streak;
            let _e261 = w_1;
            let _e262 = hue;
            let _e264 = ahead;
            let _e265 = knee_2;
            let _e266 = glt_glow(_e264, _e265);
            let _e267 = m_6;
            let _e268 = incoming_5;
            let _e269 = glt_lightWeight(_e267, _e268);
            let _e271 = behind;
            let _e272 = knee_2;
            let _e273 = glt_glow(_e271, _e272);
            let _e274 = m_6;
            let _e275 = incoming_5;
            let _e277 = glt_lightWeight(_e274, !(_e275));
            streak = (_e260 + ((_e261 * _e262) * ((_e266 * _e269) + (_e273 * _e277))));
            let _e282 = weights;
            let _e284 = w_1;
            weights = (_e282 + (2f * _e284));
        }
        continuing {
            let _e176 = k;
            k = (_e176 + 1i);
        }
    }
    let _e287 = streak;
    let _e288 = amount;
    let _e292 = peak;
    let _e298 = weights;
    streak = (_e287 * ((((glt_intensity * _e288) * (0.6f + (2.4f * _e292))) * 2f) / _e298));
    let _e303 = streak;
    streak = (0.85f * (vec3(1f) - exp(-(_e303))));
    let _e309 = base;
    let _e312 = peak;
    let _e316 = alpha;
    base = min((_e309 * (1f + (0.2f * _e312))), vec3(_e316));
    let _e319 = base;
    let _e320 = streak;
    let _e322 = base;
    let _e323 = streak;
    color = ((_e319 + _e320) - (_e322 * _e323));
    let _e327 = alpha;
    let _e328 = streak;
    let _e330 = streak;
    let _e332 = streak;
    let _e337 = alpha;
    a = (_e327 + (max(_e328.x, max(_e330.y, _e332.z)) * (1f - _e337)));
    let _e342 = color;
    let _e343 = a;
    let _e352 = clamp((_e342 / vec3(max(_e343, 0.00001f))), vec3(0f), vec3(1f));
    let _e353 = a;
    return vec4<f32>(_e352.x, _e352.y, _e352.z, _e353);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
