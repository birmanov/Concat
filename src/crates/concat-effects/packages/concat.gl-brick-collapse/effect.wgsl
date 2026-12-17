// SPDX-License-Identifier: MIT
// BrickCollapse from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_rows: i32 = 7i;

const glt_origin: f32 = 0.5f;

const glt_shading: f32 = 0.6f;

const glt_G: f32 = 14f;

const glt_PULL: f32 = 0.16f;

const glt_EDGE: f32 = 0.0012f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var q: vec3<f32>;

    p_5 = p_4;
    let _e11 = p_5;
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

fn glt_rot(a: f32) -> mat2x2<f32> {
    var a_1: f32;
    var c: f32;
    var s: f32;

    a_1 = a;
    let _e11 = a_1;
    c = cos(_e11);
    let _e14 = a_1;
    s = sin(_e14);
    let _e17 = c;
    let _e18 = s;
    let _e20 = s;
    let _e21 = c;
    return mat2x2<f32>(vec2<f32>(_e17, -(_e18)), vec2<f32>(_e20, _e21));
}

fn glt_courseOffset(r: f32, bw: f32) -> f32 {
    var r_1: f32;
    var bw_1: f32;

    r_1 = r;
    bw_1 = bw;
    let _e13 = r_1;
    let _e21 = bw_1;
    return (((_e13 - (floor((_e13 / 2f)) * 2f)) * 0.5f) * _e21);
}

fn glt_fallStart(r_2: f32, i: f32, bh: f32, bw_2: f32, x0_: f32, reach: f32) -> f32 {
    var r_3: f32;
    var i_1: f32;
    var bh_1: f32;
    var bw_3: f32;
    var x0_1: f32;
    var reach_1: f32;
    var d: f32;
    var v: f32;
    var far: f32;
    var deadline: f32;
    var excess: f32;
    var jitter: f32;

    r_3 = r_2;
    i_1 = i;
    bh_1 = bh;
    bw_3 = bw_2;
    x0_1 = x0_;
    reach_1 = reach;
    let _e21 = i_1;
    let _e24 = bw_3;
    let _e26 = r_3;
    let _e27 = bw_3;
    let _e28 = glt_courseOffset(_e26, _e27);
    let _e30 = x0_1;
    d = abs(((((_e21 + 0.5f) * _e24) + _e28) - _e30));
    let _e34 = r_3;
    let _e37 = d;
    let _e39 = bw_3;
    if ((_e34 < 0.5f) && (_e37 < (0.5f * _e39))) {
        return -1f;
    }
    let _e46 = bw_3;
    let _e49 = r_3;
    let _e51 = bh_1;
    let _e53 = glt_ratio;
    v = ((0.5f * _e46) + (((0.3f * _e49) * _e51) * min(_e53, 1f)));
    let _e59 = reach_1;
    let _e60 = v;
    let _e62 = bw_3;
    far = max((_e59 - _e60), _e62);
    let _e66 = r_3;
    let _e69 = bh_1;
    deadline = (0.95f - sqrt((((_e66 + 3f) * _e69) / glt_G)));
    let _e75 = d;
    let _e76 = v;
    excess = max((_e75 - _e76), 0f);
    let _e82 = i_1;
    let _e83 = r_3;
    let _e88 = glt_hash((vec2<f32>(_e82, _e83) + vec2(3.7f)));
    let _e93 = excess;
    jitter = ((0.05f * (_e88 - 0.5f)) * step(0.001f, _e93));
    let _e100 = r_3;
    let _e101 = bh_1;
    let _e106 = deadline;
    let _e107 = excess;
    let _e108 = far;
    let _e110 = jitter;
    return mix((0.111999996f + ((_e100 * _e101) * 0.2f)), _e106, clamp(((_e107 / _e108) + _e110), 0f, 1f));
}

fn glt_rectCover(q_1: vec2<f32>, halfSize: vec2<f32>, soft: f32) -> f32 {
    var q_2: vec2<f32>;
    var halfSize_1: vec2<f32>;
    var soft_1: f32;
    var d_1: vec2<f32>;

    q_2 = q_1;
    halfSize_1 = halfSize;
    soft_1 = soft;
    let _e15 = halfSize_1;
    let _e16 = q_2;
    d_1 = (_e15 - abs(_e16));
    let _e20 = d_1;
    let _e22 = d_1;
    let _e25 = soft_1;
    return clamp(((min(_e20.x, _e22.y) / _e25) + 0.5f), 0f, 1f);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var bh_2: f32;
    var bw_4: f32;
    var hs: vec2<f32>;
    var P: vec2<f32>;
    var x0_2: f32;
    var reach_2: f32;
    var k: f32 = 0.6f;
    var appear: f32;
    var ao: f32 = 0f;
    var shadow: f32 = 0f;
    var wall: vec4<f32> = vec4(0f);
    var wallCov: f32 = 0f;
    var fall: vec4<f32> = vec4(0f);
    var fallCov: f32 = 0f;
    var fallGrow: f32 = 0f;
    var j: i32 = 0i;
    var r_4: f32;
    var off: f32;
    var n: i32;
    var i_2: f32;
    var t0_: f32;
    var home: vec2<f32>;
    var q_3: vec2<f32>;
    var s_1: f32;
    var grow: f32;
    var shadowOffset: vec2<f32>;
    var spin: f32;
    var drift: f32;
    var m: mat2x2<f32>;
    var falling: f32;
    var moving: f32;
    var e: f32;
    var soft_2: f32;
    var src: vec2<f32>;
    var local: vec2<f32>;
    var b: vec4<f32>;
    var inFrame: vec2<f32>;
    var l: vec2<f32>;
    var lit: f32;
    var joint: f32;
    var a_2: f32;
    var nc: f32;
    var w: f32;
    var c_1: vec4<f32>;

    uv_1 = uv;
    let _e11 = glt_ratio;
    bh_2 = (min(_e11, 1f) / 7f);
    let _e22 = bh_2;
    bw_4 = (2.1f * _e22);
    let _e26 = bw_4;
    let _e29 = bh_2;
    hs = vec2<f32>((0.5f * _e26), (0.5f * _e29));
    let _e33 = uv_1;
    let _e35 = glt_ratio;
    let _e37 = uv_1;
    P = vec2<f32>((_e33.x * _e35), _e37.y);
    let _e45 = glt_ratio;
    let _e47 = bw_4;
    let _e51 = glt_ratio;
    let _e52 = bw_4;
    let _e62 = bw_4;
    x0_2 = ((clamp(floor(((0.5f * _e45) / _e47)), 0f, max(floor(((_e51 / _e52) - 0.5f)), 0f)) + 0.5f) * _e62);
    let _e65 = x0_2;
    let _e66 = glt_ratio;
    let _e67 = x0_2;
    reach_2 = max(_e65, (_e66 - _e67));
    let _e78 = glt_progress;
    appear = smoothstep(0f, 0.06f, _e78);
    loop {
        let _e99 = j;
        if !((_e99 < 48i)) {
            break;
        }
        {
            let _e106 = j;
            r_4 = f32(_e106);
            let _e109 = r_4;
            let _e110 = bh_2;
            if ((_e109 * _e110) >= 1f) {
                break;
            }
            let _e114 = P;
            let _e116 = r_4;
            let _e119 = bh_2;
            let _e122 = bw_4;
            if ((_e114.y - ((_e116 + 0.5f) * _e119)) > _e122) {
                continue;
            }
            let _e124 = r_4;
            let _e125 = bw_4;
            let _e126 = glt_courseOffset(_e124, _e125);
            off = _e126;
            n = -1i;
            loop {
                let _e131 = n;
                if !((_e131 < 2i)) {
                    break;
                }
                {
                    let _e138 = P;
                    let _e140 = off;
                    let _e142 = bw_4;
                    let _e145 = n;
                    i_2 = (floor(((_e138.x - _e140) / _e142)) + f32(_e145));
                    let _e149 = r_4;
                    let _e150 = i_2;
                    let _e151 = bh_2;
                    let _e152 = bw_4;
                    let _e153 = x0_2;
                    let _e154 = reach_2;
                    let _e155 = glt_fallStart(_e149, _e150, _e151, _e152, _e153, _e154);
                    t0_ = _e155;
                    let _e157 = i_2;
                    let _e160 = bw_4;
                    let _e162 = off;
                    let _e164 = r_4;
                    let _e167 = bh_2;
                    home = vec2<f32>((((_e157 + 0.5f) * _e160) + _e162), ((_e164 + 0.5f) * _e167));
                    grow = 1f;
                    shadowOffset = vec2(0f);
                    let _e178 = t0_;
                    if (_e178 < 0f) {
                        {
                            let _e181 = glt_progress;
                            s_1 = clamp((_e181 / glt_PULL), 0f, 1f);
                            let _e186 = P;
                            let _e187 = home;
                            let _e191 = bh_2;
                            let _e193 = s_1;
                            let _e195 = s_1;
                            q_3 = ((_e186 - _e187) + vec2<f32>(0f, (((1.1f * _e191) * _e193) * _e195)));
                        }
                    } else {
                        {
                            let _e199 = glt_progress;
                            let _e200 = t0_;
                            s_1 = max((_e199 - _e200), 0f);
                            let _e204 = i_2;
                            let _e205 = r_4;
                            let _e210 = glt_hash((vec2<f32>(_e204, _e205) + vec2(1.3f)));
                            let _e216 = s_1;
                            let _e218 = s_1;
                            spin = (((((_e210 - 0.5f) * 2.2f) * glt_G) * _e216) * _e218);
                            let _e221 = x0_2;
                            let _e222 = home;
                            let _e229 = s_1;
                            let _e231 = s_1;
                            let _e233 = bh_2;
                            drift = (((((sign((_e221 - _e222.x)) * 0.25f) * glt_G) * _e229) * _e231) * _e233);
                            let _e238 = s_1;
                            grow = (1f + (0.7f * _e238));
                            let _e241 = spin;
                            let _e242 = glt_rot(_e241);
                            m = _e242;
                            let _e244 = m;
                            let _e245 = P;
                            let _e246 = home;
                            let _e248 = drift;
                            let _e251 = s_1;
                            let _e253 = s_1;
                            let _e258 = grow;
                            q_3 = ((_e244 * ((_e245 - _e246) - vec2<f32>(_e248, ((-14f * _e251) * _e253)))) / vec2(_e258));
                            let _e261 = m;
                            let _e267 = bh_2;
                            let _e270 = s_1;
                            let _e275 = grow;
                            shadowOffset = ((((_e261 * vec2<f32>(0.25f, -0.45f)) * _e267) * min((4f * _e270), 1f)) / vec2(_e275));
                        }
                    }
                    let _e279 = s_1;
                    falling = step(0.0001f, _e279);
                    let _e284 = s_1;
                    moving = smoothstep(0f, 0.05f, _e284);
                    let _e287 = hs;
                    let _e289 = q_3;
                    let _e293 = hs;
                    let _e295 = q_3;
                    e = min((_e287.x - abs(_e289.x)), (_e293.y - abs(_e295.y)));
                    let _e301 = falling;
                    if (_e301 > 0f) {
                        {
                            let _e305 = bh_2;
                            let _e308 = s_1;
                            soft_2 = (((0.15f * _e305) * min((4f * _e308), 1f)) + glt_EDGE);
                            let _e315 = shadow;
                            let _e316 = q_3;
                            let _e317 = shadowOffset;
                            let _e319 = hs;
                            let _e320 = soft_2;
                            let _e321 = grow;
                            let _e323 = glt_rectCover((_e316 - _e317), _e319, (_e320 / _e321));
                            let _e325 = s_1;
                            shadow = max(_e315, (_e323 * min((8f * _e325), 1f)));
                        }
                    }
                    let _e331 = e;
                    let _e337 = moving;
                    let _e339 = grow;
                    if (_e331 < (-0.0001f - ((0.0006f * _e337) / _e339))) {
                        {
                            let _e343 = ao;
                            let _e344 = e;
                            let _e346 = bh_2;
                            let _e350 = appear;
                            let _e353 = moving;
                            ao = max(_e343, ((exp((_e344 / (0.25f * _e346))) * _e350) * (1f - _e353)));
                            continue;
                        }
                    }
                    let _e357 = home;
                    let _e358 = q_3;
                    src = (_e357 + _e358);
                    let _e361 = falling;
                    if (_e361 > 0f) {
                        let _e364 = src;
                        let _e366 = glt_ratio;
                        let _e368 = src;
                        local = vec2<f32>((_e364.x / _e366), _e368.y);
                    } else {
                        let _e371 = uv_1;
                        local = _e371;
                    }
                    let _e373 = local;
                    let _e374 = glt_getFromColor(_e373);
                    b = _e374;
                    let _e376 = src;
                    let _e377 = glt_ratio;
                    let _e380 = src;
                    let _e383 = grow;
                    inFrame = clamp((((min(_e376, (vec2<f32>(_e377, 1f) - _e380)) * _e383) / vec2(0.0012f)) + vec2(1f)), vec2(0f), vec2(1f));
                    let _e397 = q_3;
                    let _e398 = bw_4;
                    let _e399 = bh_2;
                    l = ((_e397 / vec2<f32>(_e398, _e399)) + vec2(0.5f));
                    let _e406 = s_1;
                    lit = min((_e406 * 8f), 1f);
                    let _e416 = lit;
                    let _e419 = e;
                    joint = (1f - smoothstep(0f, (0.004f + (0.004f * _e416)), _e419));
                    let _e423 = b;
                    let _e425 = b;
                    let _e429 = k;
                    let _e431 = joint;
                    let _e433 = appear;
                    let _e436 = (_e425.xyz * (1f - (((0.45f * _e429) * _e431) * _e433)));
                    b.x = _e436.x;
                    b.y = _e436.y;
                    b.z = _e436.z;
                    let _e443 = b;
                    let _e445 = b;
                    let _e449 = k;
                    let _e451 = lit;
                    let _e453 = l;
                    let _e455 = l;
                    let _e460 = (_e445.xyz * (1f + (((0.25f * _e449) * _e451) * (_e453.y - _e455.x))));
                    b.x = _e460.x;
                    b.y = _e460.y;
                    b.z = _e460.z;
                    let _e467 = b;
                    let _e469 = b;
                    let _e473 = k;
                    let _e475 = falling;
                    let _e477 = s_1;
                    let _e484 = l;
                    let _e489 = (_e469.xyz * (1f - ((((0.35f * _e473) * _e475) * min((_e477 * 4f), 1f)) * (1f - _e484.y))));
                    b.x = _e489.x;
                    b.y = _e489.y;
                    b.z = _e489.z;
                    let _e496 = falling;
                    if (_e496 > 0f) {
                        {
                            let _e500 = e;
                            let _e501 = grow;
                            let _e509 = moving;
                            let _e511 = inFrame;
                            let _e514 = inFrame;
                            a_2 = ((mix(1f, clamp((((_e500 * _e501) / glt_EDGE) + 0.5f), 0f, 1f), _e509) * _e511.x) * _e514.y);
                            let _e518 = grow;
                            let _e519 = fallGrow;
                            if (_e518 > _e519) {
                                {
                                    let _e521 = a_2;
                                    let _e522 = fallCov;
                                    let _e524 = a_2;
                                    nc = (_e521 + (_e522 * (1f - _e524)));
                                    let _e529 = nc;
                                    if (_e529 > 0f) {
                                        let _e532 = fall;
                                        let _e533 = b;
                                        let _e534 = a_2;
                                        let _e535 = nc;
                                        fall = mix(_e532, _e533, vec4((_e534 / _e535)));
                                    }
                                    let _e539 = nc;
                                    fallCov = _e539;
                                    let _e540 = grow;
                                    fallGrow = _e540;
                                }
                            } else {
                                {
                                    let _e541 = a_2;
                                    let _e543 = fallCov;
                                    w = (_e541 * (1f - _e543));
                                    let _e547 = fallCov;
                                    let _e548 = w;
                                    fallCov = (_e547 + _e548);
                                    let _e550 = w;
                                    if (_e550 > 0f) {
                                        let _e553 = fall;
                                        let _e554 = b;
                                        let _e555 = w;
                                        let _e556 = fallCov;
                                        fall = mix(_e553, _e554, vec4((_e555 / _e556)));
                                    }
                                }
                            }
                        }
                    } else {
                        {
                            let _e560 = b;
                            wall = _e560;
                            wallCov = 1f;
                        }
                    }
                }
                continuing {
                    let _e135 = n;
                    n = (_e135 + 1i);
                }
            }
        }
        continuing {
            let _e103 = j;
            j = (_e103 + 1i);
        }
    }
    let _e562 = uv_1;
    let _e563 = glt_getToColor(_e562);
    c_1 = _e563;
    let _e565 = c_1;
    let _e567 = c_1;
    let _e571 = k;
    let _e573 = ao;
    let _e576 = (_e567.xyz * (1f - ((0.55f * _e571) * _e573)));
    c_1.x = _e576.x;
    c_1.y = _e576.y;
    c_1.z = _e576.z;
    let _e583 = c_1;
    let _e584 = wall;
    let _e585 = wallCov;
    c_1 = mix(_e583, _e584, vec4(_e585));
    let _e588 = c_1;
    let _e590 = c_1;
    let _e594 = k;
    let _e596 = shadow;
    let _e599 = (_e590.xyz * (1f - ((0.45f * _e594) * _e596)));
    c_1.x = _e599.x;
    c_1.y = _e599.y;
    c_1.z = _e599.z;
    let _e606 = c_1;
    let _e607 = fall;
    let _e608 = fallCov;
    return mix(_e606, _e607, vec4(_e608));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
