// SPDX-License-Identifier: MIT
// Snap from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_sag: f32 = 0.12f;

const glt_jaggedness: f32 = 0.035f;

const glt_shadow: vec4<f32> = vec4<f32>(0f, 0f, 0f, 0.5f);

const glt_PI: f32 = 3.1415927f;

const glt_BREAK: f32 = 0.34f;

const glt_AA: f32 = 0.002f;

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

    n_1 = n;
    let _e11 = n_1;
    n_1 = fract((_e11 * 0.1031f));
    let _e15 = n_1;
    let _e16 = n_1;
    n_1 = (_e15 * (_e16 + 33.33f));
    let _e20 = n_1;
    let _e21 = n_1;
    let _e22 = n_1;
    n_1 = (_e20 * (_e21 + _e22));
    let _e25 = n_1;
    return fract(_e25);
}

fn glt_jag(y: f32, freq: f32, seed: f32) -> f32 {
    var y_1: f32;
    var freq_1: f32;
    var seed_1: f32;
    var k: f32;

    y_1 = y;
    freq_1 = freq;
    seed_1 = seed;
    let _e15 = y_1;
    let _e16 = freq_1;
    k = (_e15 * _e16);
    let _e19 = k;
    let _e21 = seed_1;
    let _e23 = glt_hash((floor(_e19) + _e21));
    let _e24 = k;
    let _e26 = seed_1;
    let _e30 = glt_hash(((floor(_e24) + _e26) + 1f));
    let _e31 = k;
    return (mix(_e23, _e30, fract(_e31)) - 0.5f);
}

fn glt_crackX(y_2: f32) -> f32 {
    var y_3: f32;

    y_3 = y_2;
    let _e12 = glt_ratio;
    let _e14 = y_3;
    let _e17 = glt_jag(_e14, 7f, 3f);
    let _e19 = y_3;
    let _e22 = glt_jag(_e19, 23f, 41f);
    return ((0.5f * _e12) + (glt_jaggedness * (_e17 + (0.4f * _e22))));
}

fn glt_toPiece(p_4: vec2<f32>, rot: mat2x2<f32>, fall: f32, bend: f32) -> vec2<f32> {
    var p_5: vec2<f32>;
    var rot_1: mat2x2<f32>;
    var fall_1: f32;
    var bend_1: f32;
    var q: vec2<f32>;

    p_5 = p_4;
    rot_1 = rot;
    fall_1 = fall;
    bend_1 = bend;
    let _e17 = rot_1;
    let _e18 = p_5;
    let _e20 = fall_1;
    q = ((_e17 * (_e18 + vec2<f32>(0f, (_e20 - 1f)))) + vec2<f32>(0f, 1f));
    let _e32 = q;
    let _e34 = bend_1;
    let _e35 = q;
    let _e37 = glt_ratio;
    q.y = (_e32.y + (_e34 * sin((glt_PI * clamp((_e35.x / _e37), 0f, 1f)))));
    let _e46 = q;
    return _e46;
}

fn glt_toCrack(q_1: vec2<f32>, side: f32) -> f32 {
    var q_2: vec2<f32>;
    var side_1: f32;
    var c: f32;
    var local: f32;

    q_2 = q_1;
    side_1 = side;
    let _e13 = q_2;
    let _e15 = glt_crackX(_e13.y);
    c = _e15;
    let _e17 = side_1;
    if (_e17 > 0f) {
        let _e20 = glt_ratio;
        let _e21 = c;
        local = (_e20 - _e21);
    } else {
        let _e23 = c;
        local = _e23;
    }
    let _e25 = local;
    let _e26 = q_2;
    return (_e25 - _e26.x);
}

fn glt_cover(q_3: vec2<f32>, e: f32, w: f32) -> f32 {
    var q_4: vec2<f32>;
    var e_1: f32;
    var w_1: f32;
    var d: vec2<f32>;

    q_4 = q_3;
    e_1 = e;
    w_1 = w;
    let _e15 = q_4;
    let _e16 = glt_ratio;
    let _e19 = q_4;
    d = min(_e15, (vec2<f32>(_e16, 1f) - _e19));
    let _e23 = d;
    let _e25 = d;
    let _e28 = e_1;
    let _e30 = w_1;
    return clamp(((min(min(_e23.x, _e25.y), _e28) / _e30) + 1f), 0f, 1f);
}

fn glt_shade(q_5: vec2<f32>, e_2: f32, side_2: f32, sa: f32, front: f32, t: f32) -> vec4<f32> {
    var q_6: vec2<f32>;
    var e_3: f32;
    var side_3: f32;
    var sa_1: f32;
    var front_1: f32;
    var t_1: f32;
    var local_1: f32;
    var col: vec4<f32>;
    var crack: f32;

    q_6 = q_5;
    e_3 = e_2;
    side_3 = side_2;
    sa_1 = sa;
    front_1 = front;
    t_1 = t;
    let _e21 = side_3;
    if (_e21 > 0f) {
        let _e25 = q_6;
        let _e27 = glt_ratio;
        local_1 = (1f - (_e25.x / _e27));
    } else {
        let _e30 = q_6;
        let _e32 = glt_ratio;
        local_1 = (_e30.x / _e32);
    }
    let _e35 = local_1;
    let _e36 = q_6;
    let _e39 = glt_getFromColor(vec2<f32>(_e35, _e36.y));
    col = _e39;
    let _e44 = e_3;
    let _e48 = front_1;
    let _e51 = front_1;
    let _e52 = q_6;
    crack = ((1f - smoothstep(0f, 0.005f, _e44)) * (1f - smoothstep((_e48 - 0.05f), _e51, _e52.y)));
    let _e58 = col;
    let _e60 = col;
    let _e64 = crack;
    let _e69 = t_1;
    let _e76 = sa_1;
    let _e80 = glt_ratio;
    let _e82 = q_6;
    let _e88 = (_e60.xyz * ((1f - ((0.75f * _e64) * (1f - smoothstep(0f, 0.08f, _e69)))) * (1f - ((0.3f * _e76) * smoothstep(0f, (0.5f * _e80), _e82.x)))));
    col.x = _e88.x;
    col.y = _e88.y;
    col.z = _e88.z;
    let _e95 = col;
    return _e95;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_6: vec2<f32>;
    var m: vec2<f32>;
    var load: f32;
    var t_2: f32;
    var bend_2: f32;
    var front_2: f32;
    var a: f32;
    var d_1: f32;
    var fall_2: f32;
    var ca: f32;
    var sa_2: f32;
    var rot_2: mat2x2<f32>;
    var ql: vec2<f32>;
    var qr: vec2<f32>;
    var el: f32;
    var er: f32;
    var cl: f32;
    var cr: f32;
    var lift: f32;
    var o: vec2<f32>;
    var soft: f32;
    var sl: vec2<f32>;
    var sr: vec2<f32>;
    var sh: f32;
    var to: vec4<f32>;
    var alpha: f32;
    var col_1: vec4<f32>;

    uv_1 = uv;
    let _e11 = uv_1;
    let _e13 = glt_ratio;
    let _e15 = uv_1;
    p_6 = vec2<f32>((_e11.x * _e13), _e15.y);
    let _e19 = glt_ratio;
    let _e20 = p_6;
    let _e23 = p_6;
    m = vec2<f32>((_e19 - _e20.x), _e23.y);
    let _e28 = glt_progress;
    load = smoothstep(0f, glt_BREAK, _e28);
    let _e31 = glt_progress;
    t_2 = clamp(((_e31 - glt_BREAK) / 0.65999997f), 0f, 1f);
    let _e41 = load;
    let _e46 = t_2;
    bend_2 = ((glt_sag * _e41) * (1f - smoothstep(0f, 0.3f, _e46)));
    let _e53 = glt_progress;
    front_2 = ((1.12f * smoothstep(0.12f, glt_BREAK, _e53)) - 0.06f);
    let _e60 = t_2;
    let _e64 = t_2;
    a = ((1.1f * _e60) * (0.6f + (0.4f * _e64)));
    let _e69 = t_2;
    d_1 = (max((_e69 - 0.25f), 0f) / 0.75f);
    let _e78 = d_1;
    let _e80 = d_1;
    fall_2 = ((1.1f * _e78) * _e80);
    let _e83 = a;
    ca = cos(_e83);
    let _e86 = a;
    sa_2 = sin(_e86);
    let _e89 = ca;
    let _e90 = sa_2;
    let _e91 = sa_2;
    let _e93 = ca;
    rot_2 = mat2x2<f32>(vec2<f32>(_e89, _e90), vec2<f32>(-(_e91), _e93));
    let _e98 = p_6;
    let _e99 = rot_2;
    let _e100 = fall_2;
    let _e101 = bend_2;
    let _e102 = glt_toPiece(_e98, _e99, _e100, _e101);
    ql = _e102;
    let _e104 = m;
    let _e105 = rot_2;
    let _e106 = fall_2;
    let _e107 = bend_2;
    let _e108 = glt_toPiece(_e104, _e105, _e106, _e107);
    qr = _e108;
    let _e110 = ql;
    let _e113 = glt_toCrack(_e110, -1f);
    el = _e113;
    let _e115 = qr;
    let _e117 = glt_toCrack(_e115, 1f);
    er = _e117;
    let _e119 = ql;
    let _e120 = el;
    let _e121 = glt_cover(_e119, _e120, glt_AA);
    cl = _e121;
    let _e123 = qr;
    let _e124 = er;
    let _e125 = glt_cover(_e123, _e124, glt_AA);
    cr = _e125;
    let _e128 = load;
    let _e133 = t_2;
    lift = ((0.3f * _e128) + (0.7f * smoothstep(0f, 0.4f, _e133)));
    let _e142 = lift;
    o = (vec2<f32>(0.015f, -0.03f) * _e142);
    let _e147 = lift;
    soft = (0.004f + (0.05f * _e147));
    let _e151 = p_6;
    let _e152 = o;
    let _e154 = rot_2;
    let _e155 = fall_2;
    let _e156 = bend_2;
    let _e157 = glt_toPiece((_e151 - _e152), _e154, _e155, _e156);
    sl = _e157;
    let _e159 = m;
    let _e160 = o;
    let _e163 = o;
    let _e167 = rot_2;
    let _e168 = fall_2;
    let _e169 = bend_2;
    let _e170 = glt_toPiece((_e159 - vec2<f32>(-(_e160.x), _e163.y)), _e167, _e168, _e169);
    sr = _e170;
    let _e177 = lift;
    let _e179 = sl;
    let _e180 = sl;
    let _e183 = glt_toCrack(_e180, -1f);
    let _e184 = soft;
    let _e185 = glt_cover(_e179, _e183, _e184);
    let _e186 = sr;
    let _e187 = sr;
    let _e189 = glt_toCrack(_e187, 1f);
    let _e190 = soft;
    let _e191 = glt_cover(_e186, _e189, _e190);
    sh = ((0.5f * _e177) * max(_e185, _e191));
    let _e195 = uv_1;
    let _e196 = glt_getToColor(_e195);
    to = _e196;
    let _e198 = sh;
    let _e199 = to;
    let _e202 = sh;
    alpha = (_e198 + (_e199.w * (1f - _e202)));
    let _e213 = sh;
    let _e215 = to;
    let _e217 = to;
    let _e221 = sh;
    let _e225 = alpha;
    let _e229 = (((vec3<f32>(0f, 0f, 0f) * _e213) + ((_e215.xyz * _e217.w) * (1f - _e221))) / vec3(max(_e225, 0.00001f)));
    let _e230 = alpha;
    to = vec4<f32>(_e229.x, _e229.y, _e229.z, _e230);
    let _e235 = to;
    let _e236 = ql;
    let _e237 = el;
    let _e240 = sa_2;
    let _e241 = front_2;
    let _e242 = t_2;
    let _e243 = glt_shade(_e236, _e237, -1f, _e240, _e241, _e242);
    let _e244 = cl;
    col_1 = mix(_e235, _e243, vec4(_e244));
    let _e248 = col_1;
    let _e249 = qr;
    let _e250 = er;
    let _e252 = sa_2;
    let _e253 = front_2;
    let _e254 = t_2;
    let _e255 = glt_shade(_e249, _e250, 1f, _e252, _e253, _e254);
    let _e256 = cr;
    return mix(_e248, _e255, vec4(_e256));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
