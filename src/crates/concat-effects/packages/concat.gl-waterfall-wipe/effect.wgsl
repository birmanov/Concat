// SPDX-License-Identifier: MIT
// WaterfallWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_columns: i32 = 10i;

const glt_stagger: f32 = 0.45f;

const glt_bounce: f32 = 0.5f;

const glt_shadow: f32 = 0.5f;

const glt_reverse: bool = false;

const glt_MAX_ROWS: i32 = 48i;

const glt_SPACING: f32 = 1.15f;

const glt_SETTLE: f32 = 0.15f;

const glt_THROW: f32 = 0.25f;

const glt_GROW: f32 = 0.06f;

const glt_EDGE: f32 = 0.0015f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_boxDist(p_4: vec2<f32>, b: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var b_1: vec2<f32>;
    var d: vec2<f32>;

    p_5 = p_4;
    b_1 = b;
    let _e18 = p_5;
    let _e20 = b_1;
    d = (abs(_e18) - _e20);
    let _e23 = d;
    let _e28 = d;
    let _e30 = d;
    return (length(max(_e23, vec2(0f))) + min(max(_e28.x, _e30.y), 0f));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e18 = v_1;
    return (vec2(1f) - abs((vec2(1f) - abs(_e18))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var nc: f32 = 10f;
    var nr: f32;
    var cell: vec2<f32>;
    var x: vec2<f32>;
    var here: f32;
    var top: f32;
    var local: f32;
    var st: f32;
    var w: f32 = glt_THROW;
    var e: f32 = 0.1f;
    var hTop: f32;
    var dn: f32;
    var u: f32;
    var d_1: f32;
    var k: f32 = 0.5f;
    var z1_: f32 = -1f;
    var z2_: f32 = -1f;
    var m1_: f32 = 0f;
    var m2_: f32 = 0f;
    var a1_: f32 = 0f;
    var a2_: f32 = 0f;
    var shade: f32 = 0f;
    var s1_: vec2<f32> = vec2(0f);
    var s2_: vec2<f32> = vec2(0f);
    var light: vec2<f32>;
    var i: i32 = 0i;
    var c: f32;
    var local_1: f32;
    var order: f32;
    var local_2: f32;
    var t0_: f32;
    var floorY: f32;
    var j: i32;
    var r: f32;
    var slot: f32;
    var s: f32;
    var rh: f32;
    var land: f32;
    var y: f32;
    var air: f32;
    var b_2: f32;
    var z: f32;
    var cov: f32;
    var a: f32;
    var src: vec2<f32>;
    var inFrame: f32;
    var center: vec2<f32>;
    var sc: f32;
    var q: vec2<f32>;
    var blur: f32;
    var sd: f32;
    var dist: f32;
    var aa: f32;
    var local_3: f32;
    var lq: vec2<f32>;
    var bev: f32;
    var col: vec4<f32>;
    var b_3: vec4<f32>;
    var b_4: vec4<f32>;

    uv_1 = uv;
    let _e22 = nc;
    let _e23 = glt_ratio;
    nr = clamp(floor(((_e22 / _e23) + 0.5f)), 1f, 48f);
    let _e33 = glt_ratio;
    let _e34 = nc;
    let _e37 = nr;
    cell = vec2<f32>((_e33 / _e34), (1f / _e37));
    let _e41 = uv_1;
    let _e42 = glt_ratio;
    x = (_e41 * vec2<f32>(_e42, 1f));
    let _e47 = uv_1;
    let _e49 = nc;
    let _e53 = nc;
    here = clamp(floor((_e47.x * _e49)), 0f, (_e53 - 1f));
    let _e62 = cell;
    top = ((1f + (0.03f * _e62.y)) + 0.003f);
    let _e71 = nc;
    if (_e71 > 1f) {
        local = 0.45f;
    } else {
        local = 0f;
    }
    let _e80 = local;
    st = _e80;
    let _e90 = w;
    let _e91 = w;
    let _e93 = top;
    let _e95 = nr;
    let _e98 = cell;
    hTop = sqrt((((_e90 * _e91) + _e93) - ((_e95 - 1f) * _e98.y)));
    let _e104 = w;
    let _e105 = w;
    let _e107 = cell;
    let _e111 = w;
    dn = (glt_SPACING * (sqrt(((_e104 * _e105) + _e107.y)) - _e111));
    let _e116 = st;
    let _e118 = dn;
    let _e119 = nr;
    let _e123 = hTop;
    let _e125 = w;
    let _e128 = e;
    let _e130 = hTop;
    u = ((1f - _e116) / (((((_e118 * (_e119 - 1f)) + _e123) - _e125) + ((2f * _e128) * _e130)) + glt_SETTLE));
    let _e136 = dn;
    let _e137 = u;
    d_1 = (_e136 * _e137);
    let _e171 = cell;
    let _e173 = cell;
    light = (vec2<f32>(0.35f, -0.5f) * min(_e171.x, _e173.y));
    loop {
        let _e180 = i;
        if !((_e180 < 3i)) {
            break;
        }
        {
            let _e187 = here;
            let _e188 = i;
            c = ((_e187 + f32(_e188)) - 1f);
            let _e194 = c;
            let _e197 = c;
            let _e198 = nc;
            if ((_e194 < 0f) || (_e197 >= _e198)) {
                continue;
            }
            if glt_reverse {
                let _e201 = nc;
                let _e204 = c;
                local_1 = ((_e201 - 1f) - _e204);
            } else {
                let _e206 = c;
                local_1 = _e206;
            }
            let _e208 = local_1;
            order = _e208;
            let _e210 = nc;
            if (_e210 > 1f) {
                let _e213 = st;
                let _e214 = order;
                let _e216 = nc;
                local_2 = ((_e213 * _e214) / (_e216 - 1f));
            } else {
                local_2 = 0f;
            }
            let _e222 = local_2;
            t0_ = _e222;
            floorY = 0f;
            j = 0i;
            loop {
                let _e228 = j;
                if !((_e228 < glt_MAX_ROWS)) {
                    break;
                }
                {
                    let _e234 = j;
                    r = f32(_e234);
                    let _e237 = r;
                    let _e238 = nr;
                    if (_e237 >= _e238) {
                        break;
                    }
                    let _e240 = r;
                    let _e241 = cell;
                    slot = (_e240 * _e241.y);
                    let _e245 = glt_progress;
                    let _e246 = t0_;
                    let _e248 = r;
                    let _e249 = d_1;
                    s = ((_e245 - _e246) - (_e248 * _e249));
                    let _e253 = s;
                    if (_e253 <= 0f) {
                        break;
                    }
                    let _e256 = w;
                    let _e257 = w;
                    let _e259 = top;
                    let _e261 = slot;
                    rh = sqrt((((_e256 * _e257) + _e259) - _e261));
                    let _e265 = u;
                    let _e266 = rh;
                    let _e267 = w;
                    land = (_e265 * (_e266 - _e267));
                    let _e271 = top;
                    y = _e271;
                    air = 1f;
                    let _e275 = s;
                    let _e276 = land;
                    if (_e275 > _e276) {
                        {
                            let _e278 = s;
                            let _e279 = land;
                            b_2 = (_e278 - _e279);
                            let _e282 = slot;
                            let _e284 = b_2;
                            let _e286 = e;
                            let _e288 = rh;
                            let _e290 = b_2;
                            let _e291 = u;
                            let _e295 = u;
                            y = (_e282 + max(0f, ((_e284 * (((2f * _e286) * _e288) - (_e290 / _e291))) / _e295)));
                            let _e302 = e;
                            let _e304 = rh;
                            let _e307 = u;
                            let _e309 = b_2;
                            air = (1f - smoothstep(0f, ((((2f * _e302) * _e304) + glt_SETTLE) * _e307), _e309));
                        }
                    } else {
                        {
                            let _e312 = top;
                            let _e313 = s;
                            let _e315 = w;
                            let _e317 = s;
                            let _e318 = u;
                            let _e322 = u;
                            y = (_e312 - ((_e313 * ((2f * _e315) + (_e317 / _e318))) / _e322));
                        }
                    }
                    let _e325 = y;
                    let _e326 = floorY;
                    y = max(_e325, _e326);
                    let _e328 = y;
                    let _e329 = cell;
                    floorY = (_e328 + _e329.y);
                    let _e336 = air;
                    let _e339 = y;
                    let _e340 = slot;
                    let _e343 = cell;
                    if ((_e336 <= 0f) && ((_e339 - _e340) < (0.02f * _e343.y))) {
                        {
                            let _e348 = c;
                            let _e349 = here;
                            let _e351 = x;
                            let _e353 = slot;
                            let _e356 = x;
                            let _e358 = slot;
                            let _e359 = cell;
                            let _e364 = z2_;
                            if ((((_e348 != _e349) || (_e351.y < _e353)) || (_e356.y >= (_e358 + _e359.y))) || (_e364 >= 0f)) {
                                continue;
                            }
                            z = 0f;
                            cov = 1f;
                            a = 0f;
                            let _e371 = uv_1;
                            src = _e371;
                        }
                    } else {
                        {
                            let _e373 = y;
                            let _e375 = cell;
                            inFrame = clamp(((1f - _e373) / _e375.y), 0f, 1f);
                            let _e382 = c;
                            let _e385 = cell;
                            let _e388 = y;
                            let _e390 = cell;
                            center = vec2<f32>(((_e382 + 0.5f) * _e385.x), (_e388 + (0.5f * _e390.y)));
                            let _e397 = air;
                            sc = (1f + (glt_GROW * _e397));
                            let _e401 = x;
                            let _e402 = center;
                            let _e404 = sc;
                            q = ((_e401 - _e402) / vec2(_e404));
                            let _e410 = air;
                            let _e412 = cell;
                            blur = (0.002f + ((0.3f * _e410) * _e412.y));
                            let _e417 = x;
                            let _e418 = center;
                            let _e420 = light;
                            let _e421 = air;
                            let _e425 = cell;
                            let _e427 = sc;
                            let _e429 = glt_boxDist(((_e417 - _e418) - (_e420 * _e421)), ((0.5f * _e425) * _e427));
                            sd = _e429;
                            let _e431 = shade;
                            let _e433 = blur;
                            let _e435 = blur;
                            let _e436 = sd;
                            let _e439 = air;
                            let _e441 = inFrame;
                            shade = max(_e431, (((1f - smoothstep(-(_e433), _e435, _e436)) * _e439) * _e441));
                            let _e444 = q;
                            let _e446 = cell;
                            let _e448 = glt_boxDist(_e444, (0.5f * _e446));
                            let _e449 = sc;
                            dist = (_e448 * _e449);
                            let _e453 = air;
                            aa = (glt_EDGE * min((8f * _e453), 1f));
                            let _e459 = aa;
                            if (_e459 > 0f) {
                                let _e463 = dist;
                                let _e464 = aa;
                                local_3 = clamp((0.5f - (_e463 / _e464)), 0f, 1f);
                            } else {
                                let _e470 = dist;
                                local_3 = step(_e470, 0f);
                            }
                            let _e474 = local_3;
                            cov = _e474;
                            let _e475 = air;
                            let _e477 = r;
                            z = (_e475 + (0.001f * _e477));
                            let _e480 = cov;
                            let _e483 = z;
                            let _e484 = z2_;
                            if ((_e480 <= 0f) || (_e483 <= _e484)) {
                                continue;
                            }
                            let _e487 = c;
                            let _e488 = r;
                            let _e490 = cell;
                            let _e492 = q;
                            let _e495 = cell;
                            let _e498 = glt_ratio;
                            src = ((((vec2<f32>(_e487, _e488) * _e490) + _e492) + (0.5f * _e495)) / vec2<f32>(_e498, 1f));
                            let _e502 = q;
                            let _e504 = cell;
                            lq = (_e502 / (0.5f * _e504));
                            let _e511 = dist;
                            let _e513 = cell;
                            let _e515 = cell;
                            bev = (1f - smoothstep(0f, 0.12f, (-(_e511) / min(_e513.x, _e515.y))));
                            let _e522 = air;
                            let _e523 = bev;
                            let _e527 = lq;
                            let _e529 = lq;
                            a = (((_e522 * _e523) * 0.5f) * (_e527.y - _e529.x));
                        }
                    }
                    let _e533 = z;
                    let _e534 = z1_;
                    if (_e533 > _e534) {
                        {
                            let _e536 = z1_;
                            z2_ = _e536;
                            let _e537 = m1_;
                            m2_ = _e537;
                            let _e538 = a1_;
                            a2_ = _e538;
                            let _e539 = s1_;
                            s2_ = _e539;
                            let _e540 = z;
                            z1_ = _e540;
                            let _e541 = cov;
                            m1_ = _e541;
                            let _e542 = a;
                            a1_ = _e542;
                            let _e543 = src;
                            s1_ = _e543;
                        }
                    } else {
                        {
                            let _e544 = z;
                            z2_ = _e544;
                            let _e545 = cov;
                            m2_ = _e545;
                            let _e546 = a;
                            a2_ = _e546;
                            let _e547 = src;
                            s2_ = _e547;
                        }
                    }
                }
                continuing {
                    let _e231 = j;
                    j = (_e231 + 1i);
                }
            }
        }
        continuing {
            let _e184 = i;
            i = (_e184 + 1i);
        }
    }
    let _e548 = uv_1;
    let _e549 = glt_getFromColor(_e548);
    col = _e549;
    let _e551 = col;
    let _e553 = col;
    let _e557 = k;
    let _e559 = shade;
    let _e562 = (_e553.xyz * (1f - ((0.6f * _e557) * _e559)));
    col.x = _e562.x;
    col.y = _e562.y;
    col.z = _e562.z;
    let _e569 = m2_;
    let _e572 = m1_;
    if ((_e569 > 0f) && (_e572 < 1f)) {
        {
            let _e576 = s2_;
            let _e577 = glt_mirror(_e576);
            let _e578 = glt_getToColor(_e577);
            b_3 = _e578;
            let _e580 = b_3;
            let _e582 = b_3;
            let _e586 = k;
            let _e588 = a2_;
            let _e594 = k;
            let _e596 = shade;
            let _e598 = z2_;
            let _e608 = clamp(((_e582.xyz * (1f + ((0.6f * _e586) * _e588))) * (1f - (((0.6f * _e594) * _e596) * step(_e598, 0f)))), vec3(0f), vec3(1f));
            b_3.x = _e608.x;
            b_3.y = _e608.y;
            b_3.z = _e608.z;
            let _e615 = col;
            let _e616 = b_3;
            let _e617 = m2_;
            col = mix(_e615, _e616, vec4(_e617));
        }
    }
    let _e620 = m1_;
    if (_e620 > 0f) {
        {
            let _e623 = s1_;
            let _e624 = glt_mirror(_e623);
            let _e625 = glt_getToColor(_e624);
            b_4 = _e625;
            let _e627 = b_4;
            let _e629 = b_4;
            let _e633 = k;
            let _e635 = a1_;
            let _e641 = k;
            let _e643 = shade;
            let _e645 = z1_;
            let _e655 = clamp(((_e629.xyz * (1f + ((0.6f * _e633) * _e635))) * (1f - (((0.6f * _e641) * _e643) * step(_e645, 0f)))), vec3(0f), vec3(1f));
            b_4.x = _e655.x;
            b_4.y = _e655.y;
            b_4.z = _e655.z;
            let _e662 = col;
            let _e663 = b_4;
            let _e664 = m1_;
            col = mix(_e662, _e663, vec4(_e664));
        }
    }
    let _e667 = col;
    return _e667;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
