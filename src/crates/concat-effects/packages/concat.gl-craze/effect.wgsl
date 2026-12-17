// SPDX-License-Identifier: MIT
// Craze from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_levels: i32 = 3i;

const glt_shadow: f32 = 0.45f;

const glt_MAXN: i32 = 16i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(n: f32) -> f32 {
    var n_1: f32;

    n_1 = n;
    let _e8 = n_1;
    n_1 = fract((_e8 * 0.1031f));
    let _e12 = n_1;
    let _e13 = n_1;
    n_1 = (_e12 * (_e13 + 33.33f));
    let _e17 = n_1;
    let _e18 = n_1;
    let _e19 = n_1;
    n_1 = (_e17 * (_e18 + _e19));
    let _e22 = n_1;
    return fract(_e22);
}

fn glt_zigzag(x: f32) -> f32 {
    var x_1: f32;
    var i: f32;

    x_1 = x;
    let _e8 = x_1;
    i = floor(_e8);
    let _e11 = i;
    let _e12 = glt_hash(_e11);
    let _e13 = i;
    let _e16 = glt_hash((_e13 + 1f));
    let _e17 = x_1;
    let _e18 = i;
    return mix(_e12, _e16, (_e17 - _e18));
}

fn glt_ease(x_2: f32) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e8 = x_3;
    x_3 = clamp(_e8, 0f, 1f);
    let _e12 = x_3;
    let _e13 = x_3;
    let _e17 = x_3;
    return ((_e12 * _e13) * (3f - (2f * _e17)));
}

fn glt_crackTime(j: i32, L: i32) -> f32 {
    var j_1: i32;
    var L_1: i32;
    var lv: i32;
    var k: i32;
    var i_1: i32 = 0i;

    j_1 = j;
    L_1 = L;
    let _e10 = L_1;
    lv = (_e10 - 1i);
    let _e14 = j_1;
    k = _e14;
    loop {
        let _e18 = i_1;
        if !((_e18 < 4i)) {
            break;
        }
        {
            let _e25 = k;
            let _e28 = k;
            let _e30 = k;
            if ((_e25 > 0i) && ((_e28 - (2i * (_e30 / 2i))) == 0i)) {
                {
                    let _e38 = k;
                    k = (_e38 / 2i);
                    let _e41 = lv;
                    lv = (_e41 - 1i);
                }
            }
        }
        continuing {
            let _e22 = i_1;
            i_1 = (_e22 + 1i);
        }
    }
    let _e46 = lv;
    let _e49 = L_1;
    let _e54 = j_1;
    let _e58 = glt_hash((f32(_e54) * 3.7f));
    return ((0.12f + ((0.36f * f32(_e46)) / f32(_e49))) + (0.04f * _e58));
}

fn glt_jag(j_2: i32, y: f32) -> f32 {
    var j_3: i32;
    var y_1: f32;
    var s: f32;

    j_3 = j_2;
    y_1 = y;
    let _e10 = j_3;
    s = (f32(_e10) * 7.13f);
    let _e16 = y_1;
    let _e19 = s;
    let _e21 = glt_zigzag(((_e16 * 7f) + _e19));
    let _e26 = y_1;
    let _e29 = s;
    let _e31 = glt_zigzag(((_e26 * 23f) + _e29));
    return ((0.022f * (_e21 - 0.5f)) + (0.012f * (_e31 - 0.5f)));
}

fn glt_crackFront(j_4: i32, L_2: i32) -> f32 {
    var j_5: i32;
    var L_3: i32;

    j_5 = j_4;
    L_3 = L_2;
    let _e11 = glt_progress;
    let _e12 = j_5;
    let _e13 = L_3;
    let _e14 = glt_crackTime(_e12, _e13);
    return (1f - (clamp((((_e11 - _e14) + 0.06f) / 0.06f), 0f, 1f) * 1.02f));
}

fn glt_gapW(j_6: i32, L_4: i32, fN: f32) -> f32 {
    var j_7: i32;
    var L_5: i32;
    var fN_1: f32;
    var t: f32;

    j_7 = j_6;
    L_5 = L_4;
    fN_1 = fN;
    let _e12 = glt_progress;
    let _e13 = j_7;
    let _e14 = L_5;
    let _e15 = glt_crackTime(_e13, _e14);
    t = max((_e12 - _e15), 0f);
    let _e21 = glt_ratio;
    let _e23 = L_5;
    let _e27 = t;
    let _e35 = t;
    let _e37 = fN_1;
    return ((((0.09f * _e21) / f32(_e23)) * (1f - exp((-(_e27) * 9f)))) + ((1.12f * _e35) / _e37));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var local: i32;
    var local_1: i32;
    var L_6: i32;
    var local_2: i32;
    var local_3: i32;
    var local_4: i32;
    var N: i32;
    var fN_2: f32;
    var X: f32;
    var p_4: f32;
    var first: f32;
    var strain: f32;
    var shadeIn: f32;
    var total: f32 = 0f;
    var j_8: i32 = 1i;
    var w: f32;
    var x_4: f32;
    var col: vec4<f32> = vec4(0f);
    var cov: f32 = 0f;
    var shade: f32 = 0f;
    var i_2: i32 = 0i;
    var fi: f32;
    var t0_: f32;
    var ft: f32;
    var fall: f32;
    var a: f32;
    var sw: f32;
    var piv: vec2<f32>;
    var s_1: i32;
    var local_5: vec2<f32>;
    var o: vec2<f32>;
    var d: vec2<f32>;
    var u: f32;
    var y_2: f32;
    var local_6: f32;
    var lo: f32;
    var local_7: f32;
    var hi: f32;
    var local_8: f32;
    var sharp: f32;
    var m: f32;
    var q: vec2<f32>;
    var c: vec4<f32>;
    var k_1: i32;
    var j_9: i32;
    var cx: f32;
    var dl: f32;
    var open: f32;
    var line: f32;
    var add: f32;
    var local_9: f32;
    var to: vec4<f32>;

    uv_1 = uv;
    if false {
        local_1 = 1i;
    } else {
        if false {
            local = 4i;
        } else {
            local = glt_levels;
        }
        let _e17 = local;
        local_1 = _e17;
    }
    let _e19 = local_1;
    L_6 = _e19;
    let _e21 = L_6;
    if (_e21 == 1i) {
        local_4 = 2i;
    } else {
        let _e25 = L_6;
        if (_e25 == 2i) {
            local_3 = 4i;
        } else {
            let _e29 = L_6;
            if (_e29 == 3i) {
                local_2 = 8i;
            } else {
                local_2 = 16i;
            }
            let _e35 = local_2;
            local_3 = _e35;
        }
        let _e37 = local_3;
        local_4 = _e37;
    }
    let _e39 = local_4;
    N = _e39;
    let _e41 = N;
    fN_2 = f32(_e41);
    let _e44 = uv_1;
    let _e46 = glt_ratio;
    X = (_e44.x * _e46);
    let _e49 = glt_progress;
    p_4 = _e49;
    let _e51 = N;
    let _e54 = L_6;
    let _e55 = glt_crackTime((_e51 / 2i), _e54);
    first = _e55;
    let _e58 = p_4;
    let _e61 = glt_ease((_e58 / 0.14f));
    let _e64 = p_4;
    let _e65 = first;
    let _e69 = glt_ease(((_e64 - _e65) / 0.1f));
    strain = ((0.07f * _e61) * (1f - _e69));
    let _e73 = p_4;
    let _e74 = first;
    shadeIn = clamp(((_e73 - _e74) * 8f), 0f, 1f);
    loop {
        let _e86 = j_8;
        if !((_e86 < glt_MAXN)) {
            break;
        }
        {
            let _e92 = j_8;
            let _e93 = N;
            if (_e92 >= _e93) {
                break;
            }
            let _e95 = total;
            let _e96 = j_8;
            let _e97 = L_6;
            let _e98 = fN_2;
            let _e99 = glt_gapW(_e96, _e97, _e98);
            total = (_e95 + _e99);
        }
        continuing {
            let _e89 = j_8;
            j_8 = (_e89 + 1i);
        }
    }
    let _e101 = glt_ratio;
    let _e102 = fN_2;
    w = (_e101 / _e102);
    let _e106 = glt_ratio;
    let _e109 = glt_ratio;
    let _e111 = strain;
    let _e114 = total;
    x_4 = ((0.5f * _e106) - (0.5f * ((_e109 * (1f + _e111)) + _e114)));
    loop {
        let _e128 = i_2;
        if !((_e128 < glt_MAXN)) {
            break;
        }
        {
            let _e134 = i_2;
            let _e135 = N;
            if (_e134 >= _e135) {
                break;
            }
            let _e137 = i_2;
            fi = f32(_e137);
            let _e142 = fi;
            let _e145 = fN_2;
            let _e147 = glt_hash(((_e142 * 1.7f) + _e145));
            t0_ = (0.52f + (0.2f * _e147));
            let _e151 = p_4;
            let _e152 = t0_;
            let _e157 = t0_;
            ft = (max((_e151 - _e152), 0f) / (1f - _e157));
            let _e162 = ft;
            let _e164 = ft;
            fall = ((1.6f * _e162) * _e164);
            let _e168 = ft;
            let _e170 = ft;
            let _e172 = fi;
            let _e175 = fN_2;
            let _e177 = glt_hash(((_e172 * 5.3f) + _e175));
            a = (((0.35f * _e168) * _e170) * (_e177 - 0.5f));
            let _e182 = w;
            let _e184 = strain;
            sw = (_e182 * (1f + _e184));
            let _e188 = x_4;
            let _e190 = sw;
            let _e194 = fall;
            piv = vec2<f32>((_e188 + (0.5f * _e190)), (0.5f - _e194));
            s_1 = 0i;
            loop {
                let _e200 = s_1;
                if !((_e200 < 2i)) {
                    break;
                }
                {
                    let _e207 = s_1;
                    if (_e207 == 0i) {
                        let _e216 = ft;
                        local_5 = (vec2<f32>(0.012f, -0.018f) * (1f + (3f * _e216)));
                    } else {
                        local_5 = vec2(0f);
                    }
                    let _e223 = local_5;
                    o = _e223;
                    let _e225 = X;
                    let _e226 = uv_1;
                    let _e229 = piv;
                    let _e231 = o;
                    d = ((vec2<f32>(_e225, _e226.y) - _e229) - _e231);
                    let _e234 = a;
                    let _e236 = d;
                    let _e239 = a;
                    let _e241 = d;
                    let _e245 = a;
                    let _e248 = d;
                    let _e251 = a;
                    let _e253 = d;
                    d = vec2<f32>(((cos(_e234) * _e236.x) + (sin(_e239) * _e241.y)), ((-(sin(_e245)) * _e248.x) + (cos(_e251) * _e253.y)));
                    let _e258 = d;
                    let _e261 = sw;
                    let _e264 = sw;
                    u = ((_e258.x + (0.5f * _e261)) / _e264);
                    let _e267 = d;
                    y_2 = (_e267.y + 0.5f);
                    let _e272 = i_2;
                    if (_e272 == 0i) {
                        local_6 = -1f;
                    } else {
                        let _e277 = i_2;
                        let _e278 = y_2;
                        let _e279 = glt_jag(_e277, _e278);
                        let _e280 = w;
                        local_6 = (_e279 / _e280);
                    }
                    let _e283 = local_6;
                    lo = _e283;
                    let _e285 = i_2;
                    let _e286 = N;
                    if (_e285 == (_e286 - 1i)) {
                        local_7 = 2f;
                    } else {
                        let _e292 = i_2;
                        let _e295 = y_2;
                        let _e296 = glt_jag((_e292 + 1i), _e295);
                        let _e297 = w;
                        local_7 = (1f + (_e296 / _e297));
                    }
                    let _e301 = local_7;
                    hi = _e301;
                    let _e303 = s_1;
                    if (_e303 == 0i) {
                        local_8 = 50f;
                    } else {
                        local_8 = 400f;
                    }
                    let _e309 = local_8;
                    sharp = _e309;
                    let _e311 = u;
                    let _e312 = lo;
                    let _e314 = hi;
                    let _e315 = u;
                    let _e318 = sw;
                    let _e320 = sharp;
                    let _e324 = y_2;
                    let _e326 = y_2;
                    let _e329 = sharp;
                    m = clamp(min((((min((_e311 - _e312), (_e314 - _e315)) * _e318) * _e320) + 0.5f), ((min(_e324, (1f - _e326)) * _e329) + 1f)), 0f, 1f);
                    let _e338 = s_1;
                    if (_e338 == 0i) {
                        {
                            let _e341 = shade;
                            let _e342 = m;
                            let _e343 = shadeIn;
                            shade = max(_e341, (_e342 * _e343));
                        }
                    } else {
                        let _e346 = m;
                        if (_e346 > 0f) {
                            {
                                let _e349 = fi;
                                let _e350 = u;
                                let _e352 = fN_2;
                                let _e354 = y_2;
                                q = vec2<f32>(((_e349 + _e350) / _e352), _e354);
                                let _e357 = q;
                                let _e358 = glt_getFromColor(_e357);
                                c = _e358;
                                let _e360 = c;
                                let _e362 = c;
                                let _e366 = a;
                                let _e370 = (_e362.xyz * (1f - (0.9f * abs(_e366))));
                                c.x = _e370.x;
                                c.y = _e370.y;
                                c.z = _e370.z;
                                k_1 = 0i;
                                loop {
                                    let _e379 = k_1;
                                    if !((_e379 < 2i)) {
                                        break;
                                    }
                                    {
                                        let _e386 = i_2;
                                        let _e387 = k_1;
                                        j_9 = (_e386 + _e387);
                                        let _e390 = j_9;
                                        let _e393 = j_9;
                                        let _e394 = N;
                                        if ((_e390 > 0i) && (_e393 < _e394)) {
                                            {
                                                let _e397 = fi;
                                                let _e398 = fN_2;
                                                let _e400 = j_9;
                                                let _e401 = y_2;
                                                let _e402 = glt_jag(_e400, _e401);
                                                let _e403 = glt_ratio;
                                                let _e406 = k_1;
                                                let _e408 = fN_2;
                                                cx = (((_e397 / _e398) + (_e402 / _e403)) + (f32(_e406) / _e408));
                                                let _e412 = q;
                                                let _e414 = cx;
                                                let _e417 = glt_ratio;
                                                dl = (abs((_e412.x - _e414)) * _e417);
                                                let _e420 = j_9;
                                                let _e421 = L_6;
                                                let _e422 = fN_2;
                                                let _e423 = glt_gapW(_e420, _e421, _e422);
                                                open = clamp((_e423 * 200f), 0f, 1f);
                                                let _e433 = dl;
                                                let _e436 = j_9;
                                                let _e437 = L_6;
                                                let _e438 = glt_crackFront(_e436, _e437);
                                                let _e439 = y_2;
                                                line = ((1f - smoothstep(0f, 0.006f, _e433)) * step(_e438, _e439));
                                                let _e443 = c;
                                                let _e445 = c;
                                                let _e449 = line;
                                                let _e452 = open;
                                                let _e456 = (_e445.xyz * (1f - ((0.6f * _e449) * (1f - _e452))));
                                                c.x = _e456.x;
                                                c.y = _e456.y;
                                                c.z = _e456.z;
                                                let _e463 = c;
                                                let _e465 = c;
                                                let _e473 = dl;
                                                let _e477 = open;
                                                let _e480 = mix(_e465.xyz, vec3(0.95f), vec3(((0.6f * (1f - smoothstep(0f, 0.005f, _e473))) * _e477)));
                                                c.x = _e480.x;
                                                c.y = _e480.y;
                                                c.z = _e480.z;
                                            }
                                        }
                                    }
                                    continuing {
                                        let _e383 = k_1;
                                        k_1 = (_e383 + 1i);
                                    }
                                }
                                let _e487 = m;
                                let _e489 = cov;
                                add = min(_e487, (1f - _e489));
                                let _e493 = col;
                                let _e494 = c;
                                let _e495 = add;
                                col = (_e493 + (_e494 * _e495));
                                let _e498 = cov;
                                let _e499 = add;
                                cov = (_e498 + _e499);
                            }
                        }
                    }
                }
                continuing {
                    let _e204 = s_1;
                    s_1 = (_e204 + 1i);
                }
            }
            let _e501 = x_4;
            let _e502 = sw;
            let _e503 = i_2;
            let _e504 = N;
            if (_e503 < (_e504 - 1i)) {
                let _e508 = i_2;
                let _e511 = L_6;
                let _e512 = fN_2;
                let _e513 = glt_gapW((_e508 + 1i), _e511, _e512);
                local_9 = _e513;
            } else {
                local_9 = 0f;
            }
            let _e516 = local_9;
            x_4 = (_e501 + (_e502 + _e516));
        }
        continuing {
            let _e131 = i_2;
            i_2 = (_e131 + 1i);
        }
    }
    let _e519 = uv_1;
    let _e520 = glt_getToColor(_e519);
    to = _e520;
    let _e522 = to;
    let _e524 = to;
    let _e527 = shade;
    let _e530 = (_e524.xyz * (1f - (glt_shadow * _e527)));
    to.x = _e530.x;
    to.y = _e530.y;
    to.z = _e530.z;
    let _e537 = to;
    let _e538 = col;
    let _e539 = cov;
    let _e544 = cov;
    return mix(_e537, (_e538 / vec4(max(_e539, 0.0001f))), vec4(_e544));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
