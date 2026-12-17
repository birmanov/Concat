// SPDX-License-Identifier: MIT
// CorePunch from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_thickness: f32 = 0.35f;

const glt_shading: f32 = 0.7f;

const glt_N: i32 = 4i;

const glt_EYE: f32 = 2.2f;

const glt_SCORE: f32 = 0.25f;

const glt_FALL: f32 = 0.6f;

const glt_L: vec3<f32> = vec3<f32>(-0.45f, 0.65f, 0.61f);

const glt_BEAT: f32 = 0.21739131f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_localU(k: i32) -> f32 {
    var k_1: i32;

    k_1 = k;
    let _e13 = glt_progress;
    let _e14 = k_1;
    return ((_e13 - (f32(_e14) * glt_BEAT)) / glt_BEAT);
}

fn glt_outerR(k_2: i32, hmin: f32) -> f32 {
    var k_3: i32;
    var hmin_1: f32;
    var local: f32;

    k_3 = k_2;
    hmin_1 = hmin;
    let _e15 = k_3;
    if (_e15 >= 3i) {
        local = 1000f;
    } else {
        let _e21 = hmin_1;
        let _e24 = k_3;
        local = (_e21 * (0.3f + (0.28f * f32(_e24))));
    }
    let _e30 = local;
    return _e30;
}

fn glt_lit(n: vec3<f32>) -> f32 {
    var n_1: vec3<f32>;

    n_1 = n;
    let _e16 = n_1;
    return mix(1f, ((0.3f + (0.7f * max(dot(_e16, glt_L), 0f))) / 0.727f), glt_shading);
}

fn glt_crossings(a: vec2<f32>, b: vec2<f32>, r: f32) -> vec2<f32> {
    var a_1: vec2<f32>;
    var b_1: vec2<f32>;
    var r_1: f32;
    var A: f32;
    var B: f32;
    var C: f32;
    var disc: f32;
    var sq: f32;
    var local_1: f32;
    var far: f32;
    var local_2: f32;
    var near: f32;

    a_1 = a;
    b_1 = b;
    r_1 = r;
    let _e17 = a_1;
    let _e18 = a_1;
    A = dot(_e17, _e18);
    let _e21 = a_1;
    let _e22 = b_1;
    B = dot(_e21, _e22);
    let _e25 = b_1;
    let _e26 = b_1;
    let _e28 = r_1;
    let _e29 = r_1;
    C = (dot(_e25, _e26) - (_e28 * _e29));
    let _e33 = B;
    let _e34 = B;
    let _e36 = A;
    let _e37 = C;
    disc = ((_e33 * _e34) - (_e36 * _e37));
    let _e41 = A;
    let _e44 = disc;
    if ((_e41 < 0.000000001f) || (_e44 < 0f)) {
        return vec2(-1f);
    }
    let _e51 = disc;
    sq = sqrt(_e51);
    let _e54 = B;
    if (_e54 > 0f) {
        let _e57 = C;
        let _e59 = B;
        let _e60 = sq;
        local_1 = (-(_e57) / (_e59 + _e60));
    } else {
        let _e63 = sq;
        let _e64 = B;
        let _e66 = A;
        local_1 = ((_e63 - _e64) / _e66);
    }
    let _e69 = local_1;
    far = _e69;
    let _e71 = B;
    if (_e71 < 0f) {
        let _e74 = C;
        let _e75 = sq;
        let _e76 = B;
        local_2 = (_e74 / (_e75 - _e76));
    } else {
        let _e79 = B;
        let _e80 = sq;
        let _e83 = A;
        local_2 = (-((_e79 + _e80)) / _e83);
    }
    let _e86 = local_2;
    near = _e86;
    let _e88 = far;
    let _e89 = near;
    return vec2<f32>(_e88, _e89);
}

fn glt_rotX(v: vec3<f32>, c: f32, s: f32) -> vec3<f32> {
    var v_1: vec3<f32>;
    var c_1: f32;
    var s_1: f32;

    v_1 = v;
    c_1 = c;
    s_1 = s;
    let _e17 = v_1;
    let _e19 = c_1;
    let _e20 = v_1;
    let _e23 = s_1;
    let _e24 = v_1;
    let _e28 = s_1;
    let _e29 = v_1;
    let _e32 = c_1;
    let _e33 = v_1;
    return vec3<f32>(_e17.x, ((_e19 * _e20.y) - (_e23 * _e24.z)), ((_e28 * _e29.y) + (_e32 * _e33.z)));
}

fn glt_score(q: vec2<f32>, hmin_2: f32) -> f32 {
    var q_1: vec2<f32>;
    var hmin_3: f32;
    var g: f32 = 1f;
    var k_4: i32 = 0i;
    var u: f32;
    var sc: f32;

    q_1 = q;
    hmin_3 = hmin_2;
    loop {
        let _e19 = k_4;
        if !((_e19 < 3i)) {
            break;
        }
        {
            let _e28 = k_4;
            let _e29 = glt_localU(_e28);
            u = _e29;
            let _e32 = u;
            let _e38 = u;
            sc = (smoothstep(0f, glt_SCORE, _e32) * (1f - smoothstep(glt_SCORE, 0.5f, _e38)));
            let _e43 = g;
            let _e46 = sc;
            let _e51 = q_1;
            let _e53 = k_4;
            let _e54 = hmin_3;
            let _e55 = glt_outerR(_e53, _e54);
            g = (_e43 * (1f - ((0.7f * _e46) * (1f - smoothstep(0.0015f, 0.004f, abs((length(_e51) - _e55)))))));
        }
        continuing {
            let _e25 = k_4;
            k_4 = (_e25 + 1i);
        }
    }
    let _e63 = g;
    return _e63;
}

fn glt_hitPiece(k_5: i32, p_4: vec2<f32>, T: f32, hmin_4: f32) -> vec4<f32> {
    var k_6: i32;
    var p_5: vec2<f32>;
    var T_1: f32;
    var hmin_5: f32;
    var u_1: f32;
    var t: f32;
    var frame: bool;
    var local_3: f32;
    var w0_: f32;
    var w: f32;
    var s_2: f32;
    var drop: f32;
    var local_4: f32;
    var tilt: f32;
    var local_5: vec3<f32>;
    var pv: vec3<f32>;
    var c_2: f32;
    var sn: f32;
    var ol: vec3<f32>;
    var dl: vec3<f32>;
    var local_6: f32;
    var rin: f32;
    var rout: f32;
    var local_7: f32;
    var sink: f32;
    var hw: vec2<f32>;
    var best: vec4<f32> = vec4(10000f);
    var front: bool;
    var local_8: f32;
    var r_2: f32;
    var q_2: vec2<f32>;
    var rq: f32;
    var local_9: bool;
    var onFace: bool;
    var local_10: f32;
    var local_11: f32;
    var l: f32;
    var local_12: f32;
    var r_3: f32;
    var z: f32;
    var q_3: vec2<f32>;
    var rim: f32;
    var l_1: f32;
    var r_4: f32;
    var z_1: f32;
    var q_4: vec2<f32>;
    var i: i32 = 0i;
    var local_13: vec2<f32>;
    var local_14: vec2<f32>;
    var local_15: vec2<f32>;
    var n_2: vec2<f32>;
    var dn: f32;
    var r_5: f32;
    var x: vec3<f32>;
    var off: vec2<f32>;
    var q_5: vec2<f32>;

    k_6 = k_5;
    p_5 = p_4;
    T_1 = T;
    hmin_5 = hmin_4;
    let _e19 = k_6;
    let _e20 = glt_localU(_e19);
    u_1 = _e20;
    let _e22 = u_1;
    t = clamp(((_e22 - glt_SCORE) / 0.75f), 0f, 1f);
    let _e32 = k_6;
    frame = (_e32 == 3i);
    let _e38 = frame;
    if _e38 {
        local_3 = 0.6f;
    } else {
        local_3 = 1f;
    }
    let _e42 = local_3;
    w0_ = _e42;
    let _e44 = u_1;
    let _e45 = w0_;
    let _e50 = w0_;
    w = clamp(((_e44 - _e45) / (1.6f - _e50)), 0f, 1f);
    let _e57 = w;
    if (_e57 >= 1f) {
        return vec4(10000f);
    }
    let _e62 = T_1;
    let _e65 = t;
    let _e68 = t;
    let _e72 = t;
    let _e78 = w;
    s_2 = ((_e62 * (1f - (((1f - _e65) * (1f - _e68)) * (1f - _e72)))) + (0.3f * _e78));
    let _e84 = T_1;
    let _e87 = w;
    let _e89 = w;
    drop = (((1.3f + (1.2f * _e84)) * _e87) * _e89);
    let _e92 = frame;
    if _e92 {
        let _e95 = w;
        let _e97 = w;
        local_4 = ((-1.2f * _e95) * _e97);
    } else {
        let _e101 = w;
        local_4 = (-1.4f * _e101);
    }
    let _e104 = local_4;
    tilt = _e104;
    let _e106 = frame;
    if _e106 {
        let _e110 = T_1;
        local_5 = vec3<f32>(0f, -0.5f, -(_e110));
    } else {
        let _e117 = T_1;
        local_5 = vec3<f32>(0f, 0f, (-0.5f * _e117));
    }
    let _e121 = local_5;
    pv = _e121;
    let _e123 = tilt;
    c_2 = cos(_e123);
    let _e126 = tilt;
    sn = sin(_e126);
    let _e130 = drop;
    let _e131 = s_2;
    let _e134 = pv;
    let _e136 = c_2;
    let _e137 = sn;
    let _e139 = glt_rotX((vec3<f32>(0f, _e130, (glt_EYE + _e131)) - _e134), _e136, -(_e137));
    let _e140 = pv;
    ol = (_e139 + _e140);
    let _e143 = p_5;
    let _e149 = c_2;
    let _e150 = sn;
    let _e152 = glt_rotX(vec3<f32>(_e143.x, _e143.y, -2.2f), _e149, -(_e150));
    dl = _e152;
    let _e154 = k_6;
    if (_e154 == 0i) {
        local_6 = 0f;
    } else {
        let _e158 = k_6;
        let _e161 = hmin_5;
        let _e162 = glt_outerR((_e158 - 1i), _e161);
        local_6 = _e162;
    }
    let _e164 = local_6;
    rin = _e164;
    let _e166 = k_6;
    let _e167 = hmin_5;
    let _e168 = glt_outerR(_e166, _e167);
    rout = _e168;
    let _e171 = frame;
    if _e171 {
        local_7 = 0.2f;
    } else {
        local_7 = 0.5f;
    }
    let _e175 = local_7;
    let _e178 = T_1;
    let _e179 = s_2;
    sink = (1f - ((_e175 * glt_shading) * smoothstep(0f, _e178, _e179)));
    let _e185 = glt_ratio;
    hw = vec2<f32>((0.5f * _e185), 0.5f);
    let _e193 = dl;
    if (abs(_e193.z) > 0.000001f) {
        {
            let _e198 = dl;
            front = (_e198.z < 0f);
            let _e203 = front;
            if _e203 {
                local_8 = 0f;
            } else {
                let _e205 = T_1;
                local_8 = -(_e205);
            }
            let _e208 = local_8;
            let _e209 = ol;
            let _e212 = dl;
            r_2 = ((_e208 - _e209.z) / _e212.z);
            let _e216 = ol;
            let _e218 = r_2;
            let _e219 = dl;
            q_2 = (_e216.xy + (_e218 * _e219.xy));
            let _e224 = q_2;
            rq = length(_e224);
            let _e227 = frame;
            if _e227 {
                let _e228 = q_2;
                let _e231 = hw;
                let _e234 = q_2;
                let _e237 = hw;
                local_9 = ((abs(_e228.x) <= _e231.x) && (abs(_e234.y) <= _e237.y));
            } else {
                let _e241 = rq;
                let _e242 = rout;
                local_9 = (_e241 <= _e242);
            }
            let _e245 = local_9;
            onFace = _e245;
            let _e247 = r_2;
            let _e250 = rq;
            let _e251 = rin;
            let _e254 = onFace;
            if (((_e247 > 0f) && (_e250 >= _e251)) && _e254) {
                {
                    let _e256 = front;
                    if _e256 {
                        let _e257 = sink;
                        let _e258 = t;
                        if (_e258 > 0f) {
                            local_10 = 1f;
                        } else {
                            let _e262 = q_2;
                            let _e263 = hmin_5;
                            let _e264 = glt_score(_e262, _e263);
                            local_10 = _e264;
                        }
                        let _e266 = local_10;
                        local_11 = (_e257 * _e266);
                    } else {
                        let _e269 = sink;
                        local_11 = (0.6f * _e269);
                    }
                    let _e272 = local_11;
                    l = _e272;
                    let _e274 = r_2;
                    let _e277 = front;
                    if _e277 {
                        local_12 = 1f;
                    } else {
                        local_12 = -1f;
                    }
                    let _e282 = local_12;
                    let _e284 = c_2;
                    let _e285 = sn;
                    let _e286 = glt_rotX(vec3<f32>(0f, 0f, _e282), _e284, _e285);
                    let _e287 = glt_lit(_e286);
                    let _e288 = l;
                    let _e290 = q_2;
                    best = vec4<f32>(_e274, (_e287 * _e288), _e290.x, _e290.y);
                }
            }
        }
    }
    let _e294 = k_6;
    if (_e294 > 0i) {
        {
            let _e297 = dl;
            let _e299 = ol;
            let _e301 = rin;
            let _e302 = glt_crossings(_e297.xy, _e299.xy, _e301);
            r_3 = _e302.x;
            let _e305 = ol;
            let _e307 = r_3;
            let _e308 = dl;
            z = (_e305.z + (_e307 * _e308.z));
            let _e313 = r_3;
            let _e316 = z;
            let _e320 = z;
            let _e321 = T_1;
            let _e325 = r_3;
            let _e326 = best;
            if ((((_e313 > 0f) && (_e316 <= 0f)) && (_e320 >= -(_e321))) && (_e325 < _e326.x)) {
                {
                    let _e330 = ol;
                    let _e332 = r_3;
                    let _e333 = dl;
                    q_3 = (_e330.xy + (_e332 * _e333.xy));
                    let _e341 = z;
                    rim = (1f - smoothstep(0f, 0.012f, -(_e341)));
                    let _e346 = q_3;
                    let _e348 = rin;
                    let _e350 = (-(_e346) / vec2(_e348));
                    let _e355 = c_2;
                    let _e356 = sn;
                    let _e357 = glt_rotX(vec3<f32>(_e350.x, _e350.y, 0f), _e355, _e356);
                    let _e358 = glt_lit(_e357);
                    let _e363 = z;
                    let _e366 = T_1;
                    let _e373 = rim;
                    l_1 = ((_e358 * (1f - ((0.42000002f * -(_e363)) / _e366))) + (0.21000001f * _e373));
                    let _e377 = r_3;
                    let _e378 = l_1;
                    let _e379 = sink;
                    let _e381 = q_3;
                    best = vec4<f32>(_e377, (_e378 * _e379), _e381.x, _e381.y);
                }
            }
        }
    }
    let _e385 = frame;
    if !(_e385) {
        {
            let _e387 = dl;
            let _e389 = ol;
            let _e391 = rout;
            let _e392 = glt_crossings(_e387.xy, _e389.xy, _e391);
            r_4 = _e392.y;
            let _e395 = ol;
            let _e397 = r_4;
            let _e398 = dl;
            z_1 = (_e395.z + (_e397 * _e398.z));
            let _e403 = r_4;
            let _e406 = z_1;
            let _e410 = z_1;
            let _e411 = T_1;
            let _e415 = r_4;
            let _e416 = best;
            if ((((_e403 > 0f) && (_e406 <= 0f)) && (_e410 >= -(_e411))) && (_e415 < _e416.x)) {
                {
                    let _e420 = ol;
                    let _e422 = r_4;
                    let _e423 = dl;
                    q_4 = (_e420.xy + (_e422 * _e423.xy));
                    let _e428 = r_4;
                    let _e429 = q_4;
                    let _e430 = rout;
                    let _e432 = (_e429 / vec2(_e430));
                    let _e437 = c_2;
                    let _e438 = sn;
                    let _e439 = glt_rotX(vec3<f32>(_e432.x, _e432.y, 0f), _e437, _e438);
                    let _e440 = glt_lit(_e439);
                    let _e441 = sink;
                    let _e443 = q_4;
                    best = vec4<f32>(_e428, (_e440 * _e441), _e443.x, _e443.y);
                }
            }
        }
    } else {
        {
            loop {
                let _e449 = i;
                if !((_e449 < 4i)) {
                    break;
                }
                {
                    let _e456 = i;
                    if (_e456 == 0i) {
                        local_15 = vec2<f32>(0f, 1f);
                    } else {
                        let _e462 = i;
                        if (_e462 == 1i) {
                            local_14 = vec2<f32>(0f, -1f);
                        } else {
                            let _e469 = i;
                            if (_e469 == 2i) {
                                local_13 = vec2<f32>(1f, 0f);
                            } else {
                                local_13 = vec2<f32>(-1f, 0f);
                            }
                            let _e480 = local_13;
                            local_14 = _e480;
                        }
                        let _e482 = local_14;
                        local_15 = _e482;
                    }
                    let _e484 = local_15;
                    n_2 = _e484;
                    let _e486 = dl;
                    let _e488 = n_2;
                    dn = dot(_e486.xy, _e488);
                    let _e491 = dn;
                    if (_e491 >= 0f) {
                        continue;
                    }
                    let _e494 = hw;
                    let _e495 = n_2;
                    let _e498 = ol;
                    let _e500 = n_2;
                    let _e503 = dn;
                    r_5 = ((dot(_e494, abs(_e495)) - dot(_e498.xy, _e500)) / _e503);
                    let _e506 = ol;
                    let _e507 = r_5;
                    let _e508 = dl;
                    x = (_e506 + (_e507 * _e508));
                    let _e512 = x;
                    let _e515 = hw;
                    off = (abs(_e512.xy) - _e515);
                    let _e518 = r_5;
                    let _e521 = x;
                    let _e526 = x;
                    let _e528 = T_1;
                    let _e532 = off;
                    let _e533 = n_2;
                    let _e540 = r_5;
                    let _e541 = best;
                    if (((((_e518 > 0f) && (_e521.z <= 0f)) && (_e526.z >= -(_e528))) && (dot(_e532, abs(_e533.yx)) <= 0f)) && (_e540 < _e541.x)) {
                        {
                            let _e545 = x;
                            let _e547 = n_2;
                            q_5 = (_e545.xy - (_e547 * 0.001f));
                            let _e552 = r_5;
                            let _e553 = n_2;
                            let _e558 = c_2;
                            let _e559 = sn;
                            let _e560 = glt_rotX(vec3<f32>(_e553.x, _e553.y, 0f), _e558, _e559);
                            let _e561 = glt_lit(_e560);
                            let _e566 = x;
                            let _e570 = T_1;
                            let _e574 = sink;
                            let _e576 = q_5;
                            best = vec4<f32>(_e552, ((_e561 * (1f - ((0.28f * -(_e566.z)) / _e570))) * _e574), _e576.x, _e576.y);
                        }
                    }
                }
                continuing {
                    let _e453 = i;
                    i = (_e453 + 1i);
                }
            }
        }
    }
    let _e580 = best;
    return _e580;
}

fn glt_scene(p_6: vec2<f32>, back: vec4<f32>, T_2: f32, hmin_6: f32) -> vec4<f32> {
    var p_7: vec2<f32>;
    var back_1: vec4<f32>;
    var T_3: f32;
    var hmin_7: f32;
    var best_1: vec4<f32> = vec4(10000f);
    var k_7: i32 = 0i;
    var h: vec4<f32>;
    var c_3: vec4<f32>;

    p_7 = p_6;
    back_1 = back;
    T_3 = T_2;
    hmin_7 = hmin_6;
    loop {
        let _e24 = k_7;
        if !((_e24 < glt_N)) {
            break;
        }
        {
            let _e30 = k_7;
            let _e31 = p_7;
            let _e32 = T_3;
            let _e33 = hmin_7;
            let _e34 = glt_hitPiece(_e30, _e31, _e32, _e33);
            h = _e34;
            let _e36 = h;
            let _e38 = best_1;
            if (_e36.x < _e38.x) {
                let _e41 = h;
                best_1 = _e41;
            }
        }
        continuing {
            let _e27 = k_7;
            k_7 = (_e27 + 1i);
        }
    }
    let _e42 = best_1;
    if (_e42.x > 1000f) {
        let _e46 = back_1;
        return _e46;
    }
    let _e47 = best_1;
    let _e49 = glt_ratio;
    let _e56 = glt_getFromColor(((_e47.zw / vec2<f32>(_e49, 1f)) + vec2(0.5f)));
    c_3 = _e56;
    let _e58 = c_3;
    let _e60 = best_1;
    let _e64 = (_e58.xyz * min(_e60.y, 1.15f));
    let _e65 = c_3;
    return vec4<f32>(_e64.x, _e64.y, _e64.z, _e65.w);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_8: vec2<f32>;
    var T_4: f32 = 0.35f;
    var hmin_8: f32;
    var back_2: vec4<f32>;
    var j: f32;

    uv_1 = uv;
    let _e13 = uv_1;
    let _e17 = glt_ratio;
    p_8 = ((_e13 - vec2(0.5f)) * vec2<f32>(_e17, 1f));
    let _e27 = glt_ratio;
    hmin_8 = (0.5f * min(_e27, 1f));
    let _e32 = uv_1;
    let _e33 = glt_getToColor(_e32);
    back_2 = _e33;
    let _e37 = glt_progress;
    j = (0.0012f * sin((3.1415927f * _e37)));
    let _e43 = p_8;
    let _e44 = j;
    let _e46 = j;
    let _e50 = back_2;
    let _e51 = T_4;
    let _e52 = hmin_8;
    let _e53 = glt_scene((_e43 + vec2<f32>(-(_e44), -(_e46))), _e50, _e51, _e52);
    let _e54 = p_8;
    let _e55 = j;
    let _e56 = j;
    let _e60 = back_2;
    let _e61 = T_4;
    let _e62 = hmin_8;
    let _e63 = glt_scene((_e54 + vec2<f32>(_e55, -(_e56))), _e60, _e61, _e62);
    let _e65 = p_8;
    let _e66 = j;
    let _e68 = j;
    let _e71 = back_2;
    let _e72 = T_4;
    let _e73 = hmin_8;
    let _e74 = glt_scene((_e65 + vec2<f32>(-(_e66), _e68)), _e71, _e72, _e73);
    let _e76 = p_8;
    let _e77 = j;
    let _e78 = j;
    let _e81 = back_2;
    let _e82 = T_4;
    let _e83 = hmin_8;
    let _e84 = glt_scene((_e76 + vec2<f32>(_e77, _e78)), _e81, _e82, _e83);
    return (0.25f * (((_e53 + _e63) + _e74) + _e84));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
