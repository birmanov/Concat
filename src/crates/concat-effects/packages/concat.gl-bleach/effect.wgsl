// SPDX-License-Identifier: MIT
// Bleach from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_hold: f32 = 0.8f;

const glt_rings: f32 = 1f;

const glt_rust: vec4<f32> = vec4<f32>(0.96f, 0.56f, 0.3f, 1f);

const glt_cream: vec4<f32> = vec4<f32>(1f, 0.93f, 0.8f, 1f);

const glt_N: i32 = 12i;

const glt_W: f32 = 0.3f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var q: vec3<f32>;

    p_5 = p_4;
    let _e11 = p_5;
    q = fract((_e11.xyx * 0.1031f));
    let _e17 = q;
    let _e18 = q;
    let _e19 = q;
    q = (_e17 + vec3(dot(_e18, (_e19.yzx + vec3(33.33f)))));
    let _e27 = q;
    let _e29 = q;
    let _e32 = q;
    return fract(((_e27.x + _e29.y) * _e32.z));
}

fn glt_noise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e11 = p_7;
    i = floor(_e11);
    let _e14 = p_7;
    f = fract(_e14);
    let _e17 = f;
    let _e18 = f;
    let _e22 = f;
    f = ((_e17 * _e18) * (vec2(3f) - (2f * _e22)));
    let _e27 = i;
    let _e28 = glt_hash(_e27);
    let _e29 = i;
    let _e34 = glt_hash((_e29 + vec2<f32>(1f, 0f)));
    let _e35 = f;
    let _e38 = i;
    let _e43 = glt_hash((_e38 + vec2<f32>(0f, 1f)));
    let _e44 = i;
    let _e48 = glt_hash((_e44 + vec2(1f)));
    let _e49 = f;
    let _e52 = f;
    return mix(mix(_e28, _e34, _e35.x), mix(_e43, _e48, _e49.x), _e52.y);
}

fn glt_luma(c: vec3<f32>) -> f32 {
    var c_1: vec3<f32>;

    c_1 = c;
    let _e11 = c_1;
    return dot(_e11, vec3<f32>(0.299f, 0.587f, 0.114f));
}

fn glt_pathLight(S: vec2<f32>, P: vec2<f32>, R: vec2<f32>, g: f32) -> f32 {
    var S_1: vec2<f32>;
    var P_1: vec2<f32>;
    var R_1: vec2<f32>;
    var g_1: f32;
    var side: vec2<f32>;
    var s: f32 = 0f;
    var k: i32 = 0i;
    var t: f32;
    var Q: vec2<f32>;
    var c_2: vec4<f32>;

    S_1 = S;
    P_1 = P;
    R_1 = R;
    g_1 = g;
    let _e18 = S_1;
    let _e20 = P_1;
    let _e23 = P_1;
    let _e25 = S_1;
    side = (0.012f * normalize((vec2<f32>((_e18.y - _e20.y), (_e23.x - _e25.x)) + vec2(0.00001f))));
    loop {
        let _e39 = k;
        if !((_e39 < glt_N)) {
            break;
        }
        {
            let _e45 = k;
            t = ((f32(_e45) + 0.5f) / 12f);
            let _e53 = S_1;
            let _e54 = P_1;
            let _e55 = t;
            let _e58 = side;
            let _e59 = k;
            let _e60 = f32(_e59);
            let _e69 = t;
            Q = (mix(_e53, _e54, vec2(_e55)) + ((_e58 * ((_e60 - (floor((_e60 / 2f)) * 2f)) - 0.5f)) * _e69));
            let _e73 = Q;
            let _e74 = R_1;
            let _e81 = glt_getFromColor(clamp((_e73 / _e74), vec2(0f), vec2(1f)));
            c_2 = _e81;
            let _e83 = s;
            let _e84 = g_1;
            let _e85 = c_2;
            let _e87 = glt_luma(_e85.xyz);
            let _e88 = c_2;
            s = (_e83 + mix(_e84, _e87, _e88.w));
        }
        continuing {
            let _e42 = k;
            k = (_e42 + 1i);
        }
    }
    let _e92 = s;
    return (_e92 / 12f);
}

fn glt_nearest(c_3: vec2<f32>, S1_: vec2<f32>, S2_: vec2<f32>) -> f32 {
    var c_4: vec2<f32>;
    var S1_1: vec2<f32>;
    var S2_1: vec2<f32>;

    c_4 = c_3;
    S1_1 = S1_;
    S2_1 = S2_;
    let _e15 = c_4;
    let _e16 = S1_1;
    let _e19 = c_4;
    let _e20 = S2_1;
    return min(length((_e15 - _e16)), length((_e19 - _e20)));
}

fn glt_arrival(P_2: vec2<f32>, S_2: vec2<f32>, R_2: vec2<f32>, F: f32, g_2: f32, seed: f32) -> f32 {
    var P_3: vec2<f32>;
    var S_3: vec2<f32>;
    var R_3: vec2<f32>;
    var F_1: f32;
    var g_3: f32;
    var seed_1: f32;
    var d: vec2<f32>;
    var r: f32;
    var n: f32;
    var x: f32;

    P_3 = P_2;
    S_3 = S_2;
    R_3 = R_2;
    F_1 = F;
    g_3 = g_2;
    seed_1 = seed;
    let _e21 = P_3;
    let _e22 = S_3;
    d = (_e21 - _e22);
    let _e25 = d;
    let _e29 = d;
    let _e36 = seed_1;
    let _e39 = glt_noise(((normalize((_e29 + vec2(0.00001f))) * 3f) + vec2(_e36)));
    r = (length(_e25) * (0.88f + (0.24f * _e39)));
    let _e44 = r;
    let _e45 = F_1;
    n = clamp((_e44 / _e45), 0.0001f, 1f);
    let _e51 = S_3;
    let _e52 = P_3;
    let _e53 = R_3;
    let _e54 = g_3;
    let _e55 = glt_pathLight(_e51, _e52, _e53, _e54);
    let _e56 = g_3;
    x = clamp((_e55 - _e56), -0.5f, 0.5f);
    let _e63 = n;
    let _e64 = n;
    let _e69 = x;
    let _e74 = n;
    return mix(_e63, pow(_e64, exp((-2f * _e69))), min((4f * _e74), 1f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var R_4: vec2<f32>;
    var P_4: vec2<f32>;
    var S1_2: vec2<f32>;
    var S2_2: vec2<f32>;
    var g_4: f32 = 0f;
    var k_1: i32 = 0i;
    var c_5: vec2<f32>;
    var F_2: f32;
    var A: f32;
    var behind: f32;
    var mottle: f32;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var l: f32;
    var lift: f32;
    var pale: f32;
    var o: f32;
    var tone: vec3<f32>;
    var col: vec3<f32>;

    uv_1 = uv;
    let _e11 = glt_ratio;
    R_4 = vec2<f32>(_e11, 1f);
    let _e15 = uv_1;
    let _e16 = R_4;
    P_4 = (_e15 * _e16);
    let _e22 = R_4;
    S1_2 = (vec2<f32>(0.32f, 0.62f) * _e22);
    let _e28 = R_4;
    S2_2 = (vec2<f32>(0.7f, 0.34f) * _e28);
    loop {
        let _e35 = k_1;
        if !((_e35 < 9i)) {
            break;
        }
        {
            let _e42 = k_1;
            let _e43 = f32(_e42);
            let _e49 = k_1;
            c_5 = ((vec2<f32>((_e43 - (floor((_e43 / 3f)) * 3f)), floor((f32(_e49) / 3f))) + vec2(0.5f)) / vec2(3f));
            let _e62 = g_4;
            let _e63 = c_5;
            let _e64 = glt_getFromColor(_e63);
            let _e66 = glt_luma(_e64.xyz);
            g_4 = (_e62 + _e66);
        }
        continuing {
            let _e39 = k_1;
            k_1 = (_e39 + 1i);
        }
    }
    let _e68 = g_4;
    g_4 = (_e68 / 9f);
    let _e74 = S1_2;
    let _e75 = S2_2;
    let _e76 = glt_nearest(vec2(0f), _e74, _e75);
    let _e77 = R_4;
    let _e78 = S1_2;
    let _e79 = S2_2;
    let _e80 = glt_nearest(_e77, _e78, _e79);
    let _e85 = S1_2;
    let _e86 = S2_2;
    let _e87 = glt_nearest(vec2<f32>(0f, 1f), _e85, _e86);
    let _e88 = glt_ratio;
    let _e91 = S1_2;
    let _e92 = S2_2;
    let _e93 = glt_nearest(vec2<f32>(_e88, 0f), _e91, _e92);
    F_2 = (1.12f * max(max(_e76, _e80), max(_e87, _e93)));
    let _e98 = P_4;
    let _e99 = S1_2;
    let _e100 = R_4;
    let _e101 = F_2;
    let _e102 = g_4;
    let _e104 = glt_arrival(_e98, _e99, _e100, _e101, _e102, 2f);
    let _e105 = P_4;
    let _e106 = S2_2;
    let _e107 = R_4;
    let _e108 = F_2;
    let _e109 = g_4;
    let _e111 = glt_arrival(_e105, _e106, _e107, _e108, _e109, 7f);
    A = min(_e104, _e111);
    let _e114 = A;
    let _e116 = P_4;
    let _e119 = glt_noise((_e116 * 22f));
    let _e121 = P_4;
    let _e124 = glt_noise((_e121 * 55f));
    A = clamp((_e114 + (0.02f * ((_e119 + (0.5f * _e124)) - 0.75f))), 0f, 1f);
    let _e136 = A;
    let _e139 = A;
    A = max(smoothstep(0.03f, 0.78f, _e136), (0.25f * _e139));
    let _e142 = glt_progress;
    let _e151 = A;
    behind = (((_e142 * 1.4f) - 0.03f) - _e151);
    let _e154 = P_4;
    let _e160 = glt_noise(((_e154 * 9f) + vec2(4f)));
    mottle = (_e160 - 0.5f);
    let _e164 = uv_1;
    let _e165 = glt_getFromColor(_e164);
    a = _e165;
    let _e167 = uv_1;
    let _e168 = glt_getToColor(_e167);
    b = _e168;
    let _e170 = a;
    let _e172 = glt_luma(_e170.xyz);
    l = _e172;
    let _e177 = behind;
    lift = (smoothstep(-0.026f, 0.01f, _e177) * glt_rings);
    let _e183 = behind;
    let _e185 = mottle;
    pale = smoothstep(0.01f, 0.12f, (_e183 + (0.04f * _e185)));
    let _e191 = behind;
    let _e193 = mottle;
    o = smoothstep(0.1f, glt_W, (_e191 + (0.04f * _e193)));
    let _e206 = l;
    let _e218 = l;
    let _e222 = pale;
    tone = mix((vec3<f32>(0.96f, 0.56f, 0.3f) * (0.78f + (0.3f * _e206))), (vec3<f32>(1f, 0.93f, 0.8f) * (0.84f + (0.2f * _e218))), vec3(_e222));
    let _e226 = a;
    let _e228 = tone;
    let _e239 = pale;
    tone = mix(_e226.xyz, _e228, vec3(mix(1f, 1f, _e239)));
    let _e243 = a;
    let _e245 = tone;
    let _e246 = lift;
    let _e250 = tone;
    let _e251 = glt_luma(_e250);
    let _e252 = l;
    col = mix(_e243.xyz, _e245, vec3((_e246 * smoothstep(-0.1f, 0.05f, (_e251 - _e252)))));
    let _e259 = col;
    let _e260 = b;
    let _e262 = o;
    col = mix(_e259, _e260.xyz, vec3(_e262));
    let _e265 = col;
    let _e266 = a;
    let _e268 = b;
    let _e270 = o;
    return vec4<f32>(_e265.x, _e265.y, _e265.z, mix(_e266.w, _e268.w, _e270));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
