// SPDX-License-Identifier: MIT
// TriangleFlip from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_rows: i32 = 6i;

const glt_center: vec2<f32> = vec2<f32>(0f, 1f);

const glt_stagger: f32 = 0.75f;

const glt_shading: f32 = 0.6f;

const glt_PI: f32 = 3.1415927f;

const glt_SQRT3_: f32 = 1.7320508f;

const glt_EDGE: f32 = 0.0012f;

const glt_EYE: f32 = 3f;

const glt_LIFT: f32 = 0.3f;

const glt_LIGHT: vec3<f32> = vec3<f32>(-0.4f, 0.45f, 0.8f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_easeInOut(t: f32) -> f32 {
    var t_1: f32;

    t_1 = t;
    let _e15 = t_1;
    let _e16 = t_1;
    let _e17 = t_1;
    let _e21 = t_1;
    return mix(_e15, ((_e16 * _e17) * (3f - (2f * _e21))), 0.75f);
}

fn glt_triDistSqueezed(p_4: vec2<f32>, r: f32, o: f32, a: vec2<f32>, b: vec2<f32>, k: f32) -> f32 {
    var p_5: vec2<f32>;
    var r_1: f32;
    var o_1: f32;
    var a_1: vec2<f32>;
    var b_1: vec2<f32>;
    var k_1: f32;
    var n0_: vec2<f32>;
    var n1_: vec2<f32>;
    var n2_: vec2<f32>;
    var d0_: f32;
    var d1_: f32;
    var d2_: f32;

    p_5 = p_4;
    r_1 = r;
    o_1 = o;
    a_1 = a;
    b_1 = b;
    k_1 = k;
    let _e26 = o_1;
    n0_ = vec2<f32>(0f, -(_e26));
    let _e35 = o_1;
    n1_ = (vec2<f32>(0.8660254f, 0.5f) * _e35);
    let _e44 = o_1;
    n2_ = (vec2<f32>(-0.8660254f, 0.5f) * _e44);
    let _e47 = r_1;
    let _e48 = p_5;
    let _e49 = n0_;
    let _e52 = k_1;
    let _e54 = n0_;
    let _e55 = a_1;
    let _e57 = k_1;
    let _e59 = n0_;
    let _e60 = b_1;
    d0_ = (((_e47 - dot(_e48, _e49)) * _e52) / length(vec2<f32>((dot(_e54, _e55) * _e57), dot(_e59, _e60))));
    let _e66 = r_1;
    let _e67 = p_5;
    let _e68 = n1_;
    let _e71 = k_1;
    let _e73 = n1_;
    let _e74 = a_1;
    let _e76 = k_1;
    let _e78 = n1_;
    let _e79 = b_1;
    d1_ = (((_e66 - dot(_e67, _e68)) * _e71) / length(vec2<f32>((dot(_e73, _e74) * _e76), dot(_e78, _e79))));
    let _e85 = r_1;
    let _e86 = p_5;
    let _e87 = n2_;
    let _e90 = k_1;
    let _e92 = n2_;
    let _e93 = a_1;
    let _e95 = k_1;
    let _e97 = n2_;
    let _e98 = b_1;
    d2_ = (((_e85 - dot(_e86, _e87)) * _e90) / length(vec2<f32>((dot(_e92, _e93) * _e95), dot(_e97, _e98))));
    let _e104 = d0_;
    let _e105 = d1_;
    let _e106 = d2_;
    return min(_e104, min(_e105, _e106));
}

fn glt_triDist(p_6: vec2<f32>, r_2: f32, o_2: f32) -> f32 {
    var p_7: vec2<f32>;
    var r_3: f32;
    var o_3: f32;

    p_7 = p_6;
    r_3 = r_2;
    o_3 = o_2;
    let _e19 = p_7;
    let _e20 = r_3;
    let _e21 = o_3;
    let _e29 = glt_triDistSqueezed(_e19, _e20, _e21, vec2<f32>(1f, 0f), vec2<f32>(0f, 1f), 1f);
    return _e29;
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e17 = v_1;
    let _e19 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e17 - (floor((_e17 / _e19)) * _e19)))));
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

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var frame: vec2<f32>;
    var pos: vec2<f32>;
    var h: f32 = 0.16666667f;
    var side: f32;
    var inradius: f32;
    var e1_: vec2<f32>;
    var e2_: vec2<f32>;
    var lv: f32;
    var cell: vec2<f32>;
    var eye: f32;
    var origin: vec2<f32>;
    var farthest: vec2<f32>;
    var reach: f32;
    var st: f32 = 0.75f;
    var sh: f32 = 0.6f;
    var l: vec3<f32> = vec3<f32>(-0.39950097f, 0.44943854f, 0.79900193f);
    var hv: vec3<f32>;
    var a0_: vec2<f32> = vec2<f32>(0f, 1f);
    var a1_: vec2<f32> = vec2<f32>(0.8660254f, 0.5f);
    var a2_: vec2<f32> = vec2<f32>(-0.8660254f, 0.5f);
    var wFrom: f32 = 0f;
    var wTo: f32 = 0f;
    var hole: f32 = 0f;
    var shadow: f32 = 0f;
    var c1_: vec4<f32> = vec4(0f);
    var c2_: vec4<f32> = vec4(0f);
    var m1_: f32 = 0f;
    var m2_: f32 = 0f;
    var z1_: f32 = -1000000000f;
    var z2_: f32 = -1000000000f;
    var col: vec4<f32>;
    var j: i32 = -1i;
    var i: i32;
    var k_2: i32;
    var nc: vec2<f32>;
    var local: f32;
    var o_4: f32;
    var base: vec2<f32>;
    var local_1: f32;
    var ctr: vec2<f32>;
    var q: vec2<f32>;
    var toward: vec2<f32>;
    var dist: f32;
    var local_2: vec2<f32>;
    var dir: vec2<f32>;
    var delay: f32;
    var t_2: f32;
    var m: f32;
    var a_2: vec2<f32>;
    var b_2: vec2<f32>;
    var ang: f32;
    var ca: f32;
    var sa: f32;
    var lift: f32;
    var mh: f32;
    var k2_: f32;
    var sq: vec2<f32>;
    var sk: f32;
    var sp: vec2<f32>;
    var sd: f32;
    var blur: f32;
    var qb: f32;
    var den: f32;
    var s: f32;
    var hz: f32;
    var alpha: f32;
    var beta: f32;
    var lp: vec2<f32>;
    var d_2: f32;
    var m_1: f32;
    var front: bool;
    var local_3: f32;
    var n: vec3<f32>;
    var lit: f32;
    var spec: f32;
    var color: vec4<f32>;

    uv_1 = uv;
    let _e15 = glt_ratio;
    frame = vec2<f32>(_e15, 1f);
    let _e19 = uv_1;
    let _e20 = frame;
    pos = (_e19 * _e20);
    let _e31 = h;
    side = ((2f * _e31) / glt_SQRT3_);
    let _e35 = side;
    inradius = (_e35 / 3.4641016f);
    let _e41 = side;
    e1_ = vec2<f32>(_e41, 0f);
    let _e46 = side;
    let _e48 = h;
    e2_ = vec2<f32>((0.5f * _e46), _e48);
    let _e51 = pos;
    let _e53 = h;
    lv = (_e51.y / _e53);
    let _e56 = pos;
    let _e58 = side;
    let _e61 = lv;
    let _e64 = lv;
    cell = floor(vec2<f32>(((_e56.x / _e58) - (0.5f * _e61)), _e64));
    let _e68 = side;
    eye = (glt_EYE * _e68);
    let _e71 = frame;
    origin = (glt_center * _e71);
    let _e74 = origin;
    let _e75 = frame;
    let _e76 = origin;
    farthest = max(_e74, (_e75 - _e76));
    let _e80 = farthest;
    reach = max(length(_e80), 0.0001f);
    let _e105 = l;
    hv = normalize((_e105 + vec3<f32>(0f, 0f, 1f)));
    loop {
        let _e158 = j;
        if !((_e158 <= 1i)) {
            break;
        }
        {
            i = -1i;
            loop {
                let _e168 = i;
                if !((_e168 <= 1i)) {
                    break;
                }
                {
                    k_2 = 0i;
                    loop {
                        let _e177 = k_2;
                        if !((_e177 < 2i)) {
                            break;
                        }
                        {
                            let _e184 = cell;
                            let _e185 = i;
                            let _e187 = j;
                            nc = (_e184 + vec2<f32>(f32(_e185), f32(_e187)));
                            let _e192 = k_2;
                            if (_e192 == 0i) {
                                local = 1f;
                            } else {
                                local = -1f;
                            }
                            let _e199 = local;
                            o_4 = _e199;
                            let _e201 = nc;
                            let _e203 = e1_;
                            let _e205 = nc;
                            let _e207 = e2_;
                            base = ((_e201.x * _e203) + (_e205.y * _e207));
                            let _e211 = base;
                            let _e212 = k_2;
                            if (_e212 == 0i) {
                                local_1 = 1f;
                            } else {
                                local_1 = 2f;
                            }
                            let _e218 = local_1;
                            let _e219 = e1_;
                            let _e220 = e2_;
                            ctr = (_e211 + ((_e218 * (_e219 + _e220)) / vec2(3f)));
                            let _e228 = pos;
                            let _e229 = ctr;
                            q = (_e228 - _e229);
                            let _e232 = ctr;
                            let _e233 = origin;
                            toward = (_e232 - _e233);
                            let _e236 = toward;
                            dist = length(_e236);
                            let _e239 = dist;
                            if (_e239 > 0.00001f) {
                                let _e242 = toward;
                                let _e243 = dist;
                                local_2 = (_e242 / vec2(_e243));
                            } else {
                                local_2 = vec2<f32>(1f, 0f);
                            }
                            let _e250 = local_2;
                            dir = _e250;
                            let _e252 = dist;
                            let _e253 = reach;
                            delay = clamp((_e252 / _e253), 0f, 1f);
                            let _e259 = glt_progress;
                            let _e260 = delay;
                            let _e261 = st;
                            let _e265 = st;
                            t_2 = clamp(((_e259 - (_e260 * _e261)) / (1f - _e265)), 0f, 1f);
                            let _e272 = t_2;
                            let _e275 = t_2;
                            if ((_e272 <= 0f) || (_e275 >= 1f)) {
                                {
                                    let _e279 = q;
                                    let _e280 = inradius;
                                    let _e281 = o_4;
                                    let _e282 = glt_triDist(_e279, _e280, _e281);
                                    let _e283 = glt_aa(_e282, glt_EDGE);
                                    m = _e283;
                                    let _e285 = t_2;
                                    if (_e285 <= 0f) {
                                        let _e288 = wFrom;
                                        let _e289 = m;
                                        wFrom = (_e288 + _e289);
                                    } else {
                                        let _e291 = wTo;
                                        let _e292 = m;
                                        wTo = (_e291 + _e292);
                                    }
                                    continue;
                                }
                            }
                            let _e294 = a0_;
                            a_2 = _e294;
                            let _e296 = a1_;
                            let _e297 = dir;
                            let _e300 = a_2;
                            let _e301 = dir;
                            if (abs(dot(_e296, _e297)) < abs(dot(_e300, _e301))) {
                                let _e305 = a1_;
                                a_2 = _e305;
                            }
                            let _e306 = a2_;
                            let _e307 = dir;
                            let _e310 = a_2;
                            let _e311 = dir;
                            if (abs(dot(_e306, _e307)) < abs(dot(_e310, _e311))) {
                                let _e315 = a2_;
                                a_2 = _e315;
                            }
                            let _e316 = a_2;
                            let _e319 = a_2;
                            b_2 = vec2<f32>(-(_e316.y), _e319.x);
                            let _e323 = b_2;
                            let _e324 = dir;
                            if (dot(_e323, _e324) > 0f) {
                                let _e328 = b_2;
                                b_2 = -(_e328);
                            }
                            let _e330 = t_2;
                            let _e331 = glt_easeInOut(_e330);
                            ang = (glt_PI * _e331);
                            let _e334 = ang;
                            ca = cos(_e334);
                            let _e337 = ang;
                            sa = sin(_e337);
                            let _e340 = side;
                            let _e342 = sa;
                            lift = ((glt_LIFT * _e340) * _e342);
                            let _e345 = q;
                            let _e346 = inradius;
                            let _e347 = o_4;
                            let _e348 = glt_triDist(_e345, _e346, _e347);
                            let _e349 = glt_aa(_e348, glt_EDGE);
                            mh = _e349;
                            let _e353 = t_2;
                            k2_ = smoothstep(0f, 0.2f, _e353);
                            let _e356 = wFrom;
                            let _e357 = mh;
                            let _e359 = k2_;
                            wFrom = (_e356 + (_e357 * (1f - _e359)));
                            let _e363 = wTo;
                            let _e364 = mh;
                            let _e365 = k2_;
                            wTo = (_e363 + (_e364 * _e365));
                            let _e368 = hole;
                            let _e369 = mh;
                            let _e370 = sa;
                            hole = max(_e368, (_e369 * _e370));
                            let _e373 = q;
                            let _e389 = lift;
                            sq = (_e373 + (vec2<f32>(-0.5f, 0.5625f) * _e389));
                            let _e395 = ca;
                            sk = (0.3f + (0.7f * abs(_e395)));
                            let _e400 = sq;
                            let _e401 = a_2;
                            let _e403 = a_2;
                            let _e405 = sq;
                            let _e406 = b_2;
                            let _e408 = sk;
                            let _e410 = b_2;
                            sp = ((dot(_e400, _e401) * _e403) + ((dot(_e405, _e406) / _e408) * _e410));
                            let _e414 = sp;
                            let _e415 = inradius;
                            let _e416 = o_4;
                            let _e417 = a_2;
                            let _e418 = b_2;
                            let _e419 = sk;
                            let _e420 = glt_triDistSqueezed(_e414, _e415, _e416, _e417, _e418, _e419);
                            sd = _e420;
                            let _e424 = lift;
                            blur = (0.004f + (0.3f * _e424));
                            let _e428 = shadow;
                            let _e430 = sa;
                            let _e433 = blur;
                            let _e435 = blur;
                            let _e436 = sd;
                            shadow = max(_e428, ((0.5f * _e430) * (1f - smoothstep(-(_e433), _e435, -(_e436)))));
                            let _e442 = q;
                            let _e443 = b_2;
                            qb = dot(_e442, _e443);
                            let _e446 = eye;
                            let _e447 = ca;
                            let _e449 = sa;
                            let _e450 = qb;
                            den = ((_e446 * _e447) + (_e449 * _e450));
                            let _e454 = den;
                            if (abs(_e454) < 0.000001f) {
                                continue;
                            }
                            let _e458 = eye;
                            let _e459 = lift;
                            let _e461 = ca;
                            let _e463 = den;
                            s = (((_e458 - _e459) * _e461) / _e463);
                            let _e466 = s;
                            if (_e466 <= 0f) {
                                continue;
                            }
                            let _e469 = eye;
                            let _e471 = s;
                            hz = (_e469 * (1f - _e471));
                            let _e475 = s;
                            let _e476 = q;
                            let _e477 = a_2;
                            alpha = (_e475 * dot(_e476, _e477));
                            let _e481 = s;
                            let _e482 = qb;
                            let _e484 = ca;
                            let _e486 = hz;
                            let _e487 = lift;
                            let _e489 = sa;
                            beta = (((_e481 * _e482) * _e484) + ((_e486 - _e487) * _e489));
                            let _e493 = alpha;
                            let _e494 = a_2;
                            let _e496 = beta;
                            let _e497 = b_2;
                            lp = ((_e493 * _e494) + (_e496 * _e497));
                            let _e501 = lp;
                            let _e502 = inradius;
                            let _e503 = o_4;
                            let _e504 = a_2;
                            let _e505 = b_2;
                            let _e506 = ca;
                            let _e510 = glt_triDistSqueezed(_e501, _e502, _e503, _e504, _e505, max(abs(_e506), 0.001f));
                            let _e511 = s;
                            d_2 = (_e510 / _e511);
                            let _e514 = d_2;
                            let _e515 = glt_aa(_e514, glt_EDGE);
                            m_1 = _e515;
                            let _e517 = m_1;
                            if (_e517 <= 0f) {
                                continue;
                            }
                            let _e520 = ca;
                            front = (_e520 > 0f);
                            let _e524 = front;
                            if _e524 {
                                {
                                    let _e525 = ctr;
                                    let _e526 = lp;
                                    let _e528 = frame;
                                    let _e530 = glt_mirror(((_e525 + _e526) / _e528));
                                    let _e531 = glt_getFromColor(_e530);
                                    col = _e531;
                                }
                            } else {
                                {
                                    let _e532 = ctr;
                                    let _e533 = alpha;
                                    let _e534 = a_2;
                                    let _e537 = beta;
                                    let _e538 = b_2;
                                    let _e541 = frame;
                                    let _e543 = glt_mirror((((_e532 + (_e533 * _e534)) - (_e537 * _e538)) / _e541));
                                    let _e544 = glt_getToColor(_e543);
                                    col = _e544;
                                }
                            }
                            let _e545 = sa;
                            let _e547 = b_2;
                            let _e548 = (-(_e545) * _e547);
                            let _e549 = ca;
                            let _e553 = front;
                            if _e553 {
                                local_3 = 1f;
                            } else {
                                local_3 = -1f;
                            }
                            let _e558 = local_3;
                            n = (vec3<f32>(_e548.x, _e548.y, _e549) * _e558);
                            let _e561 = n;
                            let _e562 = l;
                            let _e564 = l;
                            lit = (dot(_e561, _e562) / _e564.z);
                            let _e568 = col;
                            let _e570 = col;
                            let _e573 = sh;
                            let _e575 = lit;
                            let _e584 = sh;
                            let _e587 = lit;
                            let _e594 = (_e570.xyz * ((1f - ((_e573 * (1f - clamp(_e575, 0f, 1f))) * 0.65f)) + ((_e584 * 0.15f) * max((_e587 - 1f), 0f))));
                            col.x = _e594.x;
                            col.y = _e594.y;
                            col.z = _e594.z;
                            let _e601 = n;
                            let _e602 = hv;
                            spec = pow(max(dot(_e601, _e602), 0f), 60f);
                            let _e609 = col;
                            let _e611 = col;
                            let _e613 = sh;
                            let _e614 = sa;
                            let _e617 = spec;
                            let _e625 = d_2;
                            let _e631 = col;
                            let _e635 = (_e611.xyz + vec3((((_e613 * _e614) * ((0.45f * _e617) + (0.15f * (1f - smoothstep(0f, 0.0036000002f, _e625))))) * _e631.w)));
                            col.x = _e635.x;
                            col.y = _e635.y;
                            col.z = _e635.z;
                            let _e642 = hz;
                            let _e643 = z1_;
                            if (_e642 > _e643) {
                                {
                                    let _e645 = c1_;
                                    c2_ = _e645;
                                    let _e646 = m1_;
                                    m2_ = _e646;
                                    let _e647 = z1_;
                                    z2_ = _e647;
                                    let _e648 = col;
                                    c1_ = _e648;
                                    let _e649 = m_1;
                                    m1_ = _e649;
                                    let _e650 = hz;
                                    z1_ = _e650;
                                }
                            } else {
                                let _e651 = hz;
                                let _e652 = z2_;
                                if (_e651 > _e652) {
                                    {
                                        let _e654 = col;
                                        c2_ = _e654;
                                        let _e655 = m_1;
                                        m2_ = _e655;
                                        let _e656 = hz;
                                        z2_ = _e656;
                                    }
                                }
                            }
                        }
                        continuing {
                            let _e181 = k_2;
                            k_2 = (_e181 + 1i);
                        }
                    }
                }
                continuing {
                    let _e172 = i;
                    i = (_e172 + 1i);
                }
            }
        }
        continuing {
            let _e162 = j;
            j = (_e162 + 1i);
        }
    }
    let _e657 = uv_1;
    let _e658 = glt_getFromColor(_e657);
    let _e659 = uv_1;
    let _e660 = glt_getToColor(_e659);
    let _e661 = wTo;
    let _e662 = wFrom;
    let _e663 = wTo;
    color = mix(_e658, _e660, vec4((_e661 / max((_e662 + _e663), 0.000001f))));
    let _e671 = color;
    let _e673 = color;
    let _e676 = sh;
    let _e677 = shadow;
    let _e679 = hole;
    let _e687 = (_e673.xyz * (1f - (_e676 * clamp(max(_e677, (0.8f * _e679)), 0f, 1f))));
    color.x = _e687.x;
    color.y = _e687.y;
    color.z = _e687.z;
    let _e694 = color;
    let _e695 = c2_;
    let _e696 = m2_;
    color = mix(_e694, _e695, vec4(_e696));
    let _e699 = color;
    let _e700 = c1_;
    let _e701 = m1_;
    color = mix(_e699, _e700, vec4(_e701));
    let _e704 = color;
    return _e704;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
