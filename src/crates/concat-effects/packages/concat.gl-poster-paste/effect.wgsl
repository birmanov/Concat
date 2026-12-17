// SPDX-License-Identifier: MIT
// PosterPaste from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_sheets: f32 = 4f;

const glt_wrinkles: f32 = 0.6f;

const glt_AA: f32 = 0.0015f;

const glt_ARC: f32 = 0.18f;

const glt_END: f32 = 0.86f;

const glt_STAGGER: f32 = 0.45f;

const glt_UNFOLD: f32 = 0.22f;

const glt_FLAP: f32 = 0.34f;

const glt_OVERLAP: f32 = 0.006f;

const glt_PERSPECTIVE: f32 = 1.2f;

const glt_LIGHT: vec3<f32> = vec3<f32>(-0.25f, 0.5f, 0.83f);

const glt_RELIEF: f32 = 2.5f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_ppHash(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e17 = p_5;
    p3_ = fract((vec3<f32>(_e17.xyx) * 0.1031f));
    let _e24 = p3_;
    let _e25 = p3_;
    let _e26 = p3_;
    p3_ = (_e24 + vec3(dot(_e25, (_e26.yzx + vec3(33.33f)))));
    let _e34 = p3_;
    let _e36 = p3_;
    let _e39 = p3_;
    return fract(((_e34.x + _e36.y) * _e39.z));
}

fn glt_ppNoise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e17 = p_7;
    i = floor(_e17);
    let _e20 = p_7;
    f = fract(_e20);
    let _e23 = f;
    let _e24 = f;
    let _e28 = f;
    f = ((_e23 * _e24) * (vec2(3f) - (2f * _e28)));
    let _e33 = i;
    let _e34 = glt_ppHash(_e33);
    let _e35 = i;
    let _e40 = glt_ppHash((_e35 + vec2<f32>(1f, 0f)));
    let _e41 = f;
    let _e44 = i;
    let _e49 = glt_ppHash((_e44 + vec2<f32>(0f, 1f)));
    let _e50 = i;
    let _e55 = glt_ppHash((_e50 + vec2<f32>(1f, 1f)));
    let _e56 = f;
    let _e59 = f;
    return mix(mix(_e34, _e40, _e41.x), mix(_e49, _e55, _e56.x), _e59.y);
}

fn glt_ppFold(p_8: vec2<f32>) -> vec2<f32> {
    var p_9: vec2<f32>;

    p_9 = p_8;
    let _e19 = p_9;
    let _e21 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e19 - (floor((_e19 / _e21)) * _e21)))));
}

fn glt_ppSheet(k: f32, n: f32) -> vec4<f32> {
    var k_1: f32;
    var n_1: f32;
    var dur: f32;
    var t: f32;
    var a: f32;
    var b: f32;
    var local: f32;
    var f_1: f32;
    var front: f32;
    var theta: f32;

    k_1 = k;
    n_1 = n;
    let _e20 = n_1;
    dur = (glt_END / (1f + ((_e20 - 1f) * glt_STAGGER)));
    let _e27 = glt_progress;
    let _e28 = k_1;
    let _e30 = dur;
    let _e33 = dur;
    t = ((_e27 - ((_e28 * glt_STAGGER) * _e30)) / _e33);
    let _e36 = t;
    a = clamp((_e36 / glt_UNFOLD), 0f, 1f);
    let _e42 = a;
    let _e43 = a;
    let _e47 = a;
    a = ((_e42 * _e43) * (3f - (2f * _e47)));
    let _e51 = t;
    b = max(((_e51 - glt_UNFOLD) / 0.78f), 0f);
    let _e60 = b;
    if (_e60 < 0.2f) {
        let _e63 = b;
        let _e64 = b;
        local = ((_e63 * _e64) * 2.5f);
    } else {
        let _e68 = b;
        local = (_e68 - 0.1f);
    }
    let _e72 = local;
    f_1 = _e72;
    let _e79 = f_1;
    front = (1.003f - ((_e79 * 1.12f) / 0.9f));
    let _e88 = a;
    let _e93 = b;
    let _e98 = b;
    let _e106 = b;
    theta = ((mix(1.35f, 0.6f, _e88) - (0.15f * smoothstep(0f, 0.4f, _e93))) + ((0.1f * sin((_e98 * 10f))) * (1f - smoothstep(0f, 0.6f, _e106))));
    let _e112 = front;
    let _e114 = a;
    let _e116 = theta;
    let _e117 = a;
    return vec4<f32>(_e112, (0.035f * _e114), _e116, (glt_FLAP * _e117));
}

fn glt_ppWrinkle(q: vec2<f32>, k_2: f32) -> f32 {
    var q_1: vec2<f32>;
    var k_3: f32;
    var a_1: f32;
    var b_1: f32;

    q_1 = q;
    k_3 = k_2;
    let _e21 = q_1;
    let _e26 = k_3;
    let _e29 = k_3;
    let _e34 = glt_ppNoise(((_e21 * vec2<f32>(12f, 2.5f)) + vec2<f32>((_e26 * 13.1f), (_e29 * 5.7f))));
    a_1 = (1f - abs(((2f * _e34) - 1f)));
    let _e41 = q_1;
    let _e46 = k_3;
    let _e54 = glt_ppNoise(((_e41 * vec2<f32>(22f, 6f)) + vec2<f32>(((_e46 * 7.3f) + 4f), 2f)));
    b_1 = _e54;
    let _e57 = a_1;
    let _e59 = a_1;
    let _e62 = b_1;
    return (((0.004f * _e57) * _e59) + (0.0015f * _e62));
}

fn glt_ppRelief(q_2: vec2<f32>, k_4: f32, fresh: f32, st: vec4<f32>, x0_: f32, x1_: f32) -> vec2<f32> {
    var q_3: vec2<f32>;
    var k_5: f32;
    var fresh_1: f32;
    var st_1: vec4<f32>;
    var x0_1: f32;
    var x1_1: f32;
    var h0_: f32;
    var g: vec2<f32>;
    var j: i32 = 0i;
    var fj: f32;
    var h: vec4<f32>;
    var c: vec2<f32>;
    var e: f32;
    var past: f32;
    var swell: f32;
    var r: f32;
    var v: vec2<f32>;
    var u: f32;

    q_3 = q_2;
    k_5 = k_4;
    fresh_1 = fresh;
    st_1 = st;
    x0_1 = x0_;
    x1_1 = x1_;
    let _e27 = q_3;
    let _e28 = k_5;
    let _e29 = glt_ppWrinkle(_e27, _e28);
    h0_ = _e29;
    let _e31 = q_3;
    let _e36 = k_5;
    let _e37 = glt_ppWrinkle((_e31 + vec2<f32>(0.002f, 0f)), _e36);
    let _e38 = h0_;
    let _e40 = q_3;
    let _e45 = k_5;
    let _e46 = glt_ppWrinkle((_e40 + vec2<f32>(0f, 0.002f)), _e45);
    let _e47 = h0_;
    let _e50 = fresh_1;
    g = (vec2<f32>((_e37 - _e38), (_e46 - _e47)) * (_e50 / 0.002f));
    loop {
        let _e57 = j;
        if !((_e57 < 3i)) {
            break;
        }
        {
            let _e64 = j;
            fj = f32(_e64);
            let _e67 = k_5;
            let _e68 = fj;
            let _e70 = glt_ppHash(vec2<f32>(_e67, _e68));
            let _e71 = fj;
            let _e72 = k_5;
            let _e76 = glt_ppHash(vec2<f32>(_e71, (_e72 + 11f)));
            let _e77 = k_5;
            let _e80 = fj;
            let _e84 = glt_ppHash(vec2<f32>((_e77 + 5f), (_e80 + 3f)));
            let _e85 = fj;
            let _e88 = k_5;
            let _e92 = glt_ppHash(vec2<f32>((_e85 + 7f), (_e88 + 2f)));
            h = vec4<f32>(_e70, _e76, _e84, _e92);
            let _e95 = x0_1;
            let _e96 = x1_1;
            let _e99 = h;
            let _e104 = glt_ratio;
            let _e108 = h;
            c = vec2<f32>((mix(_e95, _e96, (0.2f + (0.6f * _e99.z))) * _e104), (0.12f + (0.76f * _e108.w)));
            let _e116 = h;
            e = (0.6f * ((2f * _e116.z) - 1f));
            let _e123 = c;
            let _e125 = st_1;
            let _e128 = st_1;
            let _e130 = e;
            let _e132 = e;
            past = ((_e123.y - _e125.x) - ((_e128.y * _e130) * _e132));
            let _e138 = past;
            let _e143 = past;
            swell = (smoothstep(0f, 0.08f, _e138) * (1f - smoothstep(0.1f, 0.55f, _e143)));
            let _e150 = h;
            let _e156 = swell;
            r = ((0.03f + (0.03f * _e150.x)) * (0.55f + (0.45f * _e156)));
            let _e161 = q_3;
            let _e162 = c;
            v = (_e161 - _e162);
            let _e166 = v;
            let _e167 = v;
            let _e169 = r;
            let _e170 = r;
            u = max((1f - (dot(_e166, _e167) / (_e169 * _e170))), 0f);
            let _e177 = g;
            let _e178 = v;
            let _e180 = r;
            let _e183 = u;
            let _e185 = swell;
            let _e188 = h;
            let _e191 = fj;
            g = (_e177 - ((((_e178 * (0.48f / _e180)) * _e183) * _e185) * step(0.5f, (_e188.y + (0.25f * _e191)))));
        }
        continuing {
            let _e61 = j;
            j = (_e61 + 1i);
        }
    }
    let _e197 = g;
    return _e197;
}

fn glt_ppLoose(p_10: vec2<f32>, st_2: vec4<f32>, x0_2: f32, x1_2: f32, xl: f32, xr: f32, w: f32, topShift: f32) -> vec4<f32> {
    var p_11: vec2<f32>;
    var st_3: vec4<f32>;
    var x0_3: f32;
    var x1_3: f32;
    var xl_1: f32;
    var xr_1: f32;
    var w_1: f32;
    var topShift_1: f32;
    var th: f32;
    var c_1: f32;
    var sinT: f32;
    var cosT: f32;
    var d1_: f32;
    var x: f32;
    var h_1: f32 = 0f;
    var d: f32 = 0f;
    var s: f32 = 0f;
    var z: f32 = 0f;
    var y: f32;
    var i_1: i32 = 0i;
    var e_1: f32;
    var wx: f32;
    var cov: f32;

    p_11 = p_10;
    st_3 = st_2;
    x0_3 = x0_2;
    x1_3 = x1_2;
    xl_1 = xl;
    xr_1 = xr;
    w_1 = w;
    topShift_1 = topShift;
    let _e31 = st_3;
    th = _e31.z;
    let _e34 = th;
    c_1 = (_e34 / glt_ARC);
    let _e37 = th;
    sinT = sin(_e37);
    let _e40 = th;
    cosT = cos(_e40);
    let _e43 = sinT;
    let _e44 = c_1;
    d1_ = (_e43 / _e44);
    let _e47 = p_11;
    x = _e47.x;
    let _e58 = p_11;
    y = _e58.y;
    loop {
        let _e63 = i_1;
        if !((_e63 < 3i)) {
            break;
        }
        {
            let _e70 = x;
            let _e71 = x0_3;
            let _e73 = x1_3;
            let _e74 = x0_3;
            e_1 = clamp(((((_e70 - _e71) / (_e73 - _e74)) * 2f) - 1f), -1f, 1f);
            let _e86 = st_3;
            let _e88 = st_3;
            let _e90 = e_1;
            let _e92 = e_1;
            h_1 = (_e86.x + ((_e88.y * _e90) * _e92));
            let _e95 = h_1;
            let _e96 = y;
            d = (_e95 - _e96);
            let _e98 = th;
            let _e99 = sinT;
            let _e100 = c_1;
            let _e101 = d;
            let _e103 = d1_;
            let _e113 = c_1;
            let _e115 = d;
            let _e116 = d1_;
            let _e121 = d;
            s = ((((_e98 - asin(clamp((_e99 - (_e100 * clamp(_e101, 0f, _e103))), -1f, 1f))) / _e113) + max((_e115 - _e116), 0f)) + min(_e121, 0f));
            let _e125 = th;
            let _e126 = c_1;
            let _e127 = s;
            let _e133 = cosT;
            let _e135 = c_1;
            z = ((cos((_e125 - (_e126 * clamp(_e127, 0f, glt_ARC)))) - _e133) / _e135);
            let _e138 = p_11;
            let _e143 = z;
            x = (0.5f + ((_e138.x - 0.5f) * (1f - (glt_PERSPECTIVE * _e143))));
            let _e149 = p_11;
            let _e154 = z;
            y = (0.5f + ((_e149.y - 0.5f) * (1f - (glt_PERSPECTIVE * _e154))));
        }
        continuing {
            let _e67 = i_1;
            i_1 = (_e67 + 1i);
        }
    }
    let _e159 = h_1;
    let _e162 = s;
    y = (min(_e159, 1f) - _e162);
    let _e164 = w_1;
    let _e165 = glt_ratio;
    wx = (_e164 / _e165);
    let _e170 = d;
    let _e171 = topShift_1;
    let _e174 = w_1;
    let _e176 = w_1;
    let _e177 = y;
    let _e180 = w_1;
    let _e182 = w_1;
    let _e183 = st_3;
    let _e185 = s;
    let _e189 = wx;
    let _e191 = wx;
    let _e192 = x;
    let _e193 = xl_1;
    let _e197 = wx;
    let _e199 = wx;
    let _e200 = xr_1;
    let _e201 = x;
    cov = ((((smoothstep(-0.0015f, glt_AA, (_e170 + _e171)) * smoothstep(-(_e174), _e176, _e177)) * smoothstep(-(_e180), _e182, (_e183.w - _e185))) * smoothstep(-(_e189), _e191, (_e192 - _e193))) * smoothstep(-(_e197), _e199, (_e200 - _e201)));
    let _e206 = cov;
    let _e207 = x;
    let _e208 = y;
    let _e209 = z;
    return vec4<f32>(_e206, _e207, _e208, _e209);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var n_2: f32 = 4f;
    var creases: f32 = 0.6f;
    var wet: f32;
    var relief: f32;
    var aax: f32;
    var cover: f32 = 0f;
    var lit: f32 = 0f;
    var wall: f32 = 1f;
    var tuv: vec2<f32>;
    var i_2: i32 = 0i;
    var k_6: f32;
    var x0_4: f32;
    var x1_4: f32;
    var local_1: f32;
    var xl_2: f32;
    var local_2: f32;
    var xr_2: f32;
    var st_4: vec4<f32>;
    var e_2: f32;
    var past_1: f32;
    var inY: f32;
    var cov_1: f32;
    var edge: f32;
    var seam: f32;
    var fresh_2: f32;
    var local_3: vec2<f32>;
    var g_1: vec2<f32>;
    var shade: f32;
    var overlap: f32;
    var rim: f32;
    var i_3: i32 = 0i;
    var k_7: f32;
    var st_5: vec4<f32>;
    var x0_5: f32;
    var x1_5: f32;
    var local_4: f32;
    var xl_3: f32;
    var local_5: f32;
    var xr_3: f32;
    var topShift_2: f32;
    var zMax: f32;
    var sh: vec4<f32>;
    var shadow: f32;
    var l: vec4<f32>;
    var th_1: f32;
    var local_6: vec2<f32>;
    var g_2: vec2<f32>;
    var e_3: f32;
    var s_1: f32;
    var fold: f32;
    var curl: f32;
    var shade_1: f32;
    var a_2: vec4<f32>;
    var b_2: vec4<f32>;

    uv_1 = uv;
    let _e32 = glt_progress;
    wet = (1f - smoothstep(glt_END, 1f, _e32));
    let _e36 = creases;
    let _e37 = wet;
    relief = (_e36 * _e37);
    let _e40 = glt_ratio;
    aax = (glt_AA / _e40);
    let _e49 = uv_1;
    tuv = _e49;
    loop {
        let _e53 = i_2;
        if !((_e53 < 8i)) {
            break;
        }
        {
            let _e60 = i_2;
            k_6 = f32(_e60);
            let _e63 = k_6;
            let _e64 = n_2;
            if (_e63 >= _e64) {
                break;
            }
            let _e66 = k_6;
            let _e67 = n_2;
            x0_4 = (_e66 / _e67);
            let _e70 = k_6;
            let _e73 = n_2;
            x1_4 = ((_e70 + 1f) / _e73);
            let _e76 = k_6;
            if (_e76 < 0.5f) {
                local_1 = -1f;
            } else {
                let _e81 = x0_4;
                local_1 = (_e81 - glt_OVERLAP);
            }
            let _e84 = local_1;
            xl_2 = _e84;
            let _e86 = k_6;
            let _e87 = n_2;
            if (_e86 > (_e87 - 1.5f)) {
                local_2 = 2f;
            } else {
                let _e92 = x1_4;
                local_2 = _e92;
            }
            let _e94 = local_2;
            xr_2 = _e94;
            let _e96 = k_6;
            let _e97 = n_2;
            let _e98 = glt_ppSheet(_e96, _e97);
            st_4 = _e98;
            let _e100 = uv_1;
            let _e102 = x0_4;
            let _e104 = x1_4;
            let _e105 = x0_4;
            e_2 = clamp(((((_e100.x - _e102) / (_e104 - _e105)) * 2f) - 1f), -1f, 1f);
            let _e117 = uv_1;
            let _e119 = st_4;
            let _e122 = st_4;
            let _e124 = e_2;
            let _e126 = e_2;
            past_1 = ((_e117.y - _e119.x) - ((_e122.y * _e124) * _e126));
            let _e132 = past_1;
            inY = smoothstep(-0.0015f, glt_AA, _e132);
            let _e135 = inY;
            let _e136 = aax;
            let _e138 = aax;
            let _e139 = uv_1;
            let _e141 = xl_2;
            let _e145 = aax;
            let _e147 = aax;
            let _e148 = xr_2;
            let _e149 = uv_1;
            cov_1 = ((_e135 * smoothstep(-(_e136), _e138, (_e139.x - _e141))) * smoothstep(-(_e145), _e147, (_e148 - _e149.x)));
            let _e155 = uv_1;
            let _e157 = xl_2;
            let _e159 = glt_ratio;
            edge = ((_e155.x - _e157) * _e159);
            let _e163 = wet;
            let _e166 = k_6;
            let _e169 = inY;
            let _e174 = edge;
            let _e179 = edge;
            seam = (((((0.3f * _e163) * step(0.5f, _e166)) * _e169) * (1f - smoothstep(0f, 0.005f, -(_e174)))) * step(_e179, 0f));
            let _e184 = lit;
            let _e186 = seam;
            lit = (_e184 * (1f - _e186));
            let _e189 = wall;
            let _e191 = seam;
            wall = (_e189 * (1f - _e191));
            let _e194 = cov_1;
            if (_e194 <= 0f) {
                continue;
            }
            let _e200 = past_1;
            fresh_2 = (1f - smoothstep(0f, 0.6f, _e200));
            let _e204 = relief;
            if (_e204 > 0f) {
                let _e207 = uv_1;
                let _e209 = glt_ratio;
                let _e211 = uv_1;
                let _e214 = k_6;
                let _e215 = fresh_2;
                let _e216 = st_4;
                let _e217 = x0_4;
                let _e218 = x1_4;
                let _e219 = glt_ppRelief(vec2<f32>((_e207.x * _e209), _e211.y), _e214, _e215, _e216, _e217, _e218);
                let _e220 = relief;
                local_3 = (_e219 * _e220);
            } else {
                local_3 = vec2(0f);
            }
            let _e225 = local_3;
            g_1 = _e225;
            let _e228 = g_1;
            shade = (1f - ((glt_RELIEF * dot(_e228, vec2<f32>(-0.25f, 0.5f))) / 0.83f));
            let _e243 = shade;
            let _e246 = fresh_2;
            let _e248 = wet;
            let _e256 = past_1;
            let _e260 = wet;
            shade = (_e243 * ((1f - ((0.08f * _e246) * _e248)) * (1f + ((0.06f * (1f - smoothstep(0f, 0.2f, _e256))) * _e260))));
            let _e267 = glt_ratio;
            let _e269 = glt_ratio;
            let _e273 = edge;
            overlap = (0.07f * (1f - smoothstep((glt_OVERLAP * _e267), ((glt_OVERLAP * _e269) + 0.002f), _e273)));
            let _e282 = edge;
            rim = (0.12f * (1f - smoothstep(0f, 0.0025f, _e282)));
            let _e287 = shade;
            let _e289 = overlap;
            let _e290 = rim;
            let _e292 = wet;
            let _e295 = k_6;
            shade = (_e287 * (1f - (((_e289 - _e290) * _e292) * step(0.5f, _e295))));
            let _e300 = tuv;
            let _e301 = uv_1;
            let _e302 = g_1;
            let _e306 = cov_1;
            tuv = mix(_e300, (_e301 - (_e302 * 0.004f)), vec2(_e306));
            let _e309 = lit;
            let _e311 = cov_1;
            let _e314 = shade;
            let _e315 = cov_1;
            lit = ((_e309 * (1f - _e311)) + (_e314 * _e315));
            let _e318 = cover;
            let _e320 = cov_1;
            let _e323 = cov_1;
            cover = ((_e318 * (1f - _e320)) + _e323);
        }
        continuing {
            let _e57 = i_2;
            i_2 = (_e57 + 1i);
        }
    }
    loop {
        let _e327 = i_3;
        if !((_e327 < 8i)) {
            break;
        }
        {
            let _e334 = i_3;
            k_7 = f32(_e334);
            let _e337 = k_7;
            let _e338 = n_2;
            if (_e337 >= _e338) {
                break;
            }
            let _e340 = k_7;
            let _e341 = n_2;
            let _e342 = glt_ppSheet(_e340, _e341);
            st_5 = _e342;
            let _e344 = st_5;
            let _e348 = st_5;
            let _e350 = st_5;
            if ((_e344.w <= 0f) || ((_e348.x + _e350.y) < -0.01f)) {
                continue;
            }
            let _e357 = k_7;
            let _e358 = n_2;
            x0_5 = (_e357 / _e358);
            let _e361 = k_7;
            let _e364 = n_2;
            x1_5 = ((_e361 + 1f) / _e364);
            let _e367 = k_7;
            if (_e367 < 0.5f) {
                local_4 = -1f;
            } else {
                let _e372 = x0_5;
                local_4 = (_e372 - glt_OVERLAP);
            }
            let _e375 = local_4;
            xl_3 = _e375;
            let _e377 = k_7;
            let _e378 = n_2;
            if (_e377 > (_e378 - 1.5f)) {
                local_5 = 2f;
            } else {
                let _e383 = x1_5;
                local_5 = _e383;
            }
            let _e385 = local_5;
            xr_3 = _e385;
            topShift_2 = 0.003f;
            let _e392 = st_5;
            let _e397 = st_5;
            let _e401 = st_5;
            zMax = (((glt_ARC * (1f - cos(_e392.z))) / _e397.z) * smoothstep(0f, glt_ARC, _e401.w));
            let _e406 = uv_1;
            let _e422 = zMax;
            let _e425 = glt_ratio;
            let _e431 = st_5;
            let _e432 = x0_5;
            let _e433 = x1_5;
            let _e434 = xl_3;
            let _e435 = xr_3;
            let _e437 = zMax;
            let _e440 = topShift_2;
            let _e441 = glt_ppLoose((_e406 + ((vec2<f32>(-0.30120483f, 0.60240966f) * _e422) * vec2<f32>((1f / _e425), 1f))), _e431, _e432, _e433, _e434, _e435, (glt_AA + (0.5f * _e437)), _e440);
            sh = _e441;
            let _e444 = sh;
            let _e449 = sh;
            shadow = ((0.5f * _e444.x) * smoothstep(0f, 0.04f, _e449.w));
            let _e454 = lit;
            let _e456 = shadow;
            lit = (_e454 * (1f - _e456));
            let _e459 = wall;
            let _e461 = shadow;
            wall = (_e459 * (1f - _e461));
            let _e464 = uv_1;
            let _e465 = st_5;
            let _e466 = x0_5;
            let _e467 = x1_5;
            let _e468 = xl_3;
            let _e469 = xr_3;
            let _e470 = topShift_2;
            let _e471 = glt_ppLoose(_e464, _e465, _e466, _e467, _e468, _e469, glt_AA, _e470);
            l = _e471;
            let _e473 = l;
            if (_e473.x <= 0f) {
                continue;
            }
            let _e477 = st_5;
            let _e480 = l;
            let _e482 = st_5;
            th_1 = acos(clamp((cos(_e477.z) + ((_e480.w * _e482.z) / glt_ARC)), -1f, 1f));
            let _e493 = relief;
            if (_e493 > 0f) {
                let _e496 = l;
                let _e498 = glt_ratio;
                let _e500 = l;
                let _e503 = k_7;
                let _e505 = st_5;
                let _e506 = x0_5;
                let _e507 = x1_5;
                let _e508 = glt_ppRelief(vec2<f32>((_e496.y * _e498), _e500.z), _e503, 1f, _e505, _e506, _e507);
                let _e509 = relief;
                local_6 = (_e508 * _e509);
            } else {
                local_6 = vec2(0f);
            }
            let _e514 = local_6;
            g_2 = _e514;
            let _e516 = l;
            let _e518 = x0_5;
            let _e520 = x1_5;
            let _e521 = x0_5;
            e_3 = clamp(((((_e516.y - _e518) / (_e520 - _e521)) * 2f) - 1f), -1f, 1f);
            let _e533 = st_5;
            let _e535 = st_5;
            let _e537 = e_3;
            let _e539 = e_3;
            let _e544 = l;
            s_1 = (min((_e533.x + ((_e535.y * _e537) * _e539)), 1f) - _e544.z);
            let _e549 = g_2;
            let _e552 = creases;
            let _e556 = s_1;
            let _e559 = l;
            let _e561 = n_2;
            let _e565 = k_7;
            let _e569 = st_5;
            g_2.x = (_e549.x + (((0.8f * _e552) * smoothstep(0f, 0.3f, _e556)) * cos(((((_e559.y * _e561) * 12.57f) + (_e565 * 2.1f)) + (_e569.z * 4f)))));
            let _e580 = st_5;
            let _e582 = s_1;
            fold = (1f - smoothstep(0f, 0.035f, (_e580.w - _e582)));
            let _e590 = l;
            curl = (1f - smoothstep(0f, 0.04f, _e590.z));
            let _e599 = th_1;
            let _e606 = th_1;
            shade_1 = (((0.5f * sin(_e599)) + (0.83f * cos(_e606))) / 0.83f);
            let _e616 = shade_1;
            let _e618 = g_2;
            let _e634 = l;
            let _e641 = wet;
            let _e647 = fold;
            let _e649 = fold;
            let _e655 = curl;
            shade_1 = (_e616 * (((((1f - ((glt_RELIEF * dot(_e618, vec2<f32>(-0.25f, 0.5f))) / 0.83f)) * (1f - (0.8f * _e634.w))) * (1f - (0.08f * _e641))) * (1f - ((0.35f * _e647) * _e649))) * (1f + (0.15f * _e655))));
            let _e660 = tuv;
            let _e661 = l;
            let _e663 = l;
            let _e666 = g_2;
            let _e670 = l;
            tuv = mix(_e660, (vec2<f32>(_e661.y, _e663.z) - (_e666 * 0.004f)), vec2(_e670.x));
            let _e674 = lit;
            let _e676 = l;
            let _e680 = shade_1;
            let _e681 = l;
            lit = ((_e674 * (1f - _e676.x)) + (_e680 * _e681.x));
            let _e685 = cover;
            let _e687 = l;
            let _e691 = l;
            cover = ((_e685 * (1f - _e687.x)) + _e691.x);
        }
        continuing {
            let _e331 = i_3;
            i_3 = (_e331 + 1i);
        }
    }
    let _e694 = uv_1;
    let _e695 = glt_getFromColor(_e694);
    a_2 = _e695;
    let _e697 = tuv;
    let _e698 = glt_ppFold(_e697);
    let _e699 = glt_getToColor(_e698);
    b_2 = _e699;
    let _e701 = a_2;
    let _e703 = wall;
    let _e706 = cover;
    let _e709 = b_2;
    let _e711 = lit;
    let _e713 = (((_e701.xyz * _e703) * (1f - _e706)) + (_e709.xyz * _e711));
    let _e714 = a_2;
    let _e716 = b_2;
    let _e718 = cover;
    return vec4<f32>(_e713.x, _e713.y, _e713.z, mix(_e714.w, _e716.w, _e718));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
