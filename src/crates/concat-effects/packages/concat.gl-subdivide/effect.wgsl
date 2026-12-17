// SPDX-License-Identifier: MIT
// Subdivide from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_gap: f32 = 0.05f;

const glt_shadow: f32 = 0.5f;

const glt_background: vec4<f32> = vec4<f32>(0.8f, 0.8f, 0.78f, 1f);

const glt_LEVELS: i32 = 5i;

const glt_CUT: f32 = 0.08f;

const glt_FLIP: f32 = 0.12f;

const glt_CLOSE: f32 = 0.06f;

const glt_PERSPECTIVE: f32 = 0.6f;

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
    var p_4: vec3<f32>;

    n_1 = n;
    let _e13 = n_1;
    p_4 = fract((vec3(_e13) * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e22 = p_4;
    let _e23 = p_4;
    let _e24 = p_4;
    p_4 = (_e22 + vec3(dot(_e23, (_e24.yzx + vec3(33.33f)))));
    let _e32 = p_4;
    let _e34 = p_4;
    let _e37 = p_4;
    return fract(((_e32.x + _e34.y) * _e37.z));
}

fn glt_opening(t: f32, l: f32) -> f32 {
    var t_1: f32;
    var l_1: f32;
    var u: f32;
    var c: f32;

    t_1 = t;
    l_1 = l;
    let _e15 = t_1;
    let _e18 = l_1;
    u = (clamp((((_e15 - 0.03f) - (_e18 * 0.07f)) / glt_CUT), 0f, 1f) - 1f);
    let _e29 = t_1;
    let _e36 = l_1;
    c = clamp((((_e29 - 0.77f) - ((4f - _e36) * 0.04f)) / glt_CLOSE), 0f, 1f);
    let _e48 = u;
    let _e50 = u;
    let _e52 = u;
    let _e56 = u;
    let _e58 = u;
    let _e62 = c;
    let _e63 = c;
    return (((1f + (((2.4f * _e48) * _e50) * _e52)) + ((1.4f * _e56) * _e58)) * (1f - (_e62 * _e63)));
}

fn glt_descend(p_5: vec2<f32>, t_2: f32, aa: f32) -> mat3x3<f32> {
    var p_6: vec2<f32>;
    var t_3: f32;
    var aa_1: f32;
    var lo: vec2<f32> = vec2(0f);
    var hi: vec2<f32>;
    var off: vec2<f32> = vec2(0f);
    var node: f32 = 1f;
    var cov: f32 = 1f;
    var edge: f32 = 1f;
    var g: f32 = glt_gap;
    var l_2: i32 = 0i;
    var size: vec2<f32>;
    var local: vec2<f32>;
    var ax: vec2<f32>;
    var cut: f32;
    var s: f32;
    var d: f32;
    var side: f32;
    var dg: f32;
    var fade: f32;

    p_6 = p_5;
    t_3 = t_2;
    aa_1 = aa;
    let _e20 = glt_ratio;
    hi = vec2<f32>(_e20, 1f);
    loop {
        let _e36 = l_2;
        if !((_e36 < glt_LEVELS)) {
            break;
        }
        {
            let _e42 = hi;
            let _e43 = lo;
            size = (_e42 - _e43);
            let _e46 = size;
            let _e48 = size;
            if (_e46.x > _e48.y) {
                local = vec2<f32>(1f, 0f);
            } else {
                local = vec2<f32>(0f, 1f);
            }
            let _e58 = local;
            ax = _e58;
            let _e60 = lo;
            let _e63 = node;
            let _e64 = glt_hash(_e63);
            let _e67 = size;
            let _e70 = ax;
            cut = dot((_e60 + ((0.32f + (0.36f * _e64)) * _e67)), _e70);
            let _e73 = g;
            let _e74 = t_3;
            let _e75 = l_2;
            let _e77 = glt_opening(_e74, f32(_e75));
            s = (_e73 * _e77);
            let _e80 = p_6;
            let _e81 = off;
            let _e83 = ax;
            let _e85 = cut;
            d = (dot((_e80 - _e81), _e83) - _e85);
            let _e89 = d;
            side = step(0f, _e89);
            let _e92 = d;
            let _e95 = s;
            dg = (abs(_e92) - (0.5f * _e95));
            let _e99 = s;
            let _e100 = aa_1;
            fade = clamp((_e99 / _e100), 0f, 1f);
            let _e106 = cov;
            let _e109 = dg;
            let _e110 = aa_1;
            let _e116 = fade;
            cov = min(_e106, mix(1f, clamp((0.5f + (_e109 / _e110)), 0f, 1f), _e116));
            let _e119 = edge;
            let _e120 = dg;
            let _e123 = fade;
            edge = min(_e119, ((_e120 + 1f) - _e123));
            let _e126 = off;
            let _e127 = ax;
            let _e128 = side;
            let _e132 = s;
            off = (_e126 + ((_e127 * (_e128 - 0.5f)) * _e132));
            let _e135 = lo;
            let _e136 = lo;
            let _e138 = ax;
            let _e142 = cut;
            let _e143 = ax;
            let _e146 = side;
            lo = mix(_e135, ((_e136 * (vec2(1f) - _e138)) + (_e142 * _e143)), vec2(_e146));
            let _e149 = hi;
            let _e151 = ax;
            let _e155 = cut;
            let _e156 = ax;
            let _e159 = hi;
            let _e160 = side;
            hi = mix(((_e149 * (vec2(1f) - _e151)) + (_e155 * _e156)), _e159, vec2(_e160));
            let _e164 = node;
            let _e166 = side;
            node = ((2f * _e164) + _e166);
            let _e168 = g;
            g = (_e168 * 0.8f);
        }
        continuing {
            let _e39 = l_2;
            l_2 = (_e39 + 1i);
        }
    }
    let _e171 = lo;
    let _e172 = hi;
    let _e174 = hi;
    let _e176 = off;
    let _e177 = cov;
    let _e178 = edge;
    let _e179 = node;
    return mat3x3<f32>(vec3<f32>(_e171.x, _e171.y, _e172.x), vec3<f32>(_e174.y, _e176.x, _e176.y), vec3<f32>(_e177, _e178, _e179));
}

fn glt_turn(node_1: f32, t_4: f32) -> f32 {
    var node_2: f32;
    var t_5: f32;
    var n_2: f32 = 32f;
    var u_1: f32;

    node_2 = node_1;
    t_5 = t_4;
    let _e19 = t_5;
    let _e24 = n_2;
    let _e28 = node_2;
    let _e31 = n_2;
    u_1 = clamp((((_e19 - 0.4f) - ((0.26f * (((2f * _e24) - 1f) - _e28)) / (_e31 - 1f))) / glt_FLIP), 0f, 1f);
    let _e41 = u_1;
    let _e42 = u_1;
    let _e46 = u_1;
    return ((_e41 * _e42) * (3f - (2f * _e46)));
}

fn glt_cardPoint(p_7: vec2<f32>, m: mat3x3<f32>, t_6: f32, aa_2: f32) -> vec4<f32> {
    var p_8: vec2<f32>;
    var m_1: mat3x3<f32>;
    var t_7: f32;
    var aa_3: f32;
    var lo_1: vec2<f32>;
    var hi_1: vec2<f32>;
    var hs: vec2<f32>;
    var q: vec2<f32>;
    var alongX: bool;
    var local_1: vec2<f32>;
    var lq: vec2<f32>;
    var local_2: vec2<f32>;
    var lh: vec2<f32>;
    var a: f32;
    var c_1: f32;
    var s_1: f32;
    var k: f32;
    var m0_: f32;
    var den: f32;
    var local_3: f32;
    var x: f32;
    var w: f32;
    var l_3: vec2<f32>;
    var e: vec2<f32>;
    var vis: f32;
    var local_4: vec2<f32>;

    p_8 = p_7;
    m_1 = m;
    t_7 = t_6;
    aa_3 = aa_2;
    let _e21 = m_1[0];
    lo_1 = _e21.xy;
    let _e26 = m_1[0];
    let _e30 = m_1[1];
    hi_1 = vec2<f32>(_e26.z, _e30.x);
    let _e35 = hi_1;
    let _e36 = lo_1;
    hs = (0.5f * (_e35 - _e36));
    let _e40 = p_8;
    let _e42 = lo_1;
    let _e43 = hi_1;
    let _e49 = m_1[1];
    q = ((_e40 - (0.5f * (_e42 + _e43))) - _e49.yz);
    let _e53 = hs;
    let _e55 = hs;
    alongX = (_e53.x > _e55.y);
    let _e59 = alongX;
    if _e59 {
        let _e60 = q;
        local_1 = _e60;
    } else {
        let _e61 = q;
        local_1 = _e61.yx;
    }
    let _e64 = local_1;
    lq = _e64;
    let _e66 = alongX;
    if _e66 {
        let _e67 = hs;
        local_2 = _e67;
    } else {
        let _e68 = hs;
        local_2 = _e68.yx;
    }
    let _e71 = local_2;
    lh = _e71;
    let _e76 = m_1[2];
    let _e78 = t_7;
    let _e79 = glt_turn(_e76.z, _e78);
    a = (3.1415927f * _e79);
    let _e82 = a;
    c_1 = cos(_e82);
    let _e85 = a;
    s_1 = sin(_e85);
    let _e88 = s_1;
    k = (glt_PERSPECTIVE * _e88);
    let _e92 = lh;
    let _e94 = k;
    m0_ = (1f - (_e92.x * _e94));
    let _e98 = c_1;
    let _e99 = m0_;
    let _e101 = lq;
    let _e103 = k;
    den = ((_e98 * _e99) - (_e101.x * _e103));
    let _e107 = lq;
    let _e109 = den;
    if (abs(_e109) < 0.000001f) {
        local_3 = 0.000001f;
    } else {
        let _e114 = den;
        local_3 = _e114;
    }
    let _e116 = local_3;
    x = (_e107.x / _e116);
    let _e120 = x;
    let _e121 = k;
    let _e124 = m0_;
    w = ((1f + (_e120 * _e121)) / _e124);
    let _e127 = x;
    let _e128 = lq;
    let _e130 = w;
    let _e133 = lh;
    l_3 = (vec2<f32>(_e127, (_e128.y * _e130)) / _e133);
    let _e137 = l_3;
    let _e141 = lh;
    let _e143 = c_1;
    let _e148 = w;
    e = ((((vec2(1f) - abs(_e137)) * _e141) * vec2<f32>(abs(_e143), 1f)) / vec2(_e148));
    let _e154 = e;
    let _e156 = e;
    let _e159 = aa_3;
    let _e166 = s_1;
    vis = mix(1f, clamp((0.5f + (min(_e154.x, _e156.y) / _e159)), 0f, 1f), min((20f * _e166), 1f));
    let _e172 = alongX;
    if _e172 {
        let _e173 = l_3;
        local_4 = _e173;
    } else {
        let _e174 = l_3;
        local_4 = _e174.yx;
    }
    let _e177 = local_4;
    let _e178 = c_1;
    let _e179 = vis;
    return vec4<f32>(_e177.x, _e177.y, _e178, _e179);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t_8: f32;
    var p_9: vec2<f32>;
    var aa_4: f32 = 0.0033333334f;
    var m_2: mat3x3<f32>;
    var cp: vec4<f32>;
    var cov_1: f32;
    var lo_2: vec2<f32>;
    var hi_2: vec2<f32>;
    var c_2: vec2<f32>;
    var h: vec2<f32>;
    var back: bool;
    var local_5: vec2<f32>;
    var local_6: vec2<f32>;
    var lp: vec2<f32>;
    var src: vec2<f32>;
    var local_7: vec4<f32>;
    var card: vec4<f32>;
    var lift: f32;
    var bevel: f32;
    var sp: vec2<f32>;
    var ms: mat3x3<f32>;
    var sh: f32;
    var bg: vec4<f32> = glt_background;

    uv_1 = uv;
    let _e13 = glt_progress;
    t_8 = _e13;
    let _e15 = uv_1;
    let _e16 = glt_ratio;
    p_9 = (_e15 * vec2<f32>(_e16, 1f));
    let _e25 = p_9;
    let _e26 = t_8;
    let _e27 = aa_4;
    let _e28 = glt_descend(_e25, _e26, _e27);
    m_2 = _e28;
    let _e30 = p_9;
    let _e31 = m_2;
    let _e32 = t_8;
    let _e33 = aa_4;
    let _e34 = glt_cardPoint(_e30, _e31, _e32, _e33);
    cp = _e34;
    let _e38 = m_2[2];
    let _e40 = cp;
    cov_1 = (_e38.x * _e40.w);
    let _e46 = m_2[0];
    lo_2 = _e46.xy;
    let _e51 = m_2[0];
    let _e55 = m_2[1];
    hi_2 = vec2<f32>(_e51.z, _e55.x);
    let _e60 = lo_2;
    let _e61 = hi_2;
    c_2 = (0.5f * (_e60 + _e61));
    let _e66 = hi_2;
    let _e67 = lo_2;
    h = (0.5f * (_e66 - _e67));
    let _e71 = cp;
    back = (_e71.z < 0f);
    let _e76 = back;
    if _e76 {
        let _e77 = h;
        let _e79 = h;
        if (_e77.x > _e79.y) {
            let _e82 = cp;
            let _e85 = cp;
            local_5 = vec2<f32>(-(_e82.x), _e85.y);
        } else {
            let _e88 = cp;
            let _e90 = cp;
            local_5 = vec2<f32>(_e88.x, -(_e90.y));
        }
        let _e95 = local_5;
        local_6 = _e95;
    } else {
        let _e96 = cp;
        local_6 = _e96.xy;
    }
    let _e99 = local_6;
    lp = _e99;
    let _e101 = c_2;
    let _e102 = lp;
    let _e109 = h;
    let _e112 = glt_ratio;
    src = clamp(((_e101 + (clamp(_e102, vec2(-1f), vec2(1f)) * _e109)) / vec2<f32>(_e112, 1f)), vec2(0f), vec2(1f));
    let _e122 = back;
    if _e122 {
        let _e123 = src;
        let _e124 = glt_getToColor(_e123);
        local_7 = _e124;
    } else {
        let _e125 = src;
        let _e126 = glt_getFromColor(_e125);
        local_7 = _e126;
    }
    let _e128 = local_7;
    card = _e128;
    let _e132 = t_8;
    let _e137 = t_8;
    lift = (smoothstep(0.02f, 0.18f, _e132) * (1f - smoothstep(0.72f, 0.99f, _e137)));
    let _e142 = lift;
    let _e148 = m_2[2];
    bevel = (_e142 * (1f - smoothstep(0f, 0.005f, _e148.y)));
    let _e154 = card;
    let _e156 = card;
    let _e158 = card;
    let _e166 = bevel;
    let _e169 = mix(_e156.xyz, ((_e158.xyz * 0.7f) + vec3(0.3f)), vec3((0.5f * _e166)));
    card.x = _e169.x;
    card.y = _e169.y;
    card.z = _e169.z;
    let _e176 = card;
    let _e178 = card;
    let _e182 = cp;
    let _e187 = (_e178.xyz * (0.55f + (0.45f * abs(_e182.z))));
    card.x = _e187.x;
    card.y = _e187.y;
    card.z = _e187.z;
    let _e194 = p_9;
    let _e199 = lift;
    sp = (_e194 + (vec2<f32>(-0.012f, 0.018f) * _e199));
    let _e203 = sp;
    let _e204 = t_8;
    let _e206 = glt_descend(_e203, _e204, 0.03f);
    ms = _e206;
    let _e210 = ms[2];
    let _e212 = sp;
    let _e213 = ms;
    let _e214 = t_8;
    let _e216 = glt_cardPoint(_e212, _e213, _e214, 0.03f);
    sh = (_e210.x * _e216.w);
    let _e221 = bg;
    let _e223 = bg;
    let _e226 = sh;
    let _e228 = lift;
    let _e231 = (_e223.xyz * (1f - ((glt_shadow * _e226) * _e228)));
    bg.x = _e231.x;
    bg.y = _e231.y;
    bg.z = _e231.z;
    let _e238 = bg;
    let _e239 = card;
    let _e240 = cov_1;
    return mix(_e238, _e239, vec4(_e240));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
