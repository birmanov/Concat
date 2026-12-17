// SPDX-License-Identifier: MIT
// GeometricCollage from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_cells: i32 = 2i;

const glt_stagger: f32 = 1f;

const glt_plates: bool = true;

const glt_color1_: vec4<f32> = vec4<f32>(0.89f, 0.22f, 0.17f, 1f);

const glt_color2_: vec4<f32> = vec4<f32>(0.97f, 0.77f, 0.15f, 1f);

const glt_color3_: vec4<f32> = vec4<f32>(0.14f, 0.32f, 0.66f, 1f);

const glt_shadow: f32 = 0.6f;

const glt_PI: f32 = 3.1415927f;

const glt_DUR: f32 = 0.24f;

const glt_GAP: f32 = 0.07f;

const glt_LEAD: f32 = 0.06f;

const glt_SETTLE: f32 = 0.8f;

const glt_EDGE: f32 = 0.002f;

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
    let _e18 = v_1;
    v3_ = fract((vec3<f32>(_e18.xyx) * 0.1031f));
    let _e25 = v3_;
    let _e26 = v3_;
    let _e27 = v3_;
    v3_ = (_e25 + vec3(dot(_e26, (_e27.yzx + vec3(33.33f)))));
    let _e35 = v3_;
    let _e37 = v3_;
    let _e40 = v3_;
    return fract(((_e35.x + _e37.y) * _e40.z));
}

fn glt_orient(l: vec2<f32>, k: f32) -> vec2<f32> {
    var l_1: vec2<f32>;
    var k_1: f32;
    var c: vec2<f32>;

    l_1 = l;
    k_1 = k;
    let _e20 = l_1;
    c = (_e20 - vec2(0.5f));
    let _e25 = k_1;
    if (_e25 < 0.5f) {
        let _e28 = l_1;
        return _e28;
    }
    let _e29 = k_1;
    if (_e29 < 1.5f) {
        let _e32 = c;
        let _e35 = c;
        return (vec2<f32>(-(_e32.y), _e35.x) + vec2(0.5f));
    }
    let _e41 = k_1;
    if (_e41 < 2.5f) {
        let _e45 = c;
        return (vec2(0.5f) - _e45);
    }
    let _e48 = c;
    let _e50 = c;
    return (vec2<f32>(_e48.y, -(_e50.x)) + vec2(0.5f));
}

fn glt_pivotCorner(k_2: f32) -> vec2<f32> {
    var k_3: f32;

    k_3 = k_2;
    let _e18 = k_3;
    if (_e18 < 0.5f) {
        return vec2<f32>(0f, 0f);
    }
    let _e24 = k_3;
    if (_e24 < 1.5f) {
        return vec2<f32>(0f, 1f);
    }
    let _e30 = k_3;
    if (_e30 < 2.5f) {
        return vec2<f32>(1f, 1f);
    }
    return vec2<f32>(1f, 0f);
}

fn glt_shapeDist(o: vec2<f32>, type_16: f32) -> f32 {
    var o_1: vec2<f32>;
    var type_17: f32;

    o_1 = o;
    type_17 = type_16;
    let _e20 = type_17;
    if (_e20 < 0.5f) {
        let _e23 = o_1;
        return (length(_e23) - 1f);
    }
    let _e27 = type_17;
    if (_e27 < 1.5f) {
        let _e30 = o_1;
        return (length((_e30 - vec2<f32>(0.5f, 0f))) - 0.5f);
    }
    let _e38 = o_1;
    let _e40 = o_1;
    return (((_e38.x + _e40.y) - 1f) * 0.70710677f);
}

fn glt_pieceDist(l_2: vec2<f32>, cell: vec2<f32>, piece: f32) -> f32 {
    var l_3: vec2<f32>;
    var cell_1: vec2<f32>;
    var piece_1: f32;
    var k_4: f32;
    var sd: f32;
    var local: f32;

    l_3 = l_2;
    cell_1 = cell;
    piece_1 = piece;
    let _e22 = cell_1;
    let _e26 = glt_hash12_((_e22 + vec2(1.7f)));
    k_4 = floor((_e26 * 4f));
    let _e31 = l_3;
    let _e32 = k_4;
    let _e33 = glt_orient(_e31, _e32);
    let _e34 = cell_1;
    let _e37 = cell_1;
    let _e42 = ((_e34.x + (2f * _e37.y)) + 1f);
    let _e48 = glt_shapeDist(_e33, (_e42 - (floor((_e42 / 3f)) * 3f)));
    sd = _e48;
    let _e50 = piece_1;
    if (_e50 > 0.5f) {
        let _e53 = sd;
        local = -(_e53);
    } else {
        let _e55 = sd;
        local = _e55;
    }
    let _e57 = local;
    return _e57;
}

fn glt_boxDist(l_4: vec2<f32>) -> f32 {
    var l_5: vec2<f32>;

    l_5 = l_4;
    let _e18 = l_5;
    let _e20 = l_5;
    let _e24 = l_5;
    let _e28 = l_5;
    return min(min(_e18.x, _e20.y), min((1f - _e24.x), (1f - _e28.y)));
}

fn glt_easeOutCubic(t: f32) -> f32 {
    var t_1: f32;
    var u: f32;

    t_1 = t;
    let _e19 = t_1;
    u = (1f - clamp(_e19, 0f, 1f));
    let _e26 = u;
    let _e27 = u;
    let _e29 = u;
    return (1f - ((_e26 * _e27) * _e29));
}

fn glt_lift(t_2: f32) -> f32 {
    var t_3: f32;

    t_3 = t_2;
    let _e21 = t_3;
    return (1f - smoothstep(0.3f, 1f, _e21));
}

fn glt_spread() -> f32 {
    return 0.61f;
}

fn glt_swing() -> f32 {
    let _e23 = glt_spread();
    return (0.85f - _e23);
}

fn glt_startTime(cell_2: vec2<f32>, n: vec2<f32>) -> f32 {
    var cell_3: vec2<f32>;
    var n_1: vec2<f32>;
    var order: f32;

    cell_3 = cell_2;
    n_1 = n;
    let _e20 = cell_3;
    let _e22 = n_1;
    let _e26 = cell_3;
    let _e30 = n_1;
    let _e32 = n_1;
    order = ((_e20.x + ((_e22.y - 1f) - _e26.y)) / max(((_e30.x + _e32.y) - 2f), 1f));
    let _e41 = order;
    let _e45 = cell_3;
    let _e49 = glt_hash12_((_e45 + vec2(4.4f)));
    order = clamp(((_e41 * 0.75f) + (0.25f * _e49)), 0f, 1f);
    let _e55 = glt_spread();
    let _e56 = order;
    return (glt_LEAD + (_e55 * _e56));
}

fn glt_swingPoint(p_4: vec2<f32>, cell_4: vec2<f32>, cs: vec2<f32>, piece_2: f32, t_4: f32) -> vec3<f32> {
    var p_5: vec2<f32>;
    var cell_5: vec2<f32>;
    var cs_1: vec2<f32>;
    var piece_3: f32;
    var t_5: f32;
    var pc: vec2<f32>;
    var local_1: vec2<f32>;
    var piv: vec2<f32>;
    var local_2: f32;
    var sgn: f32;
    var s: f32;
    var a: f32;
    var ca: f32;
    var sa: f32;
    var d: vec2<f32>;

    p_5 = p_4;
    cell_5 = cell_4;
    cs_1 = cs;
    piece_3 = piece_2;
    t_5 = t_4;
    let _e26 = cell_5;
    let _e30 = glt_hash12_((_e26 + vec2(1.7f)));
    let _e34 = glt_pivotCorner(floor((_e30 * 4f)));
    pc = _e34;
    let _e36 = cell_5;
    let _e37 = piece_3;
    if (_e37 < 0.5f) {
        let _e40 = pc;
        local_1 = _e40;
    } else {
        let _e42 = pc;
        local_1 = (vec2(1f) - _e42);
    }
    let _e46 = local_1;
    let _e48 = cs_1;
    piv = ((_e36 + _e46) * _e48);
    let _e51 = cell_5;
    let _e52 = piece_3;
    let _e58 = glt_hash12_((_e51 + vec2<f32>((_e52 * 3.3f), 5.2f)));
    if (_e58 < 0.5f) {
        local_2 = -1f;
    } else {
        local_2 = 1f;
    }
    let _e65 = local_2;
    sgn = _e65;
    let _e69 = t_5;
    let _e73 = t_5;
    let _e74 = glt_lift(_e73);
    s = (smoothstep(0f, 0.45f, _e69) * (1f + (0.1f * _e74)));
    let _e79 = sgn;
    let _e84 = t_5;
    let _e86 = glt_easeOutCubic((_e84 / glt_SETTLE));
    a = (((_e79 * 0.5f) * glt_PI) * (1f - _e86));
    let _e90 = a;
    ca = cos(_e90);
    let _e93 = a;
    sa = sin(_e93);
    let _e96 = p_5;
    let _e97 = piv;
    d = (_e96 - _e97);
    let _e100 = ca;
    let _e101 = d;
    let _e104 = sa;
    let _e105 = d;
    let _e109 = sa;
    let _e111 = d;
    let _e114 = ca;
    let _e115 = d;
    let _e120 = s;
    d = (vec2<f32>(((_e100 * _e101.x) + (_e104 * _e105.y)), ((-(_e109) * _e111.x) + (_e114 * _e115.y))) / vec2(max(_e120, 0.001f)));
    let _e125 = piv;
    let _e126 = d;
    let _e128 = cs_1;
    let _e130 = cell_5;
    let _e131 = (((_e125 + _e126) / _e128) - _e130);
    let _e132 = s;
    return vec3<f32>(_e131.x, _e131.y, _e132);
}

fn glt_layerCover(p_6: vec2<f32>, cell_6: vec2<f32>, cs_2: vec2<f32>, piece_4: f32, t_6: f32) -> vec3<f32> {
    var p_7: vec2<f32>;
    var cell_7: vec2<f32>;
    var cs_3: vec2<f32>;
    var piece_5: f32;
    var t_7: f32;
    var q: vec3<f32>;
    var e: f32;
    var m: f32;

    p_7 = p_6;
    cell_7 = cell_6;
    cs_3 = cs_2;
    piece_5 = piece_4;
    t_7 = t_6;
    let _e26 = p_7;
    let _e27 = cell_7;
    let _e28 = cs_3;
    let _e29 = piece_5;
    let _e30 = t_7;
    let _e31 = glt_swingPoint(_e26, _e27, _e28, _e29, _e30);
    q = _e31;
    let _e33 = q;
    if (_e33.z < 0.01f) {
        return vec3(0f);
    }
    let _e39 = cs_3;
    let _e41 = cs_3;
    let _e44 = q;
    e = (glt_EDGE / (min(_e39.x, _e41.y) * _e44.z));
    let _e49 = q;
    let _e51 = glt_boxDist(_e49.xy);
    let _e52 = e;
    let _e59 = q;
    let _e61 = cell_7;
    let _e62 = piece_5;
    let _e63 = glt_pieceDist(_e59.xy, _e61, _e62);
    let _e65 = e;
    m = (clamp(((_e51 / _e52) + 0.5f), 0f, 1f) * clamp(((-(_e63) / _e65) + 0.5f), 0f, 1f));
    let _e74 = m;
    let _e75 = q;
    let _e81 = clamp(_e75.xy, vec2(0f), vec2(1f));
    return vec3<f32>(_e74, _e81.x, _e81.y);
}

fn glt_layerShadow(p_8: vec2<f32>, cell_8: vec2<f32>, cs_4: vec2<f32>, piece_6: f32, t_8: f32) -> f32 {
    var p_9: vec2<f32>;
    var cell_9: vec2<f32>;
    var cs_5: vec2<f32>;
    var piece_7: f32;
    var t_9: f32;
    var h: f32;
    var q_1: vec3<f32>;
    var soft: f32;

    p_9 = p_8;
    cell_9 = cell_8;
    cs_5 = cs_4;
    piece_7 = piece_6;
    t_9 = t_8;
    let _e26 = t_9;
    let _e27 = glt_lift(_e26);
    h = _e27;
    let _e29 = p_9;
    let _e34 = h;
    let _e36 = cs_5;
    let _e40 = cell_9;
    let _e41 = cs_5;
    let _e42 = piece_7;
    let _e43 = t_9;
    let _e44 = glt_swingPoint((_e29 - ((vec2<f32>(0.07f, -0.1f) * _e34) * _e36.y)), _e40, _e41, _e42, _e43);
    q_1 = _e44;
    let _e46 = q_1;
    if (_e46.z < 0.01f) {
        return 0f;
    }
    let _e53 = h;
    soft = (0.02f + (0.05f * _e53));
    let _e57 = h;
    let _e59 = soft;
    let _e61 = soft;
    let _e62 = q_1;
    let _e64 = cell_9;
    let _e65 = piece_7;
    let _e66 = glt_pieceDist(_e62.xy, _e64, _e65);
    let _e70 = soft;
    let _e72 = soft;
    let _e73 = q_1;
    let _e75 = glt_boxDist(_e73.xy);
    return ((_e57 * (1f - smoothstep(-(_e59), _e61, _e66))) * smoothstep(-(_e70), _e72, _e75));
}

fn glt_plateColor(cell_10: vec2<f32>, piece_8: f32) -> vec4<f32> {
    var cell_11: vec2<f32>;
    var piece_9: f32;
    var c_1: f32;
    var local_3: vec4<f32>;
    var local_4: vec4<f32>;

    cell_11 = cell_10;
    piece_9 = piece_8;
    let _e20 = cell_11;
    let _e26 = glt_hash12_(((_e20 * 1.3f) + vec2(0.7f)));
    let _e30 = piece_9;
    let _e31 = (floor((_e26 * 3f)) + _e30);
    c_1 = (_e31 - (floor((_e31 / 3f)) * 3f));
    let _e38 = c_1;
    if (_e38 < 0.5f) {
        local_4 = glt_color1_;
    } else {
        let _e41 = c_1;
        if (_e41 < 1.5f) {
            local_3 = glt_color2_;
        } else {
            local_3 = glt_color3_;
        }
        let _e45 = local_3;
        local_4 = _e45;
    }
    let _e47 = local_4;
    return _e47;
}

fn glt_premultiplied(c_2: vec4<f32>) -> vec4<f32> {
    var c_3: vec4<f32>;

    c_3 = c_2;
    let _e18 = c_3;
    let _e20 = c_3;
    let _e22 = (_e18.xyz * _e20.w);
    let _e23 = c_3;
    return vec4<f32>(_e22.x, _e22.y, _e22.z, _e23.w);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var local_5: i32;
    var kc: f32;
    var local_6: vec2<f32>;
    var n_2: vec2<f32>;
    var cs_6: vec2<f32>;
    var p_10: vec2<f32>;
    var cell0_: vec2<f32>;
    var sw: f32;
    var l0_: vec2<f32>;
    var t00_: f32;
    var sd0_: f32;
    var e0_: f32;
    var local_7: f32;
    var local_8: f32;
    var landed: f32;
    var top: vec4<f32> = vec4<f32>(-1f, 0f, 0f, 0f);
    var topPos: vec4<f32> = vec4(0f);
    var und: vec4<f32> = vec4<f32>(-1f, 0f, 0f, 0f);
    var undPos: vec4<f32> = vec4(0f);
    var dy: i32 = -1i;
    var dx: i32;
    var cell_12: vec2<f32>;
    var tc: f32;
    var pc_1: i32;
    var piece_10: f32;
    var t0_: f32;
    var tp: f32;
    var ly: i32;
    var local_9: f32;
    var isPlate: f32;
    var ts: f32;
    var t_10: f32;
    var L: vec3<f32>;
    var cur: vec4<f32>;
    var curPos: vec4<f32>;
    var local_10: f32;
    var c_4: vec4<f32>;
    var local_11: vec4<f32>;
    var uc: vec4<f32>;
    var local_12: vec4<f32>;
    var tc_1: vec4<f32>;
    var sh: f32 = 0f;
    var dy_1: i32 = -1i;
    var dx_1: i32;
    var cell_13: vec2<f32>;
    var tc_2: f32;
    var pc_2: i32;
    var piece_11: f32;
    var t0_1: f32;
    var tp_1: f32;
    var ly_1: i32;
    var local_13: f32;
    var isPlate_1: f32;
    var ts_1: f32;
    var t_11: f32;
    var local_14: vec4<f32>;

    uv_1 = uv;
    if false {
        local_5 = 1i;
    } else {
        local_5 = glt_cells;
    }
    let _e23 = local_5;
    kc = f32(_e23);
    let _e26 = glt_ratio;
    if (_e26 >= 1f) {
        let _e30 = glt_ratio;
        let _e31 = kc;
        let _e37 = kc;
        local_6 = vec2<f32>(max(1f, floor(((_e30 * _e31) + 0.5f))), _e37);
    } else {
        let _e39 = kc;
        let _e41 = kc;
        let _e42 = glt_ratio;
        local_6 = vec2<f32>(_e39, max(1f, floor(((_e41 / _e42) + 0.5f))));
    }
    let _e50 = local_6;
    n_2 = _e50;
    let _e52 = glt_ratio;
    let _e55 = n_2;
    cs_6 = (vec2<f32>(_e52, 1f) / _e55);
    let _e58 = uv_1;
    let _e59 = glt_ratio;
    p_10 = (_e58 * vec2<f32>(_e59, 1f));
    let _e64 = p_10;
    let _e65 = cs_6;
    cell0_ = floor((_e64 / _e65));
    let _e69 = glt_swing();
    sw = _e69;
    let _e71 = p_10;
    let _e72 = cs_6;
    let _e74 = cell0_;
    l0_ = ((_e71 / _e72) - _e74);
    let _e77 = cell0_;
    let _e78 = n_2;
    let _e79 = glt_startTime(_e77, _e78);
    t00_ = _e79;
    let _e81 = l0_;
    let _e82 = cell0_;
    let _e84 = glt_pieceDist(_e81, _e82, 0f);
    sd0_ = _e84;
    let _e86 = cs_6;
    let _e88 = cs_6;
    e0_ = (glt_EDGE / min(_e86.x, _e88.y));
    let _e93 = glt_progress;
    let _e94 = t00_;
    let _e95 = sw;
    if (_e93 >= (_e94 + _e95)) {
        let _e98 = sd0_;
        let _e100 = e0_;
        local_7 = clamp(((-(_e98) / _e100) + 0.5f), 0f, 1f);
    } else {
        local_7 = 0f;
    }
    let _e109 = local_7;
    let _e110 = glt_progress;
    let _e111 = t00_;
    let _e113 = sw;
    if (_e110 >= ((_e111 + glt_GAP) + _e113)) {
        let _e116 = sd0_;
        let _e117 = e0_;
        local_8 = clamp(((_e116 / _e117) + 0.5f), 0f, 1f);
    } else {
        local_8 = 0f;
    }
    let _e126 = local_8;
    landed = (_e109 + _e126);
    loop {
        let _e152 = dy;
        if !((_e152 <= 1i)) {
            break;
        }
        {
            dx = -1i;
            loop {
                let _e162 = dx;
                if !((_e162 <= 1i)) {
                    break;
                }
                {
                    let _e169 = cell0_;
                    let _e170 = dx;
                    let _e172 = dy;
                    cell_12 = (_e169 + vec2<f32>(f32(_e170), f32(_e172)));
                    let _e177 = cell_12;
                    let _e181 = cell_12;
                    let _e186 = cell_12;
                    let _e188 = n_2;
                    let _e192 = cell_12;
                    let _e194 = n_2;
                    if ((((_e177.x < 0f) || (_e181.y < 0f)) || (_e186.x >= _e188.x)) || (_e192.y >= _e194.y)) {
                        continue;
                    }
                    let _e198 = cell_12;
                    let _e199 = n_2;
                    let _e200 = glt_startTime(_e198, _e199);
                    tc = _e200;
                    pc_1 = 0i;
                    loop {
                        let _e204 = pc_1;
                        if !((_e204 < 2i)) {
                            break;
                        }
                        {
                            let _e211 = pc_1;
                            piece_10 = f32(_e211);
                            let _e214 = tc;
                            let _e215 = piece_10;
                            t0_ = (_e214 + (glt_GAP * _e215));
                            let _e219 = glt_progress;
                            let _e220 = t0_;
                            let _e222 = sw;
                            tp = ((_e219 - _e220) / _e222);
                            ly = 0i;
                            loop {
                                let _e227 = ly;
                                if !((_e227 < 2i)) {
                                    break;
                                }
                                {
                                    let _e234 = ly;
                                    if (_e234 == 0i) {
                                        local_9 = 1f;
                                    } else {
                                        local_9 = 0f;
                                    }
                                    let _e240 = local_9;
                                    isPlate = _e240;
                                    let _e242 = isPlate;
                                    if ((_e242 > 0.5f) && false) {
                                        continue;
                                    }
                                    let _e248 = t0_;
                                    let _e249 = isPlate;
                                    ts = (_e248 - (glt_LEAD * _e249));
                                    let _e253 = glt_progress;
                                    let _e254 = ts;
                                    let _e256 = sw;
                                    t_10 = ((_e253 - _e254) / _e256);
                                    let _e259 = t_10;
                                    let _e262 = tp;
                                    let _e266 = isPlate;
                                    let _e269 = tp;
                                    if (((_e259 <= 0f) || (_e262 >= 1f)) || ((_e266 > 0.5f) && (_e269 >= glt_SETTLE))) {
                                        continue;
                                    }
                                    let _e273 = p_10;
                                    let _e274 = cell_12;
                                    let _e275 = cs_6;
                                    let _e276 = piece_10;
                                    let _e277 = t_10;
                                    let _e280 = glt_layerCover(_e273, _e274, _e275, _e276, min(_e277, 1f));
                                    L = _e280;
                                    let _e282 = isPlate;
                                    if (_e282 > 0.5f) {
                                        let _e286 = L;
                                        let _e292 = tp;
                                        L.x = (_e286.x * (1f - smoothstep(0.7f, glt_SETTLE, _e292)));
                                    }
                                    let _e296 = L;
                                    if (_e296.x <= 0f) {
                                        continue;
                                    }
                                    let _e300 = ts;
                                    let _e301 = L;
                                    let _e303 = isPlate;
                                    let _e304 = piece_10;
                                    cur = vec4<f32>(_e300, _e301.x, _e303, _e304);
                                    let _e307 = cell_12;
                                    let _e308 = L;
                                    let _e309 = _e308.yz;
                                    curPos = vec4<f32>(_e307.x, _e307.y, _e309.x, _e309.y);
                                    let _e316 = ts;
                                    let _e317 = top;
                                    if (_e316 > _e317.x) {
                                        {
                                            let _e320 = top;
                                            und = _e320;
                                            let _e321 = topPos;
                                            undPos = _e321;
                                            let _e322 = cur;
                                            top = _e322;
                                            let _e323 = curPos;
                                            topPos = _e323;
                                        }
                                    } else {
                                        let _e324 = ts;
                                        let _e325 = und;
                                        if (_e324 > _e325.x) {
                                            {
                                                let _e328 = cur;
                                                und = _e328;
                                                let _e329 = curPos;
                                                undPos = _e329;
                                            }
                                        }
                                    }
                                }
                                continuing {
                                    let _e231 = ly;
                                    ly = (_e231 + 1i);
                                }
                            }
                        }
                        continuing {
                            let _e208 = pc_1;
                            pc_1 = (_e208 + 1i);
                        }
                    }
                }
                continuing {
                    let _e166 = dx;
                    dx = (_e166 + 1i);
                }
            }
        }
        continuing {
            let _e156 = dy;
            dy = (_e156 + 1i);
        }
    }
    let _e330 = top;
    let _e334 = und;
    let _e339 = topPos;
    let _e341 = cell0_;
    let _e345 = topPos;
    let _e347 = cell0_;
    if ((((_e330.z < 0.5f) && (_e334.x < 0f)) && (_e339.x == _e341.x)) && (_e345.y == _e347.y)) {
        {
            let _e351 = top;
            if (_e351.y < 1f) {
                let _e355 = landed;
                let _e357 = top;
                local_10 = (_e355 / (1f - _e357.y));
            } else {
                local_10 = 1f;
            }
            let _e363 = local_10;
            landed = _e363;
        }
    }
    let _e364 = uv_1;
    let _e365 = glt_getFromColor(_e364);
    let _e366 = glt_premultiplied(_e365);
    let _e367 = uv_1;
    let _e368 = glt_getToColor(_e367);
    let _e369 = glt_premultiplied(_e368);
    let _e370 = landed;
    c_4 = mix(_e366, _e369, vec4(clamp(_e370, 0f, 1f)));
    let _e377 = und;
    if (_e377.x >= 0f) {
        {
            let _e381 = und;
            if (_e381.z > 0.5f) {
                let _e385 = undPos;
                let _e387 = und;
                let _e389 = glt_plateColor(_e385.xy, _e387.w);
                local_11 = _e389;
            } else {
                let _e390 = undPos;
                let _e392 = undPos;
                let _e395 = cs_6;
                let _e397 = glt_ratio;
                let _e401 = glt_getToColor((((_e390.xy + _e392.zw) * _e395) / vec2<f32>(_e397, 1f)));
                local_11 = _e401;
            }
            let _e403 = local_11;
            uc = _e403;
            let _e405 = c_4;
            let _e406 = uc;
            let _e407 = glt_premultiplied(_e406);
            let _e408 = und;
            c_4 = mix(_e405, _e407, vec4(_e408.y));
        }
    }
    let _e412 = top;
    if (_e412.x >= 0f) {
        {
            let _e416 = top;
            if (_e416.z > 0.5f) {
                let _e420 = topPos;
                let _e422 = top;
                let _e424 = glt_plateColor(_e420.xy, _e422.w);
                local_12 = _e424;
            } else {
                let _e425 = topPos;
                let _e427 = topPos;
                let _e430 = cs_6;
                let _e432 = glt_ratio;
                let _e436 = glt_getToColor((((_e425.xy + _e427.zw) * _e430) / vec2<f32>(_e432, 1f)));
                local_12 = _e436;
            }
            let _e438 = local_12;
            tc_1 = _e438;
            let _e440 = c_4;
            let _e441 = tc_1;
            let _e442 = glt_premultiplied(_e441);
            let _e443 = top;
            c_4 = mix(_e440, _e442, vec4(_e443.y));
        }
    }
    if true {
        {
            loop {
                let _e455 = dy_1;
                if !((_e455 <= 1i)) {
                    break;
                }
                {
                    dx_1 = -1i;
                    loop {
                        let _e465 = dx_1;
                        if !((_e465 <= 1i)) {
                            break;
                        }
                        {
                            let _e472 = cell0_;
                            let _e473 = dx_1;
                            let _e475 = dy_1;
                            cell_13 = (_e472 + vec2<f32>(f32(_e473), f32(_e475)));
                            let _e480 = cell_13;
                            let _e484 = cell_13;
                            let _e489 = cell_13;
                            let _e491 = n_2;
                            let _e495 = cell_13;
                            let _e497 = n_2;
                            if ((((_e480.x < 0f) || (_e484.y < 0f)) || (_e489.x >= _e491.x)) || (_e495.y >= _e497.y)) {
                                continue;
                            }
                            let _e501 = cell_13;
                            let _e502 = n_2;
                            let _e503 = glt_startTime(_e501, _e502);
                            tc_2 = _e503;
                            pc_2 = 0i;
                            loop {
                                let _e507 = pc_2;
                                if !((_e507 < 2i)) {
                                    break;
                                }
                                {
                                    let _e514 = pc_2;
                                    piece_11 = f32(_e514);
                                    let _e517 = tc_2;
                                    let _e518 = piece_11;
                                    t0_1 = (_e517 + (glt_GAP * _e518));
                                    let _e522 = glt_progress;
                                    let _e523 = t0_1;
                                    let _e525 = sw;
                                    tp_1 = ((_e522 - _e523) / _e525);
                                    ly_1 = 0i;
                                    loop {
                                        let _e530 = ly_1;
                                        if !((_e530 < 2i)) {
                                            break;
                                        }
                                        {
                                            let _e537 = ly_1;
                                            if (_e537 == 0i) {
                                                local_13 = 1f;
                                            } else {
                                                local_13 = 0f;
                                            }
                                            let _e543 = local_13;
                                            isPlate_1 = _e543;
                                            let _e545 = isPlate_1;
                                            let _e550 = tp_1;
                                            if ((_e545 > 0.5f) && (false || (_e550 >= glt_SETTLE))) {
                                                continue;
                                            }
                                            let _e554 = t0_1;
                                            let _e555 = isPlate_1;
                                            ts_1 = (_e554 - (glt_LEAD * _e555));
                                            let _e559 = glt_progress;
                                            let _e560 = ts_1;
                                            let _e562 = sw;
                                            t_11 = ((_e559 - _e560) / _e562);
                                            let _e565 = ts_1;
                                            let _e566 = top;
                                            let _e569 = t_11;
                                            let _e573 = t_11;
                                            if (((_e565 <= _e566.x) || (_e569 <= 0f)) || (_e573 >= 1f)) {
                                                continue;
                                            }
                                            let _e577 = sh;
                                            let _e578 = p_10;
                                            let _e579 = cell_13;
                                            let _e580 = cs_6;
                                            let _e581 = piece_11;
                                            let _e582 = t_11;
                                            let _e583 = glt_layerShadow(_e578, _e579, _e580, _e581, _e582);
                                            sh = max(_e577, _e583);
                                        }
                                        continuing {
                                            let _e534 = ly_1;
                                            ly_1 = (_e534 + 1i);
                                        }
                                    }
                                }
                                continuing {
                                    let _e511 = pc_2;
                                    pc_2 = (_e511 + 1i);
                                }
                            }
                        }
                        continuing {
                            let _e469 = dx_1;
                            dx_1 = (_e469 + 1i);
                        }
                    }
                }
                continuing {
                    let _e459 = dy_1;
                    dy_1 = (_e459 + 1i);
                }
            }
        }
    }
    let _e585 = c_4;
    let _e587 = c_4;
    let _e596 = sh;
    let _e599 = (_e587.xyz * (1f - (0.42000002f * _e596)));
    c_4.x = _e599.x;
    c_4.y = _e599.y;
    c_4.z = _e599.z;
    let _e606 = c_4;
    if (_e606.w > 0f) {
        let _e610 = c_4;
        let _e612 = c_4;
        let _e615 = (_e610.xyz / vec3(_e612.w));
        let _e616 = c_4;
        local_14 = vec4<f32>(_e615.x, _e615.y, _e615.z, _e616.w);
    } else {
        local_14 = vec4(0f);
    }
    let _e625 = local_14;
    return _e625;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
