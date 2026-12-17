// SPDX-License-Identifier: MIT
// GalacticYear from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_lean: f32 = 0.5f;

const glt_stars: f32 = 1f;

const glt_glow: f32 = 1f;

const glt_TAPS: i32 = 14i;

const glt_TAU: f32 = 6.2831855f;

const glt_DELAY: f32 = 0.3f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;
    var a: vec3<f32>;

    p_5 = p_4;
    let _e11 = p_5;
    a = fract((vec3<f32>(_e11.xyx) * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e21 = a;
    let _e22 = a;
    let _e23 = a;
    a = (_e21 + vec3(dot(_e22, (_e23.yzx + vec3(33.33f)))));
    let _e31 = a;
    let _e33 = a;
    let _e36 = a;
    return fract(((_e31.xx + _e33.yz) * _e36.zy));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e13 = v_1;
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

fn glt_turn(v_2: vec2<f32>, a_1: f32) -> vec2<f32> {
    var v_3: vec2<f32>;
    var a_2: f32;
    var c_2: f32;
    var s: f32;

    v_3 = v_2;
    a_2 = a_1;
    let _e13 = a_2;
    c_2 = cos(_e13);
    let _e16 = a_2;
    s = sin(_e16);
    let _e19 = c_2;
    let _e20 = v_3;
    let _e23 = s;
    let _e24 = v_3;
    let _e28 = c_2;
    let _e29 = v_3;
    let _e32 = s;
    let _e33 = v_3;
    return vec2<f32>(((_e19 * _e20.x) + (_e23 * _e24.y)), ((_e28 * _e29.y) - (_e32 * _e33.x)));
}

fn glt_lap(r: f32, t: f32) -> f32 {
    var r_1: f32;
    var t_1: f32;
    var x: f32;

    r_1 = r;
    t_1 = t;
    let _e13 = t_1;
    let _e14 = r_1;
    x = clamp(((_e13 - (glt_DELAY * sqrt(_e14))) / 0.7f), 0f, 1f);
    let _e28 = x;
    let _e31 = x;
    return smoothstep(0f, 1f, (_e28 * (1.35f - (0.35f * _e31))));
}

fn glt_look(p_6: vec2<f32>, k: f32) -> vec4<f32> {
    var p_7: vec2<f32>;
    var k_1: f32;
    var q: vec2<f32>;

    p_7 = p_6;
    k_1 = k;
    let _e13 = p_7;
    let _e14 = k_1;
    let _e16 = glt_turn(_e13, (glt_TAU * _e14));
    let _e17 = glt_ratio;
    let _e24 = glt_mirror(((_e16 / vec2<f32>(_e17, 1f)) + vec2(0.5f)));
    q = _e24;
    let _e26 = q;
    let _e27 = glt_getFromColor(_e26);
    let _e28 = glt_pm(_e27);
    let _e29 = q;
    let _e30 = glt_getToColor(_e29);
    let _e31 = glt_pm(_e30);
    let _e34 = k_1;
    return mix(_e28, _e31, vec4(smoothstep(0.3f, 0.6f, _e34)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var e: f32;
    var asp: vec2<f32>;
    var p_8: vec2<f32>;
    var r_2: f32;
    var rr: f32;
    var c_3: vec4<f32> = vec4(0f);
    var i: i32 = 0i;
    var k_2: f32;
    var g: vec2<f32>;
    var sky: f32 = 0f;
    var i_1: i32 = 0i;
    var fi: f32;
    var v_4: vec2<f32>;
    var id: vec2<f32>;
    var h: vec2<f32>;
    var mag: f32;
    var lum: f32;
    var lit: f32;

    uv_1 = uv;
    let _e12 = glt_progress;
    e = sin((3.1415927f * _e12));
    let _e16 = e;
    let _e17 = e;
    e = (_e16 * _e17);
    let _e19 = glt_ratio;
    asp = vec2<f32>(_e19, 1f);
    let _e23 = uv_1;
    let _e27 = asp;
    let _e31 = glt_progress;
    let _e34 = glt_turn(((_e23 - vec2(0.5f)) * _e27), (1.2f - (1.8f * _e31)));
    p_8 = _e34;
    let _e36 = p_8;
    let _e39 = e;
    let _e44 = e;
    p_8 = (_e36 * vec2<f32>((1f / (1f + (glt_lean * _e39))), (1f + (glt_lean * _e44))));
    let _e49 = p_8;
    let _e51 = glt_progress;
    let _e55 = glt_turn(_e49, ((1.8f * _e51) - 1.2f));
    p_8 = _e55;
    let _e56 = p_8;
    r_2 = length(_e56);
    let _e60 = r_2;
    let _e62 = asp;
    rr = min(((2f * _e60) / length(_e62)), 1f);
    loop {
        let _e73 = i;
        if !((_e73 < glt_TAPS)) {
            break;
        }
        let _e79 = c_3;
        let _e80 = p_8;
        let _e81 = rr;
        let _e82 = glt_progress;
        let _e83 = i;
        let _e94 = e;
        let _e97 = glt_lap(_e81, (_e82 + (((((f32(_e83) + 0.5f) / 14f) - 0.5f) * 0.04f) * _e94)));
        let _e98 = glt_look(_e80, _e97);
        c_3 = (_e79 + _e98);
        continuing {
            let _e76 = i;
            i = (_e76 + 1i);
        }
    }
    let _e100 = c_3;
    c_3 = (_e100 / vec4(14f));
    let _e105 = c_3;
    if (_e105.w <= 0f) {
        return vec4(0f);
    }
    let _e111 = c_3;
    let _e113 = c_3;
    let _e115 = c_3;
    let _e118 = (_e113.xyz / vec3(_e115.w));
    c_3.x = _e118.x;
    c_3.y = _e118.y;
    c_3.z = _e118.z;
    let _e125 = rr;
    let _e126 = glt_progress;
    let _e127 = glt_lap(_e125, _e126);
    k_2 = _e127;
    let _e129 = p_8;
    let _e130 = k_2;
    let _e132 = glt_turn(_e129, (glt_TAU * _e130));
    g = _e132;
    loop {
        let _e138 = i_1;
        if !((_e138 < 2i)) {
            break;
        }
        {
            let _e145 = i_1;
            fi = f32(_e145);
            let _e148 = g;
            let _e151 = fi;
            v_4 = (_e148 * (48f + (40f * _e151)));
            let _e156 = v_4;
            id = floor(_e156);
            let _e159 = id;
            let _e161 = fi;
            let _e165 = glt_hash((_e159 + vec2((17f * _e161))));
            h = _e165;
            let _e169 = r_2;
            let _e177 = h;
            mag = smoothstep((0.8f - (0.5f * exp((-(_e169) * 5f)))), 1f, _e177.y);
            let _e181 = sky;
            let _e182 = mag;
            let _e186 = v_4;
            let _e187 = id;
            let _e193 = h;
            sky = (_e181 + (_e182 * (1f - smoothstep(0f, 0.3f, length((((_e186 - _e187) - vec2(0.3f)) - (0.4f * _e193)))))));
        }
        continuing {
            let _e142 = i_1;
            i_1 = (_e142 + 1i);
        }
    }
    let _e201 = c_3;
    lum = dot(_e201.xyz, vec3<f32>(0.299f, 0.587f, 0.114f));
    let _e209 = c_3;
    let _e211 = c_3;
    let _e215 = e;
    let _e219 = rr;
    let _e223 = lum;
    let _e227 = (_e211.xyz * (1f - (((0.4f * _e215) * smoothstep(0.1f, 0.9f, _e219)) * (1f - _e223))));
    c_3.x = _e227.x;
    c_3.y = _e227.y;
    c_3.z = _e227.z;
    let _e234 = sky;
    let _e238 = k_2;
    let _e241 = k_2;
    let _e246 = lum;
    let _e253 = lum;
    lit = ((((((glt_stars * _e234) * 4f) * _e238) * (1f - _e241)) * (0.5f + (2.5f * _e246))) * (1f - smoothstep(0.35f, 0.75f, _e253)));
    let _e258 = c_3;
    let _e260 = c_3;
    let _e262 = e;
    let _e263 = lit;
    let _e264 = c_3;
    let _e270 = r_2;
    let _e283 = (_e260.xyz + (_e262 * ((_e263 * _e264.xyz) + ((0.6f * exp((-(_e270) * 8f))) * vec3<f32>(1f, 0.86f, 0.62f)))));
    c_3.x = _e283.x;
    c_3.y = _e283.y;
    c_3.z = _e283.z;
    let _e290 = c_3;
    let _e294 = min(_e290.xyz, vec3(1f));
    let _e295 = c_3;
    return vec4<f32>(_e294.x, _e294.y, _e294.z, _e295.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
