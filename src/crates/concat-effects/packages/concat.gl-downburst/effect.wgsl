// SPDX-License-Identifier: MIT
// Downburst from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_center: f32 = 0.5f;

const glt_rain: f32 = 0.6f;

const glt_hazeColor: vec4<f32> = vec4<f32>(0.5f, 0.54f, 0.6f, 1f);

const glt_rainColor: vec4<f32> = vec4<f32>(0.86f, 0.9f, 0.95f, 0.55f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_dbHash(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e9 = p_5;
    p3_ = fract((vec3<f32>(_e9.xyx) * 0.1031f));
    let _e16 = p3_;
    let _e17 = p3_;
    let _e18 = p3_;
    p3_ = (_e16 + vec3(dot(_e17, (_e18.yzx + vec3(33.33f)))));
    let _e26 = p3_;
    let _e28 = p3_;
    let _e31 = p3_;
    return fract(((_e26.x + _e28.y) * _e31.z));
}

fn glt_dbNoise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e9 = p_7;
    i = floor(_e9);
    let _e12 = p_7;
    let _e13 = i;
    f = (_e12 - _e13);
    let _e16 = f;
    let _e17 = f;
    let _e21 = f;
    f = ((_e16 * _e17) * (vec2(3f) - (2f * _e21)));
    let _e26 = i;
    let _e27 = glt_dbHash(_e26);
    let _e28 = i;
    let _e33 = glt_dbHash((_e28 + vec2<f32>(1f, 0f)));
    let _e34 = f;
    let _e37 = i;
    let _e42 = glt_dbHash((_e37 + vec2<f32>(0f, 1f)));
    let _e43 = i;
    let _e48 = glt_dbHash((_e43 + vec2<f32>(1f, 1f)));
    let _e49 = f;
    let _e52 = f;
    return mix(mix(_e27, _e33, _e34.x), mix(_e42, _e48, _e49.x), _e52.y);
}

fn glt_dbFbm(p_8: vec2<f32>) -> f32 {
    var p_9: vec2<f32>;

    p_9 = p_8;
    let _e10 = p_9;
    let _e11 = glt_dbNoise(_e10);
    let _e14 = p_9;
    let _e20 = glt_dbNoise(((_e14 * 2.1f) + vec2(3.7f)));
    let _e24 = p_9;
    let _e30 = glt_dbNoise(((_e24 * 4.3f) + vec2(8.1f)));
    return (((0.5f * _e11) + (0.3f * _e20)) + (0.2f * _e30));
}

fn glt_dbStreaks(q: vec2<f32>, cols: f32, speed: f32, seed: f32) -> f32 {
    var q_1: vec2<f32>;
    var cols_1: f32;
    var speed_1: f32;
    var seed_1: f32;
    var rx: f32;
    var cid: f32;
    var h: f32;
    var v: f32;
    var d: f32;

    q_1 = q;
    cols_1 = cols;
    speed_1 = speed;
    seed_1 = seed;
    let _e15 = q_1;
    let _e17 = cols_1;
    rx = (_e15.x * _e17);
    let _e20 = rx;
    cid = floor(_e20);
    let _e23 = cid;
    let _e24 = seed_1;
    let _e26 = glt_dbHash(vec2<f32>(_e23, _e24));
    h = _e26;
    let _e28 = q_1;
    let _e32 = h;
    let _e36 = glt_progress;
    let _e37 = speed_1;
    let _e41 = h;
    let _e46 = h;
    v = fract((((_e28.y * (0.9f + (0.5f * _e32))) + ((_e36 * _e37) * (0.8f + (0.4f * _e41)))) + (_e46 * 7f)));
    let _e52 = rx;
    d = ((fract(_e52) - 0.5f) / 0.17f);
    let _e59 = d;
    let _e61 = d;
    let _e66 = v;
    let _e72 = v;
    let _e79 = cid;
    let _e80 = seed_1;
    let _e84 = glt_dbHash(vec2<f32>(_e79, (_e80 + 5.3f)));
    return (((exp((-(_e59) * _e61)) * smoothstep(0f, 0.03f, _e66)) * (1f - smoothstep(0.05f, 0.45f, _e72))) * step(0.39999998f, ((_e84 * 0.999f) + 0.001f)));
}

fn glt_dbMirror(v_1: vec2<f32>) -> vec2<f32> {
    var v_2: vec2<f32>;

    v_2 = v_1;
    let _e11 = v_2;
    let _e13 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e11 - (floor((_e11 / _e13)) * _e13)))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_10: f32;
    var s: f32;
    var x0_: f32;
    var dx: f32;
    var ax: f32;
    var y: f32;
    var left: f32;
    var fall: f32;
    var yb: f32;
    var o: f32;
    var spread: f32;
    var reach: f32;
    var sq: vec2<f32>;
    var lobes: f32;
    var w: f32;
    var shaft: f32;
    var R: f32;
    var c: vec2<f32>;
    var d_1: vec2<f32>;
    var spin: f32;
    var cs: f32;
    var sn: f32;
    var rq: vec2<f32>;
    var H: f32;
    var body: f32;
    var head: f32;
    var billow: f32;
    var outflow: f32;
    var field: f32;
    var inR: f32;
    var rainy: f32;
    var storm: f32;
    var rq2_: vec2<f32>;
    var curtain: f32;
    var fringe: f32;
    var wall: f32;
    var veil: f32;
    var dropsNear: f32;
    var dropsFar: f32;
    var streak: f32;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var cloud: f32;
    var alpha: f32;
    var local: vec3<f32>;
    var col: vec3<f32>;
    var lit: f32;
    var haze: vec3<f32>;
    var h_1: f32;
    var outA: f32;
    var local_1: vec3<f32>;
    var sA: f32;
    var finA: f32;
    var local_2: vec3<f32>;

    uv_1 = uv;
    let _e9 = glt_progress;
    p_10 = _e9;
    let _e11 = glt_ratio;
    s = min(_e11, 1f);
    let _e15 = glt_ratio;
    x0_ = (glt_center * _e15);
    let _e18 = uv_1;
    let _e20 = glt_ratio;
    let _e22 = x0_;
    dx = ((_e18.x * _e20) - _e22);
    let _e25 = dx;
    ax = abs(_e25);
    let _e28 = uv_1;
    y = _e28.y;
    let _e35 = dx;
    let _e36 = s;
    left = (1f - smoothstep(-0.1f, 0.1f, (_e35 / _e36)));
    let _e43 = p_10;
    fall = smoothstep(0.02f, 0.3f, _e43);
    let _e48 = fall;
    let _e50 = fall;
    yb = (1.5f - ((1.8f * _e48) * sqrt(_e50)));
    let _e57 = p_10;
    o = smoothstep(0.25f, 0.85f, _e57);
    let _e62 = p_10;
    spread = smoothstep(0.26f, 0.66f, _e62);
    let _e66 = x0_;
    let _e67 = glt_ratio;
    let _e68 = x0_;
    let _e73 = spread;
    let _e76 = spread;
    reach = (0.05f + (((max(_e66, (_e67 - _e68)) + 0.4f) * _e73) * (2f - _e76)));
    let _e81 = ax;
    let _e82 = s;
    let _e85 = left;
    let _e88 = y;
    let _e90 = p_10;
    sq = vec2<f32>(((_e81 / _e82) + (6.3f * _e85)), (_e88 + (1.3f * _e90)));
    let _e95 = sq;
    let _e100 = glt_dbFbm((_e95 * vec2<f32>(3.5f, 2.6f)));
    lobes = (_e100 - 0.5f);
    let _e104 = s;
    let _e109 = p_10;
    let _e114 = o;
    let _e118 = y;
    let _e126 = p_10;
    w = (_e104 * (((0.08f + (0.07f * smoothstep(0.05f, 0.3f, _e109))) + (0.22f * _e114)) + ((0.09f * exp((-(_e118) / 0.15f))) * smoothstep(0.22f, 0.34f, _e126))));
    let _e132 = w;
    let _e134 = s;
    let _e136 = fall;
    let _e139 = left;
    let _e141 = y;
    let _e143 = p_10;
    let _e149 = glt_dbNoise(vec2<f32>((5f * _e139), ((_e141 + (1.3f * _e143)) * 3f)));
    w = (_e132 + (((0.1f * _e134) * _e136) * (_e149 - 0.5f)));
    let _e154 = w;
    let _e155 = ax;
    let _e157 = y;
    let _e158 = yb;
    let _e165 = fall;
    let _e168 = s;
    let _e170 = lobes;
    let _e174 = s;
    let _e176 = sq;
    let _e181 = glt_dbNoise((_e176 * vec2<f32>(18f, 4f)));
    shaft = ((min((_e154 - _e155), ((_e157 - _e158) * 0.6f)) + (((0.1f + (0.16f * _e165)) * _e168) * _e170)) + ((0.035f * _e174) * (_e181 - 0.5f)));
    let _e189 = spread;
    let _e192 = s;
    R = ((0.06f + (0.13f * _e189)) * _e192);
    let _e195 = reach;
    let _e196 = R;
    let _e199 = R;
    c = vec2<f32>((_e195 - _e196), (0.9f * _e199));
    let _e203 = ax;
    let _e204 = y;
    let _e206 = c;
    d_1 = (vec2<f32>(_e203, _e204) - _e206);
    let _e211 = o;
    let _e217 = R;
    let _e219 = d_1;
    spin = ((1.5f + (4f * _e211)) * (1f - smoothstep(0f, (2.2f * _e217), length(_e219))));
    let _e225 = spin;
    cs = cos(_e225);
    let _e228 = spin;
    sn = sin(_e228);
    let _e231 = c;
    let _e232 = cs;
    let _e233 = d_1;
    let _e236 = sn;
    let _e237 = d_1;
    let _e241 = sn;
    let _e242 = d_1;
    let _e245 = cs;
    let _e246 = d_1;
    rq = (_e231 + vec2<f32>(((_e232 * _e233.x) - (_e236 * _e237.y)), ((_e241 * _e242.x) + (_e245 * _e246.y))));
    let _e255 = spread;
    let _e258 = s;
    let _e263 = p_10;
    H = (((0.06f + (0.1f * _e255)) * _e258) + (1.8f * smoothstep(0.45f, 0.86f, _e263)));
    let _e268 = reach;
    let _e269 = rq;
    let _e272 = H;
    let _e274 = rq;
    let _e278 = reach;
    let _e287 = rq;
    body = min((_e268 - _e269.x), ((_e272 * sqrt(max((1f - pow((max(_e274.x, 0f) / _e278), 3f)), 0f))) - _e287.y));
    let _e292 = R;
    let _e293 = rq;
    let _e295 = c;
    let _e298 = rq;
    let _e300 = c;
    head = (_e292 - length(vec2<f32>((_e293.x - _e295.x), ((_e298.y - _e300.y) * 1.2f))));
    let _e309 = rq;
    let _e310 = reach;
    let _e316 = s;
    let _e320 = left;
    let _e322 = p_10;
    let _e326 = glt_dbFbm(((((_e309 - vec2<f32>(_e310, 0f)) * 7f) / vec2(_e316)) + vec2<f32>((9.1f * _e320), -(_e322))));
    billow = (_e326 - 0.5f);
    let _e332 = body;
    let _e333 = head;
    let _e336 = s;
    let _e338 = billow;
    let _e343 = o;
    outflow = mix(-1f, (max(_e332, _e333) + ((0.14f * _e336) * _e338)), smoothstep(0f, 0.06f, _e343));
    let _e347 = shaft;
    let _e348 = outflow;
    let _e350 = p_10;
    field = max(max(_e347, _e348), ((_e350 - 0.88f) * 6f));
    let _e360 = field;
    inR = smoothstep(-0.03f, 0.03f, _e360);
    let _e366 = p_10;
    rainy = (1f - smoothstep(0.6f, 0.98f, _e366));
    let _e372 = p_10;
    let _e377 = p_10;
    storm = (smoothstep(0f, 0.14f, _e372) * (1f - smoothstep(0.7f, 1f, _e377)));
    let _e382 = dx;
    let _e383 = dx;
    let _e385 = s;
    let _e394 = o;
    let _e398 = y;
    let _e401 = y;
    rq2_ = vec2<f32>((_e382 + ((clamp((_e383 / (0.25f * _e385)), -1f, 1f) * (0.1f + (0.25f * _e394))) * _e398)), _e401);
    let _e404 = rq2_;
    let _e408 = s;
    let _e410 = y;
    let _e414 = p_10;
    let _e418 = glt_dbNoise(vec2<f32>(((_e404.x * 26f) / _e408), ((_e410 * 1.5f) + (4f * _e414))));
    curtain = _e418;
    let _e422 = s;
    let _e425 = s;
    let _e427 = field;
    fringe = smoothstep((-0.12f * _e422), (0.05f * _e425), _e427);
    let _e430 = fringe;
    let _e431 = field;
    let _e433 = s;
    let _e440 = s;
    wall = (_e430 * exp((-(max((_e431 - (0.05f * _e433)), 0f)) / (0.12f * _e440))));
    let _e449 = p_10;
    let _e453 = wall;
    let _e457 = billow;
    let _e458 = lobes;
    let _e470 = curtain;
    let _e474 = inR;
    let _e477 = curtain;
    veil = ((1f - smoothstep(0.58f, 0.9f, _e449)) * ((((0.75f * _e453) * (0.75f + (0.5f * clamp(((_e457 + _e458) + 0.5f), 0f, 1f)))) * (0.85f + (0.15f * _e470))) + (_e474 * (0.2f + (0.15f * _e477)))));
    let _e484 = rq2_;
    let _e486 = s;
    let _e490 = glt_dbStreaks(_e484, (48f / _e486), 7f, 1.7f);
    dropsNear = _e490;
    let _e492 = rq2_;
    let _e502 = s;
    let _e506 = glt_dbStreaks(((_e492 * vec2<f32>(1f, 1.4f)) + vec2<f32>(0.37f, 0f)), (120f / _e502), 5f, 4.1f);
    dropsFar = _e506;
    let _e508 = dropsNear;
    let _e510 = dropsFar;
    let _e513 = rainy;
    let _e515 = inR;
    let _e516 = fringe;
    streak = (((_e508 + (0.5f * _e510)) * _e513) * max(_e515, _e516));
    let _e520 = uv_1;
    let _e521 = glt_getFromColor(_e520);
    a = _e521;
    let _e523 = uv_1;
    let _e524 = rq2_;
    let _e528 = s;
    let _e533 = dropsNear;
    let _e535 = rainy;
    let _e542 = glt_dbMirror((_e523 + vec2<f32>(((((fract(((_e524.x * 48f) / _e528)) - 0.5f) * _e533) * _e535) * 0.012f), 0f)));
    let _e543 = glt_getToColor(_e542);
    b = _e543;
    let _e545 = storm;
    let _e548 = y;
    let _e550 = dx;
    let _e553 = p_10;
    let _e555 = y;
    let _e559 = glt_dbFbm(vec2<f32>(((_e550 * 2.5f) - _e553), (_e555 * 4f)));
    cloud = (_e545 * smoothstep(0.6f, 1.05f, (_e548 + (0.25f * _e559))));
    let _e565 = a;
    let _e567 = a;
    let _e571 = storm;
    let _e576 = cloud;
    let _e580 = (_e567.xyz * ((1f - (0.35f * _e571)) * (1f - (0.45f * _e576))));
    a.x = _e580.x;
    a.y = _e580.y;
    a.z = _e580.z;
    let _e587 = b;
    let _e589 = b;
    let _e593 = cloud;
    let _e595 = rainy;
    let _e598 = (_e589.xyz * (1f - ((0.3f * _e593) * _e595)));
    b.x = _e598.x;
    b.y = _e598.y;
    b.z = _e598.z;
    let _e605 = a;
    let _e607 = b;
    let _e609 = inR;
    alpha = mix(_e605.w, _e607.w, _e609);
    let _e612 = alpha;
    if (_e612 > 0f) {
        let _e615 = a;
        let _e617 = a;
        let _e620 = b;
        let _e622 = b;
        let _e625 = inR;
        let _e628 = alpha;
        local = (mix((_e615.xyz * _e617.w), (_e620.xyz * _e622.w), vec3(_e625)) / vec3(_e628));
    } else {
        local = vec3(0f);
    }
    let _e634 = local;
    col = _e634;
    let _e637 = lobes;
    let _e638 = billow;
    lit = clamp(((2f * (_e637 + _e638)) + 0.5f), 0f, 1f);
    let _e655 = lit;
    let _e661 = cloud;
    haze = ((vec3<f32>(0.5f, 0.54f, 0.6f) * (0.6f + (0.6f * _e655))) * (1f - (0.3f * _e661)));
    let _e666 = veil;
    h_1 = (clamp(_e666, 0f, 1f) * 1f);
    let _e677 = h_1;
    let _e678 = alpha;
    let _e680 = h_1;
    outA = (_e677 + (_e678 * (1f - _e680)));
    let _e685 = outA;
    if (_e685 > 0f) {
        let _e688 = haze;
        let _e689 = h_1;
        let _e691 = col;
        let _e692 = alpha;
        let _e695 = h_1;
        let _e699 = outA;
        local_1 = (((_e688 * _e689) + ((_e691 * _e692) * (1f - _e695))) / vec3(_e699));
    } else {
        local_1 = vec3(0f);
    }
    let _e705 = local_1;
    col = _e705;
    let _e706 = streak;
    sA = clamp((_e706 * 0.55f), 0f, 1f);
    let _e717 = sA;
    let _e718 = outA;
    let _e720 = sA;
    finA = (_e717 + (_e718 * (1f - _e720)));
    let _e725 = finA;
    if (_e725 > 0f) {
        let _e734 = sA;
        let _e736 = col;
        let _e737 = outA;
        let _e740 = sA;
        let _e744 = finA;
        local_2 = (((vec3<f32>(0.86f, 0.9f, 0.95f) * _e734) + ((_e736 * _e737) * (1f - _e740))) / vec3(_e744));
    } else {
        local_2 = vec3(0f);
    }
    let _e750 = local_2;
    col = _e750;
    let _e751 = col;
    let _e752 = finA;
    return vec4<f32>(_e751.x, _e751.y, _e751.z, _e752);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
