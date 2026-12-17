// SPDX-License-Identifier: MIT
// Linkup from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_pitch: f32 = 0.125f;

const glt_vivid: f32 = 1.5f;

const glt_N: i32 = 8i;

const glt_TAPS: i32 = 8i;

const glt_FREED: f32 = 0.22f;

const glt_CAUGHT: f32 = 0.78f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_luma(c: vec3<f32>) -> f32 {
    var c_1: vec3<f32>;

    c_1 = c;
    let _e11 = c_1;
    return dot(_e11, vec3<f32>(0.299f, 0.587f, 0.114f));
}

fn glt_fold(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e13 = p_5;
    let _e15 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e13 - (floor((_e13 / _e15)) * _e15)))));
}

fn glt_spot(i: i32) -> vec2<f32> {
    var i_1: i32;

    i_1 = i;
    let _e14 = i_1;
    return fract(((vec2<f32>(0.754878f, 0.56984f) * f32(_e14)) + vec2(0.4f)));
}

fn glt_hash(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var q: vec3<f32>;

    p_7 = p_6;
    let _e11 = p_7;
    q = fract((_e11.xyx * 0.1031f));
    let _e17 = q;
    let _e18 = q;
    let _e19 = q;
    q = (_e17 + vec3(dot(_e18, (_e19.yzx + vec3(33.33f)))));
    let _e27 = q;
    let _e29 = q;
    let _e32 = q;
    return fract(((_e27.x + _e29.y) * _e32.z));
}

fn glt_during(a: f32, b: f32) -> f32 {
    var a_1: f32;
    var b_1: f32;

    a_1 = a;
    b_1 = b;
    let _e13 = a_1;
    let _e14 = b_1;
    let _e15 = glt_progress;
    return smoothstep(_e13, _e14, _e15);
}

fn glt_pixel(p_8: vec2<f32>, late: bool) -> vec4<f32> {
    var p_9: vec2<f32>;
    var late_1: bool;
    var local: vec4<f32>;

    p_9 = p_8;
    late_1 = late;
    let _e13 = late_1;
    if _e13 {
        let _e14 = p_9;
        let _e15 = glt_getToColor(_e14);
        local = _e15;
    } else {
        let _e16 = p_9;
        let _e17 = glt_getFromColor(_e16);
        local = _e17;
    }
    let _e19 = local;
    return _e19;
}

fn glt_paint(sum: vec4<f32>, level: f32) -> vec3<f32> {
    var sum_1: vec4<f32>;
    var level_1: f32;
    var c_2: vec3<f32>;
    var l: f32;

    sum_1 = sum;
    level_1 = level;
    let _e13 = sum_1;
    let _e15 = sum_1;
    c_2 = (_e13.xyz / vec3(_e15.w));
    let _e20 = c_2;
    let _e21 = glt_luma(_e20);
    l = _e21;
    let _e23 = l;
    let _e24 = c_2;
    let _e25 = l;
    let _e32 = level_1;
    return clamp(((vec3(_e23) + ((_e24 - vec3(_e25)) * glt_vivid)) + vec3((0.06f * (_e32 - 1.5f)))), vec3(0f), vec3(1f));
}

fn glt_halfPill(p_10: vec2<f32>, d: vec2<f32>, len: f32) -> f32 {
    var p_11: vec2<f32>;
    var d_1: vec2<f32>;
    var len_1: f32;

    p_11 = p_10;
    d_1 = d;
    len_1 = len;
    let _e15 = p_11;
    let _e16 = d_1;
    let _e17 = p_11;
    let _e18 = d_1;
    let _e20 = d_1;
    let _e21 = d_1;
    let _e26 = len_1;
    return length((_e15 - (_e16 * clamp((dot(_e17, _e18) / dot(_e20, _e21)), 0f, (0.5f * _e26)))));
}

fn glt_link(p_12: vec2<f32>, d_2: vec2<f32>, len_2: f32, r: f32) -> f32 {
    var p_13: vec2<f32>;
    var d_3: vec2<f32>;
    var len_3: f32;
    var r_1: f32;
    var m: f32;
    var local_1: f32;

    p_13 = p_12;
    d_3 = d_2;
    len_3 = len_2;
    r_1 = r;
    let _e17 = p_13;
    let _e18 = d_3;
    let _e19 = len_3;
    let _e20 = glt_halfPill(_e17, _e18, _e19);
    let _e21 = p_13;
    let _e22 = d_3;
    let _e24 = d_3;
    let _e26 = len_3;
    let _e27 = glt_halfPill((_e21 - _e22), -(_e24), _e26);
    m = min(_e20, _e27);
    let _e30 = len_3;
    if (_e30 > 0f) {
        let _e33 = r_1;
        let _e34 = m;
        local_1 = (_e33 - _e34);
    } else {
        local_1 = -9f;
    }
    let _e39 = local_1;
    return _e39;
}

fn glt_bent(a_2: vec4<f32>, b_2: vec4<f32>) -> vec4<f32> {
    var a_3: vec4<f32>;
    var b_3: vec4<f32>;
    var h: vec4<f32>;

    a_3 = a_2;
    b_3 = b_2;
    let _e14 = a_3;
    let _e15 = b_3;
    h = max((vec4(0.3f) - abs((_e14 - _e15))), vec4(0f));
    let _e24 = a_3;
    let _e25 = b_3;
    let _e27 = h;
    let _e28 = h;
    return (max(_e24, _e25) + ((_e27 * _e28) / vec4(1.2f)));
}

fn glt_linked(same: vec3<f32>, d_4: vec3<f32>) -> f32 {
    var same_1: vec3<f32>;
    var d_5: vec3<f32>;

    same_1 = same;
    d_5 = d_4;
    let _e16 = d_5;
    let _e17 = same_1;
    d_5 = mix(vec3(-9f), _e16, _e17);
    let _e19 = d_5;
    let _e21 = d_5;
    let _e23 = d_5;
    return max(_e19.x, max(_e21.y, _e23.z));
}

fn glt_rank(best: vec4<f32>, k: f32, score: f32) -> vec4<f32> {
    var best_1: vec4<f32>;
    var k_1: f32;
    var score_1: f32;
    var local_2: vec4<f32>;
    var local_3: vec4<f32>;

    best_1 = best;
    k_1 = k;
    score_1 = score;
    let _e15 = score_1;
    let _e16 = best_1;
    if (_e15 > _e16.z) {
        let _e19 = k_1;
        let _e20 = best_1;
        let _e22 = score_1;
        let _e23 = best_1;
        local_3 = vec4<f32>(_e19, _e20.x, _e22, _e23.z);
    } else {
        let _e26 = score_1;
        let _e27 = best_1;
        if (_e26 > _e27.w) {
            let _e30 = best_1;
            let _e32 = k_1;
            let _e33 = best_1;
            let _e35 = score_1;
            local_2 = vec4<f32>(_e30.x, _e32, _e33.z, _e35);
        } else {
            let _e37 = best_1;
            local_2 = _e37;
        }
        let _e39 = local_2;
        local_3 = _e39;
    }
    let _e41 = local_3;
    return _e41;
}

fn glt_toneOf(k_2: f32, z: f32, late_2: bool) -> f32 {
    var k_3: f32;
    var z_1: f32;
    var late_3: bool;
    var local_4: f32;

    k_3 = k_2;
    z_1 = z;
    late_3 = late_2;
    let _e15 = k_3;
    let _e18 = late_3;
    if ((_e15 > 3.5f) == _e18) {
        let _e21 = z_1;
        let _e22 = k_3;
        local_4 = (0.5f - abs((_e21 - (_e22 - (floor((_e22 / 4f)) * 4f)))));
    } else {
        local_4 = -9f;
    }
    let _e34 = local_4;
    return _e34;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a_4: vec4<f32>;
    var b_4: vec4<f32>;
    var late_4: bool;
    var frame: vec2<f32>;
    var own: vec3<f32>;
    var sum_2: vec2<f32> = vec2(0.0001f);
    var ma: vec2<f32>;
    var mb: vec2<f32>;
    var ga: vec3<f32>;
    var gb: vec3<f32>;
    var i_2: i32 = 0i;
    var local_5: vec4<f32>;
    var ca: vec4<f32>;
    var local_6: vec4<f32>;
    var cb: vec4<f32>;
    var l_1: vec2<f32>;
    var ground: vec3<f32>;
    var g: vec2<f32>;
    var cell: vec2<f32>;
    var f: vec2<f32>;
    var ink: vec4<f32>;
    var size: vec4<f32>;
    var i_3: i32 = 0i;
    var n: vec2<f32>;
    var id: vec2<f32>;
    var t: f32;
    var turned: bool;
    var q_1: vec2<f32>;
    var l_2: f32;
    var local_7: f32;
    var y: f32;
    var local_8: f32;
    var k_4: f32;
    var s: f32;
    var same_2: vec4<f32>;
    var diag: vec2<f32>;
    var grow: f32;
    var radius: f32;
    var w: vec4<f32>;
    var len_4: vec4<f32>;
    var wd: vec2<f32>;
    var lend: vec2<f32>;
    var X: vec2<f32> = vec2<f32>(1f, 0f);
    var Y: vec2<f32>;
    var dots: vec4<f32>;
    var l_3: vec4<f32>;
    var ld: vec2<f32>;
    var sd: vec4<f32>;
    var local_9: f32;
    var bend: f32;
    var local_10: vec4<f32>;
    var here: vec4<f32>;
    var acc: vec2<f32>;
    var local_11: f32;
    var soft: f32;
    var i_4: i32 = 0i;
    var n_1: f32;
    var c_3: vec4<f32>;
    var local_12: f32;
    var local_13: f32;
    var z_2: f32;
    var dup: vec4<f32>;
    var tone: vec4<f32>;
    var score_2: vec4<f32>;
    var best_2: vec4<f32>;
    var local_14: f32;
    var k_5: f32;
    var i_5: i32 = 0i;
    var known: f32;
    var level_2: vec2<f32>;
    var second: vec2<f32>;
    var local_15: f32;
    var local_16: f32;
    var s0_: vec4<f32>;
    var s1_: vec4<f32>;
    var i_6: i32 = 0i;
    var c_4: vec4<f32>;
    var d_6: vec2<f32>;
    var w_1: vec2<f32>;
    var c_5: vec4<f32>;
    var d_7: vec2<f32>;
    var w_2: vec2<f32>;
    var local_17: vec3<f32>;
    var c0_: vec3<f32>;
    var local_18: vec3<f32>;
    var c1_: vec3<f32>;
    var aa: f32;
    var col: vec3<f32>;
    var light: f32;
    var on: f32;

    uv_1 = uv;
    let _e11 = uv_1;
    let _e12 = glt_getFromColor(_e11);
    a_4 = _e12;
    let _e14 = uv_1;
    let _e15 = glt_getToColor(_e14);
    b_4 = _e15;
    let _e17 = glt_progress;
    late_4 = (_e17 > 0.5f);
    let _e21 = glt_ratio;
    let _e24 = glt_ratio;
    frame = (vec2<f32>(_e21, 1f) / vec2(min(_e24, 1f)));
    let _e30 = a_4;
    let _e32 = a_4;
    let _e35 = b_4;
    let _e37 = b_4;
    let _e41 = a_4;
    let _e43 = b_4;
    own = (((_e30.xyz * _e32.w) + (_e35.xyz * _e37.w)) / vec3(max((_e41.w + _e43.w), 0.0001f)));
    let _e55 = own;
    let _e56 = glt_luma(_e55);
    let _e57 = own;
    let _e58 = glt_luma(_e57);
    let _e59 = own;
    let _e60 = glt_luma(_e59);
    ma = (0.0001f * vec2<f32>(_e56, (_e58 * _e60)));
    let _e65 = ma;
    mb = _e65;
    let _e68 = own;
    ga = (0.0001f * _e68);
    let _e71 = ga;
    gb = _e71;
    loop {
        let _e75 = i_2;
        if !((_e75 < glt_N)) {
            break;
        }
        {
            let _e81 = glt_progress;
            if (_e81 < glt_CAUGHT) {
                let _e83 = i_2;
                let _e84 = glt_spot(_e83);
                let _e85 = glt_getFromColor(_e84);
                local_5 = _e85;
            } else {
                local_5 = vec4(0f);
            }
            let _e89 = local_5;
            ca = _e89;
            let _e91 = glt_progress;
            if (_e91 > glt_FREED) {
                let _e93 = i_2;
                let _e94 = glt_spot(_e93);
                let _e95 = glt_getToColor(_e94);
                local_6 = _e95;
            } else {
                local_6 = vec4(0f);
            }
            let _e99 = local_6;
            cb = _e99;
            let _e101 = ca;
            let _e103 = glt_luma(_e101.xyz);
            let _e104 = cb;
            let _e106 = glt_luma(_e104.xyz);
            l_1 = vec2<f32>(_e103, _e106);
            let _e109 = sum_2;
            let _e110 = ca;
            let _e112 = cb;
            sum_2 = (_e109 + vec2<f32>(_e110.w, _e112.w));
            let _e116 = ma;
            let _e117 = l_1;
            let _e119 = l_1;
            let _e121 = l_1;
            let _e125 = ca;
            ma = (_e116 + (vec2<f32>(_e117.x, (_e119.x * _e121.x)) * _e125.w));
            let _e129 = mb;
            let _e130 = l_1;
            let _e132 = l_1;
            let _e134 = l_1;
            let _e138 = cb;
            mb = (_e129 + (vec2<f32>(_e130.y, (_e132.y * _e134.y)) * _e138.w));
            let _e142 = ga;
            let _e143 = ca;
            let _e145 = ca;
            ga = (_e142 + (_e143.xyz * _e145.w));
            let _e149 = gb;
            let _e150 = cb;
            let _e152 = cb;
            gb = (_e149 + (_e150.xyz * _e152.w));
        }
        continuing {
            let _e78 = i_2;
            i_2 = (_e78 + 1i);
        }
    }
    let _e156 = ga;
    let _e157 = gb;
    let _e160 = glt_during(0.36f, 0.64f);
    let _e163 = sum_2;
    let _e165 = sum_2;
    let _e169 = glt_during(0.36f, 0.64f);
    ground = mix((mix(_e156, _e157, vec3(_e160)) / vec3(mix(_e163.x, _e165.y, _e169))), vec3(1f), vec3(0.75f));
    let _e179 = ma;
    let _e180 = sum_2;
    ma = (_e179 / vec2(_e180.x));
    let _e184 = mb;
    let _e185 = sum_2;
    mb = (_e184 / vec2(_e185.y));
    let _e190 = ma;
    let _e192 = ma;
    let _e194 = ma;
    ma.y = (sqrt(max((_e190.y - (_e192.x * _e194.x)), 0f)) + 0.03f);
    let _e204 = mb;
    let _e206 = mb;
    let _e208 = mb;
    mb.y = (sqrt(max((_e204.y - (_e206.x * _e208.x)), 0f)) + 0.03f);
    let _e217 = uv_1;
    let _e221 = frame;
    g = ((((_e217 - vec2(0.5f)) * _e221) / vec2(0.125f)) + vec2(0.5f));
    let _e230 = g;
    cell = floor(_e230);
    let _e233 = g;
    let _e234 = cell;
    f = (_e233 - _e234);
    loop {
        let _e241 = i_3;
        if !((_e241 < 4i)) {
            break;
        }
        {
            let _e248 = i_3;
            let _e249 = f32(_e248);
            let _e256 = i_3;
            n = vec2<f32>((_e249 - (floor((_e249 / 2f)) * 2f)), floor((0.5f * f32(_e256))));
            let _e262 = cell;
            let _e263 = n;
            id = (_e262 + _e263);
            let _e266 = glt_progress;
            let _e270 = id;
            let _e274 = glt_hash((_e270 + vec2(50f)));
            t = (((_e266 - 0.38f) - (0.24f * _e274)) / 0.08f);
            let _e280 = t;
            turned = (_e280 > 0f);
            let _e284 = id;
            let _e289 = frame;
            let _e294 = glt_fold(((((_e284 - vec2(0.5f)) * glt_pitch) / _e289) + vec2(0.5f)));
            q_1 = _e294;
            let _e296 = q_1;
            let _e297 = turned;
            let _e298 = glt_pixel(_e296, _e297);
            let _e300 = glt_luma(_e298.xyz);
            l_2 = _e300;
            let _e302 = turned;
            if _e302 {
                let _e303 = l_2;
                let _e304 = mb;
                let _e307 = mb;
                local_7 = ((_e303 - _e304.x) / _e307.y);
            } else {
                let _e310 = l_2;
                let _e311 = ma;
                let _e314 = ma;
                local_7 = ((_e310 - _e311.x) / _e314.y);
            }
            let _e318 = local_7;
            y = _e318;
            let _e320 = y;
            let _e329 = turned;
            if _e329 {
                local_8 = 4f;
            } else {
                local_8 = 0f;
            }
            let _e333 = local_8;
            k_4 = (floor(clamp(((_e320 / 0.8f) + 2f), 0f, 3.99f)) + _e333);
            let _e338 = t;
            s = smoothstep(0f, 1f, abs(_e338));
            let _e342 = i_3;
            if (_e342 == 0i) {
                {
                    let _e346 = k_4;
                    ink.x = _e346;
                    let _e348 = s;
                    size.x = _e348;
                }
            } else {
                let _e349 = i_3;
                if (_e349 == 1i) {
                    {
                        let _e353 = k_4;
                        ink.y = _e353;
                        let _e355 = s;
                        size.y = _e355;
                    }
                } else {
                    let _e356 = i_3;
                    if (_e356 == 2i) {
                        {
                            let _e360 = k_4;
                            ink.z = _e360;
                            let _e362 = s;
                            size.z = _e362;
                        }
                    } else {
                        {
                            let _e364 = k_4;
                            ink.w = _e364;
                            let _e366 = s;
                            size.w = _e366;
                        }
                    }
                }
            }
        }
        continuing {
            let _e245 = i_3;
            i_3 = (_e245 + 1i);
        }
    }
    let _e367 = ink;
    let _e369 = ink;
    same_2 = step(abs((_e367.xzxy - _e369.ywzw)), vec4(0.5f));
    let _e377 = ink;
    let _e379 = ink;
    diag = step(abs((_e377.xy - _e379.wz)), vec2(0.5f));
    let _e390 = glt_during(0.06f, 0.32f);
    let _e394 = glt_during(0.68f, 0.92f);
    grow = ((1f - _e390) + _e394);
    let _e399 = grow;
    radius = mix(0.35f, 0.78f, _e399);
    let _e402 = size;
    let _e404 = size;
    w = min(_e402.xzxy, _e404.ywzw);
    let _e408 = same_2;
    let _e411 = w;
    let _e418 = glt_during(0.2f, 0.34f);
    let _e421 = glt_during(0.26f, 0.42f);
    len_4 = ((_e408 * smoothstep(vec4(0.2f), vec4(0.8f), _e411)) * vec2<f32>(_e418, _e421).xxyy);
    let _e426 = size;
    let _e428 = size;
    wd = min(_e426.xy, _e428.wz);
    let _e432 = same_2;
    let _e434 = same_2;
    let _e437 = same_2;
    let _e442 = glt_during(0.3f, 0.5f);
    let _e446 = wd;
    lend = ((((_e432.x * _e434.y) * _e437.z) * _e442) * smoothstep(vec2(0.2f), vec2(0.8f), _e446));
    let _e456 = X;
    Y = _e456.yx;
    let _e459 = radius;
    let _e462 = size;
    let _e467 = f;
    let _e469 = f;
    let _e470 = X;
    let _e473 = f;
    let _e474 = Y;
    let _e477 = f;
    dots = ((((_e459 + 0.03f) * _e462) - vec4(0.03f)) - vec4<f32>(length(_e467), length((_e469 - _e470)), length((_e473 - _e474)), length((_e477 - vec2(1f)))));
    let _e485 = f;
    let _e486 = X;
    let _e487 = len_4;
    let _e489 = radius;
    let _e490 = w;
    let _e493 = glt_link(_e485, _e486, _e487.x, (_e489 * _e490.x));
    let _e494 = f;
    let _e495 = Y;
    let _e497 = X;
    let _e498 = len_4;
    let _e500 = radius;
    let _e501 = w;
    let _e504 = glt_link((_e494 - _e495), _e497, _e498.y, (_e500 * _e501.y));
    let _e505 = f;
    let _e506 = Y;
    let _e507 = len_4;
    let _e509 = radius;
    let _e510 = w;
    let _e513 = glt_link(_e505, _e506, _e507.z, (_e509 * _e510.z));
    let _e514 = f;
    let _e515 = X;
    let _e517 = Y;
    let _e518 = len_4;
    let _e520 = radius;
    let _e521 = w;
    let _e524 = glt_link((_e514 - _e515), _e517, _e518.w, (_e520 * _e521.w));
    l_3 = vec4<f32>(_e493, _e504, _e513, _e524);
    let _e527 = f;
    let _e528 = X;
    let _e529 = Y;
    let _e531 = lend;
    let _e533 = radius;
    let _e534 = wd;
    let _e537 = glt_link(_e527, (_e528 + _e529), _e531.x, (_e533 * _e534.x));
    let _e538 = f;
    let _e539 = X;
    let _e541 = Y;
    let _e542 = X;
    let _e544 = lend;
    let _e546 = radius;
    let _e547 = wd;
    let _e550 = glt_link((_e538 - _e539), (_e541 - _e542), _e544.y, (_e546 * _e547.y));
    ld = vec2<f32>(_e537, _e550);
    let _e553 = dots;
    let _e554 = ld;
    let _e557 = l_3;
    let _e559 = l_3;
    let _e561 = glt_bent(_e557.xxyy, _e559.zwzw);
    sd = max(max(_e553, _e554.xyyx), _e561);
    let _e564 = sd;
    let _e565 = same_2;
    let _e566 = _e565.xz;
    let _e567 = diag;
    let _e572 = sd;
    let _e574 = glt_linked(vec3<f32>(_e566.x, _e566.y, _e567.x), _e572.yzw);
    let _e575 = same_2;
    let _e577 = diag;
    let _e579 = same_2;
    let _e582 = sd;
    let _e584 = glt_linked(vec3<f32>(_e575.x, _e577.y, _e579.w), _e582.xzw);
    let _e585 = same_2;
    let _e587 = diag;
    let _e589 = same_2;
    let _e592 = sd;
    let _e594 = glt_linked(vec3<f32>(_e585.z, _e587.y, _e589.y), _e592.xyw);
    let _e595 = diag;
    let _e597 = same_2;
    let _e598 = _e597.wy;
    let _e602 = sd;
    let _e604 = glt_linked(vec3<f32>(_e595.x, _e598.x, _e598.y), _e602.xyz);
    sd = max(_e564, vec4<f32>(_e574, _e584, _e594, _e604));
    let _e607 = sd;
    sd = max(_e607, vec4(-1.5f));
    let _e612 = late_4;
    if _e612 {
        let _e616 = glt_during(0.78f, 0.96f);
        local_9 = (1f - _e616);
    } else {
        let _e620 = glt_during(0.04f, 0.2f);
        local_9 = _e620;
    }
    let _e622 = local_9;
    bend = _e622;
    let _e624 = late_4;
    if _e624 {
        let _e625 = b_4;
        local_10 = _e625;
    } else {
        let _e626 = a_4;
        local_10 = _e626;
    }
    let _e628 = local_10;
    here = _e628;
    let _e630 = here;
    let _e632 = glt_luma(_e630.xyz);
    let _e635 = here;
    acc = ((vec2<f32>(_e632, 1f) * _e635.w) + vec2<f32>(0f, 0.00001f));
    let _e643 = glt_progress;
    let _e645 = glt_progress;
    if ((_e643 < glt_FREED) || (_e645 > glt_CAUGHT)) {
        {
            let _e649 = late_4;
            if _e649 {
                let _e653 = glt_during(0.8f, 1f);
                local_11 = (1f - _e653);
            } else {
                let _e657 = glt_during(0f, 0.2f);
                local_11 = _e657;
            }
            let _e659 = local_11;
            soft = (0.035f * _e659);
            loop {
                let _e664 = i_4;
                if !((_e664 < glt_TAPS)) {
                    break;
                }
                {
                    let _e671 = i_4;
                    n_1 = (2.39996f * f32(_e671));
                    let _e675 = uv_1;
                    let _e676 = soft;
                    let _e677 = i_4;
                    let _e686 = n_1;
                    let _e688 = n_1;
                    let _e692 = frame;
                    let _e695 = glt_fold((_e675 + (((_e676 * sqrt(((f32(_e677) + 0.5f) / 8f))) * vec2<f32>(cos(_e686), sin(_e688))) / _e692)));
                    let _e696 = late_4;
                    let _e697 = glt_pixel(_e695, _e696);
                    c_3 = _e697;
                    let _e699 = acc;
                    let _e700 = c_3;
                    let _e702 = glt_luma(_e700.xyz);
                    let _e705 = c_3;
                    acc = (_e699 + (vec2<f32>(_e702, 1f) * _e705.w));
                }
                continuing {
                    let _e667 = i_4;
                    i_4 = (_e667 + 1i);
                }
            }
        }
    }
    let _e709 = acc;
    let _e711 = acc;
    let _e714 = late_4;
    if _e714 {
        let _e715 = mb;
        local_12 = _e715.x;
    } else {
        let _e717 = ma;
        local_12 = _e717.x;
    }
    let _e720 = local_12;
    let _e722 = late_4;
    if _e722 {
        let _e723 = mb;
        local_13 = _e723.y;
    } else {
        let _e725 = ma;
        local_13 = _e725.y;
    }
    let _e728 = local_13;
    z_2 = (((_e709.x / _e711.y) - _e720) / _e728);
    let _e731 = z_2;
    z_2 = clamp(((_e731 / 0.8f) + 1.5f), -0.5f, 3.5f);
    let _e741 = same_2;
    let _e743 = same_2;
    let _e745 = diag;
    let _e748 = diag;
    let _e750 = same_2;
    let _e752 = same_2;
    dup = vec4<f32>(0f, _e741.x, max(_e743.z, _e745.y), max(_e748.x, max(_e750.w, _e752.y)));
    let _e758 = ink;
    let _e760 = z_2;
    let _e761 = late_4;
    let _e762 = glt_toneOf(_e758.x, _e760, _e761);
    let _e763 = ink;
    let _e765 = z_2;
    let _e766 = late_4;
    let _e767 = glt_toneOf(_e763.y, _e765, _e766);
    let _e768 = ink;
    let _e770 = z_2;
    let _e771 = late_4;
    let _e772 = glt_toneOf(_e768.z, _e770, _e771);
    let _e773 = ink;
    let _e775 = z_2;
    let _e776 = late_4;
    let _e777 = glt_toneOf(_e773.w, _e775, _e776);
    tone = vec4<f32>(_e762, _e767, _e772, _e777);
    let _e781 = tone;
    let _e783 = sd;
    let _e784 = bend;
    let _e788 = dup;
    score_2 = (mix((0.3f * _e781), _e783, vec4(_e784)) - (99f * _e788));
    let _e799 = bend;
    let _e802 = grow;
    best_2 = vec4<f32>(-1f, -1f, (mix(-0.2f, 0f, _e799) - (0.2f * _e802)), -99f);
    let _e809 = best_2;
    let _e810 = ink;
    let _e812 = score_2;
    let _e814 = glt_rank(_e809, _e810.x, _e812.x);
    best_2 = _e814;
    let _e815 = best_2;
    let _e816 = ink;
    let _e818 = score_2;
    let _e820 = glt_rank(_e815, _e816.y, _e818.y);
    best_2 = _e820;
    let _e821 = best_2;
    let _e822 = ink;
    let _e824 = score_2;
    let _e826 = glt_rank(_e821, _e822.z, _e824.z);
    best_2 = _e826;
    let _e827 = best_2;
    let _e828 = ink;
    let _e830 = score_2;
    let _e832 = glt_rank(_e827, _e828.w, _e830.w);
    best_2 = _e832;
    let _e833 = z_2;
    let _e838 = late_4;
    if _e838 {
        local_14 = 4f;
    } else {
        local_14 = 0f;
    }
    let _e842 = local_14;
    k_5 = (clamp(floor(_e833), 0f, 2f) + _e842);
    loop {
        let _e847 = i_5;
        if !((_e847 < 2i)) {
            break;
        }
        {
            let _e854 = ink;
            let _e855 = k_5;
            known = dot(step(abs((_e854 - vec4(_e855))), vec4(0.5f)), vec4(1f));
            let _e866 = best_2;
            let _e867 = k_5;
            let _e869 = k_5;
            let _e870 = z_2;
            let _e871 = late_4;
            let _e872 = glt_toneOf(_e869, _e870, _e871);
            let _e876 = bend;
            let _e879 = known;
            let _e882 = glt_rank(_e866, _e867, (mix((0.3f * _e872), -1.5f, _e876) - (99f * _e879)));
            best_2 = _e882;
            let _e883 = k_5;
            k_5 = (_e883 + 1f);
        }
        continuing {
            let _e851 = i_5;
            i_5 = (_e851 + 1i);
        }
    }
    let _e886 = best_2;
    let _e887 = _e886.xy;
    let _e889 = vec2(4f);
    level_2 = (_e887 - (floor((_e887 / _e889)) * _e889));
    let _e896 = best_2;
    second = step(vec2(3.5f), _e896.xy);
    let _e902 = best_2;
    if (_e902.x < 0f) {
        let _e906 = second;
        local_15 = _e906.y;
    } else {
        let _e908 = second;
        local_15 = _e908.x;
    }
    let _e911 = local_15;
    second.x = _e911;
    let _e913 = best_2;
    let _e917 = best_2;
    let _e919 = best_2;
    if ((_e913.y < 0f) || ((_e917.z - _e919.w) > 0.04f)) {
        let _e929 = second;
        local_16 = _e929.x;
    } else {
        let _e931 = second;
        local_16 = _e931.y;
    }
    let _e934 = local_16;
    second.y = _e934;
    let _e936 = own;
    s0_ = (0.000001f * vec4<f32>(_e936.x, _e936.y, _e936.z, 1f));
    let _e944 = s0_;
    s1_ = _e944;
    loop {
        let _e948 = i_6;
        if !((_e948 < glt_N)) {
            break;
        }
        {
            let _e954 = second;
            let _e956 = second;
            if ((_e954.x + _e956.y) < 1.5f) {
                {
                    let _e961 = i_6;
                    let _e962 = glt_spot(_e961);
                    let _e963 = glt_getFromColor(_e962);
                    c_4 = _e963;
                    let _e965 = c_4;
                    let _e967 = glt_luma(_e965.xyz);
                    let _e968 = ma;
                    let _e971 = ma;
                    let _e978 = level_2;
                    d_6 = (vec2(((((_e967 - _e968.x) / _e971.y) / 0.8f) + 1.5f)) - _e978);
                    let _e983 = second;
                    let _e986 = c_4;
                    let _e991 = d_6;
                    let _e993 = d_6;
                    w_1 = (((vec2(1f) - _e983) * _e986.w) * (exp(((-4f * _e991) * _e993)) + vec2(0.001f)));
                    let _e1001 = s0_;
                    let _e1002 = c_4;
                    let _e1003 = _e1002.xyz;
                    let _e1009 = w_1;
                    s0_ = (_e1001 + (vec4<f32>(_e1003.x, _e1003.y, _e1003.z, 1f) * _e1009.x));
                    let _e1013 = s1_;
                    let _e1014 = c_4;
                    let _e1015 = _e1014.xyz;
                    let _e1021 = w_1;
                    s1_ = (_e1013 + (vec4<f32>(_e1015.x, _e1015.y, _e1015.z, 1f) * _e1021.y));
                }
            }
            let _e1025 = second;
            let _e1027 = second;
            if ((_e1025.x + _e1027.y) > 0.5f) {
                {
                    let _e1032 = i_6;
                    let _e1033 = glt_spot(_e1032);
                    let _e1034 = glt_getToColor(_e1033);
                    c_5 = _e1034;
                    let _e1036 = c_5;
                    let _e1038 = glt_luma(_e1036.xyz);
                    let _e1039 = mb;
                    let _e1042 = mb;
                    let _e1049 = level_2;
                    d_7 = (vec2(((((_e1038 - _e1039.x) / _e1042.y) / 0.8f) + 1.5f)) - _e1049);
                    let _e1053 = second;
                    let _e1054 = c_5;
                    let _e1059 = d_7;
                    let _e1061 = d_7;
                    w_2 = ((_e1053 * _e1054.w) * (exp(((-4f * _e1059) * _e1061)) + vec2(0.001f)));
                    let _e1069 = s0_;
                    let _e1070 = c_5;
                    let _e1071 = _e1070.xyz;
                    let _e1077 = w_2;
                    s0_ = (_e1069 + (vec4<f32>(_e1071.x, _e1071.y, _e1071.z, 1f) * _e1077.x));
                    let _e1081 = s1_;
                    let _e1082 = c_5;
                    let _e1083 = _e1082.xyz;
                    let _e1089 = w_2;
                    s1_ = (_e1081 + (vec4<f32>(_e1083.x, _e1083.y, _e1083.z, 1f) * _e1089.y));
                }
            }
        }
        continuing {
            let _e951 = i_6;
            i_6 = (_e951 + 1i);
        }
    }
    let _e1093 = best_2;
    if (_e1093.x < 0f) {
        let _e1097 = ground;
        local_17 = _e1097;
    } else {
        let _e1098 = s0_;
        let _e1099 = level_2;
        let _e1101 = glt_paint(_e1098, _e1099.x);
        local_17 = _e1101;
    }
    let _e1103 = local_17;
    c0_ = _e1103;
    let _e1105 = best_2;
    if (_e1105.y < 0f) {
        let _e1109 = ground;
        local_18 = _e1109;
    } else {
        let _e1110 = s1_;
        let _e1111 = level_2;
        let _e1113 = glt_paint(_e1110, _e1111.y);
        local_18 = _e1113;
    }
    let _e1115 = local_18;
    c1_ = _e1115;
    let _e1121 = bend;
    aa = mix(0.015f, 0.02f, _e1121);
    let _e1124 = c1_;
    let _e1125 = c0_;
    let _e1126 = aa;
    let _e1128 = aa;
    let _e1129 = best_2;
    let _e1131 = best_2;
    col = mix(_e1124, _e1125, vec3(smoothstep(-(_e1126), _e1128, (_e1129.z - _e1131.w))));
    let _e1138 = here;
    let _e1140 = glt_luma(_e1138.xyz);
    light = _e1140;
    let _e1144 = glt_progress;
    let _e1146 = light;
    let _e1154 = light;
    let _e1157 = glt_progress;
    on = (smoothstep(0f, 0.12f, (_e1144 - (0.06f * _e1146))) * smoothstep(0f, 0.14f, ((1f - (0.06f * _e1154)) - _e1157)));
    let _e1162 = here;
    let _e1164 = col;
    let _e1165 = on;
    let _e1167 = mix(_e1162.xyz, _e1164, vec3(_e1165));
    let _e1168 = a_4;
    let _e1170 = b_4;
    let _e1174 = glt_during(0.35f, 0.65f);
    return vec4<f32>(_e1167.x, _e1167.y, _e1167.z, mix(_e1168.w, _e1170.w, _e1174));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
