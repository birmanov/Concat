// SPDX-License-Identifier: MIT
// TidalBands from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_stripes: f32 = 2.2f;

const glt_swing: f32 = 0.12f;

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
    var p_6: vec2<f32>;
    var stream: f32;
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
    var s_1: f32;
    var g_1: f32;
    var wave: f32;
    var local_9: f32;
    var aa: f32;
    var col: vec3<f32> = vec3(0f);
    var left: f32 = 1f;
    var j: i32 = 4i;
    var k: f32;
    var z_2: f32;
    var h: f32;
    var local_10: f32;
    var cover: f32;
    var turn: f32;
    var pa: vec4<f32>;
    var pb: vec4<f32>;
    var i_5: i32;
    var q_2: vec4<f32>;
    var q_3: vec4<f32>;
    var c_6: vec3<f32>;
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
    let _e181 = uv_1;
    let _e185 = glt_ratio;
    p_6 = ((_e181 - vec2(0.5f)) * vec2<f32>(_e185, 1f));
    let _e191 = p_6;
    let _e194 = p_6;
    let _e200 = glt_ratio;
    stream = clamp((0.5f + ((_e191.y + (0.45f * _e194.x)) / (1f + (0.45f * _e200)))), 0f, 1f);
    let _e209 = late;
    if _e209 {
        let _e212 = stream;
        let _e215 = glt_progress;
        local_3 = ((0.84f + (0.12f * _e212)) - _e215);
    } else {
        let _e217 = glt_progress;
        let _e221 = stream;
        local_3 = ((_e217 - 0.04f) - (0.12f * _e221));
    }
    let _e225 = local_3;
    when = _e225;
    let _e229 = when;
    bend = smoothstep(0f, 1f, (_e229 / 0.2f));
    let _e236 = bend;
    if (_e236 < 1f) {
        {
            let _e241 = bend;
            melt = smoothstep(0f, 0.55f, _e241);
            let _e244 = here;
            let _e246 = glt_luma(_e244.xyz);
            let _e247 = here;
            let _e250 = here;
            acc = vec2<f32>((_e246 * _e247.w), _e250.w);
            let _e254 = late;
            if _e254 {
                let _e255 = mb;
                local_4 = _e255.x;
            } else {
                let _e257 = ma;
                local_4 = _e257.x;
            }
            let _e260 = local_4;
            broad = (vec2<f32>(_e260, 1f) * 0.001f);
            let _e266 = melt;
            if (_e266 < 1f) {
                {
                    let _e271 = glt_progress;
                    let _e276 = glt_progress;
                    soft = (smoothstep(0f, 0.2f, _e271) * (1f - smoothstep(0.8f, 1f, _e276)));
                    loop {
                        let _e283 = i_3;
                        if !((_e283 < glt_N)) {
                            break;
                        }
                        {
                            let _e290 = soft;
                            let _e292 = i_3;
                            r = ((0.055f * _e290) * sqrt(((f32(_e292) + 0.5f) / 14f)));
                            let _e303 = i_3;
                            g = (2.39996f * f32(_e303));
                            let _e307 = uv_1;
                            let _e308 = r;
                            let _e309 = g;
                            let _e311 = g;
                            let _e315 = glt_ratio;
                            let _e320 = glt_fold((_e307 + ((_e308 * vec2<f32>(cos(_e309), sin(_e311))) / vec2<f32>(_e315, 1f))));
                            q = _e320;
                            let _e322 = late;
                            if _e322 {
                                let _e323 = q;
                                let _e324 = glt_getToColor(_e323);
                                local_5 = _e324;
                            } else {
                                let _e325 = q;
                                let _e326 = glt_getFromColor(_e325);
                                local_5 = _e326;
                            }
                            let _e328 = local_5;
                            c_4 = _e328;
                            let _e330 = acc;
                            let _e331 = c_4;
                            let _e333 = glt_luma(_e331.xyz);
                            let _e334 = c_4;
                            let _e337 = c_4;
                            acc = (_e330 + vec2<f32>((_e333 * _e334.w), _e337.w));
                        }
                        continuing {
                            let _e286 = i_3;
                            i_3 = (_e286 + 1i);
                        }
                    }
                }
            }
            let _e341 = melt;
            if (_e341 > 0f) {
                {
                    loop {
                        let _e346 = i_4;
                        if !((_e346 < glt_N)) {
                            break;
                        }
                        {
                            let _e352 = uv_1;
                            let _e353 = i_4;
                            let _e354 = glt_spot(_e353);
                            let _e356 = glt_ratio;
                            q_1 = ((_e352 - _e354) * vec2<f32>(_e356, 1f));
                            let _e361 = late;
                            if _e361 {
                                let _e362 = i_4;
                                let _e363 = glt_spot(_e362);
                                let _e364 = glt_getToColor(_e363);
                                local_6 = _e364;
                            } else {
                                let _e365 = i_4;
                                let _e366 = glt_spot(_e365);
                                let _e367 = glt_getFromColor(_e366);
                                local_6 = _e367;
                            }
                            let _e369 = local_6;
                            c_5 = _e369;
                            let _e371 = broad;
                            let _e372 = c_5;
                            let _e374 = glt_luma(_e372.xyz);
                            let _e377 = c_5;
                            let _e382 = q_1;
                            let _e383 = q_1;
                            broad = (_e371 + ((vec2<f32>(_e374, 1f) * _e377.w) * exp((-26f * dot(_e382, _e383)))));
                        }
                        continuing {
                            let _e349 = i_4;
                            i_4 = (_e349 + 1i);
                        }
                    }
                }
            }
            let _e389 = acc;
            let _e391 = acc;
            let _e396 = broad;
            let _e398 = broad;
            let _e401 = melt;
            y = mix((_e389.x / max(_e391.y, 0.0001f)), (_e396.x / _e398.y), _e401);
            let _e403 = y;
            let _e404 = late;
            if _e404 {
                let _e405 = mb;
                local_7 = _e405.x;
            } else {
                let _e407 = ma;
                local_7 = _e407.x;
            }
            let _e410 = local_7;
            let _e412 = late;
            if _e412 {
                let _e413 = mb;
                local_8 = _e413.y;
            } else {
                let _e415 = ma;
                local_8 = _e415.y;
            }
            let _e418 = local_8;
            y = ((_e403 - _e410) / _e418);
        }
    }
    let _e420 = p_6;
    let _e423 = p_6;
    let _e428 = p_6;
    let _e432 = p_6;
    let _e437 = glt_progress;
    let _e444 = glt_progress;
    s_1 = (((_e420.y + (0.45f * _e423.x)) + (glt_swing * sin((((4.2f * _e428.x) - (1.6f * _e432.y)) + (7f * _e437))))) - (1.1f * _e444));
    let _e448 = s_1;
    g_1 = fract((_e448 * glt_stripes));
    let _e452 = g_1;
    let _e456 = g_1;
    wave = min((_e452 / 0.93f), ((1f - _e456) / 0.07f));
    let _e466 = g_1;
    if (_e466 > 0.93f) {
        local_9 = 13f;
    } else {
        local_9 = 1f;
    }
    let _e472 = local_9;
    let _e474 = bend;
    aa = mix(0.03f, (0.0044000004f * _e472), _e474);
    loop {
        let _e484 = j;
        if !((_e484 >= 0i)) {
            break;
        }
        {
            let _e491 = j;
            k = f32(_e491);
            let _e494 = k;
            z_2 = ((_e494 - 2f) * 0.62f);
            let _e501 = y;
            let _e502 = z_2;
            let _e507 = wave;
            let _e509 = k;
            let _e512 = bend;
            h = mix((0.22f * ((_e501 - _e502) + 0.31f)), (_e507 - (0.2f * _e509)), _e512);
            let _e515 = j;
            if (_e515 == 0i) {
                local_10 = 1f;
            } else {
                let _e519 = aa;
                let _e521 = aa;
                let _e522 = h;
                local_10 = smoothstep(-(_e519), _e521, _e522);
            }
            let _e525 = local_10;
            cover = _e525;
            let _e527 = cover;
            if (_e527 <= 0f) {
                continue;
            }
            let _e532 = glt_progress;
            let _e535 = k;
            turn = smoothstep(0f, 1f, ((_e532 - (0.44f - (0.02f * _e535))) / 0.18f));
            pa = vec4(0f);
            pb = vec4(0f);
            i_5 = 0i;
            loop {
                let _e551 = i_5;
                if !((_e551 < glt_N)) {
                    break;
                }
                {
                    let _e557 = turn;
                    if (_e557 < 1f) {
                        {
                            let _e560 = i_5;
                            let _e561 = glt_spot(_e560);
                            let _e562 = glt_getFromColor(_e561);
                            q_2 = _e562;
                            let _e564 = pa;
                            let _e565 = q_2;
                            let _e566 = _e565.xyz;
                            let _e572 = q_2;
                            let _e573 = ma;
                            let _e574 = ta;
                            let _e575 = z_2;
                            let _e576 = glt_weight(_e572, _e573, _e574, _e575);
                            pa = (_e564 + (vec4<f32>(_e566.x, _e566.y, _e566.z, 1f) * _e576));
                        }
                    }
                    let _e579 = turn;
                    if (_e579 > 0f) {
                        {
                            let _e582 = i_5;
                            let _e583 = glt_spot(_e582);
                            let _e584 = glt_getToColor(_e583);
                            q_3 = _e584;
                            let _e586 = pb;
                            let _e587 = q_3;
                            let _e588 = _e587.xyz;
                            let _e594 = q_3;
                            let _e595 = mb;
                            let _e596 = tb;
                            let _e597 = z_2;
                            let _e598 = glt_weight(_e594, _e595, _e596, _e597);
                            pb = (_e586 + (vec4<f32>(_e588.x, _e588.y, _e588.z, 1f) * _e598));
                        }
                    }
                }
                continuing {
                    let _e554 = i_5;
                    i_5 = (_e554 + 1i);
                }
            }
            let _e601 = pa;
            let _e603 = pa;
            let _e609 = pb;
            let _e611 = pb;
            let _e617 = turn;
            c_6 = mix((_e601.xyz / vec3(max(_e603.w, 0.0000001f))), (_e609.xyz / vec3(max(_e611.w, 0.0000001f))), vec3(_e617));
            let _e621 = ma;
            let _e624 = z_2;
            let _e626 = ma;
            let _e630 = mb;
            let _e633 = z_2;
            let _e635 = mb;
            let _e639 = turn;
            goal = mix((_e621.x + ((1.2f * _e624) * _e626.y)), (_e630.x + ((1.2f * _e633) * _e635.y)), _e639);
            let _e642 = goal;
            let _e643 = c_6;
            let _e644 = c_6;
            let _e645 = glt_luma(_e644);
            c_6 = clamp((vec3(_e642) + ((_e643 - vec3(_e645)) * glt_vivid)), vec3(0f), vec3(1f));
            let _e656 = col;
            let _e657 = left;
            let _e658 = cover;
            let _e660 = c_6;
            col = (_e656 + ((_e657 * _e658) * _e660));
            let _e663 = left;
            let _e665 = cover;
            left = (_e663 * (1f - _e665));
            let _e668 = left;
            if (_e668 <= 0f) {
                break;
            }
        }
        continuing {
            let _e488 = j;
            j = (_e488 - 1i);
        }
    }
    let _e673 = glt_progress;
    let _e678 = glt_progress;
    flatness = (smoothstep(0f, 0.16f, _e673) * (1f - smoothstep(0.84f, 1f, _e678)));
    let _e683 = here;
    let _e685 = col;
    let _e686 = flatness;
    let _e688 = mix(_e683.xyz, _e685, vec3(_e686));
    let _e689 = a;
    let _e691 = b;
    let _e695 = glt_progress;
    return vec4<f32>(_e688.x, _e688.y, _e688.z, mix(_e689.w, _e691.w, smoothstep(0.34f, 0.66f, _e695)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
