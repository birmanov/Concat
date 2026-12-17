// SPDX-License-Identifier: MIT
// SplatterWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_splats: f32 = 4f;

const glt_spikiness: f32 = 0.6f;

const glt_droplets: f32 = 0.6f;

const glt_drips: f32 = 0.5f;

const glt_rim: f32 = 0.5f;

const glt_seed: f32 = 3f;

const glt_PI: f32 = 3.1415927f;

const glt_SPIKES: f32 = 14f;

const glt_REACH: f32 = 1.25f;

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

fn glt_turnNoise(t: f32, n: f32, key: vec2<f32>) -> f32 {
    var t_1: f32;
    var n_1: f32;
    var key_1: vec2<f32>;
    var x: f32;
    var i: f32;
    var f: f32;
    var a: f32;
    var b: f32;

    t_1 = t;
    n_1 = n;
    key_1 = key;
    let _e18 = t_1;
    let _e19 = n_1;
    x = (_e18 * _e19);
    let _e22 = x;
    i = floor(_e22);
    let _e25 = x;
    let _e26 = i;
    f = (_e25 - _e26);
    let _e29 = key_1;
    let _e30 = i;
    let _e31 = n_1;
    let _e39 = glt_hash12_((_e29 + vec2<f32>((_e30 - (floor((_e30 / _e31)) * _e31)), 61f)));
    a = _e39;
    let _e41 = key_1;
    let _e42 = i;
    let _e44 = (_e42 + 1f);
    let _e45 = n_1;
    let _e53 = glt_hash12_((_e41 + vec2<f32>((_e44 - (floor((_e44 / _e45)) * _e45)), 61f)));
    b = _e53;
    let _e55 = a;
    let _e56 = b;
    let _e57 = f;
    let _e58 = f;
    let _e62 = f;
    return mix(_e55, _e56, ((_e57 * _e58) * (3f - (2f * _e62))));
}

fn glt_smax(a_1: f32, b_1: f32, k: f32) -> f32 {
    var a_2: f32;
    var b_2: f32;
    var k_1: f32;
    var h: f32;

    a_2 = a_1;
    b_2 = b_1;
    k_1 = k;
    let _e18 = k_1;
    let _e19 = a_2;
    let _e20 = b_2;
    let _e26 = k_1;
    h = (max((_e18 - abs((_e19 - _e20))), 0f) / _e26);
    let _e29 = a_2;
    let _e30 = b_2;
    let _e32 = h;
    let _e33 = h;
    let _e35 = k_1;
    return (max(_e29, _e30) + (((_e32 * _e33) * _e35) * 0.25f));
}

fn glt_splat(q: vec2<f32>, cell: vec2<f32>, key_2: vec2<f32>) -> f32 {
    var q_1: vec2<f32>;
    var cell_1: vec2<f32>;
    var key_3: vec2<f32>;
    var t0_: f32;
    var c: vec2<f32>;
    var d: vec2<f32>;
    var l: f32;
    var pop: f32;
    var x_1: f32;
    var grow: f32;
    var r0_: f32;
    var rc: f32;
    var local: f32;
    var a_3: f32;
    var lumps: f32;
    var f_1: f32;
    var s: f32;
    var spike: f32 = -1f;
    var k_2: i32 = -1i;
    var sl: f32;
    var sk: vec2<f32>;
    var h_1: f32;
    var w0_: f32;
    var len: f32;
    var w: f32;
    var ang: f32;
    var dir: vec2<f32>;
    var along: f32;
    var across: f32;
    var u: f32;
    var ray: f32;
    var j: i32 = 0i;
    var dk: vec2<f32>;
    var hr: f32;
    var rad: f32;
    var da: f32;
    var dist: f32;
    var run: f32;
    var j_1: i32 = 0i;
    var dk_1: vec2<f32>;
    var xo: f32;
    var dw: f32;
    var top: f32;
    var bottom: f32;
    var dx: f32;
    var drip: f32;
    var tip: f32;

    q_1 = q;
    cell_1 = cell;
    key_3 = key_2;
    let _e20 = key_3;
    let _e25 = glt_hash12_((_e20 + vec2<f32>(3f, 0f)));
    t0_ = (0.01f + (0.6f * _e25));
    let _e29 = glt_progress;
    let _e30 = t0_;
    if (_e29 <= _e30) {
        return -1f;
    }
    let _e34 = cell_1;
    let _e39 = key_3;
    let _e44 = glt_hash12_((_e39 + vec2<f32>(5f, 1f)));
    let _e45 = key_3;
    let _e50 = glt_hash12_((_e45 + vec2<f32>(9f, 2f)));
    c = ((_e34 + vec2(0.5f)) + (0.3f * (vec2<f32>(_e44, _e50) - vec2(0.5f))));
    let _e58 = q_1;
    let _e59 = c;
    d = (_e58 - _e59);
    let _e62 = d;
    l = length(_e62);
    let _e65 = l;
    if (_e65 > 1.35f) {
        return -1f;
    }
    let _e72 = glt_progress;
    let _e73 = t0_;
    pop = clamp(((_e72 - _e73) / 0.08f), 0f, 1f);
    let _e83 = pop;
    let _e86 = pop;
    let _e90 = pop;
    pop = (1f - (((1f - _e83) * (1f - _e86)) * (1f - _e90)));
    let _e94 = glt_progress;
    let _e95 = t0_;
    let _e98 = t0_;
    x_1 = clamp(((_e94 - _e95) / (0.96f - _e98)), 0f, 1f);
    let _e105 = x_1;
    let _e106 = x_1;
    let _e108 = x_1;
    grow = ((_e105 * _e106) * _e108);
    let _e113 = key_3;
    let _e118 = glt_hash12_((_e113 + vec2<f32>(11f, 3f)));
    r0_ = (0.42f + (0.2f * _e118));
    let _e122 = r0_;
    let _e123 = pop;
    let _e126 = grow;
    rc = mix((_e122 * _e123), 1.03f, _e126);
    let _e129 = l;
    if (_e129 > 0.00001f) {
        let _e132 = d;
        let _e134 = d;
        local = ((atan2(_e132.y, _e134.x) / 6.2831855f) + 0.5f);
    } else {
        local = 0f;
    }
    let _e145 = local;
    a_3 = _e145;
    let _e149 = grow;
    let _e151 = a_3;
    let _e153 = key_3;
    let _e154 = glt_turnNoise(_e151, 5f, _e153);
    let _e160 = grow;
    let _e162 = a_3;
    let _e164 = key_3;
    let _e168 = glt_turnNoise(_e162, 19f, (_e164 + vec2(3f)));
    lumps = ((mix(0.3f, 0.06f, _e149) * (_e154 - 0.5f)) + (mix(0.18f, 0.06f, _e160) * (_e168 - 0.5f)));
    let _e174 = rc;
    let _e176 = lumps;
    let _e179 = l;
    f_1 = ((_e174 * (1f + _e176)) - _e179);
    let _e182 = a_3;
    s = floor((_e182 * glt_SPIKES));
    loop {
        let _e192 = k_2;
        if !((_e192 <= 1i)) {
            break;
        }
        {
            let _e199 = s;
            let _e200 = k_2;
            sl = (_e199 + f32(_e200));
            let _e204 = key_3;
            let _e205 = sl;
            sk = (_e204 + vec2<f32>((_e205 - (floor((_e205 / glt_SPIKES)) * glt_SPIKES)), 17f));
            let _e214 = sk;
            let _e215 = glt_hash12_(_e214);
            h_1 = _e215;
            let _e219 = sk;
            let _e223 = glt_hash12_((_e219 + vec2(1.5f)));
            let _e226 = pop;
            w0_ = ((0.022f + (0.03f * _e223)) * _e226);
            let _e231 = h_1;
            let _e233 = h_1;
            let _e237 = pop;
            let _e240 = w0_;
            let _e243 = rc;
            len = max(min(((glt_spikiness * (0.06f + ((0.6f * _e231) * _e233))) * _e237), ((glt_REACH - (1.2f * _e240)) - _e243)), 0f);
            let _e249 = len;
            if (_e249 > 0f) {
                {
                    let _e252 = w0_;
                    let _e253 = len;
                    w = (_e252 * min((_e253 / 0.06f), 1f));
                    let _e260 = sl;
                    let _e264 = sk;
                    let _e268 = glt_hash12_((_e264 + vec2(0.5f)));
                    ang = ((((((_e260 + 0.5f) + (0.4f * (_e268 - 0.5f))) / glt_SPIKES) * 2f) * glt_PI) - glt_PI);
                    let _e279 = ang;
                    let _e281 = ang;
                    dir = vec2<f32>(cos(_e279), sin(_e281));
                    let _e285 = d;
                    let _e286 = dir;
                    along = dot(_e285, _e286);
                    let _e289 = d;
                    let _e291 = dir;
                    let _e294 = d;
                    let _e296 = dir;
                    across = abs(((_e289.x * _e291.y) - (_e294.y * _e296.x)));
                    let _e302 = along;
                    let _e303 = rc;
                    let _e305 = len;
                    u = clamp(((_e302 - _e303) / _e305), 0f, 1f);
                    let _e311 = w;
                    let _e314 = u;
                    let _e318 = across;
                    let _e320 = rc;
                    let _e321 = len;
                    let _e323 = along;
                    ray = min(((_e311 * (1f - (0.7f * _e314))) - _e318), ((_e320 + _e321) - _e323));
                    let _e327 = h_1;
                    if (_e327 > 0.5f) {
                        let _e330 = ray;
                        let _e331 = w;
                        let _e334 = d;
                        let _e335 = dir;
                        let _e336 = rc;
                        let _e337 = len;
                        ray = max(_e330, ((_e331 * 1.2f) - length((_e334 - (_e335 * (_e336 + _e337))))));
                    }
                    let _e344 = spike;
                    let _e345 = ray;
                    spike = max(_e344, _e345);
                }
            }
        }
        continuing {
            let _e196 = k_2;
            k_2 = (_e196 + 1i);
        }
    }
    let _e347 = f_1;
    let _e348 = spike;
    let _e350 = glt_smax(_e347, _e348, 0.08f);
    f_1 = _e350;
    loop {
        let _e353 = j;
        if !((_e353 < 5i)) {
            break;
        }
        {
            let _e360 = key_3;
            let _e361 = j;
            dk = (_e360 + vec2<f32>(f32(_e361), 29f));
            let _e367 = dk;
            let _e371 = glt_hash12_((_e367 + vec2(0.5f)));
            hr = _e371;
            let _e375 = hr;
            let _e377 = hr;
            let _e383 = j;
            let _e390 = pop;
            rad = (((0.015f + ((0.05f * _e375) * _e377)) * clamp((3f - f32(_e383)), 0f, 1f)) * _e390);
            let _e393 = rad;
            if (_e393 > 0f) {
                {
                    let _e399 = dk;
                    let _e400 = glt_hash12_(_e399);
                    da = (6.2831855f * _e400);
                    let _e403 = r0_;
                    let _e407 = dk;
                    let _e411 = glt_hash12_((_e407 + vec2(1.5f)));
                    let _e414 = rad;
                    let _e419 = pop;
                    dist = (min(((_e403 + 0.08f) + (0.5f * _e411)), (glt_REACH - _e414)) * mix(0.5f, 1f, _e419));
                    let _e423 = f_1;
                    let _e424 = rad;
                    let _e425 = d;
                    let _e426 = dist;
                    let _e427 = da;
                    let _e429 = da;
                    f_1 = max(_e423, (_e424 - length((_e425 - (_e426 * vec2<f32>(cos(_e427), sin(_e429)))))));
                }
            }
        }
        continuing {
            let _e357 = j;
            j = (_e357 + 1i);
        }
    }
    if true {
        {
            let _e440 = glt_progress;
            let _e441 = t0_;
            run = clamp((((_e440 - _e441) - 0.03f) / 0.45f), 0f, 1f);
            let _e451 = run;
            let _e453 = run;
            run = (_e451 * (2f - _e453));
            loop {
                let _e458 = j_1;
                if !((_e458 < 2i)) {
                    break;
                }
                {
                    let _e465 = key_3;
                    let _e466 = j_1;
                    dk_1 = (_e465 + vec2<f32>(f32(_e466), 43f));
                    let _e472 = dk_1;
                    let _e473 = glt_hash12_(_e472);
                    let _e476 = r0_;
                    xo = ((_e473 - 0.5f) * _e476);
                    let _e481 = dk_1;
                    let _e485 = glt_hash12_((_e481 + vec2(0.5f)));
                    let _e488 = pop;
                    dw = ((0.03f + (0.02f * _e485)) * _e488);
                    let _e491 = r0_;
                    let _e492 = r0_;
                    let _e494 = xo;
                    let _e495 = xo;
                    let _e499 = pop;
                    top = (sqrt(((_e491 * _e492) - (_e494 * _e495))) * _e499);
                    let _e502 = top;
                    let _e505 = dk_1;
                    let _e509 = glt_hash12_((_e505 + vec2(1.5f)));
                    let _e513 = run;
                    let _e519 = xo;
                    let _e520 = xo;
                    let _e525 = dw;
                    bottom = min((_e502 + ((glt_drips * (0.25f + (0.75f * _e509))) * _e513)), (sqrt((1.5625f - (_e519 * _e520))) - (1.6f * _e525)));
                    let _e530 = d;
                    let _e532 = xo;
                    dx = abs((_e530.x - _e532));
                    let _e536 = dw;
                    let _e537 = dx;
                    let _e539 = d;
                    let _e541 = bottom;
                    let _e543 = d;
                    drip = min((_e536 - _e537), min((_e539.y + _e541), -(_e543.y)));
                    let _e549 = dw;
                    let _e552 = dx;
                    let _e553 = d;
                    let _e555 = bottom;
                    let _e558 = dw;
                    tip = ((_e549 * 1.4f) - length(vec2<f32>(_e552, ((_e553.y + _e555) + (0.2f * _e558)))));
                    let _e565 = f_1;
                    let _e566 = drip;
                    let _e567 = tip;
                    let _e570 = glt_smax(_e565, max(_e566, _e567), 0.05f);
                    f_1 = _e570;
                }
                continuing {
                    let _e462 = j_1;
                    j_1 = (_e462 + 1i);
                }
            }
        }
    }
    let _e571 = f_1;
    return _e571;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var n_2: f32 = 4f;
    var cellSize: f32;
    var q_2: vec2<f32>;
    var base: vec2<f32>;
    var sd: vec2<f32> = vec2<f32>(21f, 39f);
    var f_2: f32 = -1f;
    var j_2: i32 = -1i;
    var i_1: i32;
    var cell_2: vec2<f32>;
    var aa: f32;
    var inside: f32;
    var from_: vec4<f32>;
    var to: vec4<f32>;
    var e: f32;
    var amount: f32;
    var dark: f32;
    var gloss: f32;

    uv_1 = uv;
    let _e21 = glt_ratio;
    let _e24 = n_2;
    cellSize = (max(_e21, 1f) / _e24);
    let _e27 = uv_1;
    let _e29 = glt_ratio;
    let _e31 = uv_1;
    let _e34 = cellSize;
    q_2 = (vec2<f32>((_e27.x * _e29), _e31.y) / vec2(_e34));
    let _e38 = q_2;
    base = floor(_e38);
    loop {
        let _e56 = j_2;
        if !((_e56 <= 1i)) {
            break;
        }
        {
            i_1 = -1i;
            loop {
                let _e66 = i_1;
                if !((_e66 <= 1i)) {
                    break;
                }
                {
                    let _e73 = base;
                    let _e74 = i_1;
                    let _e76 = j_2;
                    cell_2 = (_e73 + vec2<f32>(f32(_e74), f32(_e76)));
                    let _e81 = f_2;
                    let _e82 = q_2;
                    let _e83 = cell_2;
                    let _e84 = cell_2;
                    let _e85 = sd;
                    let _e87 = glt_splat(_e82, _e83, (_e84 + _e85));
                    f_2 = max(_e81, _e87);
                }
                continuing {
                    let _e70 = i_1;
                    i_1 = (_e70 + 1i);
                }
            }
        }
        continuing {
            let _e60 = j_2;
            j_2 = (_e60 + 1i);
        }
    }
    let _e90 = cellSize;
    aa = (0.0025f / _e90);
    let _e93 = aa;
    let _e95 = aa;
    let _e96 = f_2;
    inside = smoothstep(-(_e93), _e95, _e96);
    let _e99 = uv_1;
    let _e100 = glt_getFromColor(_e99);
    from_ = _e100;
    let _e102 = uv_1;
    let _e103 = glt_getToColor(_e102);
    to = _e103;
    let _e105 = f_2;
    e = clamp((_e105 / 0.045f), 0f, 1f);
    let _e115 = glt_progress;
    amount = (glt_rim * (1f - smoothstep(0.75f, 1f, _e115)));
    let _e121 = e;
    let _e124 = e;
    dark = (((1f - _e121) * (1f - _e124)) * 0.6f);
    let _e132 = e;
    let _e137 = e;
    gloss = ((smoothstep(0.2f, 0.4f, _e132) * (1f - smoothstep(0.4f, 0.7f, _e137))) * 0.3f);
    let _e144 = to;
    let _e146 = to;
    let _e149 = dark;
    let _e150 = amount;
    let _e156 = gloss;
    let _e157 = amount;
    let _e159 = to;
    let _e163 = mix((_e146.xyz * (1f - (_e149 * _e150))), vec3(1f), vec3(((_e156 * _e157) * _e159.w)));
    to.x = _e163.x;
    to.y = _e163.y;
    to.z = _e163.z;
    let _e170 = from_;
    let _e171 = to;
    let _e172 = inside;
    return mix(_e170, _e171, vec4(_e172));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
