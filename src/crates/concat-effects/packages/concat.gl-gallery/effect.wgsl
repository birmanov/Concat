// SPDX-License-Identifier: MIT
// Gallery from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: f32 = 1f;

const glt_tilt: f32 = 0.6f;

const glt_gap: f32 = 0.15f;

const glt_zoom: f32 = 2f;

const glt_reflection: f32 = 0.3f;

const glt_background: vec4<f32> = vec4<f32>(0.07f, 0.07f, 0.08f, 1f);

const glt_FOCAL: f32 = 1.6f;

const glt_MAX_ANGLE: f32 = 1.4f;

const glt_NEIGHBOUR: f32 = 0.3f;

const glt_AA: f32 = 0.002f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_premultiply(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e15 = c_1;
    let _e17 = c_1;
    let _e19 = (_e15.xyz * _e17.w);
    let _e20 = c_1;
    return vec4<f32>(_e19.x, _e19.y, _e19.z, _e20.w);
}

fn glt_offset(k: f32, camQ: f32, spacing: f32) -> f32 {
    var k_1: f32;
    var camQ_1: f32;
    var spacing_1: f32;

    k_1 = k;
    camQ_1 = camQ;
    spacing_1 = spacing;
    let _e19 = k_1;
    let _e20 = spacing_1;
    let _e22 = camQ_1;
    let _e24 = spacing_1;
    return clamp((((_e19 * _e20) - _e22) / _e24), -1f, 1f);
}

fn glt_slideHit(o: vec3<f32>, d: vec3<f32>, k_2: f32, s: f32, camQ_2: f32, spacing_2: f32, aa: f32) -> vec4<f32> {
    var o_1: vec3<f32>;
    var d_1: vec3<f32>;
    var k_3: f32;
    var s_1: f32;
    var camQ_3: f32;
    var spacing_3: f32;
    var aa_1: f32;
    var a: f32;
    var c_2: vec3<f32>;
    var tg: vec3<f32>;
    var n: vec3<f32>;
    var dn: f32;
    var t: f32;
    var q: vec3<f32>;
    var lx: f32;
    var ly: f32;
    var jx: f32;
    var ex: f32;
    var ey: f32;
    var local: f32;
    var cov: f32;

    o_1 = o;
    d_1 = d;
    k_3 = k_2;
    s_1 = s;
    camQ_3 = camQ_2;
    spacing_3 = spacing_2;
    aa_1 = aa;
    let _e27 = s_1;
    let _e31 = k_3;
    let _e32 = camQ_3;
    let _e33 = spacing_3;
    let _e34 = glt_offset(_e31, _e32, _e33);
    a = (((-(_e27) * glt_MAX_ANGLE) * glt_tilt) * _e34);
    let _e37 = s_1;
    let _e38 = k_3;
    let _e40 = spacing_3;
    c_2 = vec3<f32>(((_e37 * _e38) * _e40), 0f, 0f);
    let _e46 = a;
    let _e49 = a;
    tg = vec3<f32>(cos(_e46), 0f, sin(_e49));
    let _e53 = tg;
    let _e57 = tg;
    n = vec3<f32>(-(_e53.z), 0f, _e57.x);
    let _e61 = d_1;
    let _e62 = n;
    dn = dot(_e61, _e62);
    let _e65 = dn;
    if (abs(_e65) < 0.00001f) {
        return vec4<f32>(0f, 0f, -1f, 0f);
    }
    let _e75 = c_2;
    let _e76 = o_1;
    let _e78 = n;
    let _e80 = dn;
    t = (dot((_e75 - _e76), _e78) / _e80);
    let _e83 = o_1;
    let _e84 = d_1;
    let _e85 = t;
    let _e88 = c_2;
    q = ((_e83 + (_e84 * _e85)) - _e88);
    let _e91 = q;
    let _e92 = tg;
    let _e95 = glt_ratio;
    lx = (dot(_e91, _e92) + (0.5f * _e95));
    let _e99 = q;
    ly = (_e99.y + 0.5f);
    let _e104 = t;
    let _e105 = tg;
    let _e107 = d_1;
    let _e108 = tg;
    let _e110 = n;
    let _e113 = dn;
    jx = abs((_e104 * (_e105.x - ((dot(_e107, _e108) * _e110.x) / _e113))));
    let _e119 = lx;
    let _e120 = glt_ratio;
    let _e121 = lx;
    let _e124 = jx;
    ex = (min(_e119, (_e120 - _e121)) / max(_e124, 0.000001f));
    let _e129 = ly;
    let _e131 = ly;
    let _e134 = t;
    ey = (min(_e129, (1f - _e131)) / max(_e134, 0.000001f));
    let _e139 = t;
    if (_e139 > 0f) {
        let _e143 = ex;
        let _e144 = ey;
        let _e146 = aa_1;
        local = clamp((0.5f + (min(_e143, _e144) / _e146)), 0f, 1f);
    } else {
        local = 0f;
    }
    let _e154 = local;
    cov = _e154;
    let _e156 = lx;
    let _e157 = glt_ratio;
    let _e159 = ly;
    let _e160 = t;
    let _e161 = cov;
    return vec4<f32>((_e156 / _e157), _e159, _e160, _e161);
}

fn glt_slideColor(h: vec4<f32>, k_4: f32, camQ_4: f32, spacing_4: f32, refl: f32, bg: vec4<f32>) -> vec4<f32> {
    var h_1: vec4<f32>;
    var k_5: f32;
    var camQ_5: f32;
    var spacing_5: f32;
    var refl_1: f32;
    var bg_1: vec4<f32>;
    var st: vec2<f32>;
    var local_1: vec4<f32>;
    var c_3: vec4<f32>;
    var local_2: f32;
    var f: f32;

    h_1 = h;
    k_5 = k_4;
    camQ_5 = camQ_4;
    spacing_5 = spacing_4;
    refl_1 = refl;
    bg_1 = bg;
    let _e25 = h_1;
    if (_e25.w <= 0f) {
        return vec4(0f);
    }
    let _e31 = h_1;
    st = clamp(_e31.xy, vec2(0f), vec2(1f));
    let _e39 = k_5;
    if (_e39 < 0.5f) {
        let _e42 = st;
        let _e43 = glt_getFromColor(_e42);
        local_1 = _e43;
    } else {
        let _e44 = st;
        let _e45 = glt_getToColor(_e44);
        local_1 = _e45;
    }
    let _e47 = local_1;
    let _e48 = glt_premultiply(_e47);
    c_3 = _e48;
    let _e50 = c_3;
    let _e52 = c_3;
    let _e58 = k_5;
    let _e59 = camQ_5;
    let _e60 = spacing_5;
    let _e61 = glt_offset(_e58, _e59, _e60);
    let _e65 = (_e52.xyz * (1f - (0.18f * abs(_e61))));
    c_3.x = _e65.x;
    c_3.y = _e65.y;
    c_3.z = _e65.z;
    let _e72 = k_5;
    let _e76 = k_5;
    if ((_e72 < -0.5f) || (_e76 > 1.5f)) {
        let _e80 = bg_1;
        let _e81 = c_3;
        c_3 = mix(_e80, _e81, vec4(0.3f));
    }
    let _e85 = refl_1;
    if (_e85 > 0f) {
        let _e88 = refl_1;
        let _e92 = st;
        local_2 = (_e88 * (1f - smoothstep(0f, 0.6f, _e92.y)));
    } else {
        local_2 = 1f;
    }
    let _e99 = local_2;
    f = _e99;
    let _e101 = c_3;
    let _e102 = h_1;
    let _e104 = f;
    return (_e101 * (_e102.w * _e104));
}

fn glt_sceneCover(o_2: vec3<f32>, d_2: vec3<f32>, s_2: f32, camQ_6: f32, spacing_6: f32, aa_2: f32) -> f32 {
    var o_3: vec3<f32>;
    var d_3: vec3<f32>;
    var s_3: f32;
    var camQ_7: f32;
    var spacing_7: f32;
    var aa_3: f32;
    var kc: f32;
    var w0_: f32;
    var w1_: f32;
    var w2_: f32;

    o_3 = o_2;
    d_3 = d_2;
    s_3 = s_2;
    camQ_7 = camQ_6;
    spacing_7 = spacing_6;
    aa_3 = aa_2;
    let _e25 = s_3;
    let _e26 = o_3;
    let _e28 = d_3;
    let _e30 = o_3;
    let _e33 = d_3;
    let _e39 = spacing_7;
    kc = floor((((_e25 * (_e26.x + ((_e28.x * _e30.z) / -(_e33.z)))) / _e39) + 0.5f));
    let _e45 = o_3;
    let _e46 = d_3;
    let _e47 = kc;
    let _e50 = s_3;
    let _e51 = camQ_7;
    let _e52 = spacing_7;
    let _e53 = aa_3;
    let _e54 = glt_slideHit(_e45, _e46, (_e47 - 1f), _e50, _e51, _e52, _e53);
    w0_ = _e54.w;
    let _e57 = o_3;
    let _e58 = d_3;
    let _e59 = kc;
    let _e60 = s_3;
    let _e61 = camQ_7;
    let _e62 = spacing_7;
    let _e63 = aa_3;
    let _e64 = glt_slideHit(_e57, _e58, _e59, _e60, _e61, _e62, _e63);
    w1_ = _e64.w;
    let _e67 = o_3;
    let _e68 = d_3;
    let _e69 = kc;
    let _e72 = s_3;
    let _e73 = camQ_7;
    let _e74 = spacing_7;
    let _e75 = aa_3;
    let _e76 = glt_slideHit(_e67, _e68, (_e69 + 1f), _e72, _e73, _e74, _e75);
    w2_ = _e76.w;
    let _e81 = w0_;
    let _e84 = w1_;
    let _e88 = w2_;
    return (1f - (((1f - _e81) * (1f - _e84)) * (1f - _e88)));
}

fn glt_scene(o_4: vec3<f32>, d_4: vec3<f32>, s_4: f32, camQ_8: f32, spacing_8: f32, aa_4: f32, refl_2: f32, bg_2: vec4<f32>) -> vec4<f32> {
    var o_5: vec3<f32>;
    var d_5: vec3<f32>;
    var s_5: f32;
    var camQ_9: f32;
    var spacing_9: f32;
    var aa_5: f32;
    var refl_3: f32;
    var bg_3: vec4<f32>;
    var wallQ: f32;
    var kc_1: f32;
    var h0_: vec4<f32>;
    var h1_: vec4<f32>;
    var h2_: vec4<f32>;
    var c0_: vec4<f32>;
    var c1_: vec4<f32>;
    var c2_: vec4<f32>;
    var local_3: f32;
    var t0_: f32;
    var local_4: f32;
    var t1_: f32;
    var local_5: f32;
    var t2_: f32;
    var tc: vec4<f32>;
    var tt: f32;
    var col: vec4<f32>;

    o_5 = o_4;
    d_5 = d_4;
    s_5 = s_4;
    camQ_9 = camQ_8;
    spacing_9 = spacing_8;
    aa_5 = aa_4;
    refl_3 = refl_2;
    bg_3 = bg_2;
    let _e29 = s_5;
    let _e30 = o_5;
    let _e32 = d_5;
    let _e34 = o_5;
    let _e37 = d_5;
    wallQ = (_e29 * (_e30.x + ((_e32.x * _e34.z) / -(_e37.z))));
    let _e44 = wallQ;
    let _e45 = spacing_9;
    kc_1 = floor(((_e44 / _e45) + 0.5f));
    let _e51 = o_5;
    let _e52 = d_5;
    let _e53 = kc_1;
    let _e56 = s_5;
    let _e57 = camQ_9;
    let _e58 = spacing_9;
    let _e59 = aa_5;
    let _e60 = glt_slideHit(_e51, _e52, (_e53 - 1f), _e56, _e57, _e58, _e59);
    h0_ = _e60;
    let _e62 = o_5;
    let _e63 = d_5;
    let _e64 = kc_1;
    let _e65 = s_5;
    let _e66 = camQ_9;
    let _e67 = spacing_9;
    let _e68 = aa_5;
    let _e69 = glt_slideHit(_e62, _e63, _e64, _e65, _e66, _e67, _e68);
    h1_ = _e69;
    let _e71 = o_5;
    let _e72 = d_5;
    let _e73 = kc_1;
    let _e76 = s_5;
    let _e77 = camQ_9;
    let _e78 = spacing_9;
    let _e79 = aa_5;
    let _e80 = glt_slideHit(_e71, _e72, (_e73 + 1f), _e76, _e77, _e78, _e79);
    h2_ = _e80;
    let _e82 = h0_;
    let _e83 = kc_1;
    let _e86 = camQ_9;
    let _e87 = spacing_9;
    let _e88 = refl_3;
    let _e89 = bg_3;
    let _e90 = glt_slideColor(_e82, (_e83 - 1f), _e86, _e87, _e88, _e89);
    c0_ = _e90;
    let _e92 = h1_;
    let _e93 = kc_1;
    let _e94 = camQ_9;
    let _e95 = spacing_9;
    let _e96 = refl_3;
    let _e97 = bg_3;
    let _e98 = glt_slideColor(_e92, _e93, _e94, _e95, _e96, _e97);
    c1_ = _e98;
    let _e100 = h2_;
    let _e101 = kc_1;
    let _e104 = camQ_9;
    let _e105 = spacing_9;
    let _e106 = refl_3;
    let _e107 = bg_3;
    let _e108 = glt_slideColor(_e100, (_e101 + 1f), _e104, _e105, _e106, _e107);
    c2_ = _e108;
    let _e110 = h0_;
    if (_e110.w > 0f) {
        let _e114 = h0_;
        local_3 = _e114.z;
    } else {
        local_3 = 1000000f;
    }
    let _e118 = local_3;
    t0_ = _e118;
    let _e120 = h1_;
    if (_e120.w > 0f) {
        let _e124 = h1_;
        local_4 = _e124.z;
    } else {
        local_4 = 1000000f;
    }
    let _e128 = local_4;
    t1_ = _e128;
    let _e130 = h2_;
    if (_e130.w > 0f) {
        let _e134 = h2_;
        local_5 = _e134.z;
    } else {
        local_5 = 1000000f;
    }
    let _e138 = local_5;
    t2_ = _e138;
    let _e142 = t0_;
    let _e143 = t1_;
    if (_e142 < _e143) {
        {
            let _e145 = c0_;
            tc = _e145;
            let _e146 = c1_;
            c0_ = _e146;
            let _e147 = tc;
            c1_ = _e147;
            let _e148 = t0_;
            tt = _e148;
            let _e149 = t1_;
            t0_ = _e149;
            let _e150 = tt;
            t1_ = _e150;
        }
    }
    let _e151 = t1_;
    let _e152 = t2_;
    if (_e151 < _e152) {
        {
            let _e154 = c1_;
            tc = _e154;
            let _e155 = c2_;
            c1_ = _e155;
            let _e156 = tc;
            c2_ = _e156;
            let _e157 = t1_;
            tt = _e157;
            let _e158 = t2_;
            t1_ = _e158;
            let _e159 = tt;
            t2_ = _e159;
        }
    }
    let _e160 = t0_;
    let _e161 = t1_;
    if (_e160 < _e161) {
        {
            let _e163 = c0_;
            tc = _e163;
            let _e164 = c1_;
            c0_ = _e164;
            let _e165 = tc;
            c1_ = _e165;
        }
    }
    let _e166 = c0_;
    col = _e166;
    let _e168 = c1_;
    let _e169 = col;
    let _e171 = c1_;
    col = (_e168 + (_e169 * (1f - _e171.w)));
    let _e176 = c2_;
    let _e177 = col;
    let _e179 = c2_;
    col = (_e176 + (_e177 * (1f - _e179.w)));
    let _e184 = col;
    return _e184;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var local_6: f32;
    var s_6: f32;
    var spacing_10: f32;
    var back: f32;
    var m: f32;
    var glide: f32;
    var camQ_10: f32;
    var o_6: vec3<f32>;
    var d_6: vec3<f32>;
    var amount: f32;
    var aa_6: f32;
    var bg_4: vec4<f32>;
    var col_1: vec4<f32>;
    var under: vec4<f32>;
    var r: vec4<f32>;
    var local_7: vec4<f32>;

    uv_1 = uv;
    let _e15 = glt_progress;
    p_4 = _e15;
    if false {
        local_6 = -1f;
    } else {
        local_6 = 1f;
    }
    let _e24 = local_6;
    s_6 = _e24;
    let _e26 = glt_ratio;
    spacing_10 = (_e26 * 1.15f);
    let _e34 = p_4;
    let _e39 = p_4;
    back = (smoothstep(0f, 0.42f, _e34) * (1f - smoothstep(0.58f, 1f, _e39)));
    let _e44 = p_4;
    m = clamp(((_e44 - 0.18f) / 0.64f), 0f, 1f);
    let _e53 = m;
    let _e54 = m;
    let _e56 = m;
    let _e58 = m;
    let _e59 = m;
    glide = (((_e53 * _e54) * _e56) * ((_e58 * ((_e59 * 6f) - 15f)) + 10f));
    let _e69 = spacing_10;
    let _e70 = glide;
    camQ_10 = (_e69 * _e70);
    let _e73 = s_6;
    let _e74 = camQ_10;
    let _e78 = back;
    o_6 = vec3<f32>((_e73 * _e74), 0f, (glt_FOCAL * (1f + (glt_zoom * _e78))));
    let _e84 = uv_1;
    let _e88 = glt_ratio;
    let _e91 = ((_e84 - vec2(0.5f)) * vec2<f32>(_e88, 1f));
    d_6 = vec3<f32>(_e91.x, _e91.y, -1.6f);
    let _e100 = back;
    amount = min(1f, (40f * _e100));
    let _e104 = amount;
    aa_6 = max((glt_AA * _e104), 0.000001f);
    let _e109 = glt_premultiply(glt_background);
    bg_4 = _e109;
    let _e111 = o_6;
    let _e112 = d_6;
    let _e113 = s_6;
    let _e114 = camQ_10;
    let _e115 = spacing_10;
    let _e116 = aa_6;
    let _e118 = bg_4;
    let _e119 = glt_scene(_e111, _e112, _e113, _e114, _e115, _e116, 0f, _e118);
    col_1 = _e119;
    let _e121 = col_1;
    if (_e121.w < 1f) {
        {
            let _e125 = bg_4;
            under = _e125;
            let _e127 = d_6;
            if ((_e127.y < 0f) && true) {
                {
                    let _e135 = o_6;
                    let _e139 = o_6;
                    let _e142 = o_6;
                    let _e145 = d_6;
                    let _e147 = d_6;
                    let _e150 = d_6;
                    let _e153 = s_6;
                    let _e154 = camQ_10;
                    let _e155 = spacing_10;
                    let _e156 = aa_6;
                    let _e157 = bg_4;
                    let _e158 = glt_scene(vec3<f32>(_e135.x, (-1f - _e139.y), _e142.z), vec3<f32>(_e145.x, -(_e147.y), _e150.z), _e153, _e154, _e155, _e156, glt_reflection, _e157);
                    r = _e158;
                    let _e160 = r;
                    let _e161 = bg_4;
                    let _e163 = r;
                    under = (_e160 + (_e161 * (1f - _e163.w)));
                }
            }
            let _e168 = col_1;
            let _e169 = under;
            let _e171 = amount;
            let _e172 = o_6;
            let _e173 = d_6;
            let _e174 = s_6;
            let _e175 = camQ_10;
            let _e176 = spacing_10;
            let _e177 = aa_6;
            let _e178 = glt_sceneCover(_e172, _e173, _e174, _e175, _e176, _e177);
            let _e181 = col_1;
            col_1 = (_e168 + (_e169 * (mix(1f, _e171, _e178) * (1f - _e181.w))));
        }
    }
    let _e187 = col_1;
    if (_e187.w > 0f) {
        let _e191 = col_1;
        let _e193 = col_1;
        let _e196 = (_e191.xyz / vec3(_e193.w));
        let _e197 = col_1;
        local_7 = vec4<f32>(_e196.x, _e196.y, _e196.z, _e197.w);
    } else {
        local_7 = vec4(0f);
    }
    let _e206 = local_7;
    return _e206;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
