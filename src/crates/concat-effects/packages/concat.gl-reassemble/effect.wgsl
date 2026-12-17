// SPDX-License-Identifier: MIT
// Reassemble from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_rows: i32 = 4i;

const glt_depth: f32 = 0.8f;

const glt_spread: f32 = 0.05f;

const glt_backColor: vec4<f32> = vec4<f32>(0.04f, 0.04f, 0.05f, 1f);

const glt_PI: f32 = 3.1415927f;

const glt_EYE: f32 = 2.5f;

const glt_EDGE: f32 = 0.0015f;

const glt_CRACK: f32 = 0.005f;

const glt_START: f32 = 0.03f;

const glt_DELAY: f32 = 0.08f;

const glt_FLIGHT: f32 = 0.86f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash3_(p_4: vec2<f32>) -> vec3<f32> {
    var p_5: vec2<f32>;
    var q: vec3<f32>;

    p_5 = p_4;
    let _e16 = p_5;
    q = fract((vec3<f32>(_e16.xyx) * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e26 = q;
    let _e27 = q;
    let _e28 = q;
    q = (_e26 + vec3(dot(_e27, (_e28.yxz + vec3(33.33f)))));
    let _e36 = q;
    let _e38 = q;
    let _e41 = q;
    return fract(((_e36.xxy + _e38.yzz) * _e41.zyx));
}

fn glt_seed(g: vec2<f32>, size: f32) -> vec2<f32> {
    var g_1: vec2<f32>;
    var size_1: f32;

    g_1 = g;
    size_1 = size;
    let _e18 = g_1;
    let _e23 = g_1;
    let _e24 = glt_hash3_(_e23);
    let _e31 = size_1;
    return (((_e18 + vec2(0.5f)) + (0.7f * (_e24.xy - vec2(0.5f)))) * _e31);
}

fn glt_shardDist(q_1: vec2<f32>, g_2: vec2<f32>, size_2: f32) -> f32 {
    var q_2: vec2<f32>;
    var g_3: vec2<f32>;
    var size_3: f32;
    var sj: vec2<f32>;
    var d: f32 = 1000000000f;
    var y: i32 = -1i;
    var x: i32;
    var sk: vec2<f32>;
    var dir: vec2<f32>;

    q_2 = q_1;
    g_3 = g_2;
    size_3 = size_2;
    let _e20 = g_3;
    let _e21 = size_3;
    let _e22 = glt_seed(_e20, _e21);
    sj = _e22;
    loop {
        let _e29 = y;
        if !((_e29 <= 1i)) {
            break;
        }
        {
            x = -1i;
            loop {
                let _e39 = x;
                if !((_e39 <= 1i)) {
                    break;
                }
                {
                    let _e46 = x;
                    let _e49 = y;
                    if ((_e46 == 0i) && (_e49 == 0i)) {
                        continue;
                    }
                    let _e53 = g_3;
                    let _e54 = x;
                    let _e56 = y;
                    let _e60 = size_3;
                    let _e61 = glt_seed((_e53 + vec2<f32>(f32(_e54), f32(_e56))), _e60);
                    sk = _e61;
                    let _e63 = sk;
                    let _e64 = sj;
                    dir = (_e63 - _e64);
                    let _e67 = d;
                    let _e69 = sj;
                    let _e70 = sk;
                    let _e73 = q_2;
                    let _e75 = dir;
                    let _e77 = dir;
                    d = min(_e67, (dot(((0.5f * (_e69 + _e70)) - _e73), _e75) / length(_e77)));
                }
                continuing {
                    let _e43 = x;
                    x = (_e43 + 1i);
                }
            }
        }
        continuing {
            let _e33 = y;
            y = (_e33 + 1i);
        }
    }
    let _e81 = d;
    return _e81;
}

fn glt_ease(t: f32) -> f32 {
    var t_1: f32;

    t_1 = t;
    let _e16 = t_1;
    let _e17 = t_1;
    let _e21 = t_1;
    return ((_e16 * _e17) * (3f - (2f * _e21)));
}

fn glt_burst(t_2: f32) -> f32 {
    var t_3: f32;
    var u: f32;
    var v: f32;
    var local: f32;

    t_3 = t_2;
    let _e16 = t_3;
    u = clamp((_e16 / 0.4f), 0f, 1f);
    let _e23 = t_3;
    v = clamp(((_e23 - 0.4f) / 0.6f), 0f, 1f);
    let _e32 = t_3;
    if (_e32 < 0.4f) {
        let _e37 = u;
        let _e40 = u;
        local = (1f - ((1f - _e37) * (1f - _e40)));
    } else {
        let _e45 = v;
        let _e46 = glt_ease(_e45);
        local = (1f - _e46);
    }
    let _e49 = local;
    return _e49;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var aspect: vec2<f32>;
    var x_1: vec2<f32>;
    var size_4: f32 = 0.25f;
    var E: f32 = 0.05f;
    var Z: f32 = 0.8f;
    var p_6: f32;
    var L: vec3<f32> = vec3<f32>(-0.3668126f, 0.44832653f, 0.8151391f);
    var H: vec3<f32>;
    var eye: vec3<f32> = vec3<f32>(0f, 0f, 2.5f);
    var dir_1: vec3<f32>;
    var act: f32;
    var b0_: f32;
    var x0_: vec2<f32>;
    var cell0_: vec2<f32>;
    var z1_: f32 = 1000000000f;
    var z2_: f32 = 1000000000f;
    var q1_: vec2<f32>;
    var q2_: vec2<f32>;
    var f1_: f32 = 1f;
    var f2_: f32 = 1f;
    var m1_: f32 = 0f;
    var m2_: f32 = 0f;
    var s1_: f32 = 1f;
    var s2_: f32 = 1f;
    var r1_: f32 = 0f;
    var r2_: f32 = 0f;
    var j: i32 = -1i;
    var i: i32;
    var g_4: vec2<f32>;
    var h: vec3<f32>;
    var t_4: f32;
    var b: f32;
    var th: f32;
    var ct: f32;
    var st: f32;
    var phi: f32;
    var rz: f32;
    var a0_: vec2<f32>;
    var p0_: vec2<f32>;
    var a: vec3<f32>;
    var w: vec3<f32>;
    var c: vec2<f32>;
    var center: vec3<f32>;
    var nrm: vec3<f32>;
    var den: f32;
    var lam: f32;
    var hit: vec3<f32>;
    var u_1: f32;
    var v_1: f32;
    var local_1: f32;
    var front: f32;
    var q_3: vec2<f32>;
    var k: f32;
    var e: f32;
    var box: vec2<f32>;
    var m: f32;
    var zk: f32;
    var n: vec3<f32>;
    var lit: f32;
    var glint: f32;
    var lock: f32;
    var rim: f32;
    var col: vec4<f32> = glt_backColor;
    var src: vec2<f32>;
    var local_2: vec4<f32>;
    var img: vec4<f32>;
    var src_1: vec2<f32>;
    var local_3: vec4<f32>;
    var img_1: vec4<f32>;

    uv_1 = uv;
    let _e16 = glt_ratio;
    aspect = vec2<f32>(_e16, 1f);
    let _e20 = uv_1;
    let _e24 = aspect;
    x_1 = ((_e20 - vec2(0.5f)) * _e24);
    let _e45 = glt_progress;
    p_6 = clamp(_e45, 0f, 1f);
    let _e61 = L;
    H = normalize((_e61 + vec3<f32>(0f, 0f, 1f)));
    let _e74 = x_1;
    dir_1 = vec3<f32>(_e74.x, _e74.y, -2.5f);
    let _e85 = p_6;
    let _e92 = p_6;
    act = (smoothstep(0f, 0.11f, _e85) * (1f - smoothstep(0.89f, 1f, _e92)));
    let _e97 = p_6;
    let _e107 = glt_burst(clamp((((_e97 - glt_START) - 0.04f) / glt_FLIGHT), 0f, 1f));
    b0_ = _e107;
    let _e109 = x_1;
    let _e111 = Z;
    let _e113 = b0_;
    let _e121 = E;
    let _e122 = b0_;
    x0_ = (((_e109 * (glt_EYE - ((0.75f * _e111) * _e113))) / vec2(2.5f)) / vec2((1f + (_e121 * _e122))));
    let _e128 = x0_;
    let _e129 = size_4;
    cell0_ = floor((_e128 / vec2(_e129)));
    let _e138 = x_1;
    q1_ = _e138;
    let _e140 = x_1;
    q2_ = _e140;
    loop {
        let _e161 = j;
        if !((_e161 <= 1i)) {
            break;
        }
        {
            i = -1i;
            loop {
                let _e171 = i;
                if !((_e171 <= 1i)) {
                    break;
                }
                {
                    let _e178 = cell0_;
                    let _e179 = i;
                    let _e181 = j;
                    g_4 = (_e178 + vec2<f32>(f32(_e179), f32(_e181)));
                    let _e186 = g_4;
                    let _e190 = glt_hash3_((_e186 + vec2(17f)));
                    h = _e190;
                    let _e192 = p_6;
                    let _e194 = h;
                    t_4 = clamp((((_e192 - glt_START) - (glt_DELAY * _e194.x)) / glt_FLIGHT), 0f, 1f);
                    let _e203 = t_4;
                    let _e204 = glt_burst(_e203);
                    b = _e204;
                    let _e206 = t_4;
                    let _e210 = h;
                    let _e219 = glt_ease(clamp((((_e206 - 0.1f) - (0.48f * _e210.z)) / 0.24f), 0f, 1f));
                    th = (glt_PI * _e219);
                    let _e222 = th;
                    ct = cos(_e222);
                    let _e225 = th;
                    st = sin(_e225);
                    let _e228 = h;
                    phi = (glt_PI * _e228.y);
                    let _e233 = h;
                    let _e238 = b;
                    rz = ((0.5f * (_e233.z - 0.5f)) * _e238);
                    let _e241 = phi;
                    let _e243 = phi;
                    a0_ = vec2<f32>(cos(_e241), sin(_e243));
                    let _e247 = a0_;
                    let _e250 = a0_;
                    p0_ = vec2<f32>(-(_e247.y), _e250.x);
                    let _e254 = phi;
                    let _e255 = rz;
                    let _e258 = phi;
                    let _e259 = rz;
                    a = vec3<f32>(cos((_e254 + _e255)), sin((_e258 + _e259)), 0f);
                    let _e265 = a;
                    let _e268 = a;
                    let _e272 = ct;
                    let _e276 = st;
                    w = ((vec3<f32>(-(_e265.y), _e268.x, 0f) * _e272) + vec3<f32>(0f, 0f, _e276));
                    let _e280 = g_4;
                    let _e281 = size_4;
                    let _e282 = glt_seed(_e280, _e281);
                    c = _e282;
                    let _e284 = c;
                    let _e286 = E;
                    let _e287 = b;
                    let _e290 = (_e284 * (1f + (_e286 * _e287)));
                    let _e291 = Z;
                    let _e292 = b;
                    let _e296 = h;
                    center = vec3<f32>(_e290.x, _e290.y, ((_e291 * _e292) * (0.5f + (0.5f * _e296.x))));
                    let _e305 = a;
                    let _e306 = w;
                    nrm = cross(_e305, _e306);
                    let _e309 = dir_1;
                    let _e310 = nrm;
                    den = dot(_e309, _e310);
                    let _e313 = den;
                    if (abs(_e313) < 0.000001f) {
                        continue;
                    }
                    let _e317 = center;
                    let _e318 = eye;
                    let _e320 = nrm;
                    let _e322 = den;
                    lam = (dot((_e317 - _e318), _e320) / _e322);
                    let _e325 = lam;
                    if (_e325 <= 0f) {
                        continue;
                    }
                    let _e328 = eye;
                    let _e329 = lam;
                    let _e330 = dir_1;
                    let _e333 = center;
                    hit = ((_e328 + (_e329 * _e330)) - _e333);
                    let _e336 = hit;
                    let _e337 = a;
                    u_1 = dot(_e336, _e337);
                    let _e340 = hit;
                    let _e341 = w;
                    v_1 = dot(_e340, _e341);
                    let _e344 = den;
                    if (_e344 < 0f) {
                        local_1 = 1f;
                    } else {
                        local_1 = -1f;
                    }
                    let _e351 = local_1;
                    front = _e351;
                    let _e353 = c;
                    let _e354 = u_1;
                    let _e355 = a0_;
                    let _e358 = front;
                    let _e359 = v_1;
                    let _e361 = p0_;
                    q_3 = ((_e353 + (_e354 * _e355)) + ((_e358 * _e359) * _e361));
                    let _e365 = center;
                    k = (glt_EYE / (glt_EYE - _e365.z));
                    let _e370 = q_3;
                    let _e371 = g_4;
                    let _e372 = size_4;
                    let _e373 = glt_shardDist(_e370, _e371, _e372);
                    let _e374 = act;
                    e = (_e373 - (glt_CRACK * _e374));
                    let _e379 = aspect;
                    let _e381 = q_3;
                    box = ((0.5f * _e379) - abs(_e381));
                    let _e385 = e;
                    let _e386 = box;
                    let _e388 = box;
                    let _e392 = k;
                    let _e395 = ct;
                    let _e399 = b;
                    let _e410 = act;
                    e = (((min(_e385, min(_e386.x, _e388.y)) * _e392) * mix(1f, max(abs(_e395), 0.2f), min((_e399 * 8f), 1f))) + (0.006f * (1f - _e410)));
                    let _e414 = e;
                    m = clamp(((_e414 / 0.003f) + 0.5f), 0f, 1f);
                    let _e425 = lam;
                    let _e427 = m;
                    zk = (_e425 - (0.001f * _e427));
                    let _e431 = m;
                    let _e434 = zk;
                    let _e435 = z2_;
                    if ((_e431 <= 0f) || (_e434 >= _e435)) {
                        continue;
                    }
                    let _e438 = nrm;
                    let _e439 = front;
                    n = (_e438 * _e439);
                    let _e444 = n;
                    let _e445 = L;
                    let _e447 = L;
                    lit = mix(0.45f, 1f, clamp((dot(_e444, _e445) / _e447.z), 0f, 1f));
                    let _e456 = b;
                    let _e462 = n;
                    let _e463 = H;
                    glint = ((0.2f * min((_e456 * 4f), 1f)) * pow(max(dot(_e462, _e463), 0f), 24f));
                    let _e471 = t_4;
                    lock = sin((glt_PI * clamp(((_e471 - 0.86f) / 0.14f), 0f, 1f)));
                    let _e483 = act;
                    let _e485 = b;
                    let _e492 = lock;
                    let _e498 = e;
                    rim = ((((0.3f * _e483) * min((_e485 * 4f), 1f)) + (0.35f * _e492)) * (1f - smoothstep(0f, 0.006f, _e498)));
                    let _e503 = zk;
                    let _e504 = z1_;
                    if (_e503 < _e504) {
                        {
                            let _e506 = z1_;
                            z2_ = _e506;
                            let _e507 = q1_;
                            q2_ = _e507;
                            let _e508 = f1_;
                            f2_ = _e508;
                            let _e509 = m1_;
                            m2_ = _e509;
                            let _e510 = s1_;
                            s2_ = _e510;
                            let _e511 = r1_;
                            r2_ = _e511;
                            let _e512 = zk;
                            z1_ = _e512;
                            let _e513 = q_3;
                            q1_ = _e513;
                            let _e514 = front;
                            f1_ = _e514;
                            let _e515 = m;
                            m1_ = _e515;
                            let _e516 = lit;
                            let _e517 = glint;
                            s1_ = (_e516 + _e517);
                            let _e519 = rim;
                            r1_ = _e519;
                        }
                    } else {
                        {
                            let _e520 = zk;
                            z2_ = _e520;
                            let _e521 = q_3;
                            q2_ = _e521;
                            let _e522 = front;
                            f2_ = _e522;
                            let _e523 = m;
                            m2_ = _e523;
                            let _e524 = lit;
                            let _e525 = glint;
                            s2_ = (_e524 + _e525);
                            let _e527 = rim;
                            r2_ = _e527;
                        }
                    }
                }
                continuing {
                    let _e175 = i;
                    i = (_e175 + 1i);
                }
            }
        }
        continuing {
            let _e165 = j;
            j = (_e165 + 1i);
        }
    }
    let _e529 = m2_;
    if (_e529 > 0f) {
        {
            let _e532 = q2_;
            let _e533 = aspect;
            src = ((_e532 / _e533) + vec2(0.5f));
            let _e539 = f2_;
            if (_e539 > 0f) {
                let _e542 = src;
                let _e543 = glt_getFromColor(_e542);
                local_2 = _e543;
            } else {
                let _e544 = src;
                let _e545 = glt_getToColor(_e544);
                local_2 = _e545;
            }
            let _e547 = local_2;
            img = _e547;
            let _e549 = img;
            let _e551 = img;
            let _e553 = s2_;
            let _e555 = img;
            let _e559 = img;
            let _e562 = r2_;
            let _e564 = mix(min((_e551.xyz * _e553), vec3(_e555.w)), vec3(_e559.w), vec3(_e562));
            img.x = _e564.x;
            img.y = _e564.y;
            img.z = _e564.z;
            let _e571 = col;
            let _e572 = img;
            let _e573 = m2_;
            col = mix(_e571, _e572, vec4(_e573));
        }
    }
    let _e576 = m1_;
    if (_e576 > 0f) {
        {
            let _e579 = q1_;
            let _e580 = aspect;
            src_1 = ((_e579 / _e580) + vec2(0.5f));
            let _e586 = f1_;
            if (_e586 > 0f) {
                let _e589 = src_1;
                let _e590 = glt_getFromColor(_e589);
                local_3 = _e590;
            } else {
                let _e591 = src_1;
                let _e592 = glt_getToColor(_e591);
                local_3 = _e592;
            }
            let _e594 = local_3;
            img_1 = _e594;
            let _e596 = img_1;
            let _e598 = img_1;
            let _e600 = s1_;
            let _e602 = img_1;
            let _e606 = img_1;
            let _e609 = r1_;
            let _e611 = mix(min((_e598.xyz * _e600), vec3(_e602.w)), vec3(_e606.w), vec3(_e609));
            img_1.x = _e611.x;
            img_1.y = _e611.y;
            img_1.z = _e611.z;
            let _e618 = col;
            let _e619 = img_1;
            let _e620 = m1_;
            col = mix(_e618, _e619, vec4(_e620));
        }
    }
    let _e623 = col;
    return _e623;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
