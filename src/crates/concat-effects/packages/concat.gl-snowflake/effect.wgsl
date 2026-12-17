// SPDX-License-Identifier: MIT
// Snowflake from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_size: f32 = 0.47f;

const glt_PI: f32 = 3.1415927f;

const glt_SHADOW: vec2<f32> = vec2<f32>(0.016f, -0.028f);

const glt_PAPER: vec3<f32> = vec3<f32>(0.94f, 0.93f, 0.9f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_aa(d: f32) -> f32 {
    var d_1: f32;

    d_1 = d;
    let _e9 = d_1;
    return clamp(((_e9 * 400f) + 1f), 0f, 1f);
}

fn glt_frameDist(S: vec2<f32>) -> f32 {
    var S_1: vec2<f32>;
    var d_2: vec2<f32>;

    S_1 = S;
    let _e9 = S_1;
    let _e10 = glt_ratio;
    let _e13 = S_1;
    d_2 = min(_e9, (vec2<f32>(_e10, 1f) - _e13));
    let _e17 = d_2;
    let _e19 = d_2;
    return min(_e17.x, _e19.y);
}

fn glt_drop(t: f32) -> f32 {
    var t_1: f32;

    t_1 = t;
    let _e9 = t_1;
    t_1 = clamp(_e9, 0f, 1f);
    let _e13 = t_1;
    let _e14 = t_1;
    return (_e13 * _e14);
}

fn glt_rot(a: f32) -> mat2x2<f32> {
    var a_1: f32;
    var c: f32;
    var s: f32;

    a_1 = a;
    let _e9 = a_1;
    c = cos(_e9);
    let _e12 = a_1;
    s = sin(_e12);
    let _e15 = c;
    let _e16 = s;
    let _e18 = s;
    let _e19 = c;
    return mat2x2<f32>(vec2<f32>(_e15, -(_e16)), vec2<f32>(_e18, _e19));
}

fn glt_segment(p_4: vec2<f32>, a_2: vec2<f32>, b: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var a_3: vec2<f32>;
    var b_1: vec2<f32>;
    var pa: vec2<f32>;
    var ba: vec2<f32>;

    p_5 = p_4;
    a_3 = a_2;
    b_1 = b;
    let _e13 = p_5;
    let _e14 = a_3;
    pa = (_e13 - _e14);
    let _e17 = b_1;
    let _e18 = a_3;
    ba = (_e17 - _e18);
    let _e21 = pa;
    let _e22 = ba;
    let _e23 = pa;
    let _e24 = ba;
    let _e26 = ba;
    let _e27 = ba;
    return length((_e21 - (_e22 * clamp((dot(_e23, _e24) / dot(_e26, _e27)), 0f, 1f))));
}

fn glt_armAngle(v: vec2<f32>) -> f32 {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e9 = v_1;
    let _e11 = v_1;
    let _e19 = (atan2(_e9.x, (_e11.y + 0.000001f)) + 0.5235988f);
    return ((_e19 - (floor((_e19 / 1.0471976f)) * 1.0471976f)) - 0.5235988f);
}

fn glt_fold6_(v_2: vec2<f32>) -> vec2<f32> {
    var v_3: vec2<f32>;
    var a_4: f32;

    v_3 = v_2;
    let _e9 = v_3;
    let _e10 = glt_armAngle(_e9);
    a_4 = abs(_e10);
    let _e13 = v_3;
    let _e15 = a_4;
    let _e17 = a_4;
    return (length(_e13) * vec2<f32>(cos(_e15), sin(_e17)));
}

fn glt_flakeShape(v_4: vec2<f32>) -> f32 {
    var v_5: vec2<f32>;
    var q: vec2<f32>;
    var d_3: f32;

    v_5 = v_4;
    let _e9 = v_5;
    let _e10 = glt_fold6_(_e9);
    q = _e10;
    let _e12 = q;
    d_3 = (length(_e12) - 0.38f);
    let _e17 = d_3;
    let _e18 = q;
    let _e24 = q;
    let _e28 = q;
    d_3 = min(_e17, max(((abs(_e18.y) - 0.12f) + (0.05f * _e24.x)), (_e28.x - 0.9f)));
    let _e34 = d_3;
    let _e35 = q;
    let _e42 = glt_segment(_e35, vec2<f32>(0.46f, 0f), vec2<f32>(0.61f, 0.25f));
    d_3 = min(_e34, (_e42 - 0.072f));
    let _e46 = d_3;
    let _e47 = q;
    let _e54 = glt_segment(_e47, vec2<f32>(0.7f, 0f), vec2<f32>(0.79f, 0.15f));
    d_3 = min(_e46, (_e54 - 0.058f));
    let _e58 = d_3;
    let _e59 = q;
    d_3 = min(_e58, (length((_e59 - vec2<f32>(0.9f, 0f))) - 0.095f));
    let _e68 = d_3;
    return _e68;
}

fn glt_holes(v_6: vec2<f32>) -> f32 {
    var v_7: vec2<f32>;
    var q_1: vec2<f32>;
    var h: f32;

    v_7 = v_6;
    let _e9 = v_7;
    let _e10 = glt_fold6_(_e9);
    q_1 = _e10;
    let _e12 = q_1;
    let _e20 = q_1;
    h = min((length((_e12 - vec2<f32>(0.24f, 0f))) - 0.05f), (length((_e20 - vec2<f32>(0.24f, 0.14f))) - 0.035f));
    let _e30 = h;
    let _e31 = q_1;
    return min(_e30, (length(_e31) - 0.07f));
}

fn glt_flake(S_2: vec2<f32>, c_1: vec2<f32>, sc: f32) -> f32 {
    var S_3: vec2<f32>;
    var c_2: vec2<f32>;
    var sc_1: f32;
    var tab: f32;

    S_3 = S_2;
    c_2 = c_1;
    sc_1 = sc;
    let _e13 = S_3;
    let _e15 = c_2;
    let _e20 = sc_1;
    let _e23 = c_2;
    let _e26 = sc_1;
    let _e29 = S_3;
    let _e32 = S_3;
    tab = max((abs((_e13.x - _e15.x)) - (0.02f * _e20)), max(((_e23.y + (0.9f * _e26)) - _e29.y), (_e32.y - 1f)));
    let _e39 = S_3;
    let _e40 = c_2;
    let _e42 = sc_1;
    let _e45 = glt_flakeShape(((_e39 - _e40) / vec2(_e42)));
    let _e46 = sc_1;
    let _e48 = tab;
    return min((_e45 * _e46), _e48);
}

fn glt_hang(Q: vec2<f32>, tab_1: vec2<f32>, ang: f32, squeeze: f32) -> vec2<f32> {
    var Q_1: vec2<f32>;
    var tab_2: vec2<f32>;
    var ang_1: f32;
    var squeeze_1: f32;
    var d_4: vec2<f32>;

    Q_1 = Q;
    tab_2 = tab_1;
    ang_1 = ang;
    squeeze_1 = squeeze;
    let _e15 = ang_1;
    let _e16 = glt_rot(_e15);
    let _e17 = Q_1;
    let _e18 = tab_2;
    d_4 = (_e16 * (_e17 - _e18));
    let _e22 = tab_2;
    let _e23 = d_4;
    let _e25 = squeeze_1;
    let _e27 = d_4;
    return (_e22 + vec2<f32>((_e23.x / _e25), _e27.y));
}

fn glt_sheet(Q_2: vec2<f32>, t_2: f32) -> vec2<f32> {
    var Q_3: vec2<f32>;
    var t_3: f32;

    Q_3 = Q_2;
    t_3 = t_2;
    let _e12 = t_3;
    let _e14 = glt_rot((0.15f * _e12));
    let _e15 = Q_3;
    let _e18 = t_3;
    return ((_e14 * (_e15 + vec2<f32>(0f, ((2.6f * _e18) - 1f)))) + vec2<f32>(0f, 1f));
}

fn glt_cutSweep(v_8: vec2<f32>, t_4: f32) -> f32 {
    var v_9: vec2<f32>;
    var t_5: f32;

    v_9 = v_8;
    t_5 = t_4;
    let _e11 = v_9;
    let _e13 = v_9;
    let _e24 = t_5;
    return step(fract((((atan2(_e11.x, (_e13.y + 0.000001f)) * 0.5f) / glt_PI) + 1f)), _e24);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_6: f32;
    var R: f32;
    var Q_4: vec2<f32>;
    var sc_2: f32;
    var c_3: vec2<f32>;
    var tab_3: vec2<f32>;
    var cutT: f32;
    var cutA: f32;
    var wasteT: f32;
    var holeT: f32;
    var s_1: f32;
    var fall: f32;
    var ang_2: f32;
    var turn: f32;
    var squeeze_2: f32;
    var lift: f32;
    var drop2_: vec2<f32>;
    var col: vec4<f32>;
    var Ssh: vec2<f32>;
    var fsh: f32;
    var W: vec2<f32>;
    var Wsh: vec2<f32>;
    var f: f32;
    var a_5: vec4<f32>;
    var H: vec2<f32>;
    var h_1: f32;
    var S_4: vec2<f32>;
    var v_10: vec2<f32>;
    var edge: f32;
    var aA: f32;
    var crease: f32;

    uv_1 = uv;
    let _e9 = glt_progress;
    p_6 = _e9;
    let _e11 = glt_ratio;
    R = _e11;
    let _e13 = uv_1;
    let _e15 = R;
    let _e17 = uv_1;
    Q_4 = vec2<f32>((_e13.x * _e15), _e17.y);
    let _e22 = R;
    sc_2 = (glt_size * min(1f, (_e22 * 1.1f)));
    let _e29 = R;
    let _e33 = sc_2;
    c_3 = vec2<f32>((0.5f * _e29), (0.97f - (0.9f * _e33)));
    let _e38 = c_3;
    tab_3 = vec2<f32>(_e38.x, 1f);
    let _e46 = p_6;
    cutT = ((1.2f * smoothstep(0f, 0.13f, _e46)) - 0.1f);
    let _e54 = p_6;
    let _e59 = p_6;
    cutA = (smoothstep(0f, 0.05f, _e54) * (1f - smoothstep(0.75f, 0.95f, _e59)));
    let _e64 = p_6;
    let _e69 = glt_drop(((_e64 - 0.13f) / 0.34f));
    wasteT = _e69;
    let _e71 = p_6;
    let _e76 = glt_drop(((_e71 - 0.26f) / 0.3f));
    holeT = _e76;
    let _e78 = p_6;
    s_1 = clamp(((_e78 - 0.36f) / 0.64f), 0f, 1f);
    let _e87 = p_6;
    let _e92 = glt_drop(((_e87 - 0.7f) / 0.3f));
    fall = _e92;
    let _e95 = s_1;
    let _e102 = s_1;
    let _e108 = s_1;
    let _e112 = fall;
    ang_2 = ((((0.3f * sin((_e95 * 10f))) * exp((-3.5f * _e102))) * smoothstep(0f, 0.12f, _e108)) + (0.6f * _e112));
    let _e117 = s_1;
    let _e126 = s_1;
    let _e132 = s_1;
    let _e136 = fall;
    turn = ((((0.5f * sin(((_e117 * 7f) + 0.6f))) * exp((-2.5f * _e126))) * smoothstep(0f, 0.15f, _e132)) + (1.1f * _e136));
    let _e140 = turn;
    squeeze_2 = cos(_e140);
    let _e145 = p_6;
    lift = smoothstep(0.08f, 0.3f, _e145);
    let _e150 = fall;
    drop2_ = vec2<f32>(0f, (2.2f * _e150));
    let _e154 = uv_1;
    let _e155 = glt_getToColor(_e154);
    col = _e155;
    let _e157 = Q_4;
    let _e159 = drop2_;
    let _e161 = tab_3;
    let _e162 = ang_2;
    let _e163 = squeeze_2;
    let _e164 = glt_hang(((_e157 - glt_SHADOW) + _e159), _e161, _e162, _e163);
    Ssh = _e164;
    let _e166 = Ssh;
    let _e167 = c_3;
    let _e168 = sc_2;
    let _e169 = glt_flake(_e166, _e167, _e168);
    let _e170 = Ssh;
    let _e171 = c_3;
    let _e173 = sc_2;
    let _e176 = glt_holes(((_e170 - _e171) / vec2(_e173)));
    let _e178 = sc_2;
    fsh = max(_e169, (-(_e176) * _e178));
    let _e182 = col;
    let _e184 = col;
    let _e188 = lift;
    let _e193 = fsh;
    let _e197 = (_e184.xyz * (1f - ((0.4f * _e188) * smoothstep(0.02f, -0.02f, _e193))));
    col.x = _e197.x;
    col.y = _e197.y;
    col.z = _e197.z;
    let _e204 = Q_4;
    let _e205 = wasteT;
    let _e206 = glt_sheet(_e204, _e205);
    W = _e206;
    let _e208 = Q_4;
    let _e210 = wasteT;
    let _e211 = glt_sheet((_e208 - glt_SHADOW), _e210);
    Wsh = _e211;
    let _e213 = col;
    let _e215 = col;
    let _e221 = wasteT;
    let _e227 = Wsh;
    let _e228 = glt_frameDist(_e227);
    let _e229 = Wsh;
    let _e230 = c_3;
    let _e231 = sc_2;
    let _e232 = glt_flake(_e229, _e230, _e231);
    let _e237 = (_e215.xyz * (1f - ((0.35f * smoothstep(0f, 0.1f, _e221)) * smoothstep(-0.03f, 0.03f, min(_e228, _e232)))));
    col.x = _e237.x;
    col.y = _e237.y;
    col.z = _e237.z;
    let _e244 = W;
    let _e245 = c_3;
    let _e246 = sc_2;
    let _e247 = glt_flake(_e244, _e245, _e246);
    f = _e247;
    let _e249 = W;
    let _e251 = R;
    let _e253 = W;
    let _e261 = glt_getFromColor(clamp(vec2<f32>((_e249.x / _e251), _e253.y), vec2(0f), vec2(1f)));
    a_5 = _e261;
    let _e263 = a_5;
    let _e265 = a_5;
    let _e269 = cutA;
    let _e273 = f;
    let _e276 = W;
    let _e277 = c_3;
    let _e279 = cutT;
    let _e280 = glt_cutSweep((_e276 - _e277), _e279);
    let _e283 = (_e265.xyz * (1f - (((0.45f * _e269) * smoothstep(0.004f, 0f, _e273)) * _e280)));
    a_5.x = _e283.x;
    a_5.y = _e283.y;
    a_5.z = _e283.z;
    let _e290 = col;
    let _e291 = a_5;
    let _e292 = f;
    let _e293 = glt_aa(_e292);
    let _e294 = W;
    let _e295 = glt_frameDist(_e294);
    let _e296 = glt_aa(_e295);
    col = mix(_e290, _e291, vec4((_e293 * _e296)));
    let _e300 = Q_4;
    let _e303 = holeT;
    H = (_e300 + vec2<f32>(0f, (2.6f * _e303)));
    let _e308 = H;
    let _e309 = c_3;
    let _e311 = sc_2;
    let _e314 = glt_holes(((_e308 - _e309) / vec2(_e311)));
    let _e315 = sc_2;
    h_1 = (_e314 * _e315);
    let _e318 = H;
    let _e320 = R;
    let _e322 = H;
    let _e330 = glt_getFromColor(clamp(vec2<f32>((_e318.x / _e320), _e322.y), vec2(0f), vec2(1f)));
    a_5 = _e330;
    let _e331 = a_5;
    let _e333 = a_5;
    let _e337 = cutA;
    let _e341 = h_1;
    let _e346 = (_e333.xyz * (1f - ((0.45f * _e337) * smoothstep(0.004f, 0f, -(_e341)))));
    a_5.x = _e346.x;
    a_5.y = _e346.y;
    a_5.z = _e346.z;
    let _e353 = col;
    let _e354 = a_5;
    let _e355 = h_1;
    let _e357 = glt_aa(-(_e355));
    col = mix(_e353, _e354, vec4(_e357));
    let _e360 = Q_4;
    let _e361 = drop2_;
    let _e363 = tab_3;
    let _e364 = ang_2;
    let _e365 = squeeze_2;
    let _e366 = glt_hang((_e360 + _e361), _e363, _e364, _e365);
    S_4 = _e366;
    let _e368 = S_4;
    let _e369 = c_3;
    let _e371 = sc_2;
    v_10 = ((_e368 - _e369) / vec2(_e371));
    let _e375 = S_4;
    let _e376 = c_3;
    let _e377 = sc_2;
    let _e378 = glt_flake(_e375, _e376, _e377);
    f = _e378;
    let _e379 = v_10;
    let _e380 = glt_holes(_e379);
    let _e381 = sc_2;
    h_1 = (_e380 * _e381);
    let _e383 = f;
    let _e385 = h_1;
    edge = min(-(_e383), _e385);
    let _e388 = S_4;
    let _e390 = R;
    let _e392 = S_4;
    let _e400 = glt_getFromColor(clamp(vec2<f32>((_e388.x / _e390), _e392.y), vec2(0f), vec2(1f)));
    a_5 = _e400;
    let _e401 = v_10;
    let _e402 = glt_armAngle(_e401);
    aA = _e402;
    let _e404 = aA;
    let _e408 = aA;
    let _e410 = v_10;
    let _e420 = aA;
    let _e423 = v_10;
    crease = ((sign(_e404) * smoothstep(0f, 0.02f, (abs(_e408) * length(_e410)))) * smoothstep(0f, 0.02f, ((0.5235988f - abs(_e420)) * length(_e423))));
    let _e429 = a_5;
    let _e431 = a_5;
    let _e434 = lift;
    let _e436 = crease;
    let _e439 = turn;
    let _e446 = (_e431.xyz * (1f + (_e434 * ((0.04f * _e436) - (0.12f * abs(sin(_e439)))))));
    a_5.x = _e446.x;
    a_5.y = _e446.y;
    a_5.z = _e446.z;
    let _e453 = a_5;
    let _e455 = a_5;
    let _e458 = lift;
    let _e463 = edge;
    let _e468 = mix(_e455.xyz, glt_PAPER, vec3(((0.65f * _e458) * (1f - smoothstep(0f, 0.0035f, _e463)))));
    a_5.x = _e468.x;
    a_5.y = _e468.y;
    a_5.z = _e468.z;
    let _e475 = a_5;
    let _e477 = a_5;
    let _e481 = cutA;
    let _e484 = lift;
    let _e489 = edge;
    let _e492 = v_10;
    let _e493 = cutT;
    let _e494 = glt_cutSweep(_e492, _e493);
    let _e495 = h_1;
    let _e501 = (_e477.xyz * (1f - ((((0.45f * _e481) * (1f - _e484)) * smoothstep(0.004f, 0f, _e489)) * max(_e494, step(_e495, 0.01f)))));
    a_5.x = _e501.x;
    a_5.y = _e501.y;
    a_5.z = _e501.z;
    let _e508 = col;
    let _e509 = a_5;
    let _e510 = f;
    let _e512 = glt_aa(-(_e510));
    let _e513 = h_1;
    let _e514 = glt_aa(_e513);
    let _e516 = S_4;
    let _e517 = glt_frameDist(_e516);
    let _e518 = glt_aa(_e517);
    col = mix(_e508, _e509, vec4(((_e512 * _e514) * _e518)));
    let _e522 = col;
    return _e522;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
