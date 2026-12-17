// SPDX-License-Identifier: MIT
// TonalHills from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_waves: f32 = 0.04f;

const glt_travel: f32 = 1f;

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
    let _e17 = c_3;
    let _e19 = glt_luma(_e17.xyz);
    l = _e19;
    let _e21 = l;
    let _e22 = stats_1;
    let _e25 = stats_1;
    let _e28 = z_1;
    d = (((_e21 - _e22.x) / _e25.y) - _e28);
    let _e32 = c_3;
    let _e34 = l;
    let _e39 = c_3;
    let _e41 = l;
    let _e44 = tint_1;
    s = ((0.4f * length((_e32.xyz - vec3(_e34)))) + length(((_e39.xyz - vec3(_e41)) - _e44)));
    let _e51 = d;
    let _e53 = d;
    let _e57 = s;
    w = (exp(((-4f * _e51) * _e53)) * (0.1f + _e57));
    let _e61 = w;
    let _e62 = w;
    let _e63 = w;
    w = (_e61 * (_e62 * _e63));
    let _e66 = c_3;
    let _e68 = w;
    let _e70 = w;
    return (((_e66.w * _e68) * _e70) + 0.0000001f);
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
    var local_3: f32;
    var when: f32;
    var bend: f32;
    var y: f32 = 0f;
    var melt: f32;
    var acc: vec2<f32>;
    var local_4: f32;
    var broad: vec2<f32>;
    var soft: f32;
    var i_3: i32 = 0i;
    var r: f32;
    var g: f32;
    var q: vec2<f32>;
    var local_5: vec4<f32>;
    var c_4: vec4<f32>;
    var i_4: i32 = 0i;
    var q_1: vec2<f32>;
    var local_6: vec4<f32>;
    var c_5: vec4<f32>;
    var local_7: f32;
    var local_8: f32;
    var aa: f32;
    var nears: vec4<f32> = vec4<f32>(0.25f, 0.5f, 0.75f, 1f);
    var ks: vec4<f32> = vec4<f32>(3f, 2f, 1f, 0f);
    var zc: vec4<f32>;
    var turns: vec4<f32>;
    var top: vec4<f32> = vec4(0f);
    var grownA: vec4<f32> = vec4(0f);
    var grownB: vec4<f32> = vec4(0f);
    var totalA: vec4<f32> = vec4(0.0001f);
    var totalB: vec4<f32> = vec4(0.0001f);
    var xa: vec4<f32>;
    var xb: vec4<f32>;
    var i_5: i32 = 0i;
    var c_6: vec4<f32>;
    var dx: vec4<f32>;
    var w_1: vec4<f32>;
    var c_7: vec4<f32>;
    var dx_1: vec4<f32>;
    var w_2: vec4<f32>;
    var covers: vec4<f32>;
    var col: vec3<f32> = vec3(0f);
    var left: f32 = 1f;
    var j: i32 = 4i;
    var local_9: f32;
    var local_10: f32;
    var local_11: f32;
    var local_12: f32;
    var cover: f32;
    var k: f32;
    var z_2: f32;
    var turn: f32;
    var pa: vec4<f32>;
    var pb: vec4<f32>;
    var i_6: i32;
    var q_2: vec4<f32>;
    var q_3: vec4<f32>;
    var c_8: vec3<f32>;
    var goal: f32;
    var flatness: f32;

    uv_1 = uv;
    let _e11 = uv_1;
    let _e12 = glt_getFromColor(_e11);
    a = _e12;
    let _e14 = uv_1;
    let _e15 = glt_getToColor(_e14);
    b = _e15;
    let _e17 = glt_progress;
    late = (_e17 > 0.5f);
    loop {
        let _e38 = i_2;
        if !((_e38 < glt_N)) {
            break;
        }
        {
            let _e44 = glt_progress;
            if (_e44 < glt_CAUGHT) {
                let _e46 = i_2;
                let _e47 = glt_spot(_e46);
                let _e48 = glt_getFromColor(_e47);
                local = _e48;
            } else {
                local = vec4(0f);
            }
            let _e52 = local;
            ca = _e52;
            let _e54 = glt_progress;
            if (_e54 > glt_FREED) {
                let _e56 = i_2;
                let _e57 = glt_spot(_e56);
                let _e58 = glt_getToColor(_e57);
                local_1 = _e58;
            } else {
                local_1 = vec4(0f);
            }
            let _e62 = local_1;
            cb = _e62;
            let _e64 = ca;
            let _e66 = glt_luma(_e64.xyz);
            let _e67 = cb;
            let _e69 = glt_luma(_e67.xyz);
            l_1 = vec2<f32>(_e66, _e69);
            let _e72 = sum;
            let _e73 = ca;
            let _e75 = cb;
            sum = (_e72 + vec2<f32>(_e73.w, _e75.w));
            let _e79 = ma;
            let _e80 = l_1;
            let _e82 = l_1;
            let _e84 = l_1;
            let _e88 = ca;
            ma = (_e79 + (vec2<f32>(_e80.x, (_e82.x * _e84.x)) * _e88.w));
            let _e92 = mb;
            let _e93 = l_1;
            let _e95 = l_1;
            let _e97 = l_1;
            let _e101 = cb;
            mb = (_e92 + (vec2<f32>(_e93.y, (_e95.y * _e97.y)) * _e101.w));
            let _e105 = ta;
            let _e106 = ca;
            let _e108 = l_1;
            let _e112 = ca;
            ta = (_e105 + ((_e106.xyz - vec3(_e108.x)) * _e112.w));
            let _e116 = tb;
            let _e117 = cb;
            let _e119 = l_1;
            let _e123 = cb;
            tb = (_e116 + ((_e117.xyz - vec3(_e119.y)) * _e123.w));
        }
        continuing {
            let _e41 = i_2;
            i_2 = (_e41 + 1i);
        }
    }
    let _e127 = ma;
    let _e128 = sum;
    ma = (_e127 / vec2(_e128.x));
    let _e132 = mb;
    let _e133 = sum;
    mb = (_e132 / vec2(_e133.y));
    let _e137 = ta;
    let _e138 = sum;
    ta = (_e137 / vec3(_e138.x));
    let _e142 = tb;
    let _e143 = sum;
    tb = (_e142 / vec3(_e143.y));
    let _e148 = ma;
    let _e150 = ma;
    let _e152 = ma;
    ma.y = (sqrt(max((_e148.y - (_e150.x * _e152.x)), 0f)) + 0.03f);
    let _e162 = mb;
    let _e164 = mb;
    let _e166 = mb;
    mb.y = (sqrt(max((_e162.y - (_e164.x * _e166.x)), 0f)) + 0.03f);
    let _e175 = late;
    if _e175 {
        let _e176 = b;
        local_2 = _e176;
    } else {
        let _e177 = a;
        local_2 = _e177;
    }
    let _e179 = local_2;
    here = _e179;
    let _e181 = late;
    if _e181 {
        let _e184 = uv_1;
        let _e188 = glt_progress;
        local_3 = ((0.84f + (0.12f * _e184.y)) - _e188);
    } else {
        let _e190 = glt_progress;
        let _e195 = uv_1;
        local_3 = ((_e190 - 0.04f) - (0.12f * (1f - _e195.y)));
    }
    let _e201 = local_3;
    when = _e201;
    let _e205 = when;
    bend = smoothstep(0f, 1f, (_e205 / 0.2f));
    let _e212 = bend;
    if (_e212 < 1f) {
        {
            let _e217 = bend;
            melt = smoothstep(0f, 0.55f, _e217);
            let _e220 = here;
            let _e222 = glt_luma(_e220.xyz);
            let _e223 = here;
            let _e226 = here;
            acc = vec2<f32>((_e222 * _e223.w), _e226.w);
            let _e230 = late;
            if _e230 {
                let _e231 = mb;
                local_4 = _e231.x;
            } else {
                let _e233 = ma;
                local_4 = _e233.x;
            }
            let _e236 = local_4;
            broad = (vec2<f32>(_e236, 1f) * 0.001f);
            let _e242 = melt;
            if (_e242 < 1f) {
                {
                    let _e247 = glt_progress;
                    let _e252 = glt_progress;
                    soft = (smoothstep(0f, 0.2f, _e247) * (1f - smoothstep(0.8f, 1f, _e252)));
                    loop {
                        let _e259 = i_3;
                        if !((_e259 < glt_N)) {
                            break;
                        }
                        {
                            let _e266 = soft;
                            let _e268 = i_3;
                            r = ((0.055f * _e266) * sqrt(((f32(_e268) + 0.5f) / 14f)));
                            let _e279 = i_3;
                            g = (2.39996f * f32(_e279));
                            let _e283 = uv_1;
                            let _e284 = r;
                            let _e285 = g;
                            let _e287 = g;
                            let _e291 = glt_ratio;
                            let _e296 = glt_fold((_e283 + ((_e284 * vec2<f32>(cos(_e285), sin(_e287))) / vec2<f32>(_e291, 1f))));
                            q = _e296;
                            let _e298 = late;
                            if _e298 {
                                let _e299 = q;
                                let _e300 = glt_getToColor(_e299);
                                local_5 = _e300;
                            } else {
                                let _e301 = q;
                                let _e302 = glt_getFromColor(_e301);
                                local_5 = _e302;
                            }
                            let _e304 = local_5;
                            c_4 = _e304;
                            let _e306 = acc;
                            let _e307 = c_4;
                            let _e309 = glt_luma(_e307.xyz);
                            let _e310 = c_4;
                            let _e313 = c_4;
                            acc = (_e306 + vec2<f32>((_e309 * _e310.w), _e313.w));
                        }
                        continuing {
                            let _e262 = i_3;
                            i_3 = (_e262 + 1i);
                        }
                    }
                }
            }
            let _e317 = melt;
            if (_e317 > 0f) {
                {
                    loop {
                        let _e322 = i_4;
                        if !((_e322 < glt_N)) {
                            break;
                        }
                        {
                            let _e328 = uv_1;
                            let _e329 = i_4;
                            let _e330 = glt_spot(_e329);
                            let _e332 = glt_ratio;
                            q_1 = ((_e328 - _e330) * vec2<f32>(_e332, 1f));
                            let _e337 = late;
                            if _e337 {
                                let _e338 = i_4;
                                let _e339 = glt_spot(_e338);
                                let _e340 = glt_getToColor(_e339);
                                local_6 = _e340;
                            } else {
                                let _e341 = i_4;
                                let _e342 = glt_spot(_e341);
                                let _e343 = glt_getFromColor(_e342);
                                local_6 = _e343;
                            }
                            let _e345 = local_6;
                            c_5 = _e345;
                            let _e347 = broad;
                            let _e348 = c_5;
                            let _e350 = glt_luma(_e348.xyz);
                            let _e353 = c_5;
                            let _e358 = q_1;
                            let _e359 = q_1;
                            broad = (_e347 + ((vec2<f32>(_e350, 1f) * _e353.w) * exp((-26f * dot(_e358, _e359)))));
                        }
                        continuing {
                            let _e325 = i_4;
                            i_4 = (_e325 + 1i);
                        }
                    }
                }
            }
            let _e365 = acc;
            let _e367 = acc;
            let _e372 = broad;
            let _e374 = broad;
            let _e377 = melt;
            y = mix((_e365.x / max(_e367.y, 0.0001f)), (_e372.x / _e374.y), _e377);
            let _e379 = y;
            let _e380 = late;
            if _e380 {
                let _e381 = mb;
                local_7 = _e381.x;
            } else {
                let _e383 = ma;
                local_7 = _e383.x;
            }
            let _e386 = local_7;
            let _e388 = late;
            if _e388 {
                let _e389 = mb;
                local_8 = _e389.y;
            } else {
                let _e391 = ma;
                local_8 = _e391.y;
            }
            let _e394 = local_8;
            y = ((_e379 - _e386) / _e394);
        }
    }
    let _e398 = bend;
    aa = mix(0.03f, 0.002f, _e398);
    let _e413 = ks;
    zc = (((_e413 - vec4(2f)) * 0.62f) + vec4(0.31f));
    let _e425 = glt_progress;
    let _e428 = ks;
    turns = smoothstep(vec4(0f), vec4(1f), ((vec4(_e425) - (vec4(0.36f) - (0.02f * (_e428 - vec4(4f))))) / vec4(0.18f)));
    let _e447 = bend;
    if (_e447 > 0f) {
        {
            let _e462 = uv_1;
            let _e467 = nears;
            let _e469 = glt_progress;
            xa = (vec4(_e462.x) + ((0.5f * _e467) * _e469));
            let _e474 = uv_1;
            let _e479 = nears;
            let _e481 = glt_progress;
            xb = (vec4(_e474.x) + ((0.5f * _e479) * (_e481 - 1f)));
            loop {
                let _e490 = i_5;
                if !((_e490 < glt_N)) {
                    break;
                }
                {
                    let _e496 = glt_progress;
                    if (_e496 < glt_CAUGHT) {
                        {
                            let _e498 = i_5;
                            let _e499 = glt_spot(_e498);
                            let _e500 = glt_getFromColor(_e499);
                            c_6 = _e500;
                            let _e502 = i_5;
                            let _e503 = glt_spot(_e502);
                            let _e505 = xa;
                            dx = (fract(((vec4(_e503.x) - _e505) + vec4(0.5f))) - vec4(0.5f));
                            let _e518 = dx;
                            let _e520 = dx;
                            let _e523 = c_6;
                            w_1 = (exp(((-16f * _e518) * _e520)) * _e523.w);
                            let _e527 = totalA;
                            let _e528 = w_1;
                            totalA = (_e527 + _e528);
                            let _e530 = grownA;
                            let _e531 = w_1;
                            let _e535 = zc;
                            let _e536 = c_6;
                            let _e538 = glt_luma(_e536.xyz);
                            let _e539 = ma;
                            let _e542 = ma;
                            grownA = (_e530 + (_e531 * smoothstep(vec4(-0.5f), vec4(0.5f), (_e535 - vec4(((_e538 - _e539.x) / _e542.y))))));
                        }
                    }
                    let _e552 = glt_progress;
                    if (_e552 > glt_FREED) {
                        {
                            let _e554 = i_5;
                            let _e555 = glt_spot(_e554);
                            let _e556 = glt_getToColor(_e555);
                            c_7 = _e556;
                            let _e558 = i_5;
                            let _e559 = glt_spot(_e558);
                            let _e561 = xb;
                            dx_1 = (fract(((vec4(_e559.x) - _e561) + vec4(0.5f))) - vec4(0.5f));
                            let _e574 = dx_1;
                            let _e576 = dx_1;
                            let _e579 = c_7;
                            w_2 = (exp(((-16f * _e574) * _e576)) * _e579.w);
                            let _e583 = totalB;
                            let _e584 = w_2;
                            totalB = (_e583 + _e584);
                            let _e586 = grownB;
                            let _e587 = w_2;
                            let _e591 = zc;
                            let _e592 = c_7;
                            let _e594 = glt_luma(_e592.xyz);
                            let _e595 = mb;
                            let _e598 = mb;
                            grownB = (_e586 + (_e587 * smoothstep(vec4(-0.5f), vec4(0.5f), (_e591 - vec4(((_e594 - _e595.x) / _e598.y))))));
                        }
                    }
                }
                continuing {
                    let _e493 = i_5;
                    i_5 = (_e493 + 1i);
                }
            }
            let _e610 = grownA;
            let _e611 = totalA;
            let _e613 = grownB;
            let _e614 = totalB;
            let _e616 = turns;
            let _e622 = ks;
            top = ((vec4(0.04f) + (0.78f * mix((_e610 / _e611), (_e613 / _e614), _e616))) + (0.02f * _e622));
            let _e625 = top;
            let _e626 = uv_1;
            let _e628 = glt_ratio;
            let _e632 = nears;
            let _e638 = nears;
            let _e641 = glt_progress;
            let _e645 = nears;
            top = (_e625 + (glt_waves * sin(((((_e626.x * _e628) * (vec4(3f) + (1.6f * _e632))) + (9.6f * _e638)) + ((glt_travel * _e641) * (vec4(4f) + (9f * _e645)))))));
        }
    }
    let _e654 = aa;
    let _e656 = aa;
    let _e658 = zc;
    let _e659 = y;
    let _e663 = top;
    let _e664 = uv_1;
    let _e668 = bend;
    covers = smoothstep(vec4(-(_e654)), vec4(_e656), mix((0.22f * (_e658 - vec4(_e659))), (_e663 - vec4(_e664.y)), vec4(_e668)));
    loop {
        let _e682 = j;
        if !((_e682 >= 0i)) {
            break;
        }
        {
            let _e689 = j;
            if (_e689 == 4i) {
                let _e692 = covers;
                local_12 = _e692.w;
            } else {
                let _e694 = j;
                if (_e694 == 3i) {
                    let _e697 = covers;
                    local_11 = _e697.z;
                } else {
                    let _e699 = j;
                    if (_e699 == 2i) {
                        let _e702 = covers;
                        local_10 = _e702.y;
                    } else {
                        let _e704 = j;
                        if (_e704 == 1i) {
                            let _e707 = covers;
                            local_9 = _e707.x;
                        } else {
                            local_9 = 1f;
                        }
                        let _e711 = local_9;
                        local_10 = _e711;
                    }
                    let _e713 = local_10;
                    local_11 = _e713;
                }
                let _e715 = local_11;
                local_12 = _e715;
            }
            let _e717 = local_12;
            cover = _e717;
            let _e719 = cover;
            if (_e719 <= 0f) {
                continue;
            }
            let _e723 = j;
            k = (4f - f32(_e723));
            let _e727 = k;
            z_2 = ((_e727 - 2f) * 0.62f);
            let _e735 = glt_progress;
            let _e738 = k;
            turn = smoothstep(0f, 1f, ((_e735 - (0.36f - (0.02f * (_e738 - 4f)))) / 0.18f));
            pa = vec4(0f);
            pb = vec4(0f);
            i_6 = 0i;
            loop {
                let _e756 = i_6;
                if !((_e756 < glt_N)) {
                    break;
                }
                {
                    let _e762 = turn;
                    if (_e762 < 1f) {
                        {
                            let _e765 = i_6;
                            let _e766 = glt_spot(_e765);
                            let _e767 = glt_getFromColor(_e766);
                            q_2 = _e767;
                            let _e769 = pa;
                            let _e770 = q_2;
                            let _e771 = _e770.xyz;
                            let _e777 = q_2;
                            let _e778 = ma;
                            let _e779 = ta;
                            let _e780 = z_2;
                            let _e781 = glt_weight(_e777, _e778, _e779, _e780);
                            pa = (_e769 + (vec4<f32>(_e771.x, _e771.y, _e771.z, 1f) * _e781));
                        }
                    }
                    let _e784 = turn;
                    if (_e784 > 0f) {
                        {
                            let _e787 = i_6;
                            let _e788 = glt_spot(_e787);
                            let _e789 = glt_getToColor(_e788);
                            q_3 = _e789;
                            let _e791 = pb;
                            let _e792 = q_3;
                            let _e793 = _e792.xyz;
                            let _e799 = q_3;
                            let _e800 = mb;
                            let _e801 = tb;
                            let _e802 = z_2;
                            let _e803 = glt_weight(_e799, _e800, _e801, _e802);
                            pb = (_e791 + (vec4<f32>(_e793.x, _e793.y, _e793.z, 1f) * _e803));
                        }
                    }
                }
                continuing {
                    let _e759 = i_6;
                    i_6 = (_e759 + 1i);
                }
            }
            let _e806 = pa;
            let _e808 = pa;
            let _e814 = pb;
            let _e816 = pb;
            let _e822 = turn;
            c_8 = mix((_e806.xyz / vec3(max(_e808.w, 0.0000001f))), (_e814.xyz / vec3(max(_e816.w, 0.0000001f))), vec3(_e822));
            let _e826 = ma;
            let _e829 = z_2;
            let _e831 = ma;
            let _e835 = mb;
            let _e838 = z_2;
            let _e840 = mb;
            let _e844 = turn;
            goal = mix((_e826.x + ((1.2f * _e829) * _e831.y)), (_e835.x + ((1.2f * _e838) * _e840.y)), _e844);
            let _e847 = goal;
            let _e848 = c_8;
            let _e849 = c_8;
            let _e850 = glt_luma(_e849);
            c_8 = clamp((vec3(_e847) + ((_e848 - vec3(_e850)) * glt_vivid)), vec3(0f), vec3(1f));
            let _e861 = col;
            let _e862 = left;
            let _e863 = cover;
            let _e865 = c_8;
            col = (_e861 + ((_e862 * _e863) * _e865));
            let _e868 = left;
            let _e870 = cover;
            left = (_e868 * (1f - _e870));
            let _e873 = left;
            if (_e873 <= 0f) {
                break;
            }
        }
        continuing {
            let _e686 = j;
            j = (_e686 - 1i);
        }
    }
    let _e878 = glt_progress;
    let _e883 = glt_progress;
    flatness = (smoothstep(0f, 0.16f, _e878) * (1f - smoothstep(0.84f, 1f, _e883)));
    let _e888 = here;
    let _e890 = col;
    let _e891 = flatness;
    let _e893 = mix(_e888.xyz, _e890, vec3(_e891));
    let _e894 = a;
    let _e896 = b;
    let _e900 = glt_progress;
    return vec4<f32>(_e893.x, _e893.y, _e893.z, mix(_e894.w, _e896.w, smoothstep(0.34f, 0.66f, _e900)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
