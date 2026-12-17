// SPDX-License-Identifier: MIT
// Umbrella from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_ribs: i32 = 8i;

const glt_shading: f32 = 0.7f;

const glt_spin: f32 = 1.6f;

const glt_metal: vec4<f32> = vec4<f32>(0.8f, 0.78f, 0.74f, 1f);

const glt_PI: f32 = 3.1415927f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_rot(v: vec2<f32>, a: f32) -> vec2<f32> {
    var v_1: vec2<f32>;
    var a_1: f32;
    var c: f32;
    var s: f32;

    v_1 = v;
    a_1 = a;
    let _e12 = a_1;
    c = cos(_e12);
    let _e15 = a_1;
    s = sin(_e15);
    let _e18 = c;
    let _e19 = v_1;
    let _e22 = s;
    let _e23 = v_1;
    let _e27 = s;
    let _e28 = v_1;
    let _e31 = c;
    let _e32 = v_1;
    return vec2<f32>(((_e18 * _e19.x) - (_e22 * _e23.y)), ((_e27 * _e28.x) + (_e31 * _e32.y)));
}

fn glt_panelAt(q: vec2<f32>, n: f32) -> vec3<f32> {
    var q_1: vec2<f32>;
    var n_1: f32;
    var local: f32;
    var th: f32;
    var a_2: f32;

    q_1 = q;
    n_1 = n;
    let _e12 = q_1;
    let _e15 = q_1;
    if ((abs(_e12.x) + abs(_e15.y)) < 0.00001f) {
        local = 0f;
    } else {
        let _e22 = q_1;
        let _e24 = q_1;
        local = atan2(_e22.y, _e24.x);
    }
    let _e28 = local;
    th = _e28;
    let _e30 = th;
    let _e31 = n_1;
    let _e43 = n_1;
    a_2 = (((floor((((_e30 * _e31) / 6.2831855f) + 0.5f)) * 2f) * glt_PI) / _e43);
    let _e46 = q_1;
    let _e47 = a_2;
    let _e49 = glt_rot(_e46, -(_e47));
    let _e50 = a_2;
    return vec3<f32>(_e49.x, _e49.y, _e50);
}

fn glt_across(l: vec2<f32>, n_2: f32) -> f32 {
    var l_1: vec2<f32>;
    var n_3: f32;

    l_1 = l;
    n_3 = n_2;
    let _e12 = l_1;
    let _e14 = l_1;
    let _e18 = n_3;
    return clamp((_e12.y / (max(_e14.x, 0.0001f) * tan((glt_PI / _e18)))), -1f, 1f);
}

fn glt_hemGap(l_2: vec2<f32>, u: f32, R: f32, sag: f32, n_4: f32) -> f32 {
    var l_3: vec2<f32>;
    var u_1: f32;
    var R_1: f32;
    var sag_1: f32;
    var n_5: f32;
    var chord: f32;
    var tilt: f32;

    l_3 = l_2;
    u_1 = u;
    R_1 = R;
    sag_1 = sag;
    n_5 = n_4;
    let _e18 = R_1;
    let _e19 = n_5;
    chord = (_e18 * cos((glt_PI / _e19)));
    let _e25 = chord;
    let _e27 = sag_1;
    let _e29 = u_1;
    let _e31 = l_3;
    let _e33 = n_5;
    let _e38 = chord;
    let _e40 = n_5;
    tilt = ((((2f * _e25) * _e27) * _e29) / max((_e31.x * tan((glt_PI / _e33))), (((0.3f * _e38) * tan((glt_PI / _e40))) + 0.0001f)));
    let _e49 = chord;
    let _e51 = sag_1;
    let _e53 = u_1;
    let _e54 = u_1;
    let _e60 = l_3;
    let _e64 = tilt;
    let _e65 = tilt;
    return (((_e49 * (1f - (_e51 * (1f - (_e53 * _e54))))) - _e60.x) / sqrt((1f + (_e64 * _e65))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var asp: vec2<f32>;
    var q_2: vec2<f32>;
    var n_6: f32 = 8f;
    var o: f32;
    var pop: f32;
    var v_2: f32;
    var rise: f32;
    var g: f32;
    var dome: f32;
    var size: f32;
    var k: f32;
    var rEnd: f32;
    var R_2: f32;
    var sag_2: f32;
    var turn: f32;
    var qc: vec2<f32>;
    var panel: vec3<f32>;
    var l_4: vec2<f32>;
    var u_2: f32;
    var X: f32;
    var e: f32;
    var cov: f32;
    var height: f32;
    var sp: vec3<f32>;
    var se: f32;
    var soft: f32;
    var shadow: f32;
    var rho: f32;
    var bulge: f32;
    var over: f32;
    var tuv: vec2<f32>;
    var fabric: vec4<f32>;
    var w: f32;
    var crease: f32;
    var grad: vec2<f32>;
    var nrm: vec3<f32>;
    var L: vec3<f32> = vec3<f32>(-0.42426407f, 0.56568545f, 0.7071068f);
    var lit: f32;
    var H: vec3<f32>;
    var sheen: f32;
    var px: f32;
    var rib: f32;
    var seam: f32;
    var ridge: f32;
    var stitch: f32;
    var col: vec3<f32>;
    var from_: vec4<f32>;
    var c_1: vec4<f32>;
    var local_1: f32;
    var tip: vec2<f32>;
    var tipR: f32;
    var ball: f32;
    var shine: f32;
    var r: f32;
    var cone: f32;
    var cap: f32;
    var local_2: vec4<f32>;

    uv_1 = uv;
    let _e10 = glt_ratio;
    asp = vec2<f32>(_e10, 1f);
    let _e14 = uv_1;
    let _e18 = asp;
    q_2 = ((_e14 - vec2(0.5f)) * _e18);
    let _e26 = glt_progress;
    o = clamp((_e26 / 0.46f), 0f, 1f);
    let _e33 = o;
    let _e34 = o;
    o = (_e33 * sqrt(_e34));
    let _e38 = o;
    let _e41 = o;
    let _e46 = o;
    pop = (1f + (((_e38 - 1f) * (_e41 - 1f)) * ((2.4f * (_e46 - 1f)) + 1.4f)));
    let _e55 = glt_progress;
    v_2 = clamp(((_e55 - 0.34f) / 0.66f), 0f, 1f);
    let _e64 = v_2;
    let _e65 = v_2;
    let _e69 = v_2;
    rise = ((_e64 * _e65) * (3f - (2f * _e69)));
    let _e76 = v_2;
    g = smoothstep(0.3f, 1f, _e76);
    let _e80 = g;
    dome = (1f - _e80);
    let _e83 = glt_ratio;
    size = min(_e83, 1f);
    let _e88 = size;
    k = (0.42f * _e88);
    let _e92 = asp;
    let _e95 = n_6;
    rEnd = ((0.54f * length(_e92)) / cos((glt_PI / _e95)));
    let _e100 = k;
    let _e101 = pop;
    let _e103 = rEnd;
    let _e104 = rise;
    let _e105 = rise;
    R_2 = mix((_e100 * _e101), _e103, (_e104 * _e105));
    let _e113 = pop;
    let _e117 = g;
    sag_2 = mix(mix(0.75f, 0.09f, smoothstep(0.15f, 0.9f, _e113)), 0f, _e117);
    let _e121 = o;
    let _e124 = o;
    let _e128 = v_2;
    let _e133 = v_2;
    let _e137 = dome;
    turn = (glt_spin * (((1f - _e121) * (1f - _e124)) - (((0.12f * _e128) * sin((6.2831855f * _e133))) * _e137)));
    let _e142 = q_2;
    let _e143 = turn;
    let _e144 = glt_rot(_e142, _e143);
    qc = _e144;
    let _e146 = qc;
    let _e147 = n_6;
    let _e148 = glt_panelAt(_e146, _e147);
    panel = _e148;
    let _e150 = panel;
    l_4 = _e150.xy;
    let _e153 = l_4;
    let _e154 = n_6;
    let _e155 = glt_across(_e153, _e154);
    u_2 = _e155;
    let _e157 = R_2;
    let _e158 = n_6;
    let _e163 = sag_2;
    let _e165 = u_2;
    let _e166 = u_2;
    X = ((_e157 * cos((glt_PI / _e158))) * (1f - (_e163 * (1f - (_e165 * _e166)))));
    let _e173 = l_4;
    let _e174 = u_2;
    let _e175 = R_2;
    let _e176 = sag_2;
    let _e177 = n_6;
    let _e178 = glt_hemGap(_e173, _e174, _e175, _e176, _e177);
    e = _e178;
    let _e183 = e;
    let _e187 = R_2;
    cov = (smoothstep(-0.002f, 0.002f, _e183) * smoothstep(0f, 0.01f, _e187));
    let _e192 = rise;
    let _e194 = dome;
    height = ((0.4f + _e192) * _e194);
    let _e197 = q_2;
    let _e202 = height;
    let _e204 = size;
    let _e207 = turn;
    let _e208 = glt_rot((_e197 - ((vec2<f32>(0.04f, -0.06f) * _e202) * _e204)), _e207);
    let _e209 = n_6;
    let _e210 = glt_panelAt(_e208, _e209);
    sp = _e210;
    let _e212 = sp;
    let _e214 = sp;
    let _e216 = n_6;
    let _e217 = glt_across(_e214.xy, _e216);
    let _e218 = R_2;
    let _e219 = sag_2;
    let _e220 = n_6;
    let _e221 = glt_hemGap(_e212.xy, _e217, _e218, _e219, _e220);
    se = _e221;
    let _e225 = height;
    let _e228 = size;
    soft = ((0.015f + (0.05f * _e225)) * _e228);
    let _e234 = dome;
    let _e238 = size;
    let _e240 = R_2;
    let _e243 = soft;
    let _e245 = soft;
    let _e246 = se;
    shadow = (((0.385f * _e234) * smoothstep(0f, (0.15f * _e238), _e240)) * smoothstep(-(_e243), _e245, _e246));
    let _e250 = l_4;
    let _e252 = X;
    rho = clamp((_e250.x / max(_e252, 0.001f)), 0f, 1f);
    let _e263 = rho;
    let _e264 = rho;
    bulge = (1f - (0.16f * (1f - (_e263 * _e264))));
    let _e271 = k;
    let _e273 = R_2;
    over = (((1.1f * _e271) / max(_e273, 0.001f)) - 1f);
    let _e281 = over;
    let _e282 = over;
    let _e283 = over;
    over = (0.5f * (_e281 + sqrt(((_e282 * _e283) + 0.01f))));
    let _e291 = qc;
    let _e293 = over;
    let _e295 = bulge;
    let _e298 = g;
    let _e301 = asp;
    tuv = (vec2(0.5f) + ((_e291 * mix(((1f + _e293) * _e295), 1f, _e298)) / _e301));
    let _e308 = tuv;
    let _e310 = vec2(2f);
    tuv = (vec2(1f) - abs((vec2(1f) - (_e308 - (floor((_e308 / _e310)) * _e310)))));
    let _e320 = tuv;
    let _e321 = glt_getToColor(_e320);
    fabric = _e321;
    let _e325 = size;
    let _e327 = R_2;
    let _e329 = dome;
    w = (smoothstep(0f, (0.05f * _e325), _e327) * _e329);
    let _e333 = u_2;
    let _e337 = rho;
    let _e341 = rho;
    let _e347 = u_2;
    let _e350 = rho;
    let _e352 = rho;
    crease = ((((cos((17f * _e333)) * (1f - _e337)) * (1f - _e341)) * 0.3f) + (((cos((9f * _e347)) * _e350) * _e352) * 0.06f));
    let _e358 = w;
    let _e362 = rho;
    let _e364 = rho;
    let _e369 = sag_2;
    let _e372 = u_2;
    let _e376 = rho;
    let _e380 = crease;
    grad = (_e358 * vec2<f32>((-0.15f - ((0.75f * _e362) * _e364)), ((((0.35f + (1.6f * _e369)) * _e372) * (0.3f + (0.7f * _e376))) + _e380)));
    let _e385 = grad;
    let _e386 = panel;
    let _e388 = turn;
    let _e390 = glt_rot(_e385, (_e386.z - _e388));
    let _e391 = -(_e390);
    nrm = normalize(vec3<f32>(_e391.x, _e391.y, 1f));
    let _e410 = nrm;
    let _e411 = L;
    let _e415 = L;
    lit = mix(1f, (max(dot(_e410, _e411), 0f) / _e415.z), 0.56f);
    let _e423 = L;
    H = normalize((_e423 + vec3<f32>(0f, 0f, 1f)));
    let _e431 = nrm;
    let _e432 = H;
    let _e438 = H;
    sheen = (pow(max(dot(_e431, _e432), 0f), 40f) - pow(_e438.z, 40f));
    let _e444 = l_4;
    let _e446 = n_6;
    px = (_e444.x * sin((glt_PI / _e446)));
    let _e452 = u_2;
    let _e455 = px;
    rib = ((1f - abs(_e452)) * _e455);
    let _e461 = rib;
    let _e466 = px;
    seam = ((1f - smoothstep(0.001f, 0.004f, _e461)) * smoothstep(0f, 0.03f, _e466));
    let _e473 = rib;
    let _e478 = rib;
    let _e483 = px;
    ridge = (((1f - smoothstep(0.004f, 0.02f, _e473)) * smoothstep(0.002f, 0.006f, _e478)) * smoothstep(0f, 0.06f, _e483));
    let _e490 = e;
    stitch = (1f - smoothstep(0.001f, 0.0025f, abs((_e490 - 0.012f))));
    let _e497 = fabric;
    let _e499 = lit;
    let _e502 = w;
    let _e505 = seam;
    let _e508 = stitch;
    col = ((_e497.xyz * _e499) * (1f - ((glt_shading * _e502) * ((0.45f * _e505) + (0.18f * _e508)))));
    let _e515 = col;
    let _e516 = w;
    let _e519 = sheen;
    let _e524 = ridge;
    let _e531 = e;
    col = (_e515 + vec3(((glt_shading * _e516) * (((0.18f * max(_e519, 0f)) + (0.07f * _e524)) + (0.07f * (1f - smoothstep(0f, 0.012f, _e531)))))));
    let _e539 = uv_1;
    let _e540 = glt_getFromColor(_e539);
    from_ = _e540;
    let _e542 = from_;
    let _e544 = from_;
    let _e548 = shadow;
    let _e550 = ((_e542.xyz * _e544.w) * (1f - _e548));
    let _e551 = from_;
    c_1 = vec4<f32>(_e550.x, _e550.y, _e550.z, _e551.w);
    let _e558 = l_4;
    let _e559 = R_2;
    let _e560 = n_6;
    let _e563 = l_4;
    if (_e563.y < 0f) {
        local_1 = -1f;
    } else {
        local_1 = 1f;
    }
    let _e571 = local_1;
    let _e572 = n_6;
    tip = (_e558 - (_e559 * vec2<f32>(cos((glt_PI / _e560)), (_e571 * sin((glt_PI / _e572))))));
    let _e581 = size;
    let _e583 = w;
    tipR = ((0.009f * _e581) * _e583);
    let _e587 = tipR;
    let _e590 = tipR;
    let _e591 = tip;
    let _e597 = w;
    ball = ((1f - smoothstep((_e587 - 0.002f), _e590, length(_e591))) * smoothstep(0.2f, 0.6f, _e597));
    let _e603 = tip;
    let _e604 = panel;
    let _e606 = turn;
    let _e608 = glt_rot(_e603, (_e604.z - _e606));
    let _e609 = tipR;
    let _e614 = L;
    shine = (0.7f + (0.5f * max(dot((_e608 / vec2(max(_e609, 0.001f))), _e614.xy), 0f)));
    let _e622 = c_1;
    let _e629 = shine;
    let _e630 = (vec3<f32>(0.8f, 0.78f, 0.74f) * _e629);
    let _e636 = ball;
    c_1 = mix(_e622, vec4<f32>(_e630.x, _e630.y, _e630.z, 1f), vec4((_e636 * 1f)));
    let _e645 = c_1;
    let _e646 = col;
    let _e647 = fabric;
    let _e649 = (_e646 * _e647.w);
    let _e650 = fabric;
    let _e656 = cov;
    c_1 = mix(_e645, vec4<f32>(_e649.x, _e649.y, _e649.z, _e650.w), vec4(_e656));
    let _e659 = q_2;
    let _e662 = size;
    let _e664 = w;
    r = (length(_e659) / (((0.022f * _e662) * _e664) + 0.0001f));
    let _e672 = q_2;
    let _e673 = q_2;
    let _e679 = L;
    let _e683 = r;
    let _e692 = r;
    cone = ((0.75f + ((0.45f * dot((_e672 / vec2(max(length(_e673), 0.0001f))), _e679.xy)) * min(_e683, 1f))) + (0.35f * (1f - smoothstep(0.25f, 0.4f, _e692))));
    let _e701 = r;
    let _e706 = w;
    cap = ((1f - smoothstep(0.88f, 1f, _e701)) * smoothstep(0f, 0.2f, _e706));
    let _e710 = c_1;
    let _e717 = cone;
    let _e718 = (vec3<f32>(0.8f, 0.78f, 0.74f) * _e717);
    let _e724 = cap;
    let _e731 = cov;
    c_1 = mix(_e710, vec4<f32>(_e718.x, _e718.y, _e718.z, 1f), vec4(((_e724 * 1f) * _e731)));
    let _e735 = c_1;
    if (_e735.w > 0f) {
        let _e739 = c_1;
        let _e741 = c_1;
        let _e744 = (_e739.xyz / vec3(_e741.w));
        let _e745 = c_1;
        local_2 = vec4<f32>(_e744.x, _e744.y, _e744.z, _e745.w);
    } else {
        local_2 = vec4(0f);
    }
    let _e754 = local_2;
    return _e754;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
