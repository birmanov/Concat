// SPDX-License-Identifier: MIT
// GridFlip from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by TimDonselaar; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_size: vec2<i32> = vec2(4i);

const glt_pause: f32 = 0.1f;

const glt_dividerWidth: f32 = 0.05f;

const glt_bgcolor: vec4<f32> = vec4<f32>(0f, 0f, 0f, 1f);

const glt_randomness: f32 = 0.1f;

const glt_PI: f32 = 3.1415927f;

const glt_EDGE: f32 = 0.0012f;

const glt_EYE: f32 = 2.2f;

const glt_STAGGER: f32 = 0.55f;

const glt_LIGHT: vec2<f32> = vec2<f32>(-0.45f, 0.3f);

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
    let _e15 = v_1;
    v3_ = fract((vec3<f32>(_e15.xyx) * 0.1031f));
    let _e22 = v3_;
    let _e23 = v3_;
    let _e24 = v3_;
    v3_ = (_e22 + vec3(dot(_e23, (_e24.yzx + vec3(33.33f)))));
    let _e32 = v3_;
    let _e34 = v3_;
    let _e37 = v3_;
    return fract(((_e32.x + _e34.y) * _e37.z));
}

fn glt_easeInOut(t: f32) -> f32 {
    var t_1: f32;

    t_1 = t;
    let _e15 = t_1;
    let _e16 = t_1;
    let _e17 = t_1;
    let _e21 = t_1;
    return mix(_e15, ((_e16 * _e17) * (3f - (2f * _e21))), 0.7f);
}

fn glt_pausePart() -> f32 {
    return 0.1f;
}

fn glt_flipTime(cell: vec2<f32>, grid: vec2<f32>, q: f32, stagger: f32) -> f32 {
    var cell_1: vec2<f32>;
    var grid_1: vec2<f32>;
    var q_1: f32;
    var stagger_1: f32;
    var wave: f32;
    var order: f32;

    cell_1 = cell;
    grid_1 = grid;
    q_1 = q;
    stagger_1 = stagger;
    let _e21 = cell_1;
    let _e23 = grid_1;
    let _e27 = cell_1;
    let _e31 = grid_1;
    let _e33 = grid_1;
    wave = ((_e21.x + ((_e23.y - 1f) - _e27.y)) / max(((_e31.x + _e33.y) - 2f), 1f));
    let _e42 = wave;
    let _e43 = cell_1;
    let _e47 = glt_hash12_((_e43 + vec2(7.31f)));
    order = mix(_e42, _e47, 0.1f);
    let _e54 = q_1;
    let _e55 = order;
    let _e56 = stagger_1;
    let _e60 = stagger_1;
    let _e66 = glt_easeInOut(clamp(((_e54 - (_e55 * _e56)) / (1f - _e60)), 0f, 1f));
    return _e66;
}

fn glt_gapAmount() -> f32 {
    var pp: f32;

    let _e13 = glt_pausePart();
    pp = _e13;
    let _e16 = pp;
    let _e17 = glt_progress;
    let _e21 = pp;
    let _e24 = glt_progress;
    return (smoothstep(0f, _e16, _e17) * (1f - smoothstep((1f - _e21), 1f, _e24)));
}

fn glt_aa(d: f32, e: f32) -> f32 {
    var d_1: f32;
    var e_1: f32;

    d_1 = d;
    e_1 = e;
    let _e17 = d_1;
    let _e19 = e_1;
    return clamp(((_e17 / max((2f * _e19), 0.000001f)) + 0.5f), 0f, 1f);
}

fn glt_boxShadow(p_4: vec2<f32>, halfSize: vec2<f32>, blur: f32) -> f32 {
    var p_5: vec2<f32>;
    var halfSize_1: vec2<f32>;
    var blur_1: f32;
    var d_2: vec2<f32>;
    var dist: f32;

    p_5 = p_4;
    halfSize_1 = halfSize;
    blur_1 = blur;
    let _e19 = p_5;
    let _e21 = halfSize_1;
    d_2 = (abs(_e19) - _e21);
    let _e24 = d_2;
    let _e29 = d_2;
    let _e31 = d_2;
    dist = (length(max(_e24, vec2(0f))) + min(max(_e29.x, _e31.y), 0f));
    let _e39 = blur_1;
    let _e41 = blur_1;
    let _e42 = dist;
    return (1f - smoothstep(-(_e39), _e41, _e42));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var grid_2: vec2<f32> = vec2<f32>(4f, 4f);
    var frame: vec2<f32>;
    var tileSize: vec2<f32>;
    var cell_2: vec2<f32>;
    var pos: vec2<f32>;
    var gapOpen: f32;
    var minSide: f32;
    var gap: f32;
    var halfTile: vec2<f32>;
    var eye: f32;
    var pp_1: f32;
    var q_2: f32;
    var local: f32;
    var stagger_2: f32;
    var c1_: vec4<f32> = vec4(0f);
    var c2_: vec4<f32> = vec4(0f);
    var m1_: f32 = 0f;
    var m2_: f32 = 0f;
    var z1_: f32 = 1000000000f;
    var z2_: f32 = 1000000000f;
    var rest1_: bool = true;
    var rest2_: bool = true;
    var shadowBg: f32 = 0f;
    var shadowFlip: f32 = 0f;
    var j: i32 = -1i;
    var i: i32;
    var nc: vec2<f32>;
    var t_2: f32;
    var a: f32;
    var ca: f32;
    var sa: f32;
    var rest: bool;
    var local_1: f32;
    var center: vec2<f32>;
    var q_3: vec2<f32>;
    var lift: f32;
    var shOffset: vec2<f32>;
    var shHalf: vec2<f32>;
    var sh: f32;
    var den: f32;
    var s: f32;
    var hit: vec3<f32>;
    var u: f32;
    var xa: f32;
    var xb: f32;
    var dx: f32;
    var dy: f32;
    var e_2: f32;
    var m: f32;
    var front: bool;
    var local_2: f32;
    var src: vec2<f32>;
    var local_3: vec4<f32>;
    var col: vec4<f32>;
    var local_4: f32;
    var nx: f32;
    var lit: f32;
    var color: vec4<f32> = glt_bgcolor;

    uv_1 = uv;
    let _e27 = glt_ratio;
    frame = vec2<f32>(_e27, 1f);
    let _e31 = frame;
    let _e32 = grid_2;
    tileSize = (_e31 / _e32);
    let _e35 = uv_1;
    let _e36 = grid_2;
    let _e41 = grid_2;
    cell_2 = clamp(floor((_e35 * _e36)), vec2(0f), (_e41 - vec2(1f)));
    let _e47 = uv_1;
    let _e48 = frame;
    pos = (_e47 * _e48);
    let _e51 = glt_gapAmount();
    gapOpen = _e51;
    let _e53 = tileSize;
    let _e55 = tileSize;
    minSide = min(_e53.x, _e55.y);
    let _e63 = minSide;
    let _e65 = gapOpen;
    gap = ((0.05f * _e63) * _e65);
    let _e69 = tileSize;
    let _e71 = gap;
    halfTile = ((0.5f * _e69) - vec2(_e71));
    let _e75 = tileSize;
    let _e77 = tileSize;
    eye = (glt_EYE * max(_e75.x, _e77.y));
    let _e83 = glt_pausePart();
    pp_1 = (0.6f * _e83);
    let _e86 = glt_progress;
    let _e87 = pp_1;
    let _e91 = pp_1;
    q_2 = clamp(((_e86 - _e87) / (1f - (2f * _e91))), 0f, 1f);
    let _e99 = grid_2;
    let _e101 = grid_2;
    if ((_e99.x * _e101.y) > 1.5f) {
        local = glt_STAGGER;
    } else {
        local = 0f;
    }
    let _e108 = local;
    stagger_2 = _e108;
    loop {
        let _e135 = j;
        if !((_e135 <= 1i)) {
            break;
        }
        {
            i = -1i;
            loop {
                let _e145 = i;
                if !((_e145 <= 1i)) {
                    break;
                }
                {
                    let _e152 = cell_2;
                    let _e153 = i;
                    let _e155 = j;
                    nc = (_e152 + vec2<f32>(f32(_e153), f32(_e155)));
                    let _e160 = nc;
                    let _e164 = nc;
                    let _e169 = nc;
                    let _e171 = grid_2;
                    let _e177 = nc;
                    let _e179 = grid_2;
                    if ((((_e160.x < 0f) || (_e164.y < 0f)) || (_e169.x > (_e171.x - 1f))) || (_e177.y > (_e179.y - 1f))) {
                        continue;
                    }
                    let _e185 = nc;
                    let _e186 = grid_2;
                    let _e187 = q_2;
                    let _e188 = stagger_2;
                    let _e189 = glt_flipTime(_e185, _e186, _e187, _e188);
                    t_2 = _e189;
                    let _e191 = t_2;
                    a = (glt_PI * _e191);
                    let _e194 = a;
                    ca = cos(_e194);
                    let _e197 = a;
                    sa = sin(_e197);
                    let _e200 = t_2;
                    let _e203 = t_2;
                    rest = ((_e200 <= 0f) || (_e203 >= 1f));
                    let _e208 = rest;
                    if _e208 {
                        {
                            let _e209 = t_2;
                            if (_e209 <= 0f) {
                                local_1 = 1f;
                            } else {
                                local_1 = -1f;
                            }
                            let _e216 = local_1;
                            ca = _e216;
                            sa = 0f;
                        }
                    }
                    let _e218 = nc;
                    let _e222 = tileSize;
                    center = ((_e218 + vec2(0.5f)) * _e222);
                    let _e225 = pos;
                    let _e226 = center;
                    q_3 = (_e225 - _e226);
                    let _e230 = gapOpen;
                    let _e232 = minSide;
                    let _e235 = halfTile;
                    let _e238 = sa;
                    lift = (((0.05f * _e230) * _e232) + ((0.35f * _e235.x) * _e238));
                    let _e249 = lift;
                    shOffset = (vec2<f32>(0.45f, -0.3f) * _e249);
                    let _e252 = halfTile;
                    let _e254 = ca;
                    let _e258 = lift;
                    let _e261 = halfTile;
                    shHalf = vec2<f32>(((_e252.x * abs(_e254)) + (0.5f * _e258)), _e261.y);
                    let _e265 = q_3;
                    let _e266 = shOffset;
                    let _e268 = shHalf;
                    let _e270 = minSide;
                    let _e273 = lift;
                    let _e276 = glt_boxShadow((_e265 - _e266), _e268, ((0.01f * _e270) + (0.5f * _e273)));
                    sh = _e276;
                    let _e280 = shadowBg;
                    let _e284 = gapOpen;
                    let _e286 = sh;
                    shadowBg = (1f - ((1f - _e280) * (1f - ((0.45f * _e284) * _e286))));
                    let _e291 = shadowFlip;
                    let _e293 = sa;
                    let _e295 = sa;
                    let _e297 = sh;
                    shadowFlip = max(_e291, (((0.45f * _e293) * _e295) * _e297));
                    let _e300 = eye;
                    let _e301 = ca;
                    let _e303 = q_3;
                    let _e305 = sa;
                    den = ((_e300 * _e301) - (_e303.x * _e305));
                    let _e309 = den;
                    if (abs(_e309) < 0.000001f) {
                        continue;
                    }
                    let _e313 = eye;
                    let _e314 = ca;
                    let _e316 = den;
                    s = ((_e313 * _e314) / _e316);
                    let _e319 = s;
                    if (_e319 <= 0f) {
                        continue;
                    }
                    let _e322 = s;
                    let _e323 = q_3;
                    let _e326 = s;
                    let _e327 = q_3;
                    let _e330 = eye;
                    let _e332 = s;
                    hit = vec3<f32>((_e322 * _e323.x), (_e326 * _e327.y), (_e330 * (1f - _e332)));
                    let _e337 = hit;
                    let _e339 = ca;
                    let _e341 = hit;
                    let _e343 = sa;
                    u = ((_e337.x * _e339) - (_e341.z * _e343));
                    let _e347 = halfTile;
                    let _e349 = ca;
                    let _e351 = eye;
                    let _e353 = eye;
                    let _e354 = halfTile;
                    let _e356 = sa;
                    xa = (((_e347.x * _e349) * _e351) / (_e353 + (_e354.x * _e356)));
                    let _e361 = halfTile;
                    let _e364 = ca;
                    let _e366 = eye;
                    let _e368 = eye;
                    let _e369 = halfTile;
                    let _e371 = sa;
                    xb = (((-(_e361.x) * _e364) * _e366) / (_e368 - (_e369.x * _e371)));
                    let _e376 = q_3;
                    let _e378 = xa;
                    let _e379 = xb;
                    let _e382 = xa;
                    let _e383 = xb;
                    let _e385 = q_3;
                    dx = min((_e376.x - min(_e378, _e379)), (max(_e382, _e383) - _e385.x));
                    let _e390 = halfTile;
                    let _e392 = hit;
                    let _e396 = s;
                    dy = ((_e390.y - abs(_e392.y)) / _e396);
                    let _e399 = gap;
                    let _e402 = sa;
                    e_2 = max(min(glt_EDGE, _e399), (glt_EDGE * min((8f * _e402), 1f)));
                    let _e409 = dx;
                    let _e410 = dy;
                    let _e412 = e_2;
                    let _e413 = glt_aa(min(_e409, _e410), _e412);
                    m = _e413;
                    let _e415 = m;
                    if (_e415 <= 0f) {
                        continue;
                    }
                    let _e418 = ca;
                    front = (_e418 > 0f);
                    let _e422 = center;
                    let _e423 = front;
                    if _e423 {
                        let _e424 = u;
                        local_2 = _e424;
                    } else {
                        let _e425 = u;
                        local_2 = -(_e425);
                    }
                    let _e428 = local_2;
                    let _e429 = hit;
                    let _e433 = frame;
                    src = ((_e422 + vec2<f32>(_e428, _e429.y)) / _e433);
                    let _e436 = front;
                    if _e436 {
                        let _e437 = src;
                        let _e438 = glt_getFromColor(_e437);
                        local_3 = _e438;
                    } else {
                        let _e439 = src;
                        let _e440 = glt_getToColor(_e439);
                        local_3 = _e440;
                    }
                    let _e442 = local_3;
                    col = _e442;
                    let _e444 = rest;
                    if !(_e444) {
                        {
                            let _e446 = front;
                            if _e446 {
                                let _e447 = sa;
                                local_4 = _e447;
                            } else {
                                let _e448 = sa;
                                local_4 = -(_e448);
                            }
                            let _e451 = local_4;
                            nx = _e451;
                            let _e453 = ca;
                            let _e455 = nx;
                            lit = (abs(_e453) + (_e455 * -0.45f));
                            let _e462 = col;
                            let _e464 = col;
                            let _e468 = lit;
                            let _e474 = lit;
                            let _e481 = (_e464.xyz * (mix(0.35f, 1f, clamp(_e468, 0f, 1f)) + (0.25f * max((_e474 - 1f), 0f))));
                            col.x = _e481.x;
                            col.y = _e481.y;
                            col.z = _e481.z;
                            let _e488 = col;
                            let _e490 = col;
                            let _e493 = sa;
                            let _e500 = dx;
                            let _e501 = dy;
                            let _e507 = (_e490.xyz + vec3(((0.12f * _e493) * (1f - smoothstep(0f, 0.0036000002f, min(_e500, _e501))))));
                            col.x = _e507.x;
                            col.y = _e507.y;
                            col.z = _e507.z;
                        }
                    }
                    let _e514 = s;
                    let _e515 = z1_;
                    if (_e514 < _e515) {
                        {
                            let _e517 = c1_;
                            c2_ = _e517;
                            let _e518 = m1_;
                            m2_ = _e518;
                            let _e519 = z1_;
                            z2_ = _e519;
                            let _e520 = rest1_;
                            rest2_ = _e520;
                            let _e521 = col;
                            c1_ = _e521;
                            let _e522 = m;
                            m1_ = _e522;
                            let _e523 = s;
                            z1_ = _e523;
                            let _e524 = rest;
                            rest1_ = _e524;
                        }
                    } else {
                        let _e525 = s;
                        let _e526 = z2_;
                        if (_e525 < _e526) {
                            {
                                let _e528 = col;
                                c2_ = _e528;
                                let _e529 = m;
                                m2_ = _e529;
                                let _e530 = s;
                                z2_ = _e530;
                                let _e531 = rest;
                                rest2_ = _e531;
                            }
                        }
                    }
                }
                continuing {
                    let _e149 = i;
                    i = (_e149 + 1i);
                }
            }
        }
        continuing {
            let _e139 = j;
            j = (_e139 + 1i);
        }
    }
    let _e533 = color;
    let _e535 = color;
    let _e538 = shadowBg;
    let _e539 = shadowFlip;
    let _e545 = (_e535.xyz * (1f - clamp(max(_e538, _e539), 0f, 1f)));
    color.x = _e545.x;
    color.y = _e545.y;
    color.z = _e545.z;
    let _e552 = rest2_;
    if _e552 {
        let _e553 = c2_;
        let _e555 = c2_;
        let _e558 = shadowFlip;
        let _e560 = (_e555.xyz * (1f - _e558));
        c2_.x = _e560.x;
        c2_.y = _e560.y;
        c2_.z = _e560.z;
    }
    let _e567 = rest1_;
    if _e567 {
        let _e568 = c1_;
        let _e570 = c1_;
        let _e573 = shadowFlip;
        let _e575 = (_e570.xyz * (1f - _e573));
        c1_.x = _e575.x;
        c1_.y = _e575.y;
        c1_.z = _e575.z;
    }
    let _e582 = color;
    let _e583 = c2_;
    let _e584 = m2_;
    color = mix(_e582, _e583, vec4(_e584));
    let _e587 = color;
    let _e588 = c1_;
    let _e589 = m1_;
    color = mix(_e587, _e588, vec4(_e589));
    let _e592 = color;
    return _e592;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
