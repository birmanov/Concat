// SPDX-License-Identifier: MIT
// TileRings from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_rings: i32 = 3i;

const glt_stagger: f32 = 0.15f;

const glt_shadow: f32 = 0.5f;

const glt_backColor: vec4<f32> = vec4<f32>(0.1f, 0.1f, 0.11f, 1f);

const glt_PI: f32 = 3.1415927f;

const glt_GAP: f32 = 0.035f;

const glt_EYE: f32 = 3f;

const glt_LIGHT: vec2<f32> = vec2<f32>(0.12f, -0.16f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_ringOf(c: vec2<f32>, dims: vec2<f32>) -> f32 {
    var c_1: vec2<f32>;
    var dims_1: vec2<f32>;

    c_1 = c;
    dims_1 = dims;
    let _e15 = c_1;
    let _e17 = c_1;
    let _e20 = dims_1;
    let _e24 = c_1;
    let _e27 = dims_1;
    let _e31 = c_1;
    return min(min(_e15.x, _e17.y), min(((_e20.x - 1f) - _e24.x), ((_e27.y - 1f) - _e31.y)));
}

fn glt_indexOf(c_2: vec2<f32>, r: f32, wh: vec2<f32>) -> f32 {
    var c_3: vec2<f32>;
    var r_1: f32;
    var wh_1: vec2<f32>;
    var q: vec2<f32>;

    c_3 = c_2;
    r_1 = r;
    wh_1 = wh;
    let _e17 = c_3;
    let _e18 = r_1;
    q = (_e17 - vec2(_e18));
    let _e22 = q;
    if (_e22.y < 0.5f) {
        let _e26 = q;
        return _e26.x;
    }
    let _e28 = q;
    let _e30 = wh_1;
    if (_e28.x > (_e30.x - 0.5f)) {
        let _e35 = wh_1;
        let _e37 = q;
        return (_e35.x + _e37.y);
    }
    let _e40 = q;
    let _e42 = wh_1;
    if (_e40.y > (_e42.y - 0.5f)) {
        let _e48 = wh_1;
        let _e51 = wh_1;
        let _e54 = q;
        return (((2f * _e48.x) + _e51.y) - _e54.x);
    }
    let _e58 = wh_1;
    let _e60 = wh_1;
    let _e64 = q;
    return ((2f * (_e58.x + _e60.y)) - _e64.y);
}

fn glt_cellAt(k: f32, r_2: f32, wh_2: vec2<f32>) -> vec2<f32> {
    var k_1: f32;
    var r_3: f32;
    var wh_3: vec2<f32>;
    var L: f32;
    var local: vec2<f32>;
    var local_1: vec2<f32>;
    var local_2: vec2<f32>;
    var q_1: vec2<f32>;

    k_1 = k;
    r_3 = r_2;
    wh_3 = wh_2;
    let _e18 = wh_3;
    let _e20 = wh_3;
    L = (2f * (_e18.x + _e20.y));
    let _e25 = k_1;
    let _e26 = L;
    k_1 = (_e25 - (floor((_e25 / _e26)) * _e26));
    let _e31 = k_1;
    let _e32 = wh_3;
    if (_e31 < _e32.x) {
        let _e35 = k_1;
        local_2 = vec2<f32>(_e35, 0f);
    } else {
        let _e38 = k_1;
        let _e39 = wh_3;
        let _e41 = wh_3;
        if (_e38 < (_e39.x + _e41.y)) {
            let _e45 = wh_3;
            let _e47 = k_1;
            let _e48 = wh_3;
            local_1 = vec2<f32>(_e45.x, (_e47 - _e48.x));
        } else {
            let _e52 = k_1;
            let _e54 = wh_3;
            let _e57 = wh_3;
            if (_e52 < ((2f * _e54.x) + _e57.y)) {
                let _e62 = wh_3;
                let _e65 = wh_3;
                let _e68 = k_1;
                let _e70 = wh_3;
                local = vec2<f32>((((2f * _e62.x) + _e65.y) - _e68), _e70.y);
            } else {
                let _e74 = L;
                let _e75 = k_1;
                local = vec2<f32>(0f, (_e74 - _e75));
            }
            let _e79 = local;
            local_1 = _e79;
        }
        let _e81 = local_1;
        local_2 = _e81;
    }
    let _e83 = local_2;
    q_1 = _e83;
    let _e85 = q_1;
    let _e86 = r_3;
    return (_e85 + vec2(_e86));
}

fn glt_smooth3_(u: f32) -> f32 {
    var u_1: f32;

    u_1 = u;
    let _e13 = u_1;
    let _e14 = u_1;
    let _e18 = u_1;
    return ((_e13 * _e14) * (3f - (2f * _e18)));
}

fn glt_ease(u_2: f32) -> f32 {
    var u_3: f32;
    var s: f32;

    u_3 = u_2;
    let _e13 = u_3;
    s = sin((glt_PI * _e13));
    let _e17 = u_3;
    let _e18 = glt_smooth3_(_e17);
    let _e20 = u_3;
    let _e22 = u_3;
    let _e24 = u_3;
    let _e26 = s;
    let _e28 = s;
    return (_e18 + (((((0.6f * _e20) * _e22) * _e24) * _e26) * _e28));
}

fn glt_edge(d: f32, px: f32) -> f32 {
    var d_1: f32;
    var px_1: f32;

    d_1 = d;
    px_1 = px;
    let _e16 = d_1;
    let _e17 = px_1;
    return clamp((0.5f - (_e16 / _e17)), 0f, 1f);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var R: f32 = 3f;
    var sh: f32;
    var lg: f32;
    var local_3: vec2<f32>;
    var dims_2: vec2<f32>;
    var P: vec2<f32>;
    var here: vec2<f32>;
    var px_2: f32;
    var open: f32;
    var hs: f32;
    var st: f32 = 0.15f;
    var z1_: f32 = -9f;
    var z2_: f32 = -9f;
    var cov1_: f32 = 0f;
    var cov2_: f32 = 0f;
    var a1_: f32 = 0f;
    var a2_: f32 = 0f;
    var s1_: vec2<f32>;
    var s2_: vec2<f32>;
    var shade: f32 = 0f;
    var pass_: i32 = 0i;
    var j: i32;
    var c_4: vec2<f32>;
    var r_4: f32;
    var wh_4: vec2<f32>;
    var L_1: f32;
    var t: f32;
    var u1_: f32;
    var u2_: f32;
    var local_4: f32;
    var s_1: f32;
    var k_2: f32;
    var fs: f32;
    var h: f32;
    var home: vec2<f32>;
    var ctr: vec2<f32>;
    var a: f32;
    var sa: f32;
    var ca: f32;
    var ride: f32;
    var lift: f32;
    var sc: f32;
    var d_2: vec2<f32>;
    var den: f32;
    var local_5: f32;
    var x: f32;
    var lp: vec2<f32>;
    var ink: vec2<f32>;
    var e: vec2<f32>;
    var local_6: f32;
    var cv: f32;
    var z: f32;
    var local_7: f32;
    var src: vec2<f32>;
    var f: vec2<f32>;
    var local_8: f32;
    var under: f32;
    var m: i32;
    var local_9: f32;
    var cm: f32;
    var local_10: f32;
    var zm: f32;
    var local_11: f32;
    var am: f32;
    var local_12: vec2<f32>;
    var sm: vec2<f32>;
    var d_3: vec2<f32>;
    var b: vec2<f32>;
    var w: f32;
    var blur: f32;
    var col: vec4<f32> = glt_backColor;
    var q_2: vec2<f32>;
    var local_13: vec4<f32>;
    var c2_: vec4<f32>;
    var sa_1: f32;
    var q_3: vec2<f32>;
    var local_14: vec4<f32>;
    var c1_: vec4<f32>;
    var sa_2: f32;

    uv_1 = uv;
    let _e20 = R;
    sh = (2f * _e20);
    let _e23 = sh;
    let _e24 = sh;
    let _e25 = glt_ratio;
    let _e27 = glt_ratio;
    lg = max(_e23, floor(((_e24 * max(_e25, (1f / _e27))) + 0.5f)));
    let _e36 = glt_ratio;
    if (_e36 >= 1f) {
        let _e39 = lg;
        let _e40 = sh;
        local_3 = vec2<f32>(_e39, _e40);
    } else {
        let _e42 = sh;
        let _e43 = lg;
        local_3 = vec2<f32>(_e42, _e43);
    }
    let _e46 = local_3;
    dims_2 = _e46;
    let _e48 = uv_1;
    let _e49 = dims_2;
    P = (_e48 * _e49);
    let _e52 = P;
    let _e56 = dims_2;
    here = clamp(floor(_e52), vec2(0f), (_e56 - vec2(1f)));
    let _e62 = sh;
    px_2 = (_e62 / 600f);
    let _e66 = glt_progress;
    open = sin((glt_PI * _e66));
    let _e71 = open;
    let _e75 = px_2;
    let _e80 = open;
    hs = ((0.5f - (glt_GAP * _e71)) + ((2f * _e75) * (1f - smoothstep(0f, 0.1f, _e80))));
    let _e105 = P;
    s1_ = _e105;
    let _e107 = P;
    s2_ = _e107;
    loop {
        let _e113 = pass_;
        if !((_e113 < 2i)) {
            break;
        }
        {
            j = 0i;
            loop {
                let _e122 = j;
                if !((_e122 < 9i)) {
                    break;
                }
                {
                    let _e129 = here;
                    let _e130 = j;
                    let _e131 = f32(_e130);
                    let _e137 = j;
                    c_4 = ((_e129 + vec2<f32>((_e131 - (floor((_e131 / 3f)) * 3f)), floor((f32(_e137) / 3f)))) - vec2(1f));
                    let _e148 = c_4;
                    let _e152 = c_4;
                    let _e157 = c_4;
                    let _e159 = dims_2;
                    let _e163 = c_4;
                    let _e165 = dims_2;
                    if ((((_e148.x >= 0f) && (_e152.y >= 0f)) && (_e157.x < _e159.x)) && (_e163.y < _e165.y)) {
                        {
                            let _e169 = c_4;
                            let _e170 = dims_2;
                            let _e171 = glt_ringOf(_e169, _e170);
                            r_4 = _e171;
                            let _e173 = dims_2;
                            let _e178 = r_4;
                            wh_4 = ((_e173 - vec2(1f)) - vec2((2f * _e178)));
                            let _e184 = wh_4;
                            let _e186 = wh_4;
                            L_1 = (2f * (_e184.x + _e186.y));
                            let _e191 = glt_progress;
                            let _e192 = st;
                            let _e193 = R;
                            let _e196 = r_4;
                            let _e199 = R;
                            let _e205 = st;
                            t = clamp(((_e191 - ((_e192 * ((_e193 - 1f) - _e196)) / (_e199 - 1f))) / (1f - _e205)), 0f, 1f);
                            let _e212 = t;
                            u1_ = clamp((_e212 / 0.34f), 0f, 1f);
                            let _e219 = t;
                            u2_ = clamp(((_e219 - 0.66f) / 0.34f), 0f, 1f);
                            let _e229 = L_1;
                            let _e234 = r_4;
                            if ((_e234 - (floor((_e234 / 2f)) * 2f)) < 0.5f) {
                                local_4 = 1f;
                            } else {
                                local_4 = -1f;
                            }
                            let _e246 = local_4;
                            let _e248 = u1_;
                            let _e249 = glt_ease(_e248);
                            let _e250 = u2_;
                            let _e251 = glt_ease(_e250);
                            s_1 = ((floor(((0.25f * _e229) + 0.5f)) * _e246) * (_e249 - _e251));
                            let _e255 = c_4;
                            let _e256 = r_4;
                            let _e257 = wh_4;
                            let _e258 = glt_indexOf(_e255, _e256, _e257);
                            k_2 = _e258;
                            let _e260 = s_1;
                            let _e261 = s_1;
                            fs = (_e260 - floor(_e261));
                            let _e265 = k_2;
                            let _e266 = s_1;
                            let _e268 = (_e265 - floor(_e266));
                            let _e269 = L_1;
                            h = (_e268 - (floor((_e268 / _e269)) * _e269));
                            let _e275 = h;
                            let _e276 = r_4;
                            let _e277 = wh_4;
                            let _e278 = glt_cellAt(_e275, _e276, _e277);
                            home = (_e278 + vec2(0.5f));
                            let _e283 = c_4;
                            let _e284 = k_2;
                            let _e287 = r_4;
                            let _e288 = wh_4;
                            let _e289 = glt_cellAt((_e284 + 1f), _e287, _e288);
                            let _e290 = fs;
                            ctr = (mix(_e283, _e289, vec2(_e290)) + vec2(0.5f));
                            let _e297 = t;
                            let _e301 = h;
                            let _e303 = L_1;
                            let _e311 = glt_smooth3_(clamp((((_e297 - 0.34f) - ((0.2f * _e301) / _e303)) / 0.12f), 0f, 1f));
                            let _e312 = glt_smooth3_(_e311);
                            a = (glt_PI * _e312);
                            let _e315 = a;
                            sa = max(sin(_e315), 0f);
                            let _e320 = a;
                            ca = cos(_e320);
                            let _e324 = u1_;
                            let _e327 = u2_;
                            ride = (0.5f * (sin((glt_PI * _e324)) + sin((glt_PI * _e327))));
                            let _e334 = ride;
                            let _e336 = sa;
                            lift = ((0.5f * _e334) + _e336);
                            let _e341 = ride;
                            let _e345 = sa;
                            sc = ((1f + (0.04f * _e341)) + (0.15f * _e345));
                            let _e349 = pass_;
                            if (_e349 == 0i) {
                                {
                                    let _e352 = P;
                                    let _e353 = ctr;
                                    let _e355 = sc;
                                    d_2 = ((_e352 - _e353) / vec2(_e355));
                                    let _e359 = ca;
                                    let _e361 = d_2;
                                    let _e363 = sa;
                                    den = ((glt_EYE * _e359) + (_e361.x * _e363));
                                    let _e367 = den;
                                    if (abs(_e367) < 0.00001f) {
                                        local_5 = 0.00001f;
                                    } else {
                                        let _e372 = den;
                                        local_5 = _e372;
                                    }
                                    let _e374 = local_5;
                                    den = _e374;
                                    let _e375 = d_2;
                                    let _e378 = den;
                                    x = ((_e375.x * glt_EYE) / _e378);
                                    let _e381 = x;
                                    let _e382 = d_2;
                                    let _e384 = x;
                                    let _e385 = sa;
                                    lp = vec2<f32>(_e381, ((_e382.y * (glt_EYE - (_e384 * _e385))) / glt_EYE));
                                    let _e392 = sc;
                                    let _e393 = ca;
                                    ink = (_e392 * vec2<f32>(max(abs(_e393), 0.05f), 1f));
                                    let _e401 = lp;
                                    let _e403 = hs;
                                    let _e406 = ink;
                                    e = ((abs(_e401) - vec2(_e403)) * _e406);
                                    let _e409 = den;
                                    let _e410 = ca;
                                    let _e414 = ca;
                                    if (((_e409 * _e410) > 0f) || (abs(_e414) < 0.05f)) {
                                        let _e419 = e;
                                        let _e421 = px_2;
                                        let _e422 = glt_edge(_e419.x, _e421);
                                        let _e423 = e;
                                        let _e425 = px_2;
                                        let _e426 = glt_edge(_e423.y, _e425);
                                        local_6 = (_e422 * _e426);
                                    } else {
                                        local_6 = 0f;
                                    }
                                    let _e430 = local_6;
                                    cv = _e430;
                                    let _e432 = lift;
                                    let _e434 = cv;
                                    z = (_e432 + (0.001f * _e434));
                                    let _e438 = home;
                                    let _e439 = ca;
                                    if (_e439 < 0f) {
                                        let _e442 = lp;
                                        local_7 = -(_e442.x);
                                    } else {
                                        let _e445 = lp;
                                        local_7 = _e445.x;
                                    }
                                    let _e448 = local_7;
                                    let _e449 = lp;
                                    src = (_e438 + vec2<f32>(_e448, _e449.y));
                                    let _e454 = P;
                                    let _e455 = ctr;
                                    let _e458 = hs;
                                    f = (abs((_e454 - _e455)) - vec2(_e458));
                                    let _e462 = sa;
                                    if (_e462 > 0f) {
                                        let _e465 = f;
                                        let _e467 = px_2;
                                        let _e468 = glt_edge(_e465.x, _e467);
                                        let _e469 = f;
                                        let _e471 = px_2;
                                        let _e472 = glt_edge(_e469.y, _e471);
                                        local_8 = (_e468 * _e472);
                                    } else {
                                        local_8 = 0f;
                                    }
                                    let _e476 = local_8;
                                    under = _e476;
                                    m = 0i;
                                    loop {
                                        let _e480 = m;
                                        if !((_e480 < 2i)) {
                                            break;
                                        }
                                        {
                                            let _e487 = m;
                                            if (_e487 == 0i) {
                                                let _e490 = cv;
                                                local_9 = _e490;
                                            } else {
                                                let _e491 = under;
                                                local_9 = _e491;
                                            }
                                            let _e493 = local_9;
                                            cm = _e493;
                                            let _e495 = m;
                                            if (_e495 == 0i) {
                                                let _e498 = z;
                                                local_10 = _e498;
                                            } else {
                                                local_10 = -1f;
                                            }
                                            let _e502 = local_10;
                                            zm = _e502;
                                            let _e504 = m;
                                            if (_e504 == 0i) {
                                                let _e507 = a;
                                                local_11 = _e507;
                                            } else {
                                                local_11 = glt_PI;
                                            }
                                            let _e509 = local_11;
                                            am = _e509;
                                            let _e511 = m;
                                            if (_e511 == 0i) {
                                                let _e514 = src;
                                                local_12 = _e514;
                                            } else {
                                                let _e515 = home;
                                                let _e516 = P;
                                                let _e518 = ctr;
                                                local_12 = ((_e515 + _e516) - _e518);
                                            }
                                            let _e521 = local_12;
                                            sm = _e521;
                                            let _e523 = cm;
                                            let _e526 = zm;
                                            let _e527 = z1_;
                                            if ((_e523 > 0f) && (_e526 > _e527)) {
                                                {
                                                    let _e530 = z1_;
                                                    z2_ = _e530;
                                                    let _e531 = cov1_;
                                                    cov2_ = _e531;
                                                    let _e532 = a1_;
                                                    a2_ = _e532;
                                                    let _e533 = s1_;
                                                    s2_ = _e533;
                                                    let _e534 = zm;
                                                    z1_ = _e534;
                                                    let _e535 = cm;
                                                    cov1_ = _e535;
                                                    let _e536 = am;
                                                    a1_ = _e536;
                                                    let _e537 = sm;
                                                    s1_ = _e537;
                                                }
                                            } else {
                                                let _e538 = cm;
                                                let _e541 = zm;
                                                let _e542 = z2_;
                                                if ((_e538 > 0f) && (_e541 > _e542)) {
                                                    {
                                                        let _e545 = zm;
                                                        z2_ = _e545;
                                                        let _e546 = cm;
                                                        cov2_ = _e546;
                                                        let _e547 = am;
                                                        a2_ = _e547;
                                                        let _e548 = sm;
                                                        s2_ = _e548;
                                                    }
                                                }
                                            }
                                        }
                                        continuing {
                                            let _e484 = m;
                                            m = (_e484 + 1i);
                                        }
                                    }
                                }
                            } else {
                                let _e549 = lift;
                                let _e550 = z1_;
                                if (_e549 > (_e550 + 0.01f)) {
                                    {
                                        let _e554 = P;
                                        let _e555 = ctr;
                                        let _e557 = lift;
                                        let _e560 = sc;
                                        d_3 = (((_e554 - _e555) - (glt_LIGHT * _e557)) / vec2(_e560));
                                        let _e564 = d_3;
                                        let _e566 = ca;
                                        let _e575 = hs;
                                        b = (abs((_e564 * vec2<f32>((1f / max(abs(_e566), 0.05f)), 1f))) - vec2(_e575));
                                        let _e579 = b;
                                        let _e584 = b;
                                        let _e586 = b;
                                        w = (length(max(_e579, vec2(0f))) + min(max(_e584.x, _e586.y), 0f));
                                        let _e595 = lift;
                                        blur = (0.04f + (0.12f * _e595));
                                        let _e599 = shade;
                                        let _e600 = lift;
                                        let _e601 = z1_;
                                        let _e608 = blur;
                                        let _e610 = blur;
                                        let _e611 = w;
                                        shade = max(_e599, (min((_e600 - max(_e601, 0f)), 1f) * (1f - smoothstep(-(_e608), _e610, _e611))));
                                    }
                                }
                            }
                        }
                    }
                }
                continuing {
                    let _e126 = j;
                    j = (_e126 + 1i);
                }
            }
        }
        continuing {
            let _e117 = pass_;
            pass_ = (_e117 + 1i);
        }
    }
    let _e617 = cov2_;
    if (_e617 > 0f) {
        {
            let _e620 = s2_;
            let _e621 = dims_2;
            q_2 = clamp((_e620 / _e621), vec2(0f), vec2(1f));
            let _e629 = a2_;
            if (cos(_e629) < 0f) {
                let _e633 = q_2;
                let _e634 = glt_getToColor(_e633);
                local_13 = _e634;
            } else {
                let _e635 = q_2;
                let _e636 = glt_getFromColor(_e635);
                local_13 = _e636;
            }
            let _e638 = local_13;
            c2_ = _e638;
            let _e640 = a2_;
            sa_1 = sin(_e640);
            let _e643 = c2_;
            let _e645 = c2_;
            let _e649 = sa_1;
            let _e651 = sa_1;
            let _e655 = sa_1;
            let _e657 = a2_;
            let _e662 = (_e645.xyz * ((1f - ((0.45f * _e649) * _e651)) + ((0.2f * _e655) * abs(cos(_e657)))));
            c2_.x = _e662.x;
            c2_.y = _e662.y;
            c2_.z = _e662.z;
            let _e669 = col;
            let _e670 = c2_;
            let _e671 = cov2_;
            col = mix(_e669, _e670, vec4(_e671));
        }
    }
    let _e674 = s1_;
    let _e675 = dims_2;
    q_3 = clamp((_e674 / _e675), vec2(0f), vec2(1f));
    let _e683 = a1_;
    if (cos(_e683) < 0f) {
        let _e687 = q_3;
        let _e688 = glt_getToColor(_e687);
        local_14 = _e688;
    } else {
        let _e689 = q_3;
        let _e690 = glt_getFromColor(_e689);
        local_14 = _e690;
    }
    let _e692 = local_14;
    c1_ = _e692;
    let _e694 = a1_;
    sa_2 = sin(_e694);
    let _e697 = c1_;
    let _e699 = c1_;
    let _e703 = sa_2;
    let _e705 = sa_2;
    let _e709 = sa_2;
    let _e711 = a1_;
    let _e716 = (_e699.xyz * ((1f - ((0.45f * _e703) * _e705)) + ((0.2f * _e709) * abs(cos(_e711)))));
    c1_.x = _e716.x;
    c1_.y = _e716.y;
    c1_.z = _e716.z;
    let _e723 = col;
    let _e724 = c1_;
    let _e725 = cov1_;
    col = mix(_e723, _e724, vec4(_e725));
    let _e728 = col;
    let _e730 = col;
    let _e736 = shade;
    let _e739 = (_e730.xyz * (1f - (0.3f * _e736)));
    col.x = _e739.x;
    col.y = _e739.y;
    col.z = _e739.z;
    let _e746 = col;
    return _e746;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
