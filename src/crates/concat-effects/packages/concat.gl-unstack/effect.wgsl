// SPDX-License-Identifier: MIT
// Unstack from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_bands: i32 = 6i;

const glt_bounce: f32 = 0.5f;

const glt_slot: vec4<f32> = vec4<f32>(0.1f, 0.095f, 0.09f, 1f);

const glt_PULL: f32 = 0.11f;

const glt_FALL: f32 = 0.1f;

const glt_LAG: f32 = 0.85f;

const glt_IMPACT: f32 = 0.62f;

const glt_REACH: f32 = 1.3f;

const glt_EDGE: f32 = 0.0015f;

const glt_TAPS: i32 = 16i;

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
    var p_4: vec2<f32>;

    n_1 = n;
    let _e15 = n_1;
    p_4 = fract((vec2(_e15) * vec2<f32>(0.1031f, 0.103f)));
    let _e23 = p_4;
    let _e24 = p_4;
    let _e25 = p_4;
    p_4 = (_e23 + vec2(dot(_e24, (_e25.yx + vec2(33.33f)))));
    let _e33 = p_4;
    let _e35 = p_4;
    let _e38 = p_4;
    return fract(((_e33.x + _e35.y) * _e38.x));
}

fn glt_count() -> f32 {
    return 6f;
}

fn glt_rank(i: f32, n_2: f32) -> f32 {
    var i_1: f32;
    var n_3: f32;
    var r: f32 = 0f;
    var hi: f32;
    var j: i32 = 0i;
    var h: f32;

    i_1 = i;
    n_3 = n_2;
    let _e19 = i_1;
    let _e22 = glt_hash((_e19 + 7f));
    hi = _e22;
    loop {
        let _e26 = j;
        if !((_e26 < 12i)) {
            break;
        }
        {
            let _e33 = j;
            let _e35 = n_3;
            if (f32(_e33) >= _e35) {
                break;
            }
            let _e37 = j;
            let _e41 = glt_hash((f32(_e37) + 7f));
            h = _e41;
            let _e43 = h;
            let _e44 = hi;
            let _e46 = h;
            let _e47 = hi;
            let _e49 = j;
            let _e51 = i_1;
            if ((_e43 < _e44) || ((_e46 == _e47) && (f32(_e49) < _e51))) {
                let _e55 = r;
                r = (_e55 + 1f);
            }
        }
        continuing {
            let _e30 = j;
            j = (_e30 + 1i);
        }
    }
    let _e58 = r;
    return _e58;
}

fn glt_startTime(r_1: f32, n_4: f32) -> f32 {
    var r_2: f32;
    var n_5: f32;

    r_2 = r_1;
    n_5 = n_4;
    let _e18 = r_2;
    let _e27 = n_5;
    return (0.02f + ((_e18 * 0.76649994f) / (_e27 - 1f)));
}

fn glt_pullPhase(t0_: f32) -> f32 {
    var t0_1: f32;

    t0_1 = t0_;
    let _e15 = glt_progress;
    let _e16 = t0_1;
    return clamp(((_e15 - _e16) / glt_PULL), 0f, 1f);
}

fn glt_pullOffset(u: f32, r_3: f32) -> f32 {
    var u_1: f32;
    var r_4: f32;
    var local: f32;

    u_1 = u;
    r_4 = r_3;
    let _e17 = r_4;
    if ((_e17 - (floor((_e17 / 2f)) * 2f)) < 0.5f) {
        local = 1f;
    } else {
        local = -1f;
    }
    let _e29 = local;
    let _e31 = u_1;
    let _e33 = u_1;
    return (((_e29 * glt_REACH) * _e31) * _e33);
}

fn glt_hump(s: f32) -> f32 {
    var s_1: f32;

    s_1 = s;
    let _e16 = s_1;
    let _e19 = s_1;
    return ((4f * _e16) * (1f - _e19));
}

fn glt_dropOf(t0_2: f32) -> f32 {
    var t0_3: f32;
    var t: f32;
    var s_2: f32;
    var local_1: f32;
    var h_1: f32;

    t0_3 = t0_2;
    let _e15 = glt_progress;
    let _e16 = t0_3;
    t = clamp((((_e15 - _e16) - 0.0935f) / glt_FALL), 0f, 1f);
    let _e27 = t;
    if (_e27 < glt_IMPACT) {
        let _e29 = t;
        let _e31 = t;
        return ((_e29 / glt_IMPACT) * (_e31 / glt_IMPACT));
    }
    let _e34 = t;
    s_2 = ((_e34 - glt_IMPACT) / 0.38f);
    let _e41 = s_2;
    if (_e41 < 0.6f) {
        let _e44 = s_2;
        let _e47 = glt_hump((_e44 / 0.6f));
        local_1 = _e47;
    } else {
        let _e49 = s_2;
        let _e54 = glt_hump(((_e49 - 0.6f) / 0.4f));
        local_1 = (0.3f * _e54);
    }
    let _e57 = local_1;
    h_1 = _e57;
    let _e66 = h_1;
    return (1f - (0.1f * _e66));
}

fn glt_box(v: f32, a: f32, b: f32, soft: f32) -> f32 {
    var v_1: f32;
    var a_1: f32;
    var b_1: f32;
    var soft_1: f32;

    v_1 = v;
    a_1 = a;
    b_1 = b;
    soft_1 = soft;
    let _e21 = a_1;
    let _e22 = soft_1;
    let _e24 = a_1;
    let _e25 = soft_1;
    let _e27 = v_1;
    let _e30 = b_1;
    let _e31 = soft_1;
    let _e33 = b_1;
    let _e34 = soft_1;
    let _e36 = v_1;
    return (smoothstep((_e21 - _e22), (_e24 + _e25), _e27) * (1f - smoothstep((_e30 - _e31), (_e33 + _e34), _e36)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var n_6: f32;
    var H: f32;
    var c: vec4<f32> = vec4(0f);
    var covered: f32 = 0f;
    var above: f32 = 1f;
    var below: f32 = 1f;
    var front: vec4<f32> = vec4(0f);
    var frontA: f32 = 0f;
    var shadow: f32 = 1f;
    var D: f32 = 0f;
    var floorY: f32 = 0f;
    var k: i32 = 0i;
    var j_1: f32;
    var b_2: f32;
    var y: f32;
    var u_2: f32;
    var r_5: f32;
    var t0_4: f32;
    var x: f32;
    var lift: f32;
    var off: f32;
    var grow: f32;
    var ly: f32;
    var ya: f32;
    var v_2: f32;
    var s0_: f32;
    var lo: f32;
    var hi_1: f32;
    var a_2: f32;
    var sum: vec4<f32>;
    var m: i32;
    var t_1: vec4<f32>;
    var band: vec4<f32>;
    var local_2: f32;
    var e: f32;
    var m_1: f32;
    var local_3: vec4<f32>;
    var img: vec4<f32>;
    var local_4: f32;
    var gap: vec4<f32> = glt_slot;

    uv_1 = uv;
    let _e15 = glt_count();
    n_6 = _e15;
    let _e18 = n_6;
    H = (1f / _e18);
    loop {
        let _e43 = k;
        if !((_e43 < 24i)) {
            break;
        }
        {
            let _e50 = k;
            j_1 = f32(_e50);
            let _e53 = j_1;
            let _e55 = n_6;
            if (_e53 >= (2f * _e55)) {
                break;
            }
            let _e58 = j_1;
            let _e59 = D;
            let _e61 = H;
            b_2 = ((_e58 - _e59) * _e61);
            let _e64 = uv_1;
            let _e66 = b_2;
            y = (_e64.y - _e66);
            u_2 = 0f;
            r_5 = 0f;
            t0_4 = 0f;
            let _e75 = j_1;
            let _e76 = n_6;
            if (_e75 < _e76) {
                {
                    let _e78 = j_1;
                    let _e79 = n_6;
                    let _e80 = glt_rank(_e78, _e79);
                    r_5 = _e80;
                    let _e81 = r_5;
                    let _e82 = n_6;
                    let _e83 = glt_startTime(_e81, _e82);
                    t0_4 = _e83;
                    let _e84 = t0_4;
                    let _e85 = glt_pullPhase(_e84);
                    u_2 = _e85;
                }
            }
            let _e86 = u_2;
            if (_e86 > 0f) {
                {
                    let _e89 = u_2;
                    let _e90 = r_5;
                    let _e91 = glt_pullOffset(_e89, _e90);
                    x = _e91;
                    let _e95 = u_2;
                    lift = smoothstep(0f, 0.35f, _e95);
                    let _e99 = H;
                    let _e101 = lift;
                    off = ((0.22f * _e99) * _e101);
                    let _e106 = lift;
                    grow = (1f + (0.08f * _e106));
                    let _e110 = shadow;
                    let _e113 = lift;
                    let _e115 = uv_1;
                    let _e117 = x;
                    let _e119 = x;
                    let _e121 = off;
                    let _e128 = off;
                    let _e129 = glt_box(((_e115.x - _e117) - ((sign(_e119) * _e121) * 0.4f)), 0f, 1f, _e128);
                    let _e131 = uv_1;
                    let _e133 = off;
                    let _e135 = b_2;
                    let _e138 = H;
                    let _e143 = H;
                    let _e145 = grow;
                    let _e148 = H;
                    let _e150 = grow;
                    let _e152 = off;
                    let _e153 = glt_box((((_e131.y + _e133) - _e135) - (0.5f * _e138)), ((-0.5f * _e143) * _e145), ((0.5f * _e148) * _e150), _e152);
                    shadow = (_e110 * (1f - (((0.55f * _e113) * _e129) * _e153)));
                    let _e157 = y;
                    let _e159 = H;
                    let _e162 = grow;
                    let _e165 = H;
                    ly = (((_e157 - (0.5f * _e159)) / _e162) + (0.5f * _e165));
                    let _e169 = ly;
                    let _e170 = H;
                    let _e171 = ly;
                    let _e174 = lift;
                    ya = clamp(((min(_e169, (_e170 - _e171)) / ((glt_EDGE * _e174) + 0.00001f)) + 0.5f), 0f, 1f);
                    let _e185 = x;
                    let _e192 = u_2;
                    v_2 = (sign(_e185) * max(min(((0.0312f * _e192) / glt_PULL), 0.1f), glt_EDGE));
                    let _e200 = uv_1;
                    let _e202 = x;
                    s0_ = (_e200.x - _e202);
                    let _e205 = s0_;
                    let _e206 = s0_;
                    let _e207 = v_2;
                    lo = min(_e205, (_e206 + _e207));
                    let _e211 = s0_;
                    let _e212 = s0_;
                    let _e213 = v_2;
                    hi_1 = max(_e211, (_e212 + _e213));
                    let _e217 = ya;
                    let _e218 = hi_1;
                    let _e221 = lo;
                    let _e228 = v_2;
                    a_2 = ((_e217 * max((min(_e218, 1f) - max(_e221, 0f)), 0f)) / abs(_e228));
                    let _e232 = a_2;
                    if (_e232 > 0f) {
                        {
                            let _e235 = ly;
                            let _e237 = H;
                            ly = clamp(_e235, 0f, _e237);
                            sum = vec4(0f);
                            m = 0i;
                            loop {
                                let _e244 = m;
                                if !((_e244 < glt_TAPS)) {
                                    break;
                                }
                                {
                                    let _e250 = lo;
                                    let _e253 = hi_1;
                                    let _e256 = m;
                                    let _e264 = j_1;
                                    let _e265 = H;
                                    let _e267 = ly;
                                    let _e270 = glt_getFromColor(vec2<f32>(mix(max(_e250, 0f), min(_e253, 1f), ((f32(_e256) + 0.5f) / 16f)), ((_e264 * _e265) + _e267)));
                                    t_1 = _e270;
                                    let _e272 = sum;
                                    let _e273 = t_1;
                                    let _e275 = t_1;
                                    let _e277 = (_e273.xyz * _e275.w);
                                    let _e278 = t_1;
                                    sum = (_e272 + vec4<f32>(_e277.x, _e277.y, _e277.z, _e278.w));
                                }
                                continuing {
                                    let _e247 = m;
                                    m = (_e247 + 1i);
                                }
                            }
                            let _e285 = sum;
                            let _e287 = sum;
                            let _e292 = (_e285.xyz / vec3(max(_e287.w, 0.000001f)));
                            let _e293 = sum;
                            band = vec4<f32>(_e292.x, _e292.y, _e292.z, (_e293.w / 16f));
                            let _e303 = band;
                            let _e305 = band;
                            let _e309 = lift;
                            let _e314 = H;
                            let _e316 = ly;
                            let _e317 = H;
                            let _e318 = ly;
                            let _e325 = (_e305.xyz * (1f - ((0.3f * _e309) * (1f - smoothstep(0f, (0.2f * _e314), min(_e316, (_e317 - _e318)))))));
                            band.x = _e325.x;
                            band.y = _e325.y;
                            band.z = _e325.z;
                            let _e332 = front;
                            let _e333 = band;
                            let _e334 = frontA;
                            if (_e334 > 0f) {
                                let _e337 = a_2;
                                local_2 = _e337;
                            } else {
                                local_2 = 1f;
                            }
                            let _e340 = local_2;
                            front = mix(_e332, _e333, vec4(_e340));
                            let _e343 = a_2;
                            let _e344 = frontA;
                            let _e346 = a_2;
                            frontA = (_e343 + (_e344 * (1f - _e346)));
                        }
                    }
                }
            } else {
                {
                    let _e351 = b_2;
                    let _e352 = floorY;
                    e = (max(min(glt_EDGE, (0.5f * (_e351 - _e352))), 0f) + 0.000001f);
                    let _e361 = y;
                    let _e362 = e;
                    let _e369 = y;
                    let _e370 = H;
                    m_1 = (clamp(((_e361 / _e362) + 1f), 0f, 1f) * step(_e369, _e370));
                    let _e374 = m_1;
                    if (_e374 > 0f) {
                        {
                            let _e377 = j_1;
                            let _e378 = n_6;
                            if (_e377 < _e378) {
                                let _e380 = uv_1;
                                let _e382 = j_1;
                                let _e383 = H;
                                let _e385 = y;
                                let _e390 = glt_getFromColor(vec2<f32>(_e380.x, ((_e382 * _e383) + max(_e385, 0f))));
                                local_3 = _e390;
                            } else {
                                let _e391 = uv_1;
                                let _e393 = j_1;
                                let _e394 = n_6;
                                let _e396 = H;
                                let _e398 = y;
                                let _e403 = glt_getToColor(vec2<f32>(_e391.x, (((_e393 - _e394) * _e396) + max(_e398, 0f))));
                                local_3 = _e403;
                            }
                            let _e405 = local_3;
                            img = _e405;
                            let _e407 = c;
                            let _e408 = img;
                            let _e409 = covered;
                            if (_e409 > 0f) {
                                let _e412 = m_1;
                                local_4 = _e412;
                            } else {
                                local_4 = 1f;
                            }
                            let _e415 = local_4;
                            c = mix(_e407, _e408, vec4(_e415));
                            let _e418 = covered;
                            let _e419 = m_1;
                            covered = max(_e418, _e419);
                        }
                    }
                    let _e421 = y;
                    if (_e421 < 0f) {
                        let _e424 = above;
                        let _e425 = y;
                        above = min(_e424, -(_e425));
                    }
                    let _e428 = y;
                    let _e429 = H;
                    if (_e428 > _e429) {
                        let _e431 = below;
                        let _e432 = y;
                        let _e433 = H;
                        below = min(_e431, (_e432 - _e433));
                    }
                    let _e436 = b_2;
                    let _e437 = H;
                    floorY = (_e436 + _e437);
                }
            }
            let _e439 = j_1;
            let _e440 = n_6;
            if (_e439 < _e440) {
                let _e442 = D;
                let _e443 = t0_4;
                let _e444 = glt_dropOf(_e443);
                D = (_e442 + _e444);
            }
        }
        continuing {
            let _e47 = k;
            k = (_e47 + 1i);
        }
    }
    let _e447 = gap;
    let _e449 = gap;
    let _e453 = above;
    let _e456 = H;
    let _e464 = below;
    let _e467 = H;
    let _e474 = (_e449.xyz * ((1f - (0.65f * exp((-(_e453) / (0.2f * _e456))))) * (1f - (0.35f * exp((-(_e464) / (0.1f * _e467)))))));
    gap.x = _e474.x;
    gap.y = _e474.y;
    gap.z = _e474.z;
    let _e481 = gap;
    let _e482 = c;
    let _e483 = covered;
    c = mix(_e481, _e482, vec4(_e483));
    let _e486 = c;
    let _e488 = c;
    let _e490 = shadow;
    let _e491 = (_e488.xyz * _e490);
    c.x = _e491.x;
    c.y = _e491.y;
    c.z = _e491.z;
    let _e498 = c;
    let _e499 = front;
    let _e500 = frontA;
    return mix(_e498, _e499, vec4(_e500));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
