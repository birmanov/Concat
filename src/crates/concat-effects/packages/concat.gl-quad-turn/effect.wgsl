// SPDX-License-Identifier: MIT
// QuadTurn from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_tiles: i32 = 4i;

const glt_stagger: f32 = 0.4f;

const glt_shadow: f32 = 0.6f;

const glt_backColor: vec4<f32> = vec4<f32>(0.12f, 0.12f, 0.13f, 1f);

const glt_PI: f32 = 3.1415927f;

const glt_FLIP: f32 = 1.3f;

const glt_WAVE: f32 = 0.8f;

const glt_EYE: f32 = 3f;

const glt_AA: f32 = 0.015f;

const glt_SHADOW_OFFSET: vec2<f32> = vec2<f32>(0.1f, -0.14f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_rot(v: vec2<f32>, a: f32) -> vec2<f32> {
    var v_1: vec2<f32>;
    var a_1: f32;
    var c: f32;
    var s: f32;

    v_1 = v;
    a_1 = a;
    let _e17 = a_1;
    c = cos(_e17);
    let _e20 = a_1;
    s = sin(_e20);
    let _e23 = c;
    let _e24 = v_1;
    let _e27 = s;
    let _e28 = v_1;
    let _e32 = s;
    let _e33 = v_1;
    let _e36 = c;
    let _e37 = v_1;
    return vec2<f32>(((_e23 * _e24.x) - (_e27 * _e28.y)), ((_e32 * _e33.x) + (_e36 * _e37.y)));
}

fn glt_offsetOf(i: f32) -> f32 {
    var i_1: f32;
    var local: f32;

    i_1 = i;
    let _e15 = i_1;
    if (_e15 < 2.5f) {
        let _e18 = i_1;
        local = _e18;
    } else {
        let _e20 = i_1;
        local = (4f - _e20);
    }
    let _e23 = local;
    return (_e23 - (floor((_e23 / 2f)) * 2f));
}

fn glt_dirOf(i_2: f32) -> f32 {
    var i_3: f32;
    var local_1: f32;

    i_3 = i_2;
    let _e15 = i_3;
    if (_e15 < 2.5f) {
        local_1 = 1f;
    } else {
        local_1 = -1f;
    }
    let _e22 = local_1;
    return _e22;
}

fn glt_inside(lo: vec2<f32>, size: f32, dims: vec2<f32>) -> bool {
    var lo_1: vec2<f32>;
    var size_1: f32;
    var dims_1: vec2<f32>;

    lo_1 = lo;
    size_1 = size;
    dims_1 = dims;
    let _e19 = lo_1;
    let _e24 = lo_1;
    let _e25 = size_1;
    let _e28 = dims_1;
    return (all((_e19 >= vec2(0f))) && all(((_e24 + vec2(_e25)) <= _e28)));
}

fn glt_turn(p_4: vec2<f32>, i_4: f32, way: f32, dims_2: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;
    var i_5: f32;
    var way_1: f32;
    var dims_3: vec2<f32>;
    var o: f32;
    var lo_2: vec2<f32>;
    var c_1: vec2<f32>;

    p_5 = p_4;
    i_5 = i_4;
    way_1 = way;
    dims_3 = dims_2;
    let _e21 = i_5;
    let _e22 = glt_offsetOf(_e21);
    o = _e22;
    let _e24 = o;
    let _e26 = p_5;
    let _e27 = o;
    lo_2 = (vec2(_e24) + (2f * floor(((_e26 - vec2(_e27)) / vec2(2f)))));
    let _e38 = lo_2;
    let _e40 = dims_3;
    let _e41 = glt_inside(_e38, 2f, _e40);
    if !(_e41) {
        let _e43 = p_5;
        return _e43;
    }
    let _e44 = lo_2;
    c_1 = (_e44 + vec2(1f));
    let _e49 = c_1;
    let _e50 = p_5;
    let _e51 = c_1;
    let _e53 = way_1;
    let _e54 = i_5;
    let _e55 = glt_dirOf(_e54);
    let _e60 = glt_rot((_e50 - _e51), (((_e53 * _e55) * 0.5f) * glt_PI));
    return (_e49 + _e60);
}

fn glt_smooth3_(f: f32) -> f32 {
    var f_1: f32;

    f_1 = f;
    let _e15 = f_1;
    let _e16 = f_1;
    let _e20 = f_1;
    return ((_e15 * _e16) * (3f - (2f * _e20)));
}

fn glt_turnAngle(f_2: f32, c_2: vec2<f32>, o_1: f32, dims_4: vec2<f32>) -> f32 {
    var f_3: f32;
    var c_3: vec2<f32>;
    var o_2: f32;
    var dims_5: vec2<f32>;
    var last: vec2<f32>;
    var k: f32;
    var d: f32;

    f_3 = f_2;
    c_3 = c_2;
    o_2 = o_1;
    dims_5 = dims_4;
    let _e21 = o_2;
    let _e23 = dims_5;
    let _e24 = o_2;
    last = ((vec2(_e21) + (2f * floor(((_e23 - vec2(_e24)) / vec2(2f))))) - vec2(1f));
    let _e38 = c_3;
    let _e41 = c_3;
    let _e46 = o_2;
    k = ((_e38.x + (0.3f * _e41.y)) - (1.3f * (_e46 + 1f)));
    let _e52 = k;
    let _e54 = last;
    let _e57 = last;
    let _e62 = o_2;
    d = ((glt_stagger * _e52) / max(((_e54.x + (0.3f * _e57.y)) - (1.3f * (_e62 + 1f))), 1f));
    let _e74 = f_3;
    let _e75 = d;
    let _e84 = glt_smooth3_(clamp(((_e74 - _e75) / 0.6f), 0f, 1f));
    return (1.5707964f * _e84);
}

fn glt_flipAngle(f_4: f32, c_4: vec2<f32>, dims_6: vec2<f32>) -> f32 {
    var f_5: f32;
    var c_5: vec2<f32>;
    var dims_7: vec2<f32>;
    var d_1: f32;

    f_5 = f_4;
    c_5 = c_4;
    dims_7 = dims_6;
    let _e19 = c_5;
    let _e21 = c_5;
    let _e27 = dims_7;
    let _e29 = dims_7;
    d_1 = ((glt_WAVE * ((_e19.x + _e21.y) - 1f)) / max(((_e27.x + _e29.y) - 2f), 1f));
    let _e38 = f_5;
    let _e39 = d_1;
    let _e48 = glt_smooth3_(clamp(((_e38 - _e39) / 0.19999999f), 0f, 1f));
    let _e49 = glt_smooth3_(_e48);
    return (glt_PI * _e49);
}

fn glt_liftOf(a_2: f32, flip: bool) -> f32 {
    var a_3: f32;
    var flip_1: bool;
    var local_2: f32;

    a_3 = a_2;
    flip_1 = flip;
    let _e17 = flip_1;
    if _e17 {
        let _e18 = a_3;
        local_2 = sin(_e18);
    } else {
        let _e21 = a_3;
        local_2 = sin((2f * _e21));
    }
    let _e25 = local_2;
    return max(_e25, 0f);
}

fn glt_card(P: vec2<f32>, c_6: vec2<f32>, a_4: f32, flip_2: bool, dir: f32) -> vec4<f32> {
    var P_1: vec2<f32>;
    var c_7: vec2<f32>;
    var a_5: f32;
    var flip_3: bool;
    var dir_1: f32;
    var sa: f32;
    var ca: f32;
    var s_1: f32;
    var d_2: vec2<f32>;
    var den: f32;
    var local_3: f32;
    var local_4: f32;
    var x: f32;
    var y: f32;
    var u0_: f32;
    var u1_: f32;
    var wx: f32;
    var local_5: f32;
    var lift: f32;
    var s_2: f32;
    var l: vec2<f32>;

    P_1 = P;
    c_7 = c_6;
    a_5 = a_4;
    flip_3 = flip_2;
    dir_1 = dir;
    let _e23 = flip_3;
    if _e23 {
        {
            let _e24 = a_5;
            sa = sin(_e24);
            let _e27 = a_5;
            ca = cos(_e27);
            let _e32 = sa;
            s_1 = (1f + (0.2f * _e32));
            let _e36 = P_1;
            let _e37 = c_7;
            let _e39 = s_1;
            d_2 = ((_e36 - _e37) / vec2(_e39));
            let _e43 = ca;
            let _e45 = d_2;
            let _e47 = sa;
            den = ((glt_EYE * _e43) + (_e45.x * _e47));
            let _e51 = den;
            if (abs(_e51) < 0.00001f) {
                let _e55 = den;
                if (_e55 < 0f) {
                    local_3 = -0.00001f;
                } else {
                    local_3 = 0.00001f;
                }
                let _e62 = local_3;
                local_4 = _e62;
            } else {
                let _e63 = den;
                local_4 = _e63;
            }
            let _e65 = local_4;
            den = _e65;
            let _e66 = d_2;
            let _e69 = den;
            x = clamp(((_e66.x * glt_EYE) / _e69), -0.5f, 0.5f);
            let _e76 = d_2;
            let _e78 = x;
            let _e79 = sa;
            y = ((_e76.y * (glt_EYE - (_e78 * _e79))) / glt_EYE);
            let _e87 = ca;
            let _e91 = sa;
            u0_ = (((-0.5f * _e87) * glt_EYE) / (glt_EYE + (0.5f * _e91)));
            let _e97 = ca;
            let _e101 = sa;
            u1_ = (((0.5f * _e97) * glt_EYE) / (glt_EYE - (0.5f * _e101)));
            let _e106 = d_2;
            let _e108 = u0_;
            let _e109 = u1_;
            let _e112 = u0_;
            let _e113 = u1_;
            let _e115 = d_2;
            wx = min((_e106.x - min(_e108, _e109)), (max(_e112, _e113) - _e115.x));
            let _e120 = ca;
            if (_e120 < 0f) {
                let _e123 = x;
                local_5 = -(_e123);
            } else {
                let _e125 = x;
                local_5 = _e125;
            }
            let _e127 = local_5;
            let _e128 = y;
            let _e129 = a_5;
            let _e131 = glt_liftOf(_e129, true);
            let _e132 = s_1;
            let _e133 = wx;
            let _e135 = y;
            return vec4<f32>(_e127, _e128, _e131, (_e132 * min(_e133, (0.5f - abs(_e135)))));
        }
    }
    let _e141 = a_5;
    let _e143 = glt_liftOf(_e141, false);
    lift = _e143;
    let _e147 = lift;
    s_2 = (1f + (0.06f * _e147));
    let _e151 = P_1;
    let _e152 = c_7;
    let _e154 = dir_1;
    let _e156 = a_5;
    let _e158 = glt_rot((_e151 - _e152), (-(_e154) * _e156));
    let _e159 = s_2;
    l = (_e158 / vec2(_e159));
    let _e163 = l;
    let _e164 = lift;
    let _e165 = s_2;
    let _e167 = l;
    let _e170 = l;
    return vec4<f32>(_e163.x, _e163.y, _e164, (_e165 * (1f - max(abs(_e167.x), abs(_e170.y)))));
}

fn glt_layer(Q: vec2<f32>, a_6: f32, flip_4: bool, beat: f32, dims_8: vec2<f32>) -> vec4<f32> {
    var Q_1: vec2<f32>;
    var a_7: f32;
    var flip_5: bool;
    var beat_1: f32;
    var dims_9: vec2<f32>;
    var local_6: bool;
    var incoming: bool;
    var H: vec2<f32>;
    var i_6: i32 = 3i;
    var i_7: i32 = 1i;
    var st: vec2<f32>;
    var local_7: vec4<f32>;
    var col: vec4<f32>;
    var env: f32;
    var tf: vec2<f32>;
    var seam: f32;
    var light: f32 = 1f;
    var sa_1: f32;
    var ca_1: f32;

    Q_1 = Q;
    a_7 = a_6;
    flip_5 = flip_4;
    beat_1 = beat;
    dims_9 = dims_8;
    let _e23 = flip_5;
    if _e23 {
        let _e24 = a_7;
        local_6 = (cos(_e24) < 0f);
    } else {
        let _e28 = beat_1;
        local_6 = (_e28 > 2.5f);
    }
    let _e32 = local_6;
    incoming = _e32;
    let _e34 = Q_1;
    H = _e34;
    let _e36 = incoming;
    if _e36 {
        {
            loop {
                let _e39 = i_6;
                if !((_e39 < 5i)) {
                    break;
                }
                {
                    let _e46 = i_6;
                    let _e48 = beat_1;
                    if (f32(_e46) >= _e48) {
                        let _e50 = H;
                        let _e51 = i_6;
                        let _e54 = dims_9;
                        let _e55 = glt_turn(_e50, f32(_e51), 1f, _e54);
                        H = _e55;
                    }
                }
                continuing {
                    let _e43 = i_6;
                    i_6 = (_e43 + 1i);
                }
            }
        }
    } else {
        {
            loop {
                let _e58 = i_7;
                if !((_e58 >= 0i)) {
                    break;
                }
                {
                    let _e65 = i_7;
                    let _e67 = beat_1;
                    if (f32(_e65) < _e67) {
                        let _e69 = H;
                        let _e70 = i_7;
                        let _e74 = dims_9;
                        let _e75 = glt_turn(_e69, f32(_e70), -1f, _e74);
                        H = _e75;
                    }
                }
                continuing {
                    let _e62 = i_7;
                    i_7 = (_e62 - 1i);
                }
            }
        }
    }
    let _e76 = H;
    let _e77 = dims_9;
    st = clamp((_e76 / _e77), vec2(0f), vec2(1f));
    let _e85 = incoming;
    if _e85 {
        let _e86 = st;
        let _e87 = glt_getToColor(_e86);
        local_7 = _e87;
    } else {
        let _e88 = st;
        let _e89 = glt_getFromColor(_e88);
        local_7 = _e89;
    }
    let _e91 = local_7;
    col = _e91;
    let _e93 = glt_progress;
    env = sin((glt_PI * clamp(_e93, 0f, 1f)));
    let _e100 = Q_1;
    tf = abs((fract(_e100) - vec2(0.5f)));
    let _e109 = tf;
    let _e111 = tf;
    let _e115 = env;
    seam = (smoothstep(0.485f, 0.5f, max(_e109.x, _e111.y)) * _e115);
    let _e120 = flip_5;
    if _e120 {
        {
            let _e121 = a_7;
            sa_1 = sin(_e121);
            let _e124 = a_7;
            ca_1 = cos(_e124);
            let _e129 = sa_1;
            let _e131 = sa_1;
            let _e135 = ca_1;
            let _e138 = sa_1;
            light = ((1f - ((0.5f * _e129) * _e131)) + ((0.2f * abs(_e135)) * _e138));
        }
    }
    let _e141 = col;
    let _e143 = col;
    let _e147 = seam;
    let _e150 = light;
    let _e152 = (_e143.xyz * ((1f - (0.5f * _e147)) * _e150));
    col.x = _e152.x;
    col.y = _e152.y;
    col.z = _e152.z;
    let _e159 = col;
    return _e159;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var n: f32 = 4f;
    var local_8: vec2<f32>;
    var dims_10: vec2<f32>;
    var P_2: vec2<f32>;
    var t: f32;
    var local_9: f32;
    var local_10: f32;
    var beat_2: f32;
    var local_11: f32;
    var start: f32;
    var flip_6: bool;
    var local_12: f32;
    var f_6: f32;
    var local_13: f32;
    var size_2: f32;
    var local_14: f32;
    var org: vec2<f32>;
    var b0_: vec2<f32>;
    var dir_2: f32;
    var q1_: vec2<f32>;
    var q2_: vec2<f32>;
    var a1_: f32 = 0f;
    var a2_: f32 = 0f;
    var lift1_: f32 = -1f;
    var lift2_: f32 = -1f;
    var cov1_: f32 = 0f;
    var cov2_: f32 = 0f;
    var j: i32 = 0i;
    var lo_3: vec2<f32>;
    var c_8: vec2<f32>;
    var local_15: f32;
    var a_8: f32;
    var k_1: vec4<f32>;
    var local_16: f32;
    var cov: f32;
    var shade: f32 = 0f;
    var j_1: i32 = 0i;
    var lo_4: vec2<f32>;
    var c_9: vec2<f32>;
    var local_17: f32;
    var a_9: f32;
    var lift_1: f32;
    var k_2: vec4<f32>;
    var local_18: f32;
    var local_19: vec4<f32>;
    var col_1: vec4<f32>;

    uv_1 = uv;
    let _e18 = glt_ratio;
    if (_e18 >= 1f) {
        let _e21 = n;
        let _e22 = glt_ratio;
        let _e27 = n;
        local_8 = vec2<f32>(floor(((_e21 * _e22) + 0.5f)), _e27);
    } else {
        let _e29 = n;
        let _e30 = n;
        let _e31 = glt_ratio;
        local_8 = vec2<f32>(_e29, floor(((_e30 / _e31) + 0.5f)));
    }
    let _e38 = local_8;
    dims_10 = _e38;
    let _e40 = uv_1;
    let _e41 = dims_10;
    P_2 = (_e40 * _e41);
    let _e44 = glt_progress;
    t = (_e44 * 5.3f);
    let _e50 = t;
    if (_e50 < 2f) {
        let _e53 = t;
        local_10 = floor(_e53);
    } else {
        let _e55 = t;
        if (_e55 < 3.3f) {
            local_9 = 2f;
        } else {
            let _e61 = t;
            local_9 = min((floor((_e61 - glt_FLIP)) + 1f), 4f);
        }
        let _e69 = local_9;
        local_10 = _e69;
    }
    let _e71 = local_10;
    beat_2 = _e71;
    let _e73 = beat_2;
    if (_e73 < 2.5f) {
        let _e76 = beat_2;
        local_11 = _e76;
    } else {
        let _e77 = beat_2;
        local_11 = ((_e77 - 1f) + glt_FLIP);
    }
    let _e82 = local_11;
    start = _e82;
    let _e84 = beat_2;
    flip_6 = (_e84 == 2f);
    let _e88 = t;
    let _e89 = start;
    let _e91 = flip_6;
    if _e91 {
        local_12 = glt_FLIP;
    } else {
        local_12 = 1f;
    }
    let _e94 = local_12;
    f_6 = clamp(((_e88 - _e89) / _e94), 0f, 1f);
    let _e100 = flip_6;
    if _e100 {
        local_13 = 1f;
    } else {
        local_13 = 2f;
    }
    let _e104 = local_13;
    size_2 = _e104;
    let _e106 = flip_6;
    if _e106 {
        local_14 = 0f;
    } else {
        let _e108 = beat_2;
        let _e109 = glt_offsetOf(_e108);
        local_14 = _e109;
    }
    let _e111 = local_14;
    org = vec2(_e111);
    let _e114 = P_2;
    let _e115 = org;
    let _e117 = size_2;
    b0_ = floor(((_e114 - _e115) / vec2(_e117)));
    let _e122 = beat_2;
    let _e123 = glt_dirOf(_e122);
    dir_2 = _e123;
    let _e125 = P_2;
    q1_ = _e125;
    let _e127 = P_2;
    q2_ = _e127;
    loop {
        let _e145 = j;
        if !((_e145 < 9i)) {
            break;
        }
        {
            let _e152 = org;
            let _e153 = size_2;
            let _e154 = b0_;
            let _e155 = j;
            let _e156 = f32(_e155);
            let _e162 = j;
            lo_3 = (_e152 + (_e153 * ((_e154 + vec2<f32>((_e156 - (floor((_e156 / 3f)) * 3f)), floor((f32(_e162) / 3f)))) - vec2(1f))));
            let _e175 = lo_3;
            let _e176 = size_2;
            let _e177 = dims_10;
            let _e178 = glt_inside(_e175, _e176, _e177);
            if _e178 {
                {
                    let _e179 = lo_3;
                    let _e181 = size_2;
                    c_8 = (_e179 + vec2((0.5f * _e181)));
                    let _e186 = flip_6;
                    if _e186 {
                        let _e187 = f_6;
                        let _e188 = c_8;
                        let _e189 = dims_10;
                        let _e190 = glt_flipAngle(_e187, _e188, _e189);
                        local_15 = _e190;
                    } else {
                        let _e191 = f_6;
                        let _e192 = c_8;
                        let _e193 = org;
                        let _e195 = dims_10;
                        let _e196 = glt_turnAngle(_e191, _e192, _e193.x, _e195);
                        local_15 = _e196;
                    }
                    let _e198 = local_15;
                    a_8 = _e198;
                    let _e200 = P_2;
                    let _e201 = c_8;
                    let _e202 = a_8;
                    let _e203 = flip_6;
                    let _e204 = dir_2;
                    let _e205 = glt_card(_e200, _e201, _e202, _e203, _e204);
                    k_1 = _e205;
                    let _e207 = k_1;
                    if (_e207.w >= 0f) {
                        {
                            let _e211 = k_1;
                            if (_e211.z > 0.001f) {
                                let _e215 = k_1;
                                local_16 = clamp((_e215.w / glt_AA), 0f, 1f);
                            } else {
                                local_16 = 1f;
                            }
                            let _e223 = local_16;
                            cov = _e223;
                            let _e225 = k_1;
                            let _e227 = lift1_;
                            if (_e225.z > _e227) {
                                {
                                    let _e229 = q1_;
                                    q2_ = _e229;
                                    let _e230 = a1_;
                                    a2_ = _e230;
                                    let _e231 = lift1_;
                                    lift2_ = _e231;
                                    let _e232 = cov1_;
                                    cov2_ = _e232;
                                    let _e233 = c_8;
                                    let _e234 = k_1;
                                    q1_ = (_e233 + _e234.xy);
                                    let _e237 = a_8;
                                    a1_ = _e237;
                                    let _e238 = k_1;
                                    lift1_ = _e238.z;
                                    let _e240 = cov;
                                    cov1_ = _e240;
                                }
                            } else {
                                let _e241 = k_1;
                                let _e243 = lift2_;
                                if (_e241.z > _e243) {
                                    {
                                        let _e245 = c_8;
                                        let _e246 = k_1;
                                        q2_ = (_e245 + _e246.xy);
                                        let _e249 = a_8;
                                        a2_ = _e249;
                                        let _e250 = k_1;
                                        lift2_ = _e250.z;
                                        let _e252 = cov;
                                        cov2_ = _e252;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
        continuing {
            let _e149 = j;
            j = (_e149 + 1i);
        }
    }
    let _e253 = flip_6;
    let _e255 = org;
    let _e257 = b0_;
    let _e261 = dims_10;
    let _e262 = glt_inside((_e255 + (2f * _e257)), 2f, _e261);
    if (!(_e253) && !(_e262)) {
        {
            let _e265 = lift1_;
            if (_e265 < 0f) {
                {
                    let _e268 = P_2;
                    q1_ = _e268;
                    a1_ = 0f;
                    lift1_ = 0f;
                    cov1_ = 1f;
                }
            } else {
                let _e272 = lift2_;
                if (_e272 < 0f) {
                    {
                        let _e275 = P_2;
                        q2_ = _e275;
                        a2_ = 0f;
                        lift2_ = 0f;
                        cov2_ = 1f;
                    }
                }
            }
        }
    }
    loop {
        let _e283 = j_1;
        if !((_e283 < 9i)) {
            break;
        }
        {
            let _e290 = org;
            let _e291 = size_2;
            let _e292 = b0_;
            let _e293 = j_1;
            let _e294 = f32(_e293);
            let _e300 = j_1;
            lo_4 = (_e290 + (_e291 * ((_e292 + vec2<f32>((_e294 - (floor((_e294 / 3f)) * 3f)), floor((f32(_e300) / 3f)))) - vec2(1f))));
            let _e313 = lo_4;
            let _e314 = size_2;
            let _e315 = dims_10;
            let _e316 = glt_inside(_e313, _e314, _e315);
            if _e316 {
                {
                    let _e317 = lo_4;
                    let _e319 = size_2;
                    c_9 = (_e317 + vec2((0.5f * _e319)));
                    let _e324 = flip_6;
                    if _e324 {
                        let _e325 = f_6;
                        let _e326 = c_9;
                        let _e327 = dims_10;
                        let _e328 = glt_flipAngle(_e325, _e326, _e327);
                        local_17 = _e328;
                    } else {
                        let _e329 = f_6;
                        let _e330 = c_9;
                        let _e331 = org;
                        let _e333 = dims_10;
                        let _e334 = glt_turnAngle(_e329, _e330, _e331.x, _e333);
                        local_17 = _e334;
                    }
                    let _e336 = local_17;
                    a_9 = _e336;
                    let _e338 = a_9;
                    let _e339 = flip_6;
                    let _e340 = glt_liftOf(_e338, _e339);
                    lift_1 = _e340;
                    let _e342 = lift_1;
                    let _e343 = lift1_;
                    if (_e342 > (_e343 + 0.01f)) {
                        {
                            let _e347 = P_2;
                            let _e348 = lift_1;
                            let _e351 = c_9;
                            let _e352 = a_9;
                            let _e353 = flip_6;
                            let _e354 = dir_2;
                            let _e355 = glt_card((_e347 - (glt_SHADOW_OFFSET * _e348)), _e351, _e352, _e353, _e354);
                            k_2 = _e355;
                            let _e357 = shade;
                            let _e358 = lift_1;
                            let _e359 = lift1_;
                            let _e363 = flip_6;
                            if _e363 {
                                local_18 = -0.08f;
                            } else {
                                local_18 = -0.25f;
                            }
                            let _e369 = local_18;
                            let _e371 = k_2;
                            shade = max(_e357, ((_e358 - max(_e359, 0f)) * smoothstep(_e369, 0.04f, _e371.w)));
                        }
                    }
                }
            }
        }
        continuing {
            let _e287 = j_1;
            j_1 = (_e287 + 1i);
        }
    }
    let _e376 = flip_6;
    if _e376 {
        let _e377 = P_2;
        let _e379 = beat_2;
        let _e380 = dims_10;
        let _e381 = glt_layer(_e377, glt_PI, true, _e379, _e380);
        local_19 = _e381;
    } else {
        local_19 = glt_backColor;
    }
    let _e383 = local_19;
    col_1 = _e383;
    let _e385 = lift2_;
    if (_e385 >= 0f) {
        let _e388 = col_1;
        let _e389 = q2_;
        let _e390 = a2_;
        let _e391 = flip_6;
        let _e392 = beat_2;
        let _e393 = dims_10;
        let _e394 = glt_layer(_e389, _e390, _e391, _e392, _e393);
        let _e395 = cov2_;
        col_1 = mix(_e388, _e394, vec4(_e395));
    }
    let _e398 = lift1_;
    if (_e398 >= 0f) {
        let _e401 = col_1;
        let _e402 = q1_;
        let _e403 = a1_;
        let _e404 = flip_6;
        let _e405 = beat_2;
        let _e406 = dims_10;
        let _e407 = glt_layer(_e402, _e403, _e404, _e405, _e406);
        let _e408 = cov1_;
        col_1 = mix(_e401, _e407, vec4(_e408));
    }
    let _e411 = col_1;
    let _e413 = col_1;
    let _e419 = shade;
    let _e422 = (_e413.xyz * (1f - (0.42000002f * _e419)));
    col_1.x = _e422.x;
    col_1.y = _e422.y;
    col_1.z = _e422.z;
    let _e429 = col_1;
    return _e429;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
