// SPDX-License-Identifier: MIT
// Swim from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_swing: f32 = 0.12f;

const glt_beats: f32 = 2.5f;

const glt_taper: f32 = 0.65f;

const glt_shading: f32 = 0.7f;

const glt_PI: f32 = 3.1415927f;

const glt_AA: f32 = 0.003f;

const glt_HEAD: f32 = 0.38f;

const glt_PEDUNCLE: f32 = 0.8f;

const glt_FORK: f32 = 0.17f;

const glt_K: f32 = 5.0265484f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_wave(u: f32, amp: f32, ph: f32) -> f32 {
    var u_1: f32;
    var amp_1: f32;
    var ph_1: f32;

    u_1 = u;
    amp_1 = amp;
    ph_1 = ph;
    let _e19 = amp_1;
    let _e22 = u_1;
    let _e24 = u_1;
    let _e28 = u_1;
    let _e30 = ph_1;
    return ((_e19 * (0.1f + ((0.9f * _e22) * _e24))) * sin(((glt_K * _e28) - _e30)));
}

fn glt_dwave(u_2: f32, amp_2: f32, ph_2: f32) -> f32 {
    var u_3: f32;
    var amp_3: f32;
    var ph_3: f32;

    u_3 = u_2;
    amp_3 = amp_2;
    ph_3 = ph_2;
    let _e19 = amp_3;
    let _e21 = u_3;
    let _e23 = u_3;
    let _e25 = ph_3;
    let _e31 = u_3;
    let _e33 = u_3;
    let _e37 = u_3;
    let _e39 = ph_3;
    return (_e19 * (((1.8f * _e21) * sin(((glt_K * _e23) - _e25))) + (((0.1f + ((0.9f * _e31) * _e33)) * glt_K) * cos(((glt_K * _e37) - _e39)))));
}

fn glt_ddwave(u_4: f32, amp_4: f32, ph_4: f32) -> f32 {
    var u_5: f32;
    var amp_5: f32;
    var ph_5: f32;
    var a: f32;

    u_5 = u_4;
    amp_5 = amp_4;
    ph_5 = ph_4;
    let _e19 = u_5;
    let _e21 = ph_5;
    a = ((glt_K * _e19) - _e21);
    let _e24 = amp_5;
    let _e26 = a;
    let _e30 = u_5;
    let _e33 = a;
    let _e39 = u_5;
    let _e41 = u_5;
    let _e46 = a;
    return (_e24 * (((1.8f * sin(_e26)) + (((3.6f * _e30) * glt_K) * cos(_e33))) - ((((0.1f + ((0.9f * _e39) * _e41)) * glt_K) * glt_K) * sin(_e46))));
}

fn glt_centerline(u_6: f32, amp_6: f32, ph_6: f32) -> f32 {
    var u_7: f32;
    var amp_7: f32;
    var ph_7: f32;

    u_7 = u_6;
    amp_7 = amp_6;
    ph_7 = ph_6;
    let _e19 = u_7;
    let _e23 = amp_7;
    let _e24 = ph_7;
    let _e25 = glt_wave(clamp(_e19, -0.1f, glt_PEDUNCLE), _e23, _e24);
    let _e26 = amp_7;
    let _e27 = ph_7;
    let _e28 = glt_dwave(glt_PEDUNCLE, _e26, _e27);
    let _e29 = u_7;
    return (_e25 + (_e28 * max((_e29 - glt_PEDUNCLE), 0f)));
}

fn glt_slope(u_8: f32, amp_8: f32, ph_8: f32) -> f32 {
    var u_9: f32;
    var amp_9: f32;
    var ph_9: f32;
    var local: f32;

    u_9 = u_8;
    amp_9 = amp_8;
    ph_9 = ph_8;
    let _e19 = u_9;
    if (_e19 < -0.1f) {
        local = 0f;
    } else {
        let _e24 = u_9;
        let _e26 = amp_9;
        let _e27 = ph_9;
        let _e28 = glt_dwave(min(_e24, glt_PEDUNCLE), _e26, _e27);
        local = _e28;
    }
    let _e30 = local;
    return _e30;
}

fn glt_trunk(u_10: f32) -> f32 {
    var u_11: f32;

    u_11 = u_10;
    let _e17 = u_11;
    return (1f - (glt_taper * smoothstep(0.3f, glt_PEDUNCLE, _e17)));
}

fn glt_profile(u_12: f32, m: f32) -> f32 {
    var u_13: f32;
    var m_1: f32;
    var h: f32;
    var body: f32;
    var fin: f32;
    var local_1: f32;
    var w: f32;

    u_13 = u_12;
    m_1 = m;
    let _e20 = u_13;
    h = pow(sin((1.5707964f * clamp((_e20 / glt_HEAD), 0f, 1f))), 0.6f);
    let _e30 = u_13;
    let _e31 = glt_trunk(_e30);
    body = _e31;
    let _e38 = u_13;
    fin = mix(0.35000002f, 0.95f, smoothstep(glt_PEDUNCLE, 0.97f, _e38));
    let _e42 = u_13;
    if (_e42 < glt_PEDUNCLE) {
        let _e44 = h;
        let _e45 = body;
        local_1 = (_e44 * _e45);
    } else {
        let _e47 = body;
        let _e48 = fin;
        local_1 = max(_e47, _e48);
    }
    let _e51 = local_1;
    w = _e51;
    let _e54 = w;
    let _e55 = m_1;
    return mix(1f, _e54, _e55);
}

fn glt_bodyCoords(P: vec2<f32>, head: f32, len: f32, amp_10: f32, ph_10: f32) -> vec2<f32> {
    var P_1: vec2<f32>;
    var head_1: f32;
    var len_1: f32;
    var amp_11: f32;
    var ph_11: f32;
    var u_14: f32;
    var i: i32 = 0i;
    var T: vec2<f32>;
    var T_1: vec2<f32>;

    P_1 = P;
    head_1 = head;
    len_1 = len;
    amp_11 = amp_10;
    ph_11 = ph_10;
    let _e23 = P_1;
    let _e25 = head_1;
    let _e27 = len_1;
    u_14 = ((_e23.x - _e25) / _e27);
    loop {
        let _e32 = i;
        if !((_e32 < 4i)) {
            break;
        }
        {
            let _e39 = len_1;
            let _e40 = u_14;
            let _e41 = amp_11;
            let _e42 = ph_11;
            let _e43 = glt_slope(_e40, _e41, _e42);
            T = normalize(vec2<f32>(_e39, _e43));
            let _e47 = u_14;
            let _e48 = P_1;
            let _e49 = head_1;
            let _e50 = u_14;
            let _e51 = len_1;
            let _e55 = u_14;
            let _e56 = amp_11;
            let _e57 = ph_11;
            let _e58 = glt_centerline(_e55, _e56, _e57);
            let _e62 = T;
            let _e64 = len_1;
            u_14 = (_e47 + (dot((_e48 - vec2<f32>((_e49 + (_e50 * _e51)), (0.5f + _e58))), _e62) / _e64));
        }
        continuing {
            let _e36 = i;
            i = (_e36 + 1i);
        }
    }
    let _e67 = len_1;
    let _e68 = u_14;
    let _e69 = amp_11;
    let _e70 = ph_11;
    let _e71 = glt_slope(_e68, _e69, _e70);
    T_1 = normalize(vec2<f32>(_e67, _e71));
    let _e75 = u_14;
    let _e76 = P_1;
    let _e77 = head_1;
    let _e78 = u_14;
    let _e79 = len_1;
    let _e83 = u_14;
    let _e84 = amp_11;
    let _e85 = ph_11;
    let _e86 = glt_centerline(_e83, _e84, _e85);
    let _e90 = T_1;
    let _e93 = T_1;
    return vec2<f32>(_e75, dot((_e76 - vec2<f32>((_e77 + (_e78 * _e79)), (0.5f + _e86))), vec2<f32>(-(_e90.y), _e93.x)));
}

fn glt_fish(b: vec2<f32>, len_2: f32, hh: f32, m_2: f32) -> f32 {
    var b_1: vec2<f32>;
    var len_3: f32;
    var hh_1: f32;
    var m_3: f32;
    var e: f32 = 0.002f;
    var hw: f32;
    var dw: f32;
    var side: f32;
    var tail: f32;
    var s: f32;

    b_1 = b;
    len_3 = len_2;
    hh_1 = hh;
    m_3 = m_2;
    let _e23 = hh_1;
    let _e24 = b_1;
    let _e26 = m_3;
    let _e27 = glt_profile(_e24.x, _e26);
    hw = (_e23 * _e27);
    let _e30 = hh_1;
    let _e31 = b_1;
    let _e33 = e;
    let _e35 = m_3;
    let _e36 = glt_profile((_e31.x + _e33), _e35);
    let _e37 = b_1;
    let _e39 = e;
    let _e41 = m_3;
    let _e42 = glt_profile((_e37.x - _e39), _e41);
    let _e46 = e;
    let _e48 = len_3;
    dw = clamp(((_e30 * (_e36 - _e42)) / ((2f * _e46) * _e48)), -4f, 4f);
    let _e56 = b_1;
    let _e59 = hw;
    let _e62 = dw;
    let _e63 = dw;
    side = ((abs(_e56.y) - _e59) / sqrt((1f + (_e62 * _e63))));
    let _e69 = len_3;
    let _e71 = m_3;
    let _e74 = b_1;
    let _e77 = hw;
    tail = (_e69 * (1f - ((_e71 * glt_FORK) * (1f - min((abs(_e74.y) / max(_e77, 0.001f)), 1f)))));
    let _e88 = b_1;
    let _e90 = len_3;
    s = (_e88.x * _e90);
    let _e93 = side;
    let _e94 = s;
    let _e97 = s;
    let _e98 = tail;
    let _e105 = m_3;
    return (max(max(_e93, -(_e94)), (_e97 - _e98)) - (0.006f * (1f - _e105)));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e17 = v_1;
    let _e19 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e17 - (floor((_e17 / _e19)) * _e19)))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t: f32;
    var tall: bool;
    var local_2: f32;
    var L: f32;
    var local_3: vec2<f32>;
    var P_2: vec2<f32>;
    var m_4: f32;
    var len_4: f32;
    var hh_2: f32;
    var amp_12: f32;
    var g: f32;
    var ph_12: f32;
    var travel: f32;
    var head_2: f32;
    var b_2: vec2<f32>;
    var inBody: f32;
    var u_15: f32;
    var hw_1: f32;
    var body_1: f32;
    var src: vec2<f32>;
    var local_4: vec2<f32>;
    var c: vec4<f32>;
    var T_2: vec2<f32>;
    var local_5: vec2<f32>;
    var lat: vec2<f32>;
    var vn: f32;
    var fin_1: f32;
    var N: vec3<f32>;
    var Ld: vec3<f32> = vec3<f32>(-0.3522082f, 0.5534701f, 0.7547319f);
    var diff: f32;
    var spec: f32;
    var k: f32;
    var curv: f32;
    var crease: f32;
    var local_6: vec2<f32>;
    var off: vec2<f32>;
    var sd: f32;
    var bg: vec4<f32>;

    uv_1 = uv;
    let _e15 = glt_progress;
    t = _e15;
    let _e17 = glt_ratio;
    tall = (_e17 < 1f);
    let _e21 = tall;
    if _e21 {
        let _e23 = glt_ratio;
        local_2 = (1f / _e23);
    } else {
        let _e25 = glt_ratio;
        local_2 = _e25;
    }
    let _e27 = local_2;
    L = _e27;
    let _e29 = tall;
    if _e29 {
        let _e31 = uv_1;
        let _e34 = L;
        let _e36 = uv_1;
        local_3 = vec2<f32>(((1f - _e31.y) * _e34), _e36.x);
    } else {
        let _e39 = uv_1;
        let _e41 = L;
        let _e43 = uv_1;
        local_3 = vec2<f32>((_e39.x * _e41), _e43.y);
    }
    let _e47 = local_3;
    P_2 = _e47;
    let _e51 = t;
    m_4 = smoothstep(0f, 0.35f, _e51);
    let _e54 = L;
    let _e57 = m_4;
    len_4 = (_e54 * mix(1f, 0.6f, _e57));
    let _e64 = m_4;
    hh_2 = (0.5f * mix(1f, 0.6f, _e64));
    let _e69 = L;
    let _e76 = t;
    amp_12 = ((glt_swing * min(1f, (_e69 / 1.6f))) * smoothstep(0f, 0.6f, _e76));
    let _e80 = t;
    let _e83 = t;
    g = (_e80 * (0.5f + (0.5f * _e83)));
    let _e93 = g;
    ph_12 = (15.707964f * _e93);
    let _e97 = L;
    travel = (((0.6f * _e97) + 0.3f) + glt_swing);
    let _e104 = L;
    let _e106 = m_4;
    let _e109 = t;
    let _e112 = travel;
    let _e113 = t;
    let _e122 = g;
    let _e126 = t;
    let _e129 = t;
    head_2 = ((((0.12f * _e104) * _e106) * (1f - _e109)) - (_e112 * (pow(_e113, 2.4f) + (((0.012f * sin((31.415928f * _e122))) * _e126) * (1f - _e129)))));
    let _e136 = P_2;
    let _e137 = head_2;
    let _e138 = len_4;
    let _e139 = amp_12;
    let _e140 = ph_12;
    let _e141 = glt_bodyCoords(_e136, _e137, _e138, _e139, _e140);
    b_2 = _e141;
    let _e146 = b_2;
    let _e147 = len_4;
    let _e148 = hh_2;
    let _e149 = m_4;
    let _e150 = glt_fish(_e146, _e147, _e148, _e149);
    inBody = (1f - smoothstep(-0.003f, glt_AA, _e150));
    let _e154 = b_2;
    u_15 = _e154.x;
    let _e157 = hh_2;
    let _e158 = u_15;
    let _e159 = m_4;
    let _e160 = glt_profile(_e158, _e159);
    hw_1 = (_e157 * _e160);
    let _e163 = hh_2;
    let _e165 = u_15;
    let _e166 = glt_trunk(_e165);
    let _e167 = m_4;
    body_1 = (_e163 * mix(1f, _e166, _e167));
    let _e171 = u_15;
    let _e174 = b_2;
    let _e177 = hw_1;
    let _e179 = body_1;
    let _e185 = glt_mirror(vec2<f32>(_e171, (0.5f + ((0.5f * _e174.y) / max(_e177, (0.6f * _e179))))));
    src = _e185;
    let _e187 = tall;
    if _e187 {
        let _e188 = src;
        let _e191 = src;
        local_4 = vec2<f32>(_e188.y, (1f - _e191.x));
    } else {
        let _e195 = src;
        local_4 = _e195;
    }
    let _e197 = local_4;
    let _e198 = glt_getFromColor(_e197);
    c = _e198;
    let _e200 = len_4;
    let _e201 = u_15;
    let _e202 = amp_12;
    let _e203 = ph_12;
    let _e204 = glt_slope(_e201, _e202, _e203);
    T_2 = normalize(vec2<f32>(_e200, _e204));
    let _e208 = tall;
    if _e208 {
        let _e209 = T_2;
        let _e211 = T_2;
        local_5 = vec2<f32>(_e209.x, _e211.y);
    } else {
        let _e214 = T_2;
        let _e217 = T_2;
        local_5 = vec2<f32>(-(_e214.y), _e217.x);
    }
    let _e221 = local_5;
    lat = _e221;
    let _e223 = b_2;
    let _e225 = body_1;
    vn = clamp((_e223.y / max(_e225, 0.001f)), -1f, 1f);
    let _e240 = u_15;
    fin_1 = smoothstep(0.75f, 0.85f, _e240);
    let _e243 = lat;
    let _e244 = vn;
    let _e247 = fin_1;
    let _e249 = ((_e243 * _e244) * (1f - _e247));
    let _e251 = vn;
    let _e252 = vn;
    let _e257 = fin_1;
    N = normalize(vec3<f32>(_e249.x, _e249.y, mix(sqrt((1f - (_e251 * _e252))), 1f, _e257)));
    let _e275 = N;
    let _e276 = Ld;
    let _e280 = Ld;
    diff = (max(dot(_e275, _e276), 0f) / _e280.z);
    let _e284 = Ld;
    let _e286 = N;
    spec = pow(max(dot(reflect(-(_e284), _e286), vec3<f32>(0f, 0f, 1f)), 0f), 16f);
    let _e298 = m_4;
    k = (glt_shading * _e298);
    let _e301 = u_15;
    let _e304 = amp_12;
    let _e305 = ph_12;
    let _e306 = glt_ddwave(clamp(_e301, 0f, glt_PEDUNCLE), _e304, _e305);
    let _e307 = len_4;
    let _e308 = len_4;
    curv = (_e306 / (_e307 * _e308));
    let _e313 = curv;
    let _e315 = vn;
    let _e322 = fin_1;
    crease = (clamp(((0.25f * _e313) * _e315), -1f, 1f) * (1f - _e322));
    let _e326 = c;
    let _e328 = c;
    let _e331 = diff;
    let _e336 = crease;
    let _e341 = k;
    let _e346 = k;
    let _e348 = spec;
    let _e350 = c;
    let _e354 = ((_e328.xyz * mix(1f, (min(_e331, 1.1f) * (1f - (0.3f * _e336))), (0.7f * _e341))) + vec3((((0.08f * _e346) * _e348) * _e350.w)));
    c.x = _e354.x;
    c.y = _e354.y;
    c.z = _e354.z;
    let _e362 = m_4;
    let _e364 = tall;
    if _e364 {
        local_6 = vec2<f32>(1f, 1f);
    } else {
        local_6 = vec2<f32>(1f, -1f);
    }
    let _e373 = local_6;
    off = ((0.06f * _e362) * _e373);
    let _e376 = b_2;
    let _e377 = off;
    let _e378 = T_2;
    let _e380 = len_4;
    let _e382 = off;
    let _e383 = T_2;
    let _e386 = T_2;
    let _e392 = len_4;
    let _e393 = hh_2;
    let _e394 = m_4;
    let _e395 = glt_fish((_e376 - vec2<f32>((dot(_e377, _e378) / _e380), dot(_e382, vec2<f32>(-(_e383.y), _e386.x)))), _e392, _e393, _e394);
    sd = _e395;
    let _e397 = uv_1;
    let _e398 = glt_getToColor(_e397);
    bg = _e398;
    let _e400 = bg;
    let _e402 = bg;
    let _e406 = k;
    let _e412 = sd;
    let _e417 = (_e402.xyz * (1f - ((0.5f * _e406) * (1f - smoothstep(-0.04f, 0.08f, _e412)))));
    bg.x = _e417.x;
    bg.y = _e417.y;
    bg.z = _e417.z;
    let _e424 = bg;
    let _e425 = c;
    let _e426 = inBody;
    let _e429 = m_4;
    let _e431 = fin_1;
    return mix(_e424, _e425, vec4((_e426 * (1f - ((0.15f * _e429) * _e431)))));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
