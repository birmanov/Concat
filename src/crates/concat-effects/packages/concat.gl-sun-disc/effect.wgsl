// SPDX-License-Identifier: MIT
// SunDisc from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_size: f32 = 1f;

const glt_vivid: f32 = 1.4f;

const glt_N: i32 = 14i;

const glt_FREED: f32 = 0.36f;

const glt_CAUGHT: f32 = 0.64f;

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
    let _e10 = c_1;
    return dot(_e10, vec3<f32>(0.299f, 0.587f, 0.114f));
}

fn glt_fold(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e12 = p_5;
    let _e14 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e12 - (floor((_e12 / _e14)) * _e14)))));
}

fn glt_spot(i: i32) -> vec2<f32> {
    var i_1: i32;

    i_1 = i;
    let _e13 = i_1;
    return fract(((vec2<f32>(0.754878f, 0.56984f) * f32(_e13)) + vec2(0.4f)));
}

fn glt_weight(c_2: vec4<f32>, stats: vec2<f32>, tint: vec3<f32>, z: f32) -> f32 {
    var c_3: vec4<f32>;
    var stats_1: vec2<f32>;
    var tint_1: vec3<f32>;
    var z_1: f32;
    var l: f32;
    var d: f32;
    var s: f32;
    var w: f32;

    c_3 = c_2;
    stats_1 = stats;
    tint_1 = tint;
    z_1 = z;
    let _e16 = c_3;
    let _e18 = glt_luma(_e16.xyz);
    l = _e18;
    let _e20 = l;
    let _e21 = stats_1;
    let _e24 = stats_1;
    let _e27 = z_1;
    d = (((_e20 - _e21.x) / _e24.y) - _e27);
    let _e31 = c_3;
    let _e33 = l;
    let _e38 = c_3;
    let _e40 = l;
    let _e43 = tint_1;
    s = ((0.4f * length((_e31.xyz - vec3(_e33)))) + length(((_e38.xyz - vec3(_e40)) - _e43)));
    let _e50 = d;
    let _e52 = d;
    let _e56 = s;
    w = (exp(((-4f * _e50) * _e52)) * (0.1f + _e56));
    let _e60 = w;
    let _e61 = w;
    let _e62 = w;
    w = (_e60 * (_e61 * _e62));
    let _e65 = c_3;
    let _e67 = w;
    let _e69 = w;
    return (((_e65.w * _e67) * _e69) + 0.0000001f);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var late: bool;
    var ma: vec2<f32> = vec2(0f);
    var mb: vec2<f32> = vec2(0f);
    var ta: vec3<f32> = vec3(0f);
    var tb: vec3<f32> = vec3(0f);
    var sum: vec2<f32> = vec2(0.0001f);
    var i_2: i32 = 0i;
    var local: vec4<f32>;
    var ca: vec4<f32>;
    var local_1: vec4<f32>;
    var cb: vec4<f32>;
    var l_1: vec2<f32>;
    var local_2: vec4<f32>;
    var here: vec4<f32>;
    var ha: vec3<f32> = vec3<f32>(0.00005f, 0.00005f, 0.0001f);
    var hb: vec3<f32>;
    var zs: vec4<f32> = vec4<f32>(-0.93f, -0.31f, 0.31f, 0.93f);
    var shareA: vec4<f32> = vec4(0f);
    var shareB: vec4<f32> = vec4(0f);
    var i_3: i32 = 0i;
    var at: vec3<f32>;
    var q: vec4<f32>;
    var d_1: f32;
    var q_1: vec4<f32>;
    var d_2: f32;
    var asp: vec2<f32>;
    var sun: vec2<f32>;
    var p_6: vec2<f32>;
    var away: f32;
    var local_3: f32;
    var when: f32;
    var bend: f32;
    var y: f32 = 0f;
    var melt: f32;
    var acc: vec2<f32>;
    var local_4: f32;
    var broad: vec2<f32>;
    var soft: f32;
    var i_4: i32 = 0i;
    var r: f32;
    var g: f32;
    var q_2: vec2<f32>;
    var local_5: vec4<f32>;
    var c_4: vec4<f32>;
    var i_5: i32 = 0i;
    var q_3: vec2<f32>;
    var local_6: vec4<f32>;
    var c_5: vec4<f32>;
    var local_7: f32;
    var local_8: f32;
    var aa: f32;
    var swing: f32;
    var col: vec3<f32> = vec3(0f);
    var left: f32 = 1f;
    var j: i32 = 4i;
    var k: f32;
    var z_2: f32;
    var turn: f32;
    var cover: f32;
    var local_9: vec2<f32>;
    var local_10: vec2<f32>;
    var local_11: vec2<f32>;
    var share: vec2<f32>;
    var r_1: f32;
    var c0_: vec2<f32>;
    var pa: vec4<f32>;
    var pb: vec4<f32>;
    var i_6: i32;
    var q_4: vec4<f32>;
    var q_5: vec4<f32>;
    var c_6: vec3<f32>;
    var goal: f32;
    var flatness: f32;

    uv_1 = uv;
    let _e10 = uv_1;
    let _e11 = glt_getFromColor(_e10);
    a = _e11;
    let _e13 = uv_1;
    let _e14 = glt_getToColor(_e13);
    b = _e14;
    let _e16 = glt_progress;
    late = (_e16 > 0.5f);
    loop {
        let _e37 = i_2;
        if !((_e37 < glt_N)) {
            break;
        }
        {
            let _e43 = glt_progress;
            if (_e43 < glt_CAUGHT) {
                let _e45 = i_2;
                let _e46 = glt_spot(_e45);
                let _e47 = glt_getFromColor(_e46);
                local = _e47;
            } else {
                local = vec4(0f);
            }
            let _e51 = local;
            ca = _e51;
            let _e53 = glt_progress;
            if (_e53 > glt_FREED) {
                let _e55 = i_2;
                let _e56 = glt_spot(_e55);
                let _e57 = glt_getToColor(_e56);
                local_1 = _e57;
            } else {
                local_1 = vec4(0f);
            }
            let _e61 = local_1;
            cb = _e61;
            let _e63 = ca;
            let _e65 = glt_luma(_e63.xyz);
            let _e66 = cb;
            let _e68 = glt_luma(_e66.xyz);
            l_1 = vec2<f32>(_e65, _e68);
            let _e71 = sum;
            let _e72 = ca;
            let _e74 = cb;
            sum = (_e71 + vec2<f32>(_e72.w, _e74.w));
            let _e78 = ma;
            let _e79 = l_1;
            let _e81 = l_1;
            let _e83 = l_1;
            let _e87 = ca;
            ma = (_e78 + (vec2<f32>(_e79.x, (_e81.x * _e83.x)) * _e87.w));
            let _e91 = mb;
            let _e92 = l_1;
            let _e94 = l_1;
            let _e96 = l_1;
            let _e100 = cb;
            mb = (_e91 + (vec2<f32>(_e92.y, (_e94.y * _e96.y)) * _e100.w));
            let _e104 = ta;
            let _e105 = ca;
            let _e107 = l_1;
            let _e111 = ca;
            ta = (_e104 + ((_e105.xyz - vec3(_e107.x)) * _e111.w));
            let _e115 = tb;
            let _e116 = cb;
            let _e118 = l_1;
            let _e122 = cb;
            tb = (_e115 + ((_e116.xyz - vec3(_e118.y)) * _e122.w));
        }
        continuing {
            let _e40 = i_2;
            i_2 = (_e40 + 1i);
        }
    }
    let _e126 = ma;
    let _e127 = sum;
    ma = (_e126 / vec2(_e127.x));
    let _e131 = mb;
    let _e132 = sum;
    mb = (_e131 / vec2(_e132.y));
    let _e136 = ta;
    let _e137 = sum;
    ta = (_e136 / vec3(_e137.x));
    let _e141 = tb;
    let _e142 = sum;
    tb = (_e141 / vec3(_e142.y));
    let _e147 = ma;
    let _e149 = ma;
    let _e151 = ma;
    ma.y = (sqrt(max((_e147.y - (_e149.x * _e151.x)), 0f)) + 0.03f);
    let _e161 = mb;
    let _e163 = mb;
    let _e165 = mb;
    mb.y = (sqrt(max((_e161.y - (_e163.x * _e165.x)), 0f)) + 0.03f);
    let _e174 = late;
    if _e174 {
        let _e175 = b;
        local_2 = _e175;
    } else {
        let _e176 = a;
        local_2 = _e176;
    }
    let _e178 = local_2;
    here = _e178;
    let _e191 = ha;
    hb = _e191;
    loop {
        let _e232 = i_3;
        if !((_e232 < glt_N)) {
            break;
        }
        {
            let _e238 = i_3;
            let _e239 = glt_spot(_e238);
            at = vec3<f32>(_e239.x, _e239.y, 1f);
            let _e245 = glt_progress;
            if (_e245 < glt_CAUGHT) {
                {
                    let _e247 = at;
                    let _e249 = glt_getFromColor(_e247.xy);
                    q = _e249;
                    let _e251 = q;
                    let _e253 = glt_luma(_e251.xyz);
                    let _e254 = ma;
                    let _e257 = ma;
                    d_1 = ((_e253 - _e254.x) / _e257.y);
                    let _e261 = ha;
                    let _e262 = at;
                    let _e263 = q;
                    let _e267 = d_1;
                    ha = (_e261 + ((_e262 * _e263.w) * exp((2.5f * _e267))));
                    let _e272 = shareA;
                    let _e276 = d_1;
                    let _e277 = zs;
                    let _e283 = q;
                    let _e286 = sum;
                    shareA = (_e272 + ((smoothstep(vec4(-0.5f), vec4(0.5f), (vec4(_e276) - _e277)) * _e283.w) / vec4(_e286.x)));
                }
            }
            let _e291 = glt_progress;
            if (_e291 > glt_FREED) {
                {
                    let _e293 = at;
                    let _e295 = glt_getToColor(_e293.xy);
                    q_1 = _e295;
                    let _e297 = q_1;
                    let _e299 = glt_luma(_e297.xyz);
                    let _e300 = mb;
                    let _e303 = mb;
                    d_2 = ((_e299 - _e300.x) / _e303.y);
                    let _e307 = hb;
                    let _e308 = at;
                    let _e309 = q_1;
                    let _e313 = d_2;
                    hb = (_e307 + ((_e308 * _e309.w) * exp((2.5f * _e313))));
                    let _e318 = shareB;
                    let _e322 = d_2;
                    let _e323 = zs;
                    let _e329 = q_1;
                    let _e332 = sum;
                    shareB = (_e318 + ((smoothstep(vec4(-0.5f), vec4(0.5f), (vec4(_e322) - _e323)) * _e329.w) / vec4(_e332.y)));
                }
            }
        }
        continuing {
            let _e235 = i_3;
            i_3 = (_e235 + 1i);
        }
    }
    let _e337 = glt_ratio;
    asp = vec2<f32>(_e337, 1f);
    let _e342 = asp;
    let _e344 = ha;
    let _e346 = ha;
    let _e350 = hb;
    let _e352 = hb;
    let _e356 = glt_progress;
    sun = ((0.8f * _e342) * (mix((_e344.xy / vec2(_e346.z)), (_e350.xy / vec2(_e352.z)), vec2(smoothstep(glt_FREED, glt_CAUGHT, _e356))) - vec2(0.5f)));
    let _e366 = sun;
    let _e370 = glt_progress;
    let _e375 = glt_progress;
    sun.y = (_e366.y + ((0.14f * smoothstep(glt_FREED, 0.5f, _e370)) * (1f - smoothstep(0.5f, glt_CAUGHT, _e375))));
    let _e380 = uv_1;
    let _e384 = asp;
    p_6 = ((_e380 - vec2(0.5f)) * _e384);
    let _e387 = p_6;
    let _e388 = sun;
    let _e392 = asp;
    away = clamp((length((_e387 - _e388)) / (0.6f * length(_e392))), 0f, 1f);
    let _e400 = late;
    if _e400 {
        let _e403 = away;
        let _e406 = glt_progress;
        local_3 = ((0.84f + (0.12f * _e403)) - _e406);
    } else {
        let _e408 = glt_progress;
        let _e413 = away;
        local_3 = ((_e408 - 0.04f) - (0.12f * (1f - _e413)));
    }
    let _e418 = local_3;
    when = _e418;
    let _e422 = when;
    bend = smoothstep(0f, 1f, (_e422 / 0.2f));
    let _e429 = bend;
    if (_e429 < 1f) {
        {
            let _e434 = bend;
            melt = smoothstep(0f, 0.55f, _e434);
            let _e437 = here;
            let _e439 = glt_luma(_e437.xyz);
            let _e440 = here;
            let _e443 = here;
            acc = vec2<f32>((_e439 * _e440.w), _e443.w);
            let _e447 = late;
            if _e447 {
                let _e448 = mb;
                local_4 = _e448.x;
            } else {
                let _e450 = ma;
                local_4 = _e450.x;
            }
            let _e453 = local_4;
            broad = (vec2<f32>(_e453, 1f) * 0.001f);
            let _e459 = melt;
            if (_e459 < 1f) {
                {
                    let _e464 = glt_progress;
                    let _e469 = glt_progress;
                    soft = (smoothstep(0f, 0.2f, _e464) * (1f - smoothstep(0.8f, 1f, _e469)));
                    loop {
                        let _e476 = i_4;
                        if !((_e476 < glt_N)) {
                            break;
                        }
                        {
                            let _e483 = soft;
                            let _e485 = i_4;
                            r = ((0.055f * _e483) * sqrt(((f32(_e485) + 0.5f) / 14f)));
                            let _e496 = i_4;
                            g = (2.39996f * f32(_e496));
                            let _e500 = uv_1;
                            let _e501 = r;
                            let _e502 = g;
                            let _e504 = g;
                            let _e508 = glt_ratio;
                            let _e513 = glt_fold((_e500 + ((_e501 * vec2<f32>(cos(_e502), sin(_e504))) / vec2<f32>(_e508, 1f))));
                            q_2 = _e513;
                            let _e515 = late;
                            if _e515 {
                                let _e516 = q_2;
                                let _e517 = glt_getToColor(_e516);
                                local_5 = _e517;
                            } else {
                                let _e518 = q_2;
                                let _e519 = glt_getFromColor(_e518);
                                local_5 = _e519;
                            }
                            let _e521 = local_5;
                            c_4 = _e521;
                            let _e523 = acc;
                            let _e524 = c_4;
                            let _e526 = glt_luma(_e524.xyz);
                            let _e527 = c_4;
                            let _e530 = c_4;
                            acc = (_e523 + vec2<f32>((_e526 * _e527.w), _e530.w));
                        }
                        continuing {
                            let _e479 = i_4;
                            i_4 = (_e479 + 1i);
                        }
                    }
                }
            }
            let _e534 = melt;
            if (_e534 > 0f) {
                {
                    loop {
                        let _e539 = i_5;
                        if !((_e539 < glt_N)) {
                            break;
                        }
                        {
                            let _e545 = uv_1;
                            let _e546 = i_5;
                            let _e547 = glt_spot(_e546);
                            let _e549 = glt_ratio;
                            q_3 = ((_e545 - _e547) * vec2<f32>(_e549, 1f));
                            let _e554 = late;
                            if _e554 {
                                let _e555 = i_5;
                                let _e556 = glt_spot(_e555);
                                let _e557 = glt_getToColor(_e556);
                                local_6 = _e557;
                            } else {
                                let _e558 = i_5;
                                let _e559 = glt_spot(_e558);
                                let _e560 = glt_getFromColor(_e559);
                                local_6 = _e560;
                            }
                            let _e562 = local_6;
                            c_5 = _e562;
                            let _e564 = broad;
                            let _e565 = c_5;
                            let _e567 = glt_luma(_e565.xyz);
                            let _e570 = c_5;
                            let _e575 = q_3;
                            let _e576 = q_3;
                            broad = (_e564 + ((vec2<f32>(_e567, 1f) * _e570.w) * exp((-26f * dot(_e575, _e576)))));
                        }
                        continuing {
                            let _e542 = i_5;
                            i_5 = (_e542 + 1i);
                        }
                    }
                }
            }
            let _e582 = acc;
            let _e584 = acc;
            let _e589 = broad;
            let _e591 = broad;
            let _e594 = melt;
            y = mix((_e582.x / max(_e584.y, 0.0001f)), (_e589.x / _e591.y), _e594);
            let _e596 = y;
            let _e597 = late;
            if _e597 {
                let _e598 = mb;
                local_7 = _e598.x;
            } else {
                let _e600 = ma;
                local_7 = _e600.x;
            }
            let _e603 = local_7;
            let _e605 = late;
            if _e605 {
                let _e606 = mb;
                local_8 = _e606.y;
            } else {
                let _e608 = ma;
                local_8 = _e608.y;
            }
            let _e611 = local_8;
            y = ((_e596 - _e603) / _e611);
        }
    }
    let _e615 = bend;
    aa = mix(0.03f, 0.002f, _e615);
    let _e620 = glt_progress;
    swing = (2.4f - (4f * _e620));
    loop {
        let _e631 = j;
        if !((_e631 >= 0i)) {
            break;
        }
        {
            let _e638 = j;
            k = f32(_e638);
            let _e641 = k;
            z_2 = ((_e641 - 2f) * 0.62f);
            let _e649 = glt_progress;
            let _e652 = k;
            turn = smoothstep(0f, 1f, ((_e649 - (0.45f - (0.02f * _e652))) / 0.18f));
            cover = 1f;
            let _e662 = j;
            if (_e662 > 0i) {
                {
                    let _e665 = j;
                    if (_e665 == 4i) {
                        let _e668 = shareA;
                        let _e670 = shareB;
                        local_11 = vec2<f32>(_e668.w, _e670.w);
                    } else {
                        let _e673 = j;
                        if (_e673 == 3i) {
                            let _e676 = shareA;
                            let _e678 = shareB;
                            local_10 = vec2<f32>(_e676.z, _e678.z);
                        } else {
                            let _e681 = j;
                            if (_e681 == 2i) {
                                let _e684 = shareA;
                                let _e686 = shareB;
                                local_9 = vec2<f32>(_e684.y, _e686.y);
                            } else {
                                let _e689 = shareA;
                                let _e691 = shareB;
                                local_9 = vec2<f32>(_e689.x, _e691.x);
                            }
                            let _e695 = local_9;
                            local_10 = _e695;
                        }
                        let _e697 = local_10;
                        local_11 = _e697;
                    }
                    let _e699 = local_11;
                    share = _e699;
                    let _e701 = share;
                    let _e703 = share;
                    let _e705 = turn;
                    let _e707 = glt_ratio;
                    let _e715 = k;
                    r_1 = ((glt_size * sqrt(((mix(_e701.x, _e703.y, _e705) * _e707) / 2.4f))) + (0.025f * (5f - _e715)));
                    let _e720 = sun;
                    let _e723 = k;
                    let _e728 = k;
                    let _e730 = swing;
                    let _e732 = swing;
                    c0_ = ((_e720 * (0.4f + (0.15f * _e723))) + ((0.035f * _e728) * vec2<f32>(cos(_e730), sin(_e732))));
                    let _e738 = aa;
                    let _e740 = aa;
                    let _e742 = y;
                    let _e743 = z_2;
                    let _e748 = r_1;
                    let _e749 = p_6;
                    let _e750 = c0_;
                    let _e754 = bend;
                    cover = smoothstep(-(_e738), _e740, mix((0.22f * ((_e742 - _e743) + 0.31f)), (_e748 - length((_e749 - _e750))), _e754));
                }
            }
            let _e757 = cover;
            if (_e757 <= 0f) {
                continue;
            }
            pa = vec4(0f);
            pb = vec4(0f);
            i_6 = 0i;
            loop {
                let _e768 = i_6;
                if !((_e768 < glt_N)) {
                    break;
                }
                {
                    let _e774 = turn;
                    if (_e774 < 1f) {
                        {
                            let _e777 = i_6;
                            let _e778 = glt_spot(_e777);
                            let _e779 = glt_getFromColor(_e778);
                            q_4 = _e779;
                            let _e781 = pa;
                            let _e782 = q_4;
                            let _e783 = _e782.xyz;
                            let _e789 = q_4;
                            let _e790 = ma;
                            let _e791 = ta;
                            let _e792 = z_2;
                            let _e793 = glt_weight(_e789, _e790, _e791, _e792);
                            pa = (_e781 + (vec4<f32>(_e783.x, _e783.y, _e783.z, 1f) * _e793));
                        }
                    }
                    let _e796 = turn;
                    if (_e796 > 0f) {
                        {
                            let _e799 = i_6;
                            let _e800 = glt_spot(_e799);
                            let _e801 = glt_getToColor(_e800);
                            q_5 = _e801;
                            let _e803 = pb;
                            let _e804 = q_5;
                            let _e805 = _e804.xyz;
                            let _e811 = q_5;
                            let _e812 = mb;
                            let _e813 = tb;
                            let _e814 = z_2;
                            let _e815 = glt_weight(_e811, _e812, _e813, _e814);
                            pb = (_e803 + (vec4<f32>(_e805.x, _e805.y, _e805.z, 1f) * _e815));
                        }
                    }
                }
                continuing {
                    let _e771 = i_6;
                    i_6 = (_e771 + 1i);
                }
            }
            let _e818 = pa;
            let _e820 = pa;
            let _e826 = pb;
            let _e828 = pb;
            let _e834 = turn;
            c_6 = mix((_e818.xyz / vec3(max(_e820.w, 0.0000001f))), (_e826.xyz / vec3(max(_e828.w, 0.0000001f))), vec3(_e834));
            let _e838 = ma;
            let _e841 = z_2;
            let _e843 = ma;
            let _e847 = mb;
            let _e850 = z_2;
            let _e852 = mb;
            let _e856 = turn;
            goal = mix((_e838.x + ((1.2f * _e841) * _e843.y)), (_e847.x + ((1.2f * _e850) * _e852.y)), _e856);
            let _e859 = goal;
            let _e860 = c_6;
            let _e861 = c_6;
            let _e862 = glt_luma(_e861);
            c_6 = clamp((vec3(_e859) + ((_e860 - vec3(_e862)) * glt_vivid)), vec3(0f), vec3(1f));
            let _e873 = col;
            let _e874 = left;
            let _e875 = cover;
            let _e877 = c_6;
            col = (_e873 + ((_e874 * _e875) * _e877));
            let _e880 = left;
            let _e882 = cover;
            left = (_e880 * (1f - _e882));
            let _e885 = left;
            if (_e885 <= 0f) {
                break;
            }
        }
        continuing {
            let _e635 = j;
            j = (_e635 - 1i);
        }
    }
    let _e890 = glt_progress;
    let _e895 = glt_progress;
    flatness = (smoothstep(0f, 0.16f, _e890) * (1f - smoothstep(0.84f, 1f, _e895)));
    let _e900 = here;
    let _e902 = col;
    let _e903 = flatness;
    let _e905 = mix(_e900.xyz, _e902, vec3(_e903));
    let _e906 = a;
    let _e908 = b;
    let _e912 = glt_progress;
    return vec4<f32>(_e905.x, _e905.y, _e905.z, mix(_e906.w, _e908.w, smoothstep(0.34f, 0.66f, _e912)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
