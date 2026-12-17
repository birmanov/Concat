// SPDX-License-Identifier: MIT
// SoapDrop from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_center: vec2<f32> = vec2<f32>(0.42f, 0.56f);

const glt_crumple: f32 = 0.8f;

const glt_TAU: f32 = 6.2831855f;

const glt_AA: f32 = 0.002f;

const glt_LIGHT: vec3<f32> = vec3<f32>(-0.45f, 0.55f, 0.7f);

const glt_LIGHT_XY: vec2<f32> = vec2<f32>(-0.633f, 0.774f);

const glt_HALFWAY: vec3<f32> = vec3<f32>(-0.244f, 0.299f, 0.923f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_sdHash(p_4: f32) -> f32 {
    var p_5: f32;

    p_5 = p_4;
    let _e12 = p_5;
    p_5 = fract((_e12 * 0.1031f));
    let _e16 = p_5;
    let _e17 = p_5;
    p_5 = (_e16 * (_e17 + 33.33f));
    let _e21 = p_5;
    let _e22 = p_5;
    let _e23 = p_5;
    p_5 = (_e21 * (_e22 + _e23));
    let _e26 = p_5;
    return fract(_e26);
}

fn glt_sdNoise(x: f32, n: f32) -> f32 {
    var x_1: f32;
    var n_1: f32;
    var i: f32;
    var f: f32;

    x_1 = x;
    n_1 = n;
    let _e14 = x_1;
    i = floor(_e14);
    let _e17 = x_1;
    f = fract(_e17);
    let _e20 = f;
    let _e21 = f;
    let _e25 = f;
    f = ((_e20 * _e21) * (3f - (2f * _e25)));
    let _e29 = i;
    let _e30 = n_1;
    let _e35 = glt_sdHash((_e29 - (floor((_e29 / _e30)) * _e30)));
    let _e36 = i;
    let _e38 = (_e36 + 1f);
    let _e39 = n_1;
    let _e44 = glt_sdHash((_e38 - (floor((_e38 / _e39)) * _e39)));
    let _e45 = f;
    return mix(_e35, _e44, _e45);
}

fn glt_sdMirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e14 = v_1;
    let _e16 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e14 - (floor((_e14 / _e16)) * _e16)))));
}

fn glt_sdAngle(q: vec2<f32>) -> f32 {
    var q_1: vec2<f32>;

    q_1 = q;
    let _e12 = q_1;
    let _e14 = q_1;
    return ((atan2(_e12.y, (_e14.x + 0.000000001f)) / glt_TAU) + 0.5f);
}

fn glt_sdFront(th: f32, R: f32) -> f32 {
    var th_1: f32;
    var R_1: f32;

    th_1 = th;
    R_1 = R;
    let _e14 = R_1;
    let _e19 = th_1;
    let _e23 = glt_sdNoise((_e19 * 7f), 7f);
    let _e25 = th_1;
    let _e29 = glt_sdNoise((_e25 * 19f), 19f);
    return (_e14 * (1f + (0.064f * ((_e23 + (0.5f * _e29)) - 0.75f))));
}

fn glt_sdHeight(q_2: vec2<f32>, R0_: f32, L: f32) -> f32 {
    var q_3: vec2<f32>;
    var R0_1: f32;
    var L_1: f32;
    var r: f32;
    var th_2: f32;
    var R_2: f32;
    var d: f32;
    var comp: f32;
    var T: f32;
    var wob: f32;
    var folds: f32;
    var lip: f32;

    q_3 = q_2;
    R0_1 = R0_;
    L_1 = L;
    let _e16 = q_3;
    r = length(_e16);
    let _e19 = q_3;
    let _e20 = glt_sdAngle(_e19);
    th_2 = _e20;
    let _e22 = th_2;
    let _e23 = R0_1;
    let _e24 = glt_sdFront(_e22, _e23);
    R_2 = _e24;
    let _e26 = r;
    let _e27 = R_2;
    d = max((_e26 - _e27), 0f);
    let _e32 = R_2;
    let _e33 = L_1;
    let _e35 = d;
    let _e37 = L_1;
    comp = ((_e32 / _e33) * exp((-(_e35) / _e37)));
    let _e42 = comp;
    let _e44 = comp;
    T = (_e42 / (1f + _e44));
    let _e49 = th_2;
    let _e53 = glt_sdNoise((_e49 * 13f), 13f);
    let _e56 = th_2;
    let _e60 = glt_sdNoise((_e56 * 37f), 37f);
    wob = ((9f * _e53) + (7f * _e60));
    let _e64 = d;
    let _e67 = wob;
    let _e70 = th_2;
    let _e73 = d;
    let _e78 = glt_sdNoise(((_e70 * 53f) + (_e73 * 40f)), 53f);
    let _e82 = R_2;
    folds = ((sin(((_e64 * 110f) + _e67)) * _e78) * smoothstep(0.05f, 0.3f, _e82));
    let _e87 = d;
    lip = (1f - exp((-(_e87) / 0.004f)));
    let _e95 = T;
    let _e97 = lip;
    let _e103 = T;
    let _e105 = folds;
    return (((0.008f * _e95) * _e97) * (1f + ((1.12f * _e103) * _e105)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a: vec2<f32>;
    var q_4: vec2<f32>;
    var r_1: f32;
    var dir: vec2<f32>;
    var th_3: f32;
    var rmax: f32;
    var t: f32;
    var e: f32;
    var L_2: f32;
    var R0_2: f32;
    var R_3: f32;
    var d_1: f32;
    var fall: f32;
    var s: f32;
    var comp_1: f32;
    var T_1: f32;
    var EPS: vec2<f32> = vec2<f32>(0.0015f, 0f);
    var grad: vec2<f32>;
    var n_2: vec3<f32>;
    var diffuse: f32;
    var spec: f32;
    var suv: vec2<f32>;
    var skin: vec4<f32>;
    var behind: f32;
    var calm: f32;
    var k: f32;
    var env: f32;
    var wave: f32;
    var water: vec4<f32>;
    var shadow: f32;
    var m: f32;

    uv_1 = uv;
    let _e12 = glt_ratio;
    a = vec2<f32>(_e12, 1f);
    let _e16 = uv_1;
    let _e18 = a;
    q_4 = ((_e16 - glt_center) * _e18);
    let _e21 = q_4;
    r_1 = length(_e21);
    let _e24 = q_4;
    let _e25 = r_1;
    dir = (_e24 / vec2(max(_e25, 0.00001f)));
    let _e31 = q_4;
    let _e32 = glt_sdAngle(_e31);
    th_3 = _e32;
    let _e52 = a;
    rmax = length((vec2<f32>(0.58000004f, 0.56f) * _e52));
    let _e56 = glt_progress;
    t = _e56;
    let _e58 = t;
    let _e61 = t;
    e = (_e58 * (1.4f - (0.4f * _e61)));
    let _e68 = e;
    L_2 = (0.02f + (0.05f * _e68));
    let _e72 = e;
    let _e73 = rmax;
    R0_2 = ((_e72 * (_e73 + 0.02f)) / 0.952f);
    let _e84 = th_3;
    let _e85 = R0_2;
    let _e86 = glt_sdFront(_e84, _e85);
    R_3 = _e86;
    let _e88 = r_1;
    let _e89 = R_3;
    d_1 = max((_e88 - _e89), 0f);
    let _e94 = d_1;
    let _e96 = L_2;
    fall = exp((-(_e94) / _e96));
    let _e100 = r_1;
    let _e101 = R_3;
    let _e102 = fall;
    s = max((_e100 - (_e101 * _e102)), 0f);
    let _e108 = R_3;
    let _e109 = L_2;
    let _e111 = fall;
    comp_1 = ((_e108 / _e109) * _e111);
    let _e114 = comp_1;
    let _e116 = comp_1;
    T_1 = (_e114 / (1f + _e116));
    let _e124 = q_4;
    let _e125 = EPS;
    let _e127 = R0_2;
    let _e128 = L_2;
    let _e129 = glt_sdHeight((_e124 + _e125), _e127, _e128);
    let _e130 = q_4;
    let _e131 = EPS;
    let _e133 = R0_2;
    let _e134 = L_2;
    let _e135 = glt_sdHeight((_e130 - _e131), _e133, _e134);
    let _e137 = q_4;
    let _e138 = EPS;
    let _e141 = R0_2;
    let _e142 = L_2;
    let _e143 = glt_sdHeight((_e137 + _e138.yx), _e141, _e142);
    let _e144 = q_4;
    let _e145 = EPS;
    let _e148 = R0_2;
    let _e149 = L_2;
    let _e150 = glt_sdHeight((_e144 - _e145.yx), _e148, _e149);
    let _e154 = EPS;
    grad = (vec2<f32>((_e129 - _e135), (_e143 - _e150)) / vec2((2f * _e154.x)));
    let _e160 = grad;
    let _e161 = -(_e160);
    n_2 = normalize(vec3<f32>(_e161.x, _e161.y, 1f));
    let _e170 = n_2;
    diffuse = max((1f + (0.9f * (dot(_e170, glt_LIGHT) - 0.7f))), 0f);
    let _e182 = n_2;
    spec = max((pow(max(dot(_e182, glt_HALFWAY), 0f), 50f) - 0.01820055f), 0f);
    let _e198 = dir;
    let _e199 = s;
    let _e201 = grad;
    let _e205 = a;
    suv = (glt_center + (((_e198 * _e199) - (_e201 * 0.004f)) / _e205));
    let _e209 = suv;
    let _e210 = glt_sdMirror(_e209);
    let _e211 = glt_getFromColor(_e210);
    skin = _e211;
    let _e213 = skin;
    let _e215 = skin;
    let _e217 = diffuse;
    let _e220 = T_1;
    let _e224 = (_e215.xyz * (_e217 * (1f - (0.18f * _e220))));
    skin.x = _e224.x;
    skin.y = _e224.y;
    skin.z = _e224.z;
    let _e231 = skin;
    let _e233 = skin;
    let _e236 = spec;
    let _e238 = T_1;
    let _e240 = skin;
    let _e244 = (_e233.xyz + vec3((((0.6f * _e236) * _e238) * _e240.w)));
    skin.x = _e244.x;
    skin.y = _e244.y;
    skin.z = _e244.z;
    let _e251 = R_3;
    let _e252 = r_1;
    behind = max((_e251 - _e252), 0f);
    let _e258 = t;
    calm = (1f - _e258);
    let _e261 = behind;
    let _e264 = t;
    k = ((_e261 * 70f) - (_e264 * 38f));
    let _e269 = calm;
    let _e270 = calm;
    let _e272 = behind;
    env = ((_e269 * _e270) * exp((-(_e272) * 3f)));
    let _e280 = k;
    let _e284 = k;
    wave = ((0.009f * sin(_e280)) + (0.005f * sin(((_e284 * 0.43f) + 1.7f))));
    let _e293 = uv_1;
    let _e294 = dir;
    let _e295 = env;
    let _e297 = wave;
    let _e299 = a;
    let _e302 = glt_sdMirror((_e293 - (((_e294 * _e295) * _e297) / _e299)));
    let _e303 = glt_getToColor(_e302);
    water = _e303;
    let _e305 = water;
    let _e307 = water;
    let _e311 = env;
    let _e313 = k;
    let _e316 = dir;
    let _e320 = (_e307.xyz * (1f + (((0.25f * _e311) * cos(_e313)) * dot(_e316, glt_LIGHT_XY))));
    water.x = _e320.x;
    water.y = _e320.y;
    water.z = _e320.z;
    let _e327 = T_1;
    let _e328 = behind;
    let _e336 = dir;
    shadow = ((_e327 * exp((-(_e328) / 0.03f))) * (0.5f + (0.5f * dot(_e336, glt_LIGHT_XY))));
    let _e342 = water;
    let _e344 = water;
    let _e348 = calm;
    let _e350 = shadow;
    let _e353 = (_e344.xyz * (1f - ((0.45f * _e348) * _e350)));
    water.x = _e353.x;
    water.y = _e353.y;
    water.z = _e353.z;
    let _e363 = r_1;
    let _e364 = R_3;
    let _e371 = R_3;
    m = mix(1f, smoothstep(-0.002f, glt_AA, (_e363 - _e364)), smoothstep(0f, 0.008f, _e371));
    let _e375 = water;
    let _e376 = skin;
    let _e377 = m;
    return mix(_e375, _e376, vec4(_e377));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
