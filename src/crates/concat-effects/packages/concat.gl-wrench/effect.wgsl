// SPDX-License-Identifier: MIT
// Wrench from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_rows: i32 = 4i;

const glt_twist: f32 = 0.75f;

const glt_shading: f32 = 0.6f;

const glt_PI: f32 = 3.1415927f;

const glt_EYE: f32 = 1.8f;

const glt_TWIST_END: f32 = 0.48f;

const glt_POP_SPREAD: f32 = 0.24f;

const glt_FLIGHT: f32 = 0.28f;

const glt_THICK: f32 = 0.03f;

const glt_EDGE: f32 = 0.0015f;

const glt_L: vec3<f32> = vec3<f32>(-0.3f, 0.45f, 0.84f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash4_(p_4: vec2<f32>) -> vec4<f32> {
    var p_5: vec2<f32>;
    var q: vec4<f32>;

    p_5 = p_4;
    let _e16 = p_5;
    q = fract((vec4<f32>(_e16.xyxy) * vec4<f32>(0.1031f, 0.103f, 0.0973f, 0.1099f)));
    let _e27 = q;
    let _e28 = q;
    let _e29 = q;
    q = (_e27 + vec4(dot(_e28, (_e29.wzxy + vec4(33.33f)))));
    let _e37 = q;
    let _e39 = q;
    let _e42 = q;
    return fract(((_e37.xxyz + _e39.yzzw) * _e42.zywx));
}

fn glt_wrench(s: f32) -> f32 {
    var s_1: f32;
    var r: f32;

    s_1 = s;
    let _e16 = s_1;
    if (_e16 < 0.75f) {
        let _e21 = s_1;
        return smoothstep(0f, 0.75f, _e21);
    }
    let _e23 = s_1;
    r = ((_e23 - 0.75f) / 0.25f);
    let _e30 = r;
    let _e33 = r;
    let _e39 = r;
    return (((1f - _e30) * (1f - _e33)) * cos((7.853982f * _e39)));
}

fn glt_arrival(f: vec2<f32>, seg: vec2<f32>, grid: vec2<f32>, size: vec2<f32>) -> f32 {
    var f_1: vec2<f32>;
    var seg_1: vec2<f32>;
    var grid_1: vec2<f32>;
    var size_1: vec2<f32>;
    var o: vec2<f32>;
    var far: vec2<f32>;
    var d: f32;

    f_1 = f;
    seg_1 = seg;
    grid_1 = grid;
    size_1 = size;
    let _e23 = grid_1;
    let _e31 = grid_1;
    o = clamp(floor(((0.5f * _e23) + vec2(0.5f))), vec2(1f), max((_e31 - vec2(1f)), vec2(1f)));
    let _e40 = o;
    let _e41 = grid_1;
    let _e42 = o;
    let _e45 = size_1;
    far = (max(_e40, (_e41 - _e42)) * _e45);
    let _e48 = f_1;
    let _e49 = o;
    let _e52 = size_1;
    let _e54 = far;
    let _e56 = far;
    d = (dot(abs((_e48 - _e49)), _e52) / (_e54.x + _e56.y));
    let _e62 = d;
    let _e65 = seg_1;
    let _e69 = glt_hash4_((_e65 + vec2(41f)));
    return ((0.75f * _e62) + (0.25f * _e69.x));
}

fn glt_popU(g: vec2<f32>, grid_2: vec2<f32>, size_2: vec2<f32>) -> f32 {
    var g_1: vec2<f32>;
    var grid_3: vec2<f32>;
    var size_3: vec2<f32>;
    var order: f32;

    g_1 = g;
    grid_3 = grid_2;
    size_3 = size_2;
    let _e21 = g_1;
    let _e22 = glt_hash4_(_e21);
    let _e26 = g_1;
    let _e33 = grid_3;
    let _e34 = size_3;
    let _e35 = glt_arrival((_e26 + vec2(0.5f)), vec2(-7f), _e33, _e34);
    order = clamp(((((0.55f * _e22.x) + (0.45f * _e35)) - 0.2f) / 0.62f), 0f, 1f);
    let _e46 = glt_progress;
    let _e48 = order;
    return clamp((((_e46 - glt_TWIST_END) - (glt_POP_SPREAD * _e48)) / glt_FLIGHT), 0f, 1f);
}

fn glt_lambert(n: vec3<f32>, shade: f32) -> f32 {
    var n_1: vec3<f32>;
    var shade_1: f32;

    n_1 = n;
    shade_1 = shade;
    let _e19 = shade_1;
    let _e22 = n_1;
    return (1f + ((_e19 * 0.8f) * ((max(dot(_e22, glt_L), 0f) / 0.84f) - 1f)));
}

fn glt_face(o_1: vec3<f32>, d_1: vec3<f32>, c: vec3<f32>, ex: vec3<f32>, ey: vec3<f32>, h: vec2<f32>, grow: vec2<f32>) -> vec4<f32> {
    var o_2: vec3<f32>;
    var d_2: vec3<f32>;
    var c_1: vec3<f32>;
    var ex_1: vec3<f32>;
    var ey_1: vec3<f32>;
    var h_1: vec2<f32>;
    var grow_1: vec2<f32>;
    var n_2: vec3<f32>;
    var dn: f32;
    var t: f32;
    var x: vec3<f32>;
    var l: vec2<f32>;
    var e: f32;
    var m: vec2<f32>;

    o_2 = o_1;
    d_2 = d_1;
    c_1 = c;
    ex_1 = ex;
    ey_1 = ey;
    h_1 = h;
    grow_1 = grow;
    let _e28 = ex_1;
    let _e29 = ey_1;
    n_2 = cross(_e28, _e29);
    let _e32 = n_2;
    let _e33 = d_2;
    dn = dot(_e32, _e33);
    let _e36 = dn;
    if (abs(_e36) < 0.00001f) {
        return vec4(0f);
    }
    let _e42 = n_2;
    let _e43 = c_1;
    let _e44 = o_2;
    let _e47 = dn;
    t = (dot(_e42, (_e43 - _e44)) / _e47);
    let _e50 = o_2;
    let _e51 = t;
    let _e52 = d_2;
    let _e55 = c_1;
    x = ((_e50 + (_e51 * _e52)) - _e55);
    let _e58 = x;
    let _e59 = ex_1;
    let _e61 = x;
    let _e62 = ey_1;
    l = vec2<f32>(dot(_e58, _e59), dot(_e61, _e62));
    let _e66 = t;
    let _e70 = dn;
    let _e72 = d_2;
    e = ((glt_EDGE * max(_e66, 0.1f)) / max((abs(_e70) / length(_e72)), 0.25f));
    let _e79 = h_1;
    let _e81 = e;
    let _e83 = grow_1;
    let _e87 = l;
    let _e89 = e;
    let _e91 = grow_1;
    m = ((_e79 + ((0.5f * _e81) * abs(_e83))) - abs((_e87 - ((0.5f * _e89) * _e91))));
    let _e97 = m;
    let _e99 = m;
    let _e102 = e;
    let _e110 = t;
    let _e113 = t;
    let _e114 = l;
    return vec4<f32>((clamp(((min(_e97.x, _e99.y) / _e102) + 0.5f), 0f, 1f) * step(0.1f, _e110)), _e113, _e114.x, _e114.y);
}

fn glt_crackAt(fa: f32, fb: f32, n_3: f32, other: f32, grid_4: vec2<f32>, size_4: vec2<f32>, sz: f32, cp: f32, widen: f32, lipSide: f32) -> vec2<f32> {
    var fa_1: f32;
    var fb_1: f32;
    var n_4: f32;
    var other_1: f32;
    var grid_5: vec2<f32>;
    var size_5: vec2<f32>;
    var sz_1: f32;
    var cp_1: f32;
    var widen_1: f32;
    var lipSide_1: f32;
    var j: f32;
    var local: vec2<f32>;
    var f_2: vec2<f32>;
    var local_1: vec2<f32>;
    var seg_2: vec2<f32>;
    var open: f32;
    var w: f32;
    var sd: f32;
    var e_1: f32 = 0.0012f;
    var k: f32;
    var lip: f32;

    fa_1 = fa;
    fb_1 = fb;
    n_4 = n_3;
    other_1 = other;
    grid_5 = grid_4;
    size_5 = size_4;
    sz_1 = sz;
    cp_1 = cp;
    widen_1 = widen;
    lipSide_1 = lipSide;
    let _e34 = fa_1;
    j = floor((_e34 + 0.5f));
    let _e39 = j;
    let _e42 = j;
    let _e43 = n_4;
    if ((_e39 < 1f) || (_e42 > (_e43 - 1f))) {
        return vec2(0f);
    }
    let _e50 = other_1;
    if (_e50 > 0f) {
        let _e53 = fb_1;
        let _e54 = j;
        local = vec2<f32>(_e53, _e54);
    } else {
        let _e56 = j;
        let _e57 = fb_1;
        local = vec2<f32>(_e56, _e57);
    }
    let _e60 = local;
    f_2 = _e60;
    let _e62 = other_1;
    if (_e62 > 0f) {
        let _e65 = fb_1;
        let _e67 = j;
        local_1 = vec2<f32>(floor(_e65), (_e67 + 20f));
    } else {
        let _e71 = j;
        let _e72 = fb_1;
        local_1 = vec2<f32>(_e71, floor(_e72));
    }
    let _e76 = local_1;
    seg_2 = _e76;
    let _e78 = cp_1;
    let _e79 = f_2;
    let _e80 = seg_2;
    let _e81 = grid_5;
    let _e82 = size_5;
    let _e83 = glt_arrival(_e79, _e80, _e81, _e82);
    open = clamp(((_e78 - _e83) / 0.1f), 0f, 1f);
    let _e93 = widen_1;
    let _e96 = open;
    w = ((0.004f + (0.006f * _e93)) * _e96);
    let _e99 = fa_1;
    let _e100 = j;
    let _e102 = sz_1;
    sd = ((_e99 - _e100) * _e102);
    let _e108 = w;
    let _e110 = sd;
    let _e113 = e_1;
    let _e120 = w;
    let _e121 = e_1;
    k = (clamp(((((0.5f * _e108) - abs(_e110)) / _e113) + 0.5f), 0f, 1f) * clamp((_e120 / _e121), 0f, 1f));
    let _e129 = sd;
    let _e130 = lipSide_1;
    let _e133 = w;
    let _e145 = open;
    lip = (clamp((1f - (abs((((_e129 * _e130) - (0.5f * _e133)) - 0.002f)) / 0.002f)), 0f, 1f) * _e145);
    let _e148 = k;
    let _e149 = lip;
    return vec2<f32>(_e148, _e149);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var aspect: vec2<f32>;
    var P: vec2<f32>;
    var n_5: f32 = 4f;
    var grid_6: vec2<f32>;
    var size_6: vec2<f32>;
    var shade_2: f32 = 0.6f;
    var s_2: f32;
    var amp: f32;
    var k2_: f32;
    var q_1: vec2<f32>;
    var c_2: f32 = 1f;
    var sn: f32 = 0f;
    var k_1: i32 = 0i;
    var th: f32;
    var col: vec4<f32>;
    var f_3: vec2<f32>;
    var cell: vec2<f32>;
    var soft: f32;
    var inX: f32;
    var local_2: f32;
    var Y: f32;
    var den: f32;
    var local_3: f32;
    var dd: f32;
    var band: f32;
    var local_4: f32;
    var e_2: vec4<f32>;
    var inside: f32;
    var pu: f32;
    var cp_2: f32;
    var widen_2: f32;
    var cv: vec2<f32>;
    var ch: vec2<f32>;
    var crack: f32;
    var lip_1: f32;
    var cc: vec2<f32>;
    var loose: f32;
    var thc: f32;
    var nSmooth: vec3<f32>;
    var nFlat: vec3<f32>;
    var lit: f32;
    var slip: vec2<f32>;
    var tile: vec4<f32>;
    var fl: vec2<f32>;
    var ao: f32 = 0f;
    var eye: vec3<f32> = vec3<f32>(0f, 0f, 1.8f);
    var dir: vec3<f32>;
    var shadow: f32 = 0f;
    var bestT: f32 = 100000f;
    var nextT: f32 = 100000f;
    var topM: f32 = 0f;
    var nextM: f32 = 0f;
    var topUv: vec2<f32> = vec2(0.5f);
    var nextUv: vec2<f32> = vec2(0.5f);
    var topLit: f32 = 1f;
    var nextLit: f32 = 1f;
    var pcx: f32;
    var hs: vec3<f32>;
    var reach: f32;
    var reach2_: f32;
    var zMax: f32;
    var q0_: vec2<f32>;
    var margin: f32;
    var xMin: f32;
    var xMax: f32;
    var yMin: f32;
    var j_1: i32 = 0i;
    var i: i32;
    var g_2: vec2<f32>;
    var c0_: vec2<f32>;
    var u: f32;
    var h_2: vec4<f32>;
    var fall: f32;
    var a: f32;
    var r_1: f32;
    var ca: f32;
    var sa: f32;
    var cr: f32;
    var sr: f32;
    var ex_2: vec3<f32>;
    var ey_2: vec3<f32>;
    var ez: vec3<f32>;
    var pivot: vec3<f32>;
    var lo: vec2<f32>;
    var hi: vec2<f32>;
    var hf: vec2<f32>;
    var off: vec2<f32>;
    var ctr: vec3<f32>;
    var toEye: vec3<f32>;
    var ax: vec2<f32>;
    var ay: vec2<f32>;
    var sd_1: vec2<f32>;
    var det: f32;
    var edgeOn: f32;
    var local_5: f32;
    var local_6: f32;
    var sl: vec2<f32>;
    var blur: f32;
    var sb: vec2<f32>;
    var miss: vec3<f32>;
    var local_7: f32;
    var sy: f32;
    var local_8: f32;
    var sx: f32;
    var local_9: f32;
    var sz_2: f32;
    var F: vec4<f32>;
    var Sy: vec4<f32>;
    var Sx: vec4<f32>;
    var m_1: f32;
    var t_1: f32;
    var st: vec2<f32>;
    var lit_1: f32;
    var local_10: f32;
    var behind: vec4<f32>;
    var top: vec4<f32>;

    uv_1 = uv;
    let _e16 = glt_ratio;
    aspect = vec2<f32>(_e16, 1f);
    let _e20 = uv_1;
    let _e24 = aspect;
    P = ((_e20 - vec2(0.5f)) * _e24);
    let _e34 = glt_ratio;
    let _e35 = n_5;
    let _e41 = n_5;
    grid_6 = vec2<f32>(max(1f, floor(((_e34 * _e35) + 0.5f))), _e41);
    let _e44 = aspect;
    let _e45 = grid_6;
    size_6 = (_e44 / _e45);
    let _e53 = glt_progress;
    s_2 = clamp((_e53 / glt_TWIST_END), 0f, 1f);
    let _e65 = s_2;
    let _e66 = glt_wrench(_e65);
    amp = (0.9375f * _e66);
    let _e70 = amp;
    let _e72 = glt_ratio;
    k2_ = ((2f * _e70) / _e72);
    let _e75 = P;
    q_1 = _e75;
    loop {
        let _e83 = k_1;
        if !((_e83 < 10i)) {
            break;
        }
        {
            let _e90 = amp;
            let _e92 = q_1;
            let _e95 = glt_ratio;
            th = (_e90 * clamp(((2f * _e92.x) / _e95), -1f, 1f));
            let _e103 = th;
            c_2 = cos(_e103);
            let _e105 = th;
            sn = sin(_e105);
            let _e108 = P;
            let _e111 = c_2;
            let _e113 = P;
            let _e115 = sn;
            q_1.y = ((_e108.y * glt_EYE) / ((_e111 * glt_EYE) + (_e113.y * _e115)));
            let _e120 = P;
            let _e122 = q_1;
            let _e124 = sn;
            q_1.x = ((_e120.x * (glt_EYE - (_e122.y * _e124))) / glt_EYE);
        }
        continuing {
            let _e87 = k_1;
            k_1 = (_e87 + 1i);
        }
    }
    let _e129 = uv_1;
    let _e130 = glt_getToColor(_e129);
    col = _e130;
    let _e132 = col;
    let _e134 = col;
    let _e138 = shade_2;
    let _e143 = glt_progress;
    let _e148 = (_e134.xyz * (1f - ((0.45f * _e138) * (1f - smoothstep(0.5f, 1f, _e143)))));
    col.x = _e148.x;
    col.y = _e148.y;
    col.z = _e148.z;
    let _e155 = q_1;
    let _e157 = aspect;
    let _e160 = size_6;
    f_3 = ((_e155 + (0.5f * _e157)) / _e160);
    let _e163 = f_3;
    cell = floor(_e163);
    let _e168 = amp;
    soft = (1f - min((20f * _e168), 1f));
    let _e175 = glt_ratio;
    let _e177 = q_1;
    let _e182 = soft;
    inX = clamp(((((0.5f * _e175) - abs(_e177.x)) / glt_EDGE) + _e182), 0f, 1f);
    let _e188 = q_1;
    if (_e188.y > 0f) {
        local_2 = 0.5f;
    } else {
        local_2 = -0.5f;
    }
    let _e196 = local_2;
    Y = _e196;
    let _e198 = P;
    let _e200 = c_2;
    let _e202 = sn;
    den = ((_e198.y * _e200) - (glt_EYE * _e202));
    let _e206 = den;
    if (abs(_e206) > 0.00001f) {
        let _e210 = Y;
        let _e212 = c_2;
        let _e214 = P;
        let _e216 = Y;
        let _e217 = sn;
        let _e222 = den;
        local_3 = ((((glt_EYE * _e210) * _e212) - (_e214.y * (glt_EYE - (_e216 * _e217)))) / _e222);
    } else {
        local_3 = -1f;
    }
    let _e227 = local_3;
    dd = _e227;
    let _e229 = inX;
    let _e230 = dd;
    let _e238 = dd;
    let _e248 = q_1;
    let _e253 = q_1;
    band = ((((_e229 * clamp(((_e230 / glt_EDGE) + 0.5f), 0f, 1f)) * clamp((((glt_THICK - _e238) / glt_EDGE) + 0.5f), 0f, 1f)) * step(0.5f, abs(_e248.y))) * step(abs(_e253.y), 0.6f));
    let _e260 = band;
    if (_e260 > 0f) {
        {
            let _e263 = q_1;
            let _e265 = glt_ratio;
            let _e269 = Y;
            if (_e269 > 0f) {
                local_4 = 0.995f;
            } else {
                local_4 = 0.005f;
            }
            let _e275 = local_4;
            let _e277 = glt_getFromColor(vec2<f32>(((_e263.x / _e265) + 0.5f), _e275));
            e_2 = _e277;
            let _e279 = e_2;
            let _e281 = e_2;
            let _e284 = Y;
            let _e287 = c_2;
            let _e289 = Y;
            let _e292 = sn;
            let _e295 = shade_2;
            let _e296 = glt_lambert(vec3<f32>(0f, ((_e284 * 2f) * _e287), ((_e289 * 2f) * _e292)), _e295);
            let _e299 = shade_2;
            let _e303 = (_e281.xyz * (_e296 * (1f - (0.25f * _e299))));
            e_2.x = _e303.x;
            e_2.y = _e303.y;
            e_2.z = _e303.z;
            let _e310 = col;
            let _e311 = e_2;
            let _e312 = band;
            col = mix(_e310, _e311, vec4(_e312));
        }
    }
    let _e315 = inX;
    let _e317 = q_1;
    let _e322 = soft;
    inside = (_e315 * clamp((((0.5f - abs(_e317.y)) / glt_EDGE) + _e322), 0f, 1f));
    let _e329 = cell;
    let _e330 = grid_6;
    let _e331 = size_6;
    let _e332 = glt_popU(_e329, _e330, _e331);
    pu = _e332;
    let _e334 = s_2;
    cp_2 = ((_e334 - 0.1f) / 0.62f);
    let _e342 = s_2;
    widen_2 = smoothstep(0.75f, 0.85f, _e342);
    let _e345 = f_3;
    let _e347 = f_3;
    let _e349 = grid_6;
    let _e352 = grid_6;
    let _e353 = size_6;
    let _e354 = size_6;
    let _e356 = cp_2;
    let _e357 = widen_2;
    let _e359 = glt_crackAt(_e345.x, _e347.y, _e349.x, 0f, _e352, _e353, _e354.x, _e356, _e357, 1f);
    cv = _e359;
    let _e361 = f_3;
    let _e363 = f_3;
    let _e365 = grid_6;
    let _e368 = grid_6;
    let _e369 = size_6;
    let _e370 = size_6;
    let _e372 = cp_2;
    let _e373 = widen_2;
    let _e376 = glt_crackAt(_e361.y, _e363.x, _e365.y, 1f, _e368, _e369, _e370.y, _e372, _e373, -1f);
    ch = _e376;
    let _e378 = cv;
    let _e380 = ch;
    crack = max(_e378.x, _e380.x);
    let _e384 = inside;
    let _e387 = pu;
    if ((_e384 > 0f) && (_e387 <= 0f)) {
        {
            let _e391 = cv;
            let _e393 = ch;
            let _e397 = crack;
            lip_1 = (max(_e391.y, _e393.y) * (1f - _e397));
            let _e401 = cell;
            let _e405 = size_6;
            let _e408 = aspect;
            cc = (((_e401 + vec2(0.5f)) * _e405) - (0.5f * _e408));
            let _e412 = cp_2;
            let _e413 = cell;
            let _e420 = grid_6;
            let _e421 = size_6;
            let _e422 = glt_arrival((_e413 + vec2(0.5f)), vec2(-3f), _e420, _e421);
            loose = clamp(((_e412 - _e422) / 0.3f), 0f, 1f);
            let _e430 = amp;
            let _e432 = cc;
            let _e435 = glt_ratio;
            thc = (_e430 * clamp(((2f * _e432.x) / _e435), -1f, 1f));
            let _e443 = q_1;
            let _e446 = k2_;
            let _e448 = sn;
            let _e450 = c_2;
            nSmooth = normalize(vec3<f32>((-(_e443.y) * _e446), -(_e448), _e450));
            let _e455 = thc;
            let _e458 = thc;
            nFlat = vec3<f32>(0f, -(sin(_e455)), cos(_e458));
            let _e462 = nSmooth;
            let _e463 = nFlat;
            let _e464 = loose;
            let _e468 = shade_2;
            let _e469 = glt_lambert(normalize(mix(_e462, _e463, vec3(_e464))), _e468);
            lit = _e469;
            let _e471 = cell;
            let _e475 = glt_hash4_((_e471 + vec2(5f)));
            let _e482 = loose;
            let _e484 = s_2;
            let _e485 = glt_wrench(_e484);
            slip = ((((_e475.xy - vec2(0.5f)) * 0.012f) * _e482) * _e485);
            let _e488 = q_1;
            let _e489 = slip;
            let _e491 = aspect;
            let _e496 = glt_getFromColor((((_e488 - _e489) / _e491) + vec2(0.5f)));
            tile = _e496;
            let _e498 = tile;
            let _e500 = tile;
            let _e502 = lit;
            let _e506 = crack;
            let _e511 = lip_1;
            let _e513 = tile;
            let _e517 = (((_e500.xyz * _e502) * (1f - (0.8f * _e506))) + vec3(((0.3f * _e511) * _e513.w)));
            tile.x = _e517.x;
            tile.y = _e517.y;
            tile.z = _e517.z;
            let _e524 = col;
            let _e525 = tile;
            let _e526 = inside;
            col = mix(_e524, _e525, vec4(_e526));
        }
    } else {
        let _e529 = pu;
        if (_e529 > 0f) {
            {
                let _e532 = f_3;
                let _e534 = size_6;
                fl = (fract(_e532) * _e534);
                let _e539 = cell;
                let _e545 = grid_6;
                let _e546 = size_6;
                let _e547 = glt_popU((_e539 + vec2<f32>(-1f, 0f)), _e545, _e546);
                let _e550 = cell;
                if ((_e547 <= 0f) && (_e550.x > 0f)) {
                    let _e555 = ao;
                    let _e557 = fl;
                    ao = max(_e555, (1f - (_e557.x / 0.03f)));
                }
                let _e563 = cell;
                let _e568 = grid_6;
                let _e569 = size_6;
                let _e570 = glt_popU((_e563 + vec2<f32>(1f, 0f)), _e568, _e569);
                let _e573 = cell;
                let _e575 = grid_6;
                if ((_e570 <= 0f) && (_e573.x < (_e575.x - 1f))) {
                    let _e581 = ao;
                    let _e583 = size_6;
                    let _e585 = fl;
                    ao = max(_e581, (1f - ((_e583.x - _e585.x) / 0.03f)));
                }
                let _e592 = cell;
                let _e598 = grid_6;
                let _e599 = size_6;
                let _e600 = glt_popU((_e592 + vec2<f32>(0f, -1f)), _e598, _e599);
                let _e603 = cell;
                if ((_e600 <= 0f) && (_e603.y > 0f)) {
                    let _e608 = ao;
                    let _e610 = fl;
                    ao = max(_e608, (1f - (_e610.y / 0.03f)));
                }
                let _e616 = cell;
                let _e621 = grid_6;
                let _e622 = size_6;
                let _e623 = glt_popU((_e616 + vec2<f32>(0f, 1f)), _e621, _e622);
                let _e626 = cell;
                let _e628 = grid_6;
                if ((_e623 <= 0f) && (_e626.y < (_e628.y - 1f))) {
                    let _e634 = ao;
                    let _e636 = size_6;
                    let _e638 = fl;
                    ao = max(_e634, (1f - ((_e636.y - _e638.y) / 0.03f)));
                }
                let _e645 = col;
                let _e647 = col;
                let _e651 = shade_2;
                let _e653 = ao;
                let _e661 = crack;
                let _e666 = pu;
                let _e672 = (_e647.xyz * ((1f - ((0.5f * _e651) * clamp(_e653, 0f, 1f))) * (1f - ((0.8f * _e661) * (1f - smoothstep(0f, 0.25f, _e666))))));
                col.x = _e672.x;
                col.y = _e672.y;
                col.z = _e672.z;
            }
        }
    }
    let _e684 = P;
    dir = vec3<f32>(_e684.x, _e684.y, -1.8f);
    let _e711 = P;
    let _e716 = glt_ratio;
    let _e719 = size_6;
    pcx = floor((((_e711.x / 1.1f) + (0.5f * _e716)) / _e719.x));
    let _e725 = size_6;
    let _e726 = (0.5f * _e725);
    hs = vec3<f32>(_e726.x, _e726.y, 0.015f);
    let _e734 = hs;
    reach = (length(_e734) + 0.03f);
    let _e739 = reach;
    let _e740 = reach;
    let _e742 = dir;
    let _e743 = dir;
    reach2_ = ((_e739 * _e740) * dot(_e742, _e743));
    let _e748 = reach;
    zMax = (0.3f + _e748);
    let _e751 = P;
    let _e753 = zMax;
    q0_ = (_e751 * (1f - (_e753 / glt_EYE)));
    let _e760 = reach;
    margin = (0.12f + (1.6f * _e760));
    let _e764 = P;
    let _e766 = q0_;
    let _e769 = P;
    let _e780 = zMax;
    let _e784 = margin;
    xMin = (min(min(_e764.x, _e766.x), (_e769.x + (-0.3571429f * _e780))) - _e784);
    let _e787 = P;
    let _e789 = q0_;
    let _e792 = margin;
    xMax = (max(_e787.x, _e789.x) + _e792);
    let _e795 = P;
    let _e797 = q0_;
    let _e800 = margin;
    yMin = (min(_e795.y, _e797.y) - _e800);
    loop {
        let _e805 = j_1;
        if !((_e805 < 8i)) {
            break;
        }
        {
            let _e812 = j_1;
            let _e814 = grid_6;
            if (f32(_e812) >= _e814.y) {
                break;
            }
            i = -3i;
            loop {
                let _e820 = i;
                if !((_e820 <= 3i)) {
                    break;
                }
                {
                    let _e827 = pcx;
                    let _e828 = i;
                    let _e831 = j_1;
                    g_2 = vec2<f32>((_e827 + f32(_e828)), f32(_e831));
                    let _e835 = g_2;
                    let _e839 = g_2;
                    let _e841 = grid_6;
                    if ((_e835.x < 0f) || (_e839.x >= _e841.x)) {
                        continue;
                    }
                    let _e845 = g_2;
                    let _e849 = size_6;
                    let _e852 = aspect;
                    c0_ = (((_e845 + vec2(0.5f)) * _e849) - (0.5f * _e852));
                    let _e856 = c0_;
                    let _e858 = xMin;
                    let _e860 = c0_;
                    let _e862 = xMax;
                    let _e865 = c0_;
                    let _e867 = yMin;
                    if (((_e856.x < _e858) || (_e860.x > _e862)) || (_e865.y < _e867)) {
                        continue;
                    }
                    let _e870 = g_2;
                    let _e871 = grid_6;
                    let _e872 = size_6;
                    let _e873 = glt_popU(_e870, _e871, _e872);
                    u = _e873;
                    let _e875 = u;
                    let _e878 = u;
                    if ((_e875 <= 0f) || (_e878 >= 1f)) {
                        continue;
                    }
                    let _e882 = g_2;
                    let _e886 = glt_hash4_((_e882 + vec2(17f)));
                    h_2 = _e886;
                    let _e888 = u;
                    fall = max((_e888 - 0.2f), 0f);
                    let _e896 = h_2;
                    let _e900 = u;
                    let _e904 = u;
                    a = (((0.9f + (0.3f * _e896.y)) * _e900) * (1.6f - (0.6f * _e904)));
                    let _e909 = h_2;
                    let _e915 = fall;
                    r_1 = (((_e909.z - 0.5f) * 0.6f) * _e915);
                    let _e918 = a;
                    ca = cos(_e918);
                    let _e921 = a;
                    sa = sin(_e921);
                    let _e924 = r_1;
                    cr = cos(_e924);
                    let _e927 = r_1;
                    sr = sin(_e927);
                    let _e930 = cr;
                    let _e931 = sr;
                    ex_2 = vec3<f32>(_e930, _e931, 0f);
                    let _e935 = sr;
                    let _e937 = ca;
                    let _e939 = cr;
                    let _e940 = ca;
                    let _e942 = sa;
                    ey_2 = vec3<f32>((-(_e935) * _e937), (_e939 * _e940), _e942);
                    let _e945 = sr;
                    let _e946 = sa;
                    let _e948 = cr;
                    let _e950 = sa;
                    let _e952 = ca;
                    ez = vec3<f32>((_e945 * _e946), (-(_e948) * _e950), _e952);
                    let _e955 = c0_;
                    let _e957 = h_2;
                    let _e963 = fall;
                    let _e966 = c0_;
                    let _e968 = hs;
                    let _e971 = c0_;
                    let _e973 = hs;
                    let _e979 = size_6;
                    let _e983 = fall;
                    let _e985 = fall;
                    let _e993 = u;
                    let _e997 = fall;
                    pivot = vec3<f32>((_e955.x + (((_e957.w - 0.5f) * 0.2f) * _e963)), ((_e966.y - _e968.y) - ((((((_e971.y - _e973.y) + 0.55f) + (0.9f * _e979.y)) * _e983) * _e985) / 0.64f)), ((0.07f * smoothstep(0f, 0.12f, _e993)) + (0.25f * _e997)));
                    let _e1004 = g_2;
                    lo = (0.005f * step(vec2(0.5f), _e1004));
                    let _e1010 = g_2;
                    let _e1011 = grid_6;
                    hi = (0.005f * step(_e1010, (_e1011 - vec2(1.5f))));
                    let _e1018 = hs;
                    let _e1021 = lo;
                    let _e1022 = hi;
                    hf = (_e1018.xy - (0.5f * (_e1021 + _e1022)));
                    let _e1028 = lo;
                    let _e1029 = hi;
                    off = (0.5f * (_e1028 - _e1029));
                    let _e1033 = pivot;
                    let _e1034 = ey_2;
                    let _e1035 = hs;
                    let _e1039 = ez;
                    let _e1040 = hs;
                    let _e1044 = ex_2;
                    let _e1045 = off;
                    let _e1049 = ey_2;
                    let _e1050 = off;
                    ctr = ((((_e1033 + (_e1034 * _e1035.y)) - (_e1039 * _e1040.z)) + (_e1044 * _e1045.x)) + (_e1049 * _e1050.y));
                    let _e1055 = eye;
                    let _e1056 = ctr;
                    toEye = (_e1055 - _e1056);
                    let _e1059 = ex_2;
                    let _e1076 = ex_2;
                    ax = (_e1059.xy - (vec2<f32>(-0.3571429f, 0.53571427f) * _e1076.z));
                    let _e1081 = ey_2;
                    let _e1098 = ey_2;
                    ay = (_e1081.xy - (vec2<f32>(-0.3571429f, 0.53571427f) * _e1098.z));
                    let _e1103 = P;
                    let _e1104 = ctr;
                    let _e1121 = ctr;
                    sd_1 = (_e1103 - (_e1104.xy - (vec2<f32>(-0.3571429f, 0.53571427f) * _e1121.z)));
                    let _e1127 = ax;
                    let _e1129 = ay;
                    let _e1132 = ax;
                    let _e1134 = ay;
                    det = ((_e1127.x * _e1129.y) - (_e1132.y * _e1134.x));
                    let _e1141 = det;
                    edgeOn = smoothstep(0.02f, 0.15f, abs(_e1141));
                    let _e1145 = det;
                    if (abs(_e1145) < 0.05f) {
                        let _e1149 = det;
                        if (_e1149 < 0f) {
                            local_5 = -0.05f;
                        } else {
                            local_5 = 0.05f;
                        }
                        let _e1156 = local_5;
                        local_6 = _e1156;
                    } else {
                        let _e1157 = det;
                        local_6 = _e1157;
                    }
                    let _e1159 = local_6;
                    det = _e1159;
                    let _e1160 = sd_1;
                    let _e1162 = ay;
                    let _e1165 = sd_1;
                    let _e1167 = ay;
                    let _e1171 = ax;
                    let _e1173 = sd_1;
                    let _e1176 = ax;
                    let _e1178 = sd_1;
                    let _e1183 = det;
                    sl = (vec2<f32>(((_e1160.x * _e1162.y) - (_e1165.y * _e1167.x)), ((_e1171.x * _e1173.y) - (_e1176.y * _e1178.x))) / vec2(_e1183));
                    let _e1189 = ctr;
                    blur = (0.004f + (0.12f * _e1189.z));
                    let _e1194 = hs;
                    let _e1196 = sl;
                    sb = (_e1194.xy - abs(_e1196));
                    let _e1200 = shadow;
                    let _e1201 = blur;
                    let _e1203 = blur;
                    let _e1204 = sb;
                    let _e1206 = sb;
                    let _e1211 = u;
                    let _e1216 = u;
                    let _e1219 = edgeOn;
                    let _e1223 = ctr;
                    shadow = max(_e1200, ((((smoothstep(-(_e1201), _e1203, min(_e1204.x, _e1206.y)) * (1f - _e1211)) * smoothstep(0f, 0.05f, _e1216)) * _e1219) / (1f + (2f * _e1223.z))));
                    let _e1229 = toEye;
                    let _e1230 = dir;
                    miss = cross(_e1229, _e1230);
                    let _e1233 = miss;
                    let _e1234 = miss;
                    let _e1236 = reach2_;
                    if (dot(_e1233, _e1234) > _e1236) {
                        continue;
                    }
                    let _e1238 = ey_2;
                    let _e1239 = toEye;
                    if (dot(_e1238, _e1239) > 0f) {
                        local_7 = 1f;
                    } else {
                        local_7 = -1f;
                    }
                    let _e1247 = local_7;
                    sy = _e1247;
                    let _e1249 = ex_2;
                    let _e1250 = toEye;
                    if (dot(_e1249, _e1250) > 0f) {
                        local_8 = 1f;
                    } else {
                        local_8 = -1f;
                    }
                    let _e1258 = local_8;
                    sx = _e1258;
                    let _e1260 = ez;
                    let _e1261 = toEye;
                    if (dot(_e1260, _e1261) > 0f) {
                        local_9 = 1f;
                    } else {
                        local_9 = -1f;
                    }
                    let _e1269 = local_9;
                    sz_2 = _e1269;
                    let _e1271 = eye;
                    let _e1272 = dir;
                    let _e1273 = ctr;
                    let _e1274 = ez;
                    let _e1275 = sz_2;
                    let _e1276 = hs;
                    let _e1281 = ex_2;
                    let _e1282 = ey_2;
                    let _e1283 = hf;
                    let _e1284 = sx;
                    let _e1285 = sy;
                    let _e1287 = glt_face(_e1271, _e1272, (_e1273 + (_e1274 * (_e1275 * _e1276.z))), _e1281, _e1282, _e1283, vec2<f32>(_e1284, _e1285));
                    F = _e1287;
                    let _e1289 = eye;
                    let _e1290 = dir;
                    let _e1291 = ctr;
                    let _e1292 = ey_2;
                    let _e1293 = sy;
                    let _e1294 = hf;
                    let _e1299 = ex_2;
                    let _e1300 = ez;
                    let _e1301 = hf;
                    let _e1303 = hs;
                    let _e1306 = sx;
                    let _e1307 = sz_2;
                    let _e1309 = glt_face(_e1289, _e1290, (_e1291 + (_e1292 * (_e1293 * _e1294.y))), _e1299, _e1300, vec2<f32>(_e1301.x, _e1303.z), vec2<f32>(_e1306, _e1307));
                    Sy = _e1309;
                    let _e1311 = eye;
                    let _e1312 = dir;
                    let _e1313 = ctr;
                    let _e1314 = ex_2;
                    let _e1315 = sx;
                    let _e1316 = hf;
                    let _e1321 = ey_2;
                    let _e1322 = ez;
                    let _e1323 = hf;
                    let _e1325 = hs;
                    let _e1328 = sy;
                    let _e1329 = sz_2;
                    let _e1331 = glt_face(_e1311, _e1312, (_e1313 + (_e1314 * (_e1315 * _e1316.x))), _e1321, _e1322, vec2<f32>(_e1323.y, _e1325.z), vec2<f32>(_e1328, _e1329));
                    Sx = _e1331;
                    let _e1333 = F;
                    let _e1335 = Sy;
                    let _e1337 = Sx;
                    m_1 = max(_e1333.x, max(_e1335.x, _e1337.x));
                    let _e1342 = m_1;
                    if (_e1342 <= 0f) {
                        continue;
                    }
                    t_1 = 100000f;
                    st = vec2(0f);
                    lit_1 = 1f;
                    let _e1352 = F;
                    if (_e1352.x > 0f) {
                        {
                            let _e1356 = F;
                            t_1 = _e1356.y;
                            let _e1358 = c0_;
                            let _e1359 = off;
                            let _e1361 = F;
                            st = ((_e1358 + _e1359) + _e1361.zw);
                            let _e1364 = ez;
                            let _e1365 = sz_2;
                            let _e1367 = shade_2;
                            let _e1368 = glt_lambert((_e1364 * _e1365), _e1367);
                            let _e1369 = sz_2;
                            if (_e1369 > 0f) {
                                local_10 = 1f;
                            } else {
                                local_10 = 0.6f;
                            }
                            let _e1375 = local_10;
                            lit_1 = (_e1368 * _e1375);
                        }
                    }
                    let _e1377 = Sy;
                    let _e1381 = Sy;
                    let _e1383 = t_1;
                    let _e1388 = F;
                    if (((_e1377.x > 0f) && (_e1381.y < (_e1383 - 0.0001f))) && (_e1388.x < 0.99f)) {
                        {
                            let _e1393 = Sy;
                            t_1 = _e1393.y;
                            let _e1395 = c0_;
                            let _e1396 = off;
                            let _e1398 = Sy;
                            let _e1400 = sy;
                            let _e1401 = hf;
                            st = ((_e1395 + _e1396) + vec2<f32>(_e1398.z, (_e1400 * (_e1401.y - 0.002f))));
                            let _e1408 = ey_2;
                            let _e1409 = sy;
                            let _e1411 = shade_2;
                            let _e1412 = glt_lambert((_e1408 * _e1409), _e1411);
                            let _e1415 = shade_2;
                            lit_1 = (_e1412 * (1f - (0.2f * _e1415)));
                        }
                    }
                    let _e1419 = Sx;
                    let _e1423 = Sx;
                    let _e1425 = t_1;
                    let _e1430 = F;
                    if (((_e1419.x > 0f) && (_e1423.y < (_e1425 - 0.0001f))) && (_e1430.x < 0.99f)) {
                        {
                            let _e1435 = Sx;
                            t_1 = _e1435.y;
                            let _e1437 = c0_;
                            let _e1438 = off;
                            let _e1440 = sx;
                            let _e1441 = hf;
                            let _e1446 = Sx;
                            st = ((_e1437 + _e1438) + vec2<f32>((_e1440 * (_e1441.x - 0.002f)), _e1446.z));
                            let _e1450 = ex_2;
                            let _e1451 = sx;
                            let _e1453 = shade_2;
                            let _e1454 = glt_lambert((_e1450 * _e1451), _e1453);
                            let _e1457 = shade_2;
                            lit_1 = (_e1454 * (1f - (0.2f * _e1457)));
                        }
                    }
                    let _e1461 = t_1;
                    let _e1462 = bestT;
                    if (_e1461 < _e1462) {
                        {
                            let _e1464 = bestT;
                            nextT = _e1464;
                            let _e1465 = topM;
                            nextM = _e1465;
                            let _e1466 = topUv;
                            nextUv = _e1466;
                            let _e1467 = topLit;
                            nextLit = _e1467;
                            let _e1468 = t_1;
                            bestT = _e1468;
                            let _e1469 = m_1;
                            topM = _e1469;
                            let _e1470 = st;
                            let _e1471 = aspect;
                            topUv = ((_e1470 / _e1471) + vec2(0.5f));
                            let _e1476 = lit_1;
                            topLit = _e1476;
                        }
                    } else {
                        let _e1477 = t_1;
                        let _e1478 = nextT;
                        if (_e1477 < _e1478) {
                            {
                                let _e1480 = t_1;
                                nextT = _e1480;
                                let _e1481 = m_1;
                                nextM = _e1481;
                                let _e1482 = st;
                                let _e1483 = aspect;
                                nextUv = ((_e1482 / _e1483) + vec2(0.5f));
                                let _e1488 = lit_1;
                                nextLit = _e1488;
                            }
                        }
                    }
                }
                continuing {
                    let _e824 = i;
                    i = (_e824 + 1i);
                }
            }
        }
        continuing {
            let _e809 = j_1;
            j_1 = (_e809 + 1i);
        }
    }
    let _e1489 = col;
    let _e1491 = col;
    let _e1495 = shade_2;
    let _e1497 = shadow;
    let _e1500 = (_e1491.xyz * (1f - ((0.6f * _e1495) * _e1497)));
    col.x = _e1500.x;
    col.y = _e1500.y;
    col.z = _e1500.z;
    let _e1507 = nextUv;
    let _e1513 = glt_getFromColor(clamp(_e1507, vec2(0f), vec2(1f)));
    behind = _e1513;
    let _e1515 = behind;
    let _e1517 = behind;
    let _e1519 = nextLit;
    let _e1520 = (_e1517.xyz * _e1519);
    behind.x = _e1520.x;
    behind.y = _e1520.y;
    behind.z = _e1520.z;
    let _e1527 = topUv;
    let _e1533 = glt_getFromColor(clamp(_e1527, vec2(0f), vec2(1f)));
    top = _e1533;
    let _e1535 = top;
    let _e1537 = top;
    let _e1539 = topLit;
    let _e1540 = (_e1537.xyz * _e1539);
    top.x = _e1540.x;
    top.y = _e1540.y;
    top.z = _e1540.z;
    let _e1547 = col;
    let _e1548 = behind;
    let _e1549 = nextM;
    let _e1552 = top;
    let _e1553 = topM;
    return mix(mix(_e1547, _e1548, vec4(_e1549)), _e1552, vec4(_e1553));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
