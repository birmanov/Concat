// SPDX-License-Identifier: MIT
// PuzzleCube from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_size: i32 = 3i;

const glt_gap: f32 = 0.012f;

const glt_shading: f32 = 0.6f;

const glt_background: vec4<f32> = vec4<f32>(0.04f, 0.04f, 0.05f, 1f);

const glt_PI: f32 = 3.1415927f;

const glt_STAGGER: f32 = 0.45f;

const glt_EDGE: f32 = 0.0012f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_gridSize() -> f32 {
    var local: i32;
    var local_1: i32;

    if false {
        local_1 = 2i;
    } else {
        if false {
            local = 8i;
        } else {
            local = glt_size;
        }
        let _e19 = local;
        local_1 = _e19;
    }
    let _e21 = local_1;
    return f32(_e21);
}

fn glt_groupLength(m: f32) -> f32 {
    var m_1: f32;
    var local_2: f32;

    m_1 = m;
    let _e12 = m_1;
    if (_e12 > 0f) {
        let _e16 = m_1;
        local_2 = (1f + ((_e16 - 1f) * glt_STAGGER));
    } else {
        local_2 = 0f;
    }
    let _e23 = local_2;
    return _e23;
}

fn glt_timeline(n: f32) -> vec3<f32> {
    var n_1: f32;
    var lenEven: f32;
    var lenOdd: f32;
    var u: f32;

    n_1 = n;
    let _e12 = n_1;
    let _e18 = glt_groupLength(floor(((_e12 + 1f) * 0.5f)));
    lenEven = _e18;
    let _e20 = n_1;
    let _e24 = glt_groupLength(floor((_e20 * 0.5f)));
    lenOdd = _e24;
    let _e26 = glt_progress;
    let _e35 = lenEven;
    let _e37 = lenOdd;
    u = (clamp(((_e26 - 0.05f) / 0.85f), 0f, 1f) * ((2f * _e35) + _e37));
    let _e41 = u;
    let _e42 = lenEven;
    let _e43 = lenOdd;
    return vec3<f32>(_e41, _e42, _e43);
}

fn glt_turnTime(tl: vec3<f32>, isCol: bool, idx: f32, n_2: f32) -> f32 {
    var tl_1: vec3<f32>;
    var isCol_1: bool;
    var idx_1: f32;
    var n_3: f32;
    var local_3: f32;
    var k: f32;
    var odd: bool;
    var local_4: f32;
    var local_5: f32;
    var start: f32;

    tl_1 = tl;
    isCol_1 = isCol;
    idx_1 = idx;
    n_3 = n_2;
    let _e18 = isCol_1;
    if _e18 {
        let _e19 = idx_1;
        local_3 = _e19;
    } else {
        let _e20 = n_3;
        let _e23 = idx_1;
        local_3 = ((_e20 - 1f) - _e23);
    }
    let _e26 = local_3;
    k = _e26;
    let _e28 = k;
    odd = ((_e28 - (floor((_e28 / 2f)) * 2f)) > 0.5f);
    let _e37 = odd;
    let _e38 = isCol_1;
    if (_e37 && !(_e38)) {
        return 0f;
    }
    let _e42 = odd;
    if _e42 {
        let _e44 = tl_1;
        local_5 = (2f * _e44.y);
    } else {
        let _e47 = isCol_1;
        if _e47 {
            local_4 = 0f;
        } else {
            let _e49 = tl_1;
            local_4 = _e49.y;
        }
        let _e52 = local_4;
        local_5 = _e52;
    }
    let _e54 = local_5;
    let _e55 = k;
    start = (_e54 + (floor((_e55 * 0.5f)) * glt_STAGGER));
    let _e62 = tl_1;
    let _e64 = start;
    return clamp((_e62.x - _e64), 0f, 1f);
}

fn glt_turnDir(isCol_2: bool, idx_2: f32) -> f32 {
    var isCol_3: bool;
    var idx_3: f32;
    var local_6: f32;
    var local_7: f32;

    isCol_3 = isCol_2;
    idx_3 = idx_2;
    let _e14 = idx_3;
    let _e15 = isCol_3;
    if _e15 {
        local_6 = 0f;
    } else {
        local_6 = 1f;
    }
    let _e19 = local_6;
    let _e20 = (_e14 + _e19);
    if ((_e20 - (floor((_e20 / 2f)) * 2f)) < 0.5f) {
        local_7 = 1f;
    } else {
        local_7 = -1f;
    }
    let _e32 = local_7;
    return _e32;
}

fn glt_turnAngle(t: f32) -> f32 {
    var t_1: f32;

    t_1 = t;
    let _e15 = t_1;
    let _e16 = t_1;
    let _e17 = t_1;
    let _e21 = t_1;
    return (1.5707964f * mix(_e15, ((_e16 * _e17) * (3f - (2f * _e21))), 0.8f));
}

fn glt_faceMask(fp: vec2<f32>, n_4: f32, g: f32) -> f32 {
    var fp_1: vec2<f32>;
    var n_5: f32;
    var g_1: f32;
    var cell: vec2<f32>;
    var c: vec2<f32>;
    var r: vec2<f32>;
    var d: vec2<f32>;
    var local_8: f32;
    var local_9: f32;
    var e: f32;

    fp_1 = fp;
    n_5 = n_4;
    g_1 = g;
    let _e16 = g_1;
    if (_e16 <= 0f) {
        return 1f;
    }
    let _e20 = glt_ratio;
    let _e23 = n_5;
    cell = (vec2<f32>(_e20, 1f) / vec2(_e23));
    let _e27 = fp_1;
    let _e28 = cell;
    c = (_e27 / _e28);
    let _e31 = c;
    r = floor((_e31 + vec2(0.5f)));
    let _e37 = c;
    let _e38 = r;
    let _e41 = cell;
    d = (abs((_e37 - _e38)) * _e41);
    let _e45 = r;
    let _e49 = r;
    let _e51 = n_5;
    if ((_e45.x < 0.5f) || (_e49.x > (_e51 - 0.5f))) {
        local_8 = 1f;
    } else {
        let _e57 = d;
        local_8 = _e57.x;
    }
    let _e60 = local_8;
    d.x = _e60;
    let _e62 = r;
    let _e66 = r;
    let _e68 = n_5;
    if ((_e62.y < 0.5f) || (_e66.y > (_e68 - 0.5f))) {
        local_9 = 1f;
    } else {
        let _e74 = d;
        local_9 = _e74.y;
    }
    let _e77 = local_9;
    d.y = _e77;
    let _e79 = g_1;
    e = min(glt_EDGE, (0.5f * _e79));
    let _e84 = g_1;
    let _e86 = e;
    let _e89 = g_1;
    let _e91 = e;
    let _e93 = d;
    let _e95 = d;
    return smoothstep(((0.5f * _e84) - _e86), ((0.5f * _e89) + _e91), min(_e93.x, _e95.y));
}

fn glt_isDone(tl_2: vec3<f32>, fp_2: vec2<f32>, n_6: f32) -> bool {
    var tl_3: vec3<f32>;
    var fp_3: vec2<f32>;
    var n_7: f32;
    var cell_1: vec2<f32>;

    tl_3 = tl_2;
    fp_3 = fp_2;
    n_7 = n_6;
    let _e16 = fp_3;
    let _e17 = glt_ratio;
    let _e20 = n_7;
    let _e26 = n_7;
    cell_1 = clamp(floor((_e16 / (vec2<f32>(_e17, 1f) / vec2(_e20)))), vec2(0f), vec2((_e26 - 1f)));
    let _e33 = tl_3;
    let _e35 = cell_1;
    let _e37 = n_7;
    let _e38 = glt_turnTime(_e33, true, _e35.x, _e37);
    let _e41 = tl_3;
    let _e43 = cell_1;
    let _e45 = n_7;
    let _e46 = glt_turnTime(_e41, false, _e43.y, _e45);
    return ((_e38 >= 1f) || (_e46 >= 1f));
}

fn glt_sticker(fp_4: vec2<f32>, incoming: bool, light: f32, n_8: f32, g_2: f32) -> vec4<f32> {
    var fp_5: vec2<f32>;
    var incoming_1: bool;
    var light_1: f32;
    var n_9: f32;
    var g_3: f32;
    var uv: vec2<f32>;
    var local_10: vec4<f32>;
    var img: vec4<f32>;
    var body: vec4<f32>;

    fp_5 = fp_4;
    incoming_1 = incoming;
    light_1 = light;
    n_9 = n_8;
    g_3 = g_2;
    let _e20 = fp_5;
    let _e21 = glt_ratio;
    uv = clamp((_e20 / vec2<f32>(_e21, 1f)), vec2(0f), vec2(1f));
    let _e31 = incoming_1;
    if _e31 {
        let _e32 = uv;
        let _e33 = glt_getToColor(_e32);
        local_10 = _e33;
    } else {
        let _e34 = uv;
        let _e35 = glt_getFromColor(_e34);
        local_10 = _e35;
    }
    let _e37 = local_10;
    img = _e37;
    let _e45 = light_1;
    let _e46 = (vec3<f32>(0.04f, 0.04f, 0.05f) * _e45);
    body = vec4<f32>(_e46.x, _e46.y, _e46.z, 1f);
    let _e57 = body;
    let _e58 = img;
    let _e60 = light_1;
    let _e61 = (_e58.xyz * _e60);
    let _e62 = img;
    let _e68 = fp_5;
    let _e69 = n_9;
    let _e70 = g_3;
    let _e71 = glt_faceMask(_e68, _e69, _e70);
    return mix(_e57, vec4<f32>(_e61.x, _e61.y, _e61.z, _e62.w), vec4(_e71));
}

fn glt_lighting(nrm: vec3<f32>, isCol_4: bool) -> f32 {
    var nrm_1: vec3<f32>;
    var isCol_5: bool;
    var l: vec3<f32> = vec3<f32>(-0.29319775f, 0.46073934f, 0.8377079f);

    nrm_1 = nrm;
    isCol_5 = isCol_4;
    let _e25 = isCol_5;
    if _e25 {
        let _e26 = l;
        l = _e26.yxz;
    }
    let _e30 = nrm_1;
    let _e31 = l;
    let _e33 = l;
    return (1f - (glt_shading * (1f - clamp((dot(_e30, _e31) / _e33.z), 0f, 1f))));
}

fn glt_rot(v: vec2<f32>, a: f32) -> vec2<f32> {
    var v_1: vec2<f32>;
    var a_1: f32;
    var c_1: f32;
    var s: f32;

    v_1 = v;
    a_1 = a;
    let _e14 = a_1;
    c_1 = cos(_e14);
    let _e17 = a_1;
    s = sin(_e17);
    let _e20 = c_1;
    let _e21 = v_1;
    let _e24 = s;
    let _e25 = v_1;
    let _e29 = s;
    let _e30 = v_1;
    let _e33 = c_1;
    let _e34 = v_1;
    return vec2<f32>(((_e20 * _e21.x) - (_e24 * _e25.y)), ((_e29 * _e30.x) + (_e33 * _e34.y)));
}

fn glt_sliceHit(o: vec3<f32>, d_1: vec3<f32>, a0_: f32, w: f32, S: f32, a_2: f32) -> vec4<f32> {
    var o_1: vec3<f32>;
    var d_2: vec3<f32>;
    var a0_1: f32;
    var w_1: f32;
    var S_1: f32;
    var a_3: f32;
    var lo: vec2<f32>;
    var ld: vec2<f32>;
    var local_11: f32;
    var local_12: f32;
    var local_13: f32;
    var dx: f32;
    var t1_: vec3<f32>;
    var t2_: vec3<f32>;
    var tn: vec3<f32>;
    var tf: vec3<f32>;
    var tNear: f32;
    var tFar: f32;
    var q: vec2<f32>;
    var across: f32;
    var local_14: f32;
    var local_15: f32;

    o_1 = o;
    d_2 = d_1;
    a0_1 = a0_;
    w_1 = w;
    S_1 = S;
    a_3 = a_2;
    let _e22 = o_1;
    let _e25 = S_1;
    let _e29 = S_1;
    let _e33 = a_3;
    let _e35 = glt_rot((_e22.yz - vec2<f32>((0.5f * _e25), (-0.5f * _e29))), -(_e33));
    lo = _e35;
    let _e37 = d_2;
    let _e39 = a_3;
    let _e41 = glt_rot(_e37.yz, -(_e39));
    ld = _e41;
    let _e43 = ld;
    if (abs(_e43.x) < 0.000001f) {
        local_11 = 0.000001f;
    } else {
        let _e49 = ld;
        local_11 = _e49.x;
    }
    let _e52 = local_11;
    let _e53 = ld;
    if (abs(_e53.y) < 0.000001f) {
        local_12 = 0.000001f;
    } else {
        let _e59 = ld;
        local_12 = _e59.y;
    }
    let _e62 = local_12;
    ld = vec2<f32>(_e52, _e62);
    let _e64 = d_2;
    if (abs(_e64.x) < 0.000001f) {
        local_13 = 0.000001f;
    } else {
        let _e70 = d_2;
        local_13 = _e70.x;
    }
    let _e73 = local_13;
    dx = _e73;
    let _e75 = a0_1;
    let _e76 = o_1;
    let _e79 = dx;
    let _e83 = S_1;
    let _e85 = lo;
    let _e88 = ld;
    let _e89 = ((vec2((-0.5f * _e83)) - _e85) / _e88);
    t1_ = vec3<f32>(((_e75 - _e76.x) / _e79), _e89.x, _e89.y);
    let _e94 = a0_1;
    let _e95 = w_1;
    let _e97 = o_1;
    let _e100 = dx;
    let _e103 = S_1;
    let _e105 = lo;
    let _e108 = ld;
    let _e109 = ((vec2((0.5f * _e103)) - _e105) / _e108);
    t2_ = vec3<f32>((((_e94 + _e95) - _e97.x) / _e100), _e109.x, _e109.y);
    let _e114 = t1_;
    let _e115 = t2_;
    tn = min(_e114, _e115);
    let _e118 = t1_;
    let _e119 = t2_;
    tf = max(_e118, _e119);
    let _e122 = tn;
    let _e124 = tn;
    let _e126 = tn;
    tNear = max(_e122.x, max(_e124.y, _e126.z));
    let _e131 = tf;
    let _e133 = tf;
    let _e135 = tf;
    tFar = min(_e131.x, min(_e133.y, _e135.z));
    let _e140 = tNear;
    let _e141 = tFar;
    let _e143 = tNear;
    if ((_e140 > _e141) || (_e143 <= 0f)) {
        return vec4(-1f);
    }
    let _e150 = lo;
    let _e151 = tNear;
    let _e152 = ld;
    let _e156 = S_1;
    q = ((_e150 + (_e151 * _e152)) / vec2((0.5f * _e156)));
    let _e161 = o_1;
    let _e163 = tNear;
    let _e164 = d_2;
    across = (_e161.x + (_e163 * _e164.x));
    let _e169 = tn;
    let _e171 = tn;
    let _e174 = tn;
    let _e176 = tn;
    if ((_e169.x >= _e171.y) && (_e174.x >= _e176.z)) {
        let _e180 = tNear;
        let _e182 = across;
        let _e183 = dx;
        return vec4<f32>(_e180, 4f, _e182, sign(-(_e183)));
    }
    let _e187 = tn;
    let _e189 = tn;
    if (_e187.y > _e189.z) {
        let _e192 = tNear;
        let _e193 = ld;
        if (_e193.x < 0f) {
            local_14 = 2f;
        } else {
            local_14 = 3f;
        }
        let _e200 = local_14;
        let _e201 = across;
        let _e202 = q;
        return vec4<f32>(_e192, _e200, _e201, _e202.y);
    }
    let _e205 = tNear;
    let _e206 = ld;
    if (_e206.y < 0f) {
        local_15 = 0f;
    } else {
        local_15 = 1f;
    }
    let _e213 = local_15;
    let _e214 = across;
    let _e215 = q;
    return vec4<f32>(_e205, _e213, _e214, _e215.x);
}

fn glt_sliceColor(hit: vec4<f32>, tl_4: vec3<f32>, isCol_6: bool, a_4: f32, dir: f32, S_2: f32, n_10: f32, g_4: f32) -> vec4<f32> {
    var hit_1: vec4<f32>;
    var tl_5: vec3<f32>;
    var isCol_7: bool;
    var a_5: f32;
    var dir_1: f32;
    var S_3: f32;
    var n_11: f32;
    var g_5: f32;
    var f: f32;
    var local_16: vec2<f32>;
    var local_17: vec2<f32>;
    var local_18: vec2<f32>;
    var nl: vec2<f32>;
    var light_2: f32;
    var front: bool;
    var coming: bool;
    var local_19: f32;
    var r_1: f32;
    var local_20: vec2<f32>;
    var fp_6: vec2<f32>;

    hit_1 = hit;
    tl_5 = tl_4;
    isCol_7 = isCol_6;
    a_5 = a_4;
    dir_1 = dir;
    S_3 = S_2;
    n_11 = n_10;
    g_5 = g_4;
    let _e26 = hit_1;
    f = _e26.y;
    let _e29 = f;
    if (_e29 > 3.5f) {
        let _e38 = hit_1;
        let _e43 = isCol_7;
        let _e44 = glt_lighting(vec3<f32>(_e38.w, 0f, 0f), _e43);
        let _e45 = (vec3<f32>(0.04f, 0.04f, 0.05f) * _e44);
        return vec4<f32>(_e45.x, _e45.y, _e45.z, 1f);
    }
    let _e55 = f;
    if (_e55 < 0.5f) {
        local_18 = vec2<f32>(0f, 1f);
    } else {
        let _e61 = f;
        if (_e61 < 1.5f) {
            local_17 = vec2<f32>(0f, -1f);
        } else {
            let _e68 = f;
            if (_e68 < 2.5f) {
                local_16 = vec2<f32>(1f, 0f);
            } else {
                local_16 = vec2<f32>(-1f, 0f);
            }
            let _e79 = local_16;
            local_17 = _e79;
        }
        let _e81 = local_17;
        local_18 = _e81;
    }
    let _e83 = local_18;
    nl = _e83;
    let _e86 = nl;
    let _e87 = a_5;
    let _e88 = glt_rot(_e86, _e87);
    let _e92 = isCol_7;
    let _e93 = glt_lighting(vec3<f32>(0f, _e88.x, _e88.y), _e92);
    light_2 = _e93;
    let _e95 = f;
    front = (_e95 < 0.5f);
    let _e99 = nl;
    let _e101 = dir_1;
    coming = ((_e99.x * _e101) > 0.5f);
    let _e106 = front;
    let _e108 = coming;
    if (!(_e106) && !(_e108)) {
        let _e117 = light_2;
        let _e118 = (vec3<f32>(0.04f, 0.04f, 0.05f) * _e117);
        return vec4<f32>(_e118.x, _e118.y, _e118.z, 1f);
    }
    let _e129 = S_3;
    let _e132 = front;
    if _e132 {
        let _e133 = hit_1;
        local_19 = _e133.w;
    } else {
        let _e135 = dir_1;
        let _e137 = hit_1;
        local_19 = (-(_e135) * _e137.w);
    }
    let _e141 = local_19;
    r_1 = ((0.5f * _e129) * (1f + _e141));
    let _e145 = isCol_7;
    if _e145 {
        let _e146 = hit_1;
        let _e148 = r_1;
        local_20 = vec2<f32>(_e146.z, _e148);
    } else {
        let _e150 = r_1;
        let _e151 = hit_1;
        local_20 = vec2<f32>(_e150, _e151.z);
    }
    let _e155 = local_20;
    fp_6 = _e155;
    let _e157 = fp_6;
    let _e158 = coming;
    let _e159 = tl_5;
    let _e160 = fp_6;
    let _e161 = n_11;
    let _e162 = glt_isDone(_e159, _e160, _e161);
    let _e164 = light_2;
    let _e165 = n_11;
    let _e166 = g_5;
    let _e167 = glt_sticker(_e157, (_e158 || _e162), _e164, _e165, _e166);
    return _e167;
}

fn glt_transition(uv_1: vec2<f32>) -> vec4<f32> {
    var uv_2: vec2<f32>;
    var n_12: f32;
    var tl_6: vec3<f32>;
    var g_6: f32;
    var P: vec2<f32>;
    var isCol_8: bool;
    var local_21: f32;
    var w_2: f32;
    var local_22: f32;
    var S_4: f32;
    var local_23: vec2<f32>;
    var pp: vec2<f32>;
    var local_24: vec2<f32>;
    var o_2: vec3<f32>;
    var d_3: vec3<f32>;
    var k0_: f32;
    var t0_: f32;
    var nearest: f32 = 1f;
    var color: vec4<f32>;
    var local_25: vec4<f32>;
    var j: i32 = -1i;
    var k_1: f32;
    var tk: f32;
    var dist: f32;
    var local_26: f32;
    var local_27: f32;
    var tw: f32;
    var tb: f32;
    var along: f32;
    var depth: f32;
    var local_28: f32;
    var light_3: f32;
    var local_29: vec4<f32>;
    var j_1: i32 = -1i;
    var k_2: f32;
    var tk_1: f32;
    var dir_2: f32;
    var a_6: f32;
    var hit_2: vec4<f32>;

    uv_2 = uv_1;
    let _e12 = glt_gridSize();
    n_12 = _e12;
    let _e14 = n_12;
    let _e15 = glt_timeline(_e14);
    tl_6 = _e15;
    let _e19 = glt_progress;
    let _e25 = glt_progress;
    g_6 = ((glt_gap * smoothstep(0f, 0.1f, _e19)) * (1f - smoothstep(0.9f, 1f, _e25)));
    let _e30 = uv_2;
    let _e32 = glt_ratio;
    let _e34 = uv_2;
    P = vec2<f32>((_e30.x * _e32), _e34.y);
    let _e38 = tl_6;
    let _e40 = tl_6;
    let _e43 = tl_6;
    let _e46 = tl_6;
    isCol_8 = ((_e38.x < _e40.y) || (_e43.x >= (2f * _e46.y)));
    let _e52 = isCol_8;
    if _e52 {
        let _e53 = glt_ratio;
        local_21 = _e53;
    } else {
        local_21 = 1f;
    }
    let _e56 = local_21;
    let _e57 = n_12;
    w_2 = (_e56 / _e57);
    let _e60 = isCol_8;
    if _e60 {
        local_22 = 1f;
    } else {
        let _e62 = glt_ratio;
        local_22 = _e62;
    }
    let _e64 = local_22;
    S_4 = _e64;
    let _e66 = isCol_8;
    if _e66 {
        let _e67 = P;
        local_23 = _e67;
    } else {
        let _e68 = P;
        local_23 = _e68.yx;
    }
    let _e71 = local_23;
    pp = _e71;
    let _e73 = isCol_8;
    if _e73 {
        let _e75 = glt_ratio;
        local_24 = vec2<f32>((0.5f * _e75), 0.5f);
    } else {
        let _e81 = glt_ratio;
        local_24 = vec2<f32>(0.5f, (0.5f * _e81));
    }
    let _e85 = local_24;
    let _e88 = glt_ratio;
    o_2 = vec3<f32>(_e85.x, _e85.y, (1.2f + (0.6f * max(_e88, 1f))));
    let _e97 = pp;
    let _e102 = o_2;
    d_3 = (vec3<f32>(_e97.x, _e97.y, 0f) - _e102);
    let _e105 = pp;
    let _e107 = w_2;
    let _e111 = n_12;
    k0_ = clamp(floor((_e105.x / _e107)), 0f, (_e111 - 1f));
    let _e116 = tl_6;
    let _e117 = isCol_8;
    let _e118 = k0_;
    let _e119 = n_12;
    let _e120 = glt_turnTime(_e116, _e117, _e118, _e119);
    t0_ = _e120;
    let _e125 = t0_;
    let _e128 = t0_;
    if ((_e125 <= 0f) || (_e128 >= 1f)) {
        {
            let _e132 = tl_6;
            let _e133 = P;
            let _e134 = n_12;
            let _e135 = glt_isDone(_e132, _e133, _e134);
            if _e135 {
                let _e136 = uv_2;
                let _e137 = glt_getToColor(_e136);
                local_25 = _e137;
            } else {
                let _e138 = uv_2;
                let _e139 = glt_getFromColor(_e138);
                local_25 = _e139;
            }
            let _e141 = local_25;
            color = _e141;
            let _e142 = color;
            let _e143 = P;
            let _e144 = n_12;
            let _e145 = g_6;
            let _e146 = glt_faceMask(_e143, _e144, _e145);
            color = mix(glt_background, _e142, vec4(_e146));
            loop {
                let _e152 = j;
                if !((_e152 <= 1i)) {
                    break;
                }
                {
                    let _e159 = k0_;
                    let _e160 = j;
                    k_1 = (_e159 + f32(_e160));
                    let _e164 = k_1;
                    let _e167 = k_1;
                    let _e168 = n_12;
                    if ((_e164 < 0f) || (_e167 > (_e168 - 1f))) {
                        continue;
                    }
                    let _e173 = tl_6;
                    let _e174 = isCol_8;
                    let _e175 = k_1;
                    let _e176 = n_12;
                    let _e177 = glt_turnTime(_e173, _e174, _e175, _e176);
                    tk = _e177;
                    let _e179 = tk;
                    let _e182 = tk;
                    if ((_e179 <= 0f) || (_e182 >= 1f)) {
                        continue;
                    }
                    let _e186 = pp;
                    let _e188 = k_1;
                    let _e191 = w_2;
                    let _e196 = w_2;
                    dist = (abs((_e186.x - ((_e188 + 0.5f) * _e191))) - (0.5f * _e196));
                    let _e200 = color;
                    let _e202 = color;
                    let _e209 = tk;
                    let _e210 = glt_turnAngle(_e209);
                    let _e214 = dist;
                    let _e217 = w_2;
                    let _e223 = (_e202.xyz * (1f - ((0.3f * sin((2f * _e210))) * exp((-(_e214) / (0.2f * _e217))))));
                    color.x = _e223.x;
                    color.y = _e223.y;
                    color.z = _e223.z;
                }
                continuing {
                    let _e156 = j;
                    j = (_e156 + 2i);
                }
            }
        }
    } else {
        {
            let _e230 = d_3;
            if (abs(_e230.x) < 0.000001f) {
                local_27 = 1000000f;
            } else {
                let _e236 = d_3;
                if (_e236.x < 0f) {
                    let _e240 = k0_;
                    let _e241 = w_2;
                    let _e243 = o_2;
                    local_26 = ((_e240 * _e241) - _e243.x);
                } else {
                    let _e246 = k0_;
                    let _e249 = w_2;
                    let _e251 = o_2;
                    local_26 = (((_e246 + 1f) * _e249) - _e251.x);
                }
                let _e255 = local_26;
                let _e256 = d_3;
                local_27 = (_e255 / _e256.x);
            }
            let _e260 = local_27;
            tw = _e260;
            let _e262 = o_2;
            let _e264 = S_4;
            let _e266 = d_3;
            tb = ((_e262.z + _e264) / -(_e266.z));
            let _e271 = tw;
            let _e272 = tb;
            nearest = min(_e271, _e272);
            let _e274 = o_2;
            let _e276 = nearest;
            let _e277 = d_3;
            along = (_e274.y + (_e276 * _e277.y));
            let _e282 = o_2;
            let _e284 = nearest;
            let _e285 = d_3;
            let _e289 = S_4;
            depth = ((_e282.z + (_e284 * _e285.z)) / -(_e289));
            let _e293 = tw;
            let _e294 = tb;
            if (_e293 < _e294) {
                let _e296 = d_3;
                let _e303 = isCol_8;
                let _e304 = glt_lighting(vec3<f32>(-(sign(_e296.x)), 0f, 0f), _e303);
                local_28 = _e304;
            } else {
                local_28 = 1f;
            }
            let _e307 = local_28;
            light_3 = _e307;
            let _e309 = light_3;
            let _e313 = depth;
            light_3 = (_e309 * (1f - (glt_shading * (0.5f + (0.4f * clamp(_e313, 0f, 1f))))));
            let _e322 = along;
            let _e325 = along;
            let _e326 = S_4;
            if ((_e322 < 0f) || (_e325 > _e326)) {
                local_29 = glt_background;
            } else {
                let _e335 = light_3;
                let _e336 = (vec3<f32>(0.04f, 0.04f, 0.05f) * _e335);
                local_29 = vec4<f32>(_e336.x, _e336.y, _e336.z, 1f);
            }
            let _e347 = local_29;
            color = _e347;
        }
    }
    loop {
        let _e351 = j_1;
        if !((_e351 <= 1i)) {
            break;
        }
        {
            let _e358 = k0_;
            let _e359 = j_1;
            k_2 = (_e358 + f32(_e359));
            let _e363 = k_2;
            let _e366 = k_2;
            let _e367 = n_12;
            if ((_e363 < 0f) || (_e366 > (_e367 - 1f))) {
                continue;
            }
            let _e372 = tl_6;
            let _e373 = isCol_8;
            let _e374 = k_2;
            let _e375 = n_12;
            let _e376 = glt_turnTime(_e372, _e373, _e374, _e375);
            tk_1 = _e376;
            let _e378 = tk_1;
            let _e381 = tk_1;
            if ((_e378 <= 0f) || (_e381 >= 1f)) {
                continue;
            }
            let _e385 = isCol_8;
            let _e386 = k_2;
            let _e387 = glt_turnDir(_e385, _e386);
            dir_2 = _e387;
            let _e389 = dir_2;
            let _e390 = tk_1;
            let _e391 = glt_turnAngle(_e390);
            a_6 = (_e389 * _e391);
            let _e394 = o_2;
            let _e395 = d_3;
            let _e396 = k_2;
            let _e397 = w_2;
            let _e399 = w_2;
            let _e400 = S_4;
            let _e401 = a_6;
            let _e402 = glt_sliceHit(_e394, _e395, (_e396 * _e397), _e399, _e400, _e401);
            hit_2 = _e402;
            let _e404 = hit_2;
            let _e408 = hit_2;
            let _e410 = nearest;
            if ((_e404.x > 0f) && (_e408.x < _e410)) {
                {
                    let _e413 = hit_2;
                    nearest = _e413.x;
                    let _e415 = hit_2;
                    let _e416 = tl_6;
                    let _e417 = isCol_8;
                    let _e418 = a_6;
                    let _e419 = dir_2;
                    let _e420 = S_4;
                    let _e421 = n_12;
                    let _e422 = g_6;
                    let _e423 = glt_sliceColor(_e415, _e416, _e417, _e418, _e419, _e420, _e421, _e422);
                    color = _e423;
                }
            }
        }
        continuing {
            let _e355 = j_1;
            j_1 = (_e355 + 1i);
        }
    }
    let _e424 = color;
    return _e424;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
