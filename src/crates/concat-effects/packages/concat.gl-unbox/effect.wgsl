// SPDX-License-Identifier: MIT
// Unbox from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_depth: f32 = 0.22f;

const glt_perspective: f32 = 0.6f;

const glt_shading: f32 = 0.6f;

const glt_paper: vec4<f32> = vec4<f32>(0.93f, 0.91f, 0.86f, 1f);

const glt_PI: f32 = 3.1415927f;

const glt_EDGE: f32 = 0.0016f;

const glt_YAW0_: f32 = 0.45f;

const glt_LIGHT: vec3<f32> = vec3<f32>(-0.35045f, 0.45058f, 0.82107f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_wallAngle(u: f32) -> f32 {
    var u_1: f32;
    var k: f32;
    var local: f32;

    u_1 = u;
    let _e13 = u_1;
    k = (_e13 / 0.72f);
    let _e17 = u_1;
    if (_e17 < 0.72f) {
        let _e24 = k;
        let _e25 = k;
        local = (1.5707964f * (1f - (_e24 * _e25)));
    } else {
        let _e30 = u_1;
        local = (0.12f * sin(((glt_PI * (_e30 - 0.72f)) / 0.28f)));
    }
    let _e39 = local;
    return _e39;
}

fn glt_sideSign(i: i32) -> vec2<f32> {
    var i_1: i32;
    var local_1: f32;
    var local_2: f32;

    i_1 = i;
    let _e13 = i_1;
    if (_e13 == 0i) {
        return vec2(-1f);
    }
    let _e19 = i_1;
    if (_e19 == 1i) {
        return vec2<f32>(0f, -1f);
    }
    let _e26 = i_1;
    if (_e26 == 2i) {
        return vec2<f32>(0f, 1f);
    }
    let _e32 = i_1;
    if (_e32 == 3i) {
        return vec2<f32>(-1f, 0f);
    }
    let _e39 = i_1;
    if (_e39 == 4i) {
        return vec2<f32>(1f, 0f);
    }
    let _e45 = i_1;
    let _e48 = i_1;
    if ((_e45 == 5i) || (_e48 == 7i)) {
        local_1 = -1f;
    } else {
        local_1 = 1f;
    }
    let _e56 = local_1;
    let _e57 = i_1;
    if (_e57 < 7i) {
        local_2 = -1f;
    } else {
        local_2 = 1f;
    }
    let _e64 = local_2;
    return vec2<f32>(_e56, _e64);
}

fn glt_quadOrigin(i_2: i32, W: f32, c: f32) -> vec2<f32> {
    var i_3: i32;
    var W_1: f32;
    var c_1: f32;
    var sg: vec2<f32>;
    var local_3: f32;
    var local_4: f32;

    i_3 = i_2;
    W_1 = W;
    c_1 = c;
    let _e17 = i_3;
    let _e18 = glt_sideSign(_e17);
    sg = _e18;
    let _e20 = sg;
    if (_e20.x > 0f) {
        let _e24 = W_1;
        let _e25 = c_1;
        local_3 = (_e24 - _e25);
    } else {
        let _e27 = c_1;
        local_3 = _e27;
    }
    let _e29 = local_3;
    let _e30 = sg;
    if (_e30.y > 0f) {
        let _e35 = c_1;
        local_4 = (1f - _e35);
    } else {
        let _e37 = c_1;
        local_4 = _e37;
    }
    let _e39 = local_4;
    return vec2<f32>(_e29, _e39);
}

fn glt_quadAxes(i_4: i32) -> vec4<f32> {
    var i_5: i32;
    var sg_1: vec2<f32>;
    var local_5: f32;

    i_5 = i_4;
    let _e13 = i_5;
    let _e14 = glt_sideSign(_e13);
    sg_1 = _e14;
    let _e16 = i_5;
    let _e19 = i_5;
    let _e23 = i_5;
    if (((_e16 == 0i) || (_e19 == 1i)) || (_e23 == 2i)) {
        let _e30 = i_5;
        if (_e30 == 0i) {
            local_5 = 1f;
        } else {
            let _e34 = sg_1;
            local_5 = _e34.y;
        }
        let _e37 = local_5;
        return vec4<f32>(1f, 0f, 0f, _e37);
    }
    let _e39 = i_5;
    let _e42 = i_5;
    if ((_e39 == 3i) || (_e42 == 4i)) {
        let _e48 = sg_1;
        return vec4<f32>(0f, 1f, _e48.x, 0f);
    }
    let _e52 = sg_1;
    let _e56 = sg_1;
    return vec4<f32>(_e52.x, 0f, 0f, _e56.y);
}

fn glt_quadSize(i_6: i32, W_2: f32, c_2: f32) -> vec2<f32> {
    var i_7: i32;
    var W_3: f32;
    var c_3: f32;

    i_7 = i_6;
    W_3 = W_2;
    c_3 = c_2;
    let _e17 = i_7;
    if (_e17 == 0i) {
        let _e20 = W_3;
        let _e22 = c_3;
        let _e27 = c_3;
        return vec2<f32>((_e20 - (2f * _e22)), (1f - (2f * _e27)));
    }
    let _e31 = i_7;
    let _e34 = i_7;
    if ((_e31 == 1i) || (_e34 == 2i)) {
        let _e38 = W_3;
        let _e40 = c_3;
        let _e43 = c_3;
        return vec2<f32>((_e38 - (2f * _e40)), _e43);
    }
    let _e45 = i_7;
    let _e48 = i_7;
    if ((_e45 == 3i) || (_e48 == 4i)) {
        let _e54 = c_3;
        let _e57 = c_3;
        return vec2<f32>((1f - (2f * _e54)), _e57);
    }
    let _e59 = c_3;
    return vec2(_e59);
}

fn glt_quadCut(i_8: i32) -> vec4<f32> {
    var i_9: i32;

    i_9 = i_8;
    let _e13 = i_9;
    if (_e13 == 0i) {
        return vec4(0f);
    }
    let _e18 = i_9;
    let _e21 = i_9;
    if ((_e18 == 1i) || (_e21 == 2i)) {
        return vec4<f32>(0f, 0f, 0f, 1f);
    }
    let _e30 = i_9;
    let _e33 = i_9;
    if ((_e30 == 3i) || (_e33 == 4i)) {
        return vec4<f32>(1f, 1f, 0f, 1f);
    }
    return vec4<f32>(0f, 1f, 1f, 1f);
}

fn glt_quadFrame(i_10: i32, W_4: f32, c_4: f32, wt: vec4<f32>, tt: vec2<f32>) -> mat3x3<f32> {
    var i_11: i32;
    var W_5: f32;
    var c_5: f32;
    var wt_1: vec4<f32>;
    var tt_1: vec2<f32>;
    var sg_2: vec2<f32>;
    var O: vec3<f32>;
    var U: vec3<f32> = vec3<f32>(1f, 0f, 0f);
    var V: vec3<f32> = vec3<f32>(0f, 1f, 0f);

    i_11 = i_10;
    W_5 = W_4;
    c_5 = c_4;
    wt_1 = wt;
    tt_1 = tt;
    let _e21 = i_11;
    let _e22 = glt_sideSign(_e21);
    sg_2 = _e22;
    let _e24 = i_11;
    let _e25 = W_5;
    let _e26 = c_5;
    let _e27 = glt_quadOrigin(_e24, _e25, _e26);
    O = vec3<f32>(_e27.x, _e27.y, 0f);
    let _e43 = i_11;
    let _e46 = i_11;
    if ((_e43 == 1i) || (_e46 == 2i)) {
        {
            let _e51 = sg_2;
            let _e53 = wt_1;
            let _e56 = wt_1;
            V = vec3<f32>(0f, (_e51.y * _e53.x), _e56.y);
        }
    } else {
        let _e59 = i_11;
        let _e62 = i_11;
        if ((_e59 == 3i) || (_e62 == 4i)) {
            {
                U = vec3<f32>(0f, 1f, 0f);
                let _e70 = sg_2;
                let _e72 = wt_1;
                let _e76 = wt_1;
                V = vec3<f32>((_e70.x * _e72.z), 0f, _e76.w);
            }
        } else {
            let _e79 = i_11;
            if (_e79 >= 5i) {
                {
                    let _e83 = sg_2;
                    let _e85 = wt_1;
                    let _e88 = wt_1;
                    V = vec3<f32>(0f, (_e83.y * _e85.x), _e88.y);
                    let _e91 = sg_2;
                    let _e93 = tt_1;
                    let _e99 = tt_1;
                    let _e102 = sg_2;
                    let _e105 = wt_1;
                    let _e108 = wt_1;
                    U = (vec3<f32>((_e91.x * _e93.x), 0f, 0f) + (_e99.y * vec3<f32>(0f, (-(_e102.y) * _e105.y), _e108.x)));
                }
            }
        }
    }
    let _e113 = U;
    let _e114 = V;
    let _e115 = O;
    return mat3x3<f32>(vec3<f32>(_e113.x, _e113.y, _e113.z), vec3<f32>(_e114.x, _e114.y, _e114.z), vec3<f32>(_e115.x, _e115.y, _e115.z));
}

fn glt_rotate(v: vec3<f32>, rot: vec2<f32>) -> vec3<f32> {
    var v_1: vec3<f32>;
    var rot_1: vec2<f32>;

    v_1 = v;
    rot_1 = rot;
    let _e15 = v_1;
    let _e17 = rot_1;
    let _e20 = v_1;
    let _e22 = rot_1;
    let _e26 = v_1;
    let _e28 = rot_1;
    let _e31 = v_1;
    let _e33 = rot_1;
    let _e37 = v_1;
    return vec3<f32>(((_e15.x * _e17.x) - (_e20.y * _e22.y)), ((_e26.x * _e28.y) + (_e31.y * _e33.x)), _e37.z);
}

fn glt_shadeFace(i_12: i32, hit: vec4<f32>, W_6: f32, c_6: f32, wt_2: vec4<f32>, tt_2: vec2<f32>, rot_2: vec2<f32>, amount: f32) -> vec4<f32> {
    var i_13: i32;
    var hit_1: vec4<f32>;
    var W_7: f32;
    var c_7: f32;
    var wt_3: vec4<f32>;
    var tt_3: vec2<f32>;
    var rot_3: vec2<f32>;
    var amount_1: f32;
    var F: mat3x3<f32>;
    var ax: vec4<f32>;
    var len: vec2<f32>;
    var st: vec2<f32>;
    var front: bool;
    var local_6: f32;
    var n: vec3<f32>;
    var col: vec4<f32>;
    var lit: f32;
    var local_7: f32;
    var up: f32;
    var ao: vec4<f32>;
    var rim: f32;

    i_13 = i_12;
    hit_1 = hit;
    W_7 = W_6;
    c_7 = c_6;
    wt_3 = wt_2;
    tt_3 = tt_2;
    rot_3 = rot_2;
    amount_1 = amount;
    let _e27 = i_13;
    if (_e27 < 0i) {
        return vec4(0f);
    }
    let _e32 = i_13;
    let _e33 = W_7;
    let _e34 = c_7;
    let _e35 = wt_3;
    let _e36 = tt_3;
    let _e37 = glt_quadFrame(_e32, _e33, _e34, _e35, _e36);
    F = _e37;
    let _e39 = i_13;
    let _e40 = glt_quadAxes(_e39);
    ax = _e40;
    let _e42 = i_13;
    let _e43 = W_7;
    let _e44 = c_7;
    let _e45 = glt_quadSize(_e42, _e43, _e44);
    len = _e45;
    let _e47 = hit_1;
    st = _e47.xy;
    let _e50 = hit_1;
    let _e52 = ax;
    let _e54 = ax;
    let _e57 = ax;
    let _e59 = ax;
    front = ((_e50.w * ((_e52.x * _e54.w) - (_e57.y * _e59.z))) < 0f);
    let _e69 = F[0];
    let _e72 = F[1];
    let _e74 = rot_3;
    let _e75 = glt_rotate(cross(_e69, _e72), _e74);
    let _e76 = front;
    if _e76 {
        local_6 = 1f;
    } else {
        local_6 = -1f;
    }
    let _e81 = local_6;
    let _e83 = ax;
    let _e85 = ax;
    let _e88 = ax;
    let _e90 = ax;
    n = ((_e75 * _e81) * ((_e83.x * _e85.w) - (_e88.y * _e90.z)));
    let _e96 = i_13;
    let _e97 = W_7;
    let _e98 = c_7;
    let _e99 = glt_quadOrigin(_e96, _e97, _e98);
    let _e100 = st;
    let _e102 = ax;
    let _e106 = st;
    let _e108 = ax;
    let _e112 = W_7;
    let _e121 = glt_getToColor(clamp((((_e99 + (_e100.x * _e102.xy)) + (_e106.y * _e108.zw)) / vec2<f32>(_e112, 1f)), vec2(0f), vec2(1f)));
    col = _e121;
    let _e125 = n;
    lit = min(((0.45f + (0.55f * max(dot(_e125, glt_LIGHT), 0f))) / 0.9015885f), 1f);
    let _e143 = i_13;
    if (_e143 == 0i) {
        local_7 = 0f;
    } else {
        let _e149 = F[1];
        local_7 = clamp(_e149.z, 0f, 1f);
    }
    let _e155 = local_7;
    up = _e155;
    let _e157 = front;
    if _e157 {
        {
            let _e158 = lit;
            let _e160 = up;
            let _e164 = st;
            let _e166 = len;
            lit = (_e158 * (1f - (_e160 * (0.35f + (0.4f * (1f - (_e164.y / _e166.y)))))));
            let _e175 = i_13;
            if (_e175 == 0i) {
                {
                    let _e178 = st;
                    let _e180 = len;
                    let _e182 = st;
                    let _e185 = st;
                    let _e187 = len;
                    let _e189 = st;
                    let _e195 = c_7;
                    let _e200 = wt_3;
                    ao = (exp((-(vec4<f32>(_e178.x, (_e180.x - _e182.x), _e185.y, (_e187.y - _e189.y))) / vec4((0.25f * _e195)))) * _e200.wwyy);
                    let _e204 = lit;
                    let _e207 = ao;
                    let _e209 = ao;
                    let _e212 = ao;
                    let _e214 = ao;
                    lit = (_e204 * (1f - (0.45f * max(max(_e207.x, _e209.y), max(_e212.z, _e214.w)))));
                }
            }
            let _e221 = col;
            let _e223 = col;
            let _e238 = up;
            let _e241 = mix(_e223.xyz, vec3<f32>(0.744f, 0.72800004f, 0.688f), vec3((0.25f * _e238)));
            col.x = _e241.x;
            col.y = _e241.y;
            col.z = _e241.z;
        }
    } else {
        {
            let _e259 = col;
            col = vec4<f32>(0.93f, 0.91f, 0.86f, (1f * _e259.w));
        }
    }
    let _e263 = up;
    let _e264 = i_13;
    let _e265 = glt_quadCut(_e264);
    let _e271 = len;
    let _e273 = st;
    rim = ((_e263 * _e265.w) * (1f - smoothstep(0.006f, 0.014f, (_e271.y - _e273.y))));
    let _e280 = col;
    let _e282 = col;
    let _e285 = lit;
    let _e286 = amount_1;
    let _e302 = rim;
    let _e303 = amount_1;
    let _e306 = mix((_e282.xyz * mix(1f, _e285, (glt_shading * _e286))), vec3<f32>(0.9765f, 0.9555f, 0.903f), vec3((_e302 * _e303)));
    col.x = _e306.x;
    col.y = _e306.y;
    col.z = _e306.z;
    let _e313 = col;
    return _e313;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var W_8: f32;
    var c_8: f32;
    var D: f32 = 1.4285713f;
    var f: f32;
    var fe: f32;
    var h: f32;
    var y0_: f32;
    var off: vec3<f32>;
    var yaw: f32;
    var rot_4: vec2<f32>;
    var tb: f32;
    var ts: f32;
    var wt_4: vec4<f32>;
    var tt_4: vec2<f32>;
    var amount_2: f32;
    var aa: f32;
    var C: vec3<f32>;
    var E: vec3<f32>;
    var dir: vec3<f32>;
    var t1_: f32 = 10000f;
    var t2_: f32 = 10000f;
    var h1_: vec4<f32> = vec4(0f);
    var h2_: vec4<f32> = vec4(0f);
    var i1_: i32 = -1i;
    var i2_: i32 = -1i;
    var i_14: i32 = 0i;
    var F_1: mat3x3<f32>;
    var U_1: vec3<f32>;
    var V_1: vec3<f32>;
    var n_1: vec3<f32>;
    var den: f32;
    var O_1: vec3<f32>;
    var t: f32;
    var q: vec3<f32>;
    var st_1: vec2<f32>;
    var len_1: vec2<f32>;
    var d: vec4<f32>;
    var fr: vec4<f32>;
    var e: vec4<f32>;
    var hit_2: vec4<f32>;
    var c1_: vec4<f32>;
    var c2_: vec4<f32>;
    var P1_: vec3<f32>;
    var P2_: vec3<f32>;
    var ground: vec4<f32>;
    var G: vec3<f32>;
    var shG: f32 = 0f;
    var sh1_: f32 = 0f;
    var sh2_: f32 = 0f;
    var i_15: i32 = 0i;
    var F_2: mat3x3<f32>;
    var U_2: vec3<f32>;
    var V_2: vec3<f32>;
    var O_2: vec3<f32>;
    var len_2: vec2<f32>;
    var n_2: vec3<f32>;
    var den_1: f32;
    var k_1: i32;
    var local_8: vec3<f32>;
    var local_9: vec3<f32>;
    var P: vec3<f32>;
    var s: f32;
    var q_1: vec3<f32>;
    var st_2: vec2<f32>;
    var soft: f32;
    var inside: f32;
    var a: f32;
    var sk: f32;

    uv_1 = uv;
    let _e13 = glt_ratio;
    W_8 = _e13;
    let _e19 = W_8;
    c_8 = (0.22f * min(_e19, 1f));
    let _e35 = glt_progress;
    f = clamp((_e35 / 0.36f), 0f, 1f);
    let _e44 = f;
    let _e47 = f;
    fe = (1f - ((1f - _e44) * (1f - _e47)));
    let _e54 = f;
    let _e55 = f;
    let _e60 = glt_progress;
    h = ((0.22f * (1f - (_e54 * _e55))) + (0.03f * sin((glt_PI * clamp(((_e60 - 0.36f) / 0.09f), 0f, 1f)))));
    let _e75 = W_8;
    y0_ = ((0.52f + ((0.5f * _e75) * 0.43496552f)) + 0.45022357f);
    let _e88 = y0_;
    let _e90 = fe;
    let _e93 = h;
    off = vec3<f32>(0f, (_e88 * (1f - _e90)), _e93);
    let _e97 = fe;
    let _e101 = fe;
    yaw = ((glt_YAW0_ * (1f - _e97)) * (1f - _e101));
    let _e105 = yaw;
    let _e107 = yaw;
    rot_4 = vec2<f32>(cos(_e105), sin(_e107));
    let _e111 = glt_progress;
    let _e119 = glt_wallAngle(clamp(((_e111 - 0.42f) / 0.34f), 0f, 1f));
    tb = _e119;
    let _e121 = glt_progress;
    let _e129 = glt_wallAngle(clamp(((_e121 - 0.6f) / 0.4f), 0f, 1f));
    ts = _e129;
    let _e131 = tb;
    let _e133 = tb;
    let _e135 = ts;
    let _e137 = ts;
    wt_4 = vec4<f32>(cos(_e131), sin(_e133), cos(_e135), sin(_e137));
    let _e142 = tb;
    let _e146 = tb;
    tt_4 = vec2<f32>(cos((0.97f * _e142)), sin((0.97f * _e146)));
    let _e152 = tb;
    let _e153 = ts;
    let _e155 = h;
    amount_2 = clamp((10f * ((_e152 + _e153) + _e155)), 0f, 1f);
    let _e162 = amount_2;
    aa = ((glt_EDGE * _e162) + 0.0001f);
    let _e168 = W_8;
    C = vec3<f32>((0.5f * _e168), 0.5f, 0f);
    let _e175 = W_8;
    let _e178 = D;
    E = vec3<f32>((0.5f * _e175), 0.5f, _e178);
    let _e181 = uv_1;
    let _e183 = W_8;
    let _e185 = uv_1;
    let _e189 = E;
    dir = (vec3<f32>((_e181.x * _e183), _e185.y, 0f) - _e189);
    loop {
        let _e210 = i_14;
        if !((_e210 < 9i)) {
            break;
        }
        {
            let _e217 = i_14;
            let _e218 = W_8;
            let _e219 = c_8;
            let _e220 = wt_4;
            let _e221 = tt_4;
            let _e222 = glt_quadFrame(_e217, _e218, _e219, _e220, _e221);
            F_1 = _e222;
            let _e226 = F_1[0];
            let _e227 = rot_4;
            let _e228 = glt_rotate(_e226, _e227);
            U_1 = _e228;
            let _e232 = F_1[1];
            let _e233 = rot_4;
            let _e234 = glt_rotate(_e232, _e233);
            V_1 = _e234;
            let _e236 = U_1;
            let _e237 = V_1;
            n_1 = cross(_e236, _e237);
            let _e240 = dir;
            let _e241 = n_1;
            den = dot(_e240, _e241);
            let _e244 = den;
            if (abs(_e244) < 0.000001f) {
                continue;
            }
            let _e248 = C;
            let _e251 = F_1[2];
            let _e252 = C;
            let _e254 = rot_4;
            let _e255 = glt_rotate((_e251 - _e252), _e254);
            let _e257 = off;
            O_1 = ((_e248 + _e255) + _e257);
            let _e260 = O_1;
            let _e261 = E;
            let _e263 = n_1;
            let _e265 = den;
            t = (dot((_e260 - _e261), _e263) / _e265);
            let _e268 = t;
            let _e271 = t;
            let _e272 = t2_;
            if ((_e268 <= 0f) || (_e271 >= _e272)) {
                continue;
            }
            let _e275 = E;
            let _e276 = t;
            let _e277 = dir;
            let _e280 = O_1;
            q = ((_e275 + (_e276 * _e277)) - _e280);
            let _e283 = q;
            let _e284 = U_1;
            let _e286 = q;
            let _e287 = V_1;
            st_1 = vec2<f32>(dot(_e283, _e284), dot(_e286, _e287));
            let _e291 = i_14;
            let _e292 = W_8;
            let _e293 = c_8;
            let _e294 = glt_quadSize(_e291, _e292, _e293);
            len_1 = _e294;
            let _e296 = st_1;
            let _e298 = len_1;
            let _e300 = st_1;
            let _e303 = st_1;
            let _e305 = len_1;
            let _e307 = st_1;
            d = vec4<f32>(_e296.x, (_e298.x - _e300.x), _e303.y, (_e305.y - _e307.y));
            let _e312 = i_14;
            let _e313 = glt_quadCut(_e312);
            fr = _e313;
            let _e315 = d;
            let _e319 = d;
            let _e320 = fr;
            d = mix((_e315 + vec4(0.0001f)), _e319, _e320);
            let _e322 = d;
            let _e324 = d;
            let _e327 = d;
            let _e329 = d;
            let _e333 = aa;
            if (min(min(_e322.x, _e324.y), min(_e327.z, _e329.w)) <= -(_e333)) {
                continue;
            }
            let _e338 = d;
            let _e339 = aa;
            let _e350 = fr;
            e = mix(vec4(1f), clamp(((_e338 / vec4(_e339)) + vec4(1f)), vec4(0f), vec4(1f)), _e350);
            let _e353 = st_1;
            let _e354 = e;
            let _e356 = e;
            let _e359 = e;
            let _e362 = e;
            let _e365 = den;
            hit_2 = vec4<f32>(_e353.x, _e353.y, (((_e354.x * _e356.y) * _e359.z) * _e362.w), _e365);
            let _e370 = t;
            let _e371 = t1_;
            if (_e370 < _e371) {
                {
                    let _e373 = t1_;
                    t2_ = _e373;
                    let _e374 = h1_;
                    h2_ = _e374;
                    let _e375 = i1_;
                    i2_ = _e375;
                    let _e376 = t;
                    t1_ = _e376;
                    let _e377 = hit_2;
                    h1_ = _e377;
                    let _e378 = i_14;
                    i1_ = _e378;
                }
            } else {
                {
                    let _e379 = t;
                    t2_ = _e379;
                    let _e380 = hit_2;
                    h2_ = _e380;
                    let _e381 = i_14;
                    i2_ = _e381;
                }
            }
        }
        continuing {
            let _e214 = i_14;
            i_14 = (_e214 + 1i);
        }
    }
    let _e382 = i1_;
    let _e383 = h1_;
    let _e384 = W_8;
    let _e385 = c_8;
    let _e386 = wt_4;
    let _e387 = tt_4;
    let _e388 = rot_4;
    let _e389 = amount_2;
    let _e390 = glt_shadeFace(_e382, _e383, _e384, _e385, _e386, _e387, _e388, _e389);
    c1_ = _e390;
    let _e392 = i2_;
    let _e393 = h2_;
    let _e394 = W_8;
    let _e395 = c_8;
    let _e396 = wt_4;
    let _e397 = tt_4;
    let _e398 = rot_4;
    let _e399 = amount_2;
    let _e400 = glt_shadeFace(_e392, _e393, _e394, _e395, _e396, _e397, _e398, _e399);
    c2_ = _e400;
    let _e402 = E;
    let _e403 = t1_;
    let _e404 = dir;
    P1_ = (_e402 + (_e403 * _e404));
    let _e408 = E;
    let _e409 = t2_;
    let _e410 = dir;
    P2_ = (_e408 + (_e409 * _e410));
    let _e414 = uv_1;
    let _e415 = glt_getFromColor(_e414);
    ground = _e415;
    let _e417 = E;
    let _e418 = dir;
    G = (_e417 + _e418);
    loop {
        let _e429 = i_15;
        if !((_e429 < 9i)) {
            break;
        }
        {
            let _e436 = i_15;
            let _e437 = W_8;
            let _e438 = c_8;
            let _e439 = wt_4;
            let _e440 = tt_4;
            let _e441 = glt_quadFrame(_e436, _e437, _e438, _e439, _e440);
            F_2 = _e441;
            let _e445 = F_2[0];
            let _e446 = rot_4;
            let _e447 = glt_rotate(_e445, _e446);
            U_2 = _e447;
            let _e451 = F_2[1];
            let _e452 = rot_4;
            let _e453 = glt_rotate(_e451, _e452);
            V_2 = _e453;
            let _e455 = C;
            let _e458 = F_2[2];
            let _e459 = C;
            let _e461 = rot_4;
            let _e462 = glt_rotate((_e458 - _e459), _e461);
            let _e464 = off;
            O_2 = ((_e455 + _e462) + _e464);
            let _e467 = i_15;
            let _e468 = W_8;
            let _e469 = c_8;
            let _e470 = glt_quadSize(_e467, _e468, _e469);
            len_2 = _e470;
            let _e472 = U_2;
            let _e473 = V_2;
            n_2 = cross(_e472, _e473);
            let _e476 = n_2;
            den_1 = dot(glt_LIGHT, _e476);
            let _e479 = den_1;
            if (abs(_e479) < 0.000001f) {
                continue;
            }
            k_1 = 0i;
            loop {
                let _e485 = k_1;
                if !((_e485 < 3i)) {
                    break;
                }
                {
                    let _e492 = k_1;
                    let _e495 = i1_;
                    let _e499 = k_1;
                    let _e502 = i2_;
                    if (((_e492 == 1i) && (_e495 < 0i)) || ((_e499 == 2i) && (_e502 < 0i))) {
                        continue;
                    }
                    let _e507 = k_1;
                    if (_e507 == 0i) {
                        let _e510 = G;
                        local_9 = _e510;
                    } else {
                        let _e511 = k_1;
                        if (_e511 == 1i) {
                            let _e514 = P1_;
                            local_8 = _e514;
                        } else {
                            let _e515 = P2_;
                            local_8 = _e515;
                        }
                        let _e517 = local_8;
                        local_9 = _e517;
                    }
                    let _e519 = local_9;
                    P = _e519;
                    let _e521 = O_2;
                    let _e522 = P;
                    let _e524 = n_2;
                    let _e526 = den_1;
                    s = (dot((_e521 - _e522), _e524) / _e526);
                    let _e529 = s;
                    if (_e529 < 0.002f) {
                        continue;
                    }
                    let _e532 = P;
                    let _e533 = s;
                    let _e536 = O_2;
                    q_1 = ((_e532 + (_e533 * glt_LIGHT)) - _e536);
                    let _e539 = q_1;
                    let _e540 = U_2;
                    let _e542 = q_1;
                    let _e543 = V_2;
                    st_2 = vec2<f32>(dot(_e539, _e540), dot(_e542, _e543));
                    let _e549 = s;
                    soft = (0.004f + (0.12f * _e549));
                    let _e553 = st_2;
                    let _e555 = len_2;
                    let _e557 = st_2;
                    let _e561 = st_2;
                    let _e563 = len_2;
                    let _e565 = st_2;
                    inside = min(min(_e553.x, (_e555.x - _e557.x)), min(_e561.y, (_e563.y - _e565.y)));
                    let _e571 = soft;
                    let _e573 = soft;
                    let _e574 = inside;
                    let _e578 = s;
                    a = (smoothstep(-(_e571), _e573, _e574) / (1f + (1.5f * _e578)));
                    let _e583 = k_1;
                    if (_e583 == 0i) {
                        let _e586 = shG;
                        let _e587 = a;
                        shG = max(_e586, _e587);
                    } else {
                        let _e589 = k_1;
                        if (_e589 == 1i) {
                            let _e592 = sh1_;
                            let _e593 = a;
                            sh1_ = max(_e592, _e593);
                        } else {
                            let _e595 = sh2_;
                            let _e596 = a;
                            sh2_ = max(_e595, _e596);
                        }
                    }
                }
                continuing {
                    let _e489 = k_1;
                    k_1 = (_e489 + 1i);
                }
            }
        }
        continuing {
            let _e433 = i_15;
            i_15 = (_e433 + 1i);
        }
    }
    let _e601 = amount_2;
    let _e604 = glt_progress;
    sk = ((0.54f * _e601) * min((8f * _e604), 1f));
    let _e610 = ground;
    let _e612 = ground;
    let _e615 = sk;
    let _e616 = shG;
    let _e619 = (_e612.xyz * (1f - (_e615 * _e616)));
    ground.x = _e619.x;
    ground.y = _e619.y;
    ground.z = _e619.z;
    let _e626 = c1_;
    let _e628 = c1_;
    let _e631 = sk;
    let _e632 = sh1_;
    let _e635 = (_e628.xyz * (1f - (_e631 * _e632)));
    c1_.x = _e635.x;
    c1_.y = _e635.y;
    c1_.z = _e635.z;
    let _e642 = c2_;
    let _e644 = c2_;
    let _e647 = sk;
    let _e648 = sh2_;
    let _e651 = (_e644.xyz * (1f - (_e647 * _e648)));
    c2_.x = _e651.x;
    c2_.y = _e651.y;
    c2_.z = _e651.z;
    let _e658 = ground;
    let _e659 = c2_;
    let _e660 = h2_;
    let _e664 = c1_;
    let _e665 = h1_;
    return mix(mix(_e658, _e659, vec4(_e660.z)), _e664, vec4(_e665.z));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
