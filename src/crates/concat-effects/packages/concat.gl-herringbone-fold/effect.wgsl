// SPDX-License-Identifier: MIT
// HerringboneFold from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_rows: f32 = 4f;

const glt_shadow: f32 = 0.6f;

const glt_GAMMA: f32 = 1.2f;

const glt_WIDTH: f32 = 0.65f;

const glt_LIGHT: vec3<f32> = vec3<f32>(-0.4f, 0.3f, 0.866f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_tri(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e11 = x_1;
    return (1f - abs(((_e11 - (floor((_e11 / 2f)) * 2f)) - 1f)));
}

fn glt_slope(x_2: f32, e: f32) -> f32 {
    var x_3: f32;
    var e_1: f32;
    var m: f32;
    var d: f32;
    var local: f32;

    x_3 = x_2;
    e_1 = e;
    let _e12 = x_3;
    m = (_e12 - (floor((_e12 / 2f)) * 2f));
    let _e19 = m;
    let _e20 = m;
    let _e26 = m;
    d = min(min(_e19, abs((_e20 - 1f))), (2f - _e26));
    let _e30 = m;
    if (_e30 < 1f) {
        local = 1f;
    } else {
        local = -1f;
    }
    let _e37 = local;
    let _e39 = e_1;
    let _e40 = d;
    return (_e37 * smoothstep(0f, _e39, _e40));
}

fn glt_pleats(t: f32, b: f32, a: f32) -> vec4<f32> {
    var t_1: f32;
    var b_1: f32;
    var a_1: f32;
    var V: f32;

    t_1 = t;
    b_1 = b;
    a_1 = a;
    let _e14 = a_1;
    let _e18 = t_1;
    V = ((_e14 * 0.3623577f) / cos(_e18));
    let _e22 = b_1;
    let _e23 = t_1;
    let _e26 = b_1;
    let _e27 = t_1;
    let _e30 = V;
    let _e31 = a_1;
    let _e32 = a_1;
    let _e34 = V;
    let _e35 = V;
    return vec4<f32>((_e22 * cos(_e23)), (_e26 * sin(_e27)), _e30, sqrt(max(((_e31 * _e32) - (_e34 * _e35)), 0.000001f)));
}

fn glt_unfold(P: vec2<f32>, g: vec4<f32>, frame: vec2<f32>, b_2: f32, c: f32, n: f32) -> vec4<f32> {
    var P_1: vec2<f32>;
    var g_1: vec4<f32>;
    var frame_1: vec2<f32>;
    var b_3: f32;
    var c_1: f32;
    var n_1: f32;
    var y: f32;
    var z: f32;
    var w: f32;
    var fp: vec2<f32>;
    var e_2: vec2<f32>;

    P_1 = P;
    g_1 = g;
    frame_1 = frame;
    b_3 = b_2;
    c_1 = c;
    n_1 = n;
    let _e20 = P_1;
    let _e22 = g_1;
    y = (_e20.y / _e22.w);
    let _e26 = g_1;
    let _e28 = c_1;
    let _e29 = g_1;
    let _e32 = b_3;
    z = (_e26.z - ((_e28 * _e29.x) / _e32));
    let _e36 = P_1;
    let _e39 = z;
    let _e42 = g_1;
    let _e44 = y;
    let _e45 = glt_tri(_e44);
    let _e48 = g_1;
    w = (((_e36.x + (0.5f * _e39)) - (_e42.z * _e45)) / _e48.x);
    let _e52 = w;
    let _e53 = b_3;
    let _e55 = c_1;
    let _e56 = y;
    let _e57 = glt_tri(_e56);
    let _e60 = y;
    let _e61 = n_1;
    let _e65 = frame_1;
    fp = (vec2<f32>(((_e52 * _e53) + (_e55 * _e57)), (_e60 / _e61)) + (0.5f * _e65));
    let _e69 = fp;
    let _e70 = frame_1;
    let _e71 = fp;
    let _e74 = g_1;
    let _e76 = b_3;
    let _e79 = z;
    let _e80 = z;
    let _e82 = g_1;
    let _e84 = g_1;
    let _e91 = g_1;
    let _e93 = n_1;
    e_2 = (min(_e69, (_e70 - _e71)) * vec2<f32>(((_e74.x / _e76) / sqrt((1f + ((_e79 * _e80) / (_e82.w * _e84.w))))), (_e91.w * _e93)));
    let _e98 = fp;
    let _e99 = frame_1;
    let _e100 = (_e98 / _e99);
    let _e101 = e_2;
    let _e103 = e_2;
    let _e106 = w;
    return vec4<f32>(_e100.x, _e100.y, min(_e101.x, _e103.y), _e106);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var n_2: f32 = 4f;
    var b_4: f32;
    var a_2: f32;
    var c_2: f32;
    var frame_2: vec2<f32>;
    var f: f32;
    var d_1: f32;
    var t_2: f32;
    var g_2: vec4<f32>;
    var P_2: vec2<f32>;
    var m_1: vec4<f32>;
    var aa: f32;
    var cov: f32;
    var s1_: f32;
    var s2_: f32;
    var k: f32;
    var nrm: vec3<f32>;
    var lit: f32;
    var spec: f32;
    var valley: f32;
    var sheet: vec4<f32>;
    var r: vec4<f32>;
    var rim: f32;
    var edge: vec4<f32>;
    var next: vec4<f32>;
    var soft: f32;
    var sd: f32;

    uv_1 = uv;
    let _e14 = n_2;
    b_4 = (glt_WIDTH / _e14);
    let _e18 = n_2;
    a_2 = (1f / (_e18 * 0.9320391f));
    let _e24 = a_2;
    c_2 = (_e24 * 0.3623577f);
    let _e29 = glt_ratio;
    frame_2 = vec2<f32>(_e29, 1f);
    let _e35 = glt_progress;
    f = smoothstep(0f, 0.7f, _e35);
    let _e40 = glt_progress;
    d_1 = smoothstep(0.5f, 1f, _e40);
    let _e43 = f;
    t_2 = ((_e43 * glt_GAMMA) * 0.985f);
    let _e48 = t_2;
    let _e49 = b_4;
    let _e50 = a_2;
    let _e51 = glt_pleats(_e48, _e49, _e50);
    g_2 = _e51;
    let _e53 = uv_1;
    let _e54 = frame_2;
    let _e57 = frame_2;
    let _e62 = d_1;
    let _e64 = d_1;
    let _e66 = d_1;
    let _e72 = d_1;
    P_2 = ((((_e53 * _e54) - (0.5f * _e57)) + vec2<f32>(0f, (((0.75f * _e62) * _e64) * _e66))) * (1f + (0.6f * _e72)));
    let _e77 = P_2;
    let _e78 = g_2;
    let _e79 = frame_2;
    let _e80 = b_4;
    let _e81 = c_2;
    let _e82 = n_2;
    let _e83 = glt_unfold(_e77, _e78, _e79, _e80, _e81, _e82);
    m_1 = _e83;
    let _e88 = d_1;
    aa = (0.0025f * (1f + (0.6f * _e88)));
    let _e94 = m_1;
    let _e98 = f;
    let _e102 = aa;
    cov = clamp((0.5f + ((_e94.z + (0.004f * (1f - _e98))) / _e102)), 0f, 1f);
    let _e109 = m_1;
    let _e112 = g_2;
    let _e115 = glt_slope(_e109.w, (0.003f / _e112.x));
    s1_ = _e115;
    let _e117 = P_2;
    let _e119 = g_2;
    let _e123 = g_2;
    let _e126 = glt_slope((_e117.y / _e119.w), (0.003f / _e123.w));
    s2_ = _e126;
    let _e128 = g_2;
    let _e130 = g_2;
    k = (_e128.y / _e130.x);
    let _e134 = k;
    let _e136 = s1_;
    let _e138 = k;
    let _e139 = s1_;
    let _e141 = g_2;
    let _e144 = s2_;
    let _e146 = g_2;
    nrm = normalize(vec3<f32>((-(_e134) * _e136), ((((_e138 * _e139) * _e141.z) * _e144) / _e146.w), 1f));
    let _e153 = nrm;
    lit = clamp((dot(_e153, glt_LIGHT) / 0.866f), 0f, 1.06f);
    let _e173 = nrm;
    spec = (pow(max(reflect(vec3<f32>(0.4f, -0.3f, -0.866f), _e173).z, 0f), 40f) - 0.0031674926f);
    let _e191 = g_2;
    let _e194 = m_1;
    let _e197 = (_e194.w + 1f);
    valley = (1f - smoothstep(0f, (0.004f / _e191.x), abs(((_e197 - (floor((_e197 / 2f)) * 2f)) - 1f))));
    let _e209 = m_1;
    let _e216 = glt_getFromColor(clamp(_e209.xy, vec2(0f), vec2(1f)));
    sheet = _e216;
    let _e218 = sheet;
    let _e220 = sheet;
    let _e224 = lit;
    let _e230 = t_2;
    let _e233 = valley;
    let _e238 = spec;
    let _e246 = min((((_e220.xyz * (0.3f + (0.7f * _e224))) * (1f - ((0.3f * sin(_e230)) * _e233))) + vec3((0.08f * max(_e238, 0f)))), vec3(1f));
    sheet.x = _e246.x;
    sheet.y = _e246.y;
    sheet.z = _e246.z;
    let _e253 = P_2;
    let _e256 = f;
    let _e260 = g_2;
    let _e261 = frame_2;
    let _e262 = b_4;
    let _e263 = c_2;
    let _e264 = n_2;
    let _e265 = glt_unfold((_e253 + vec2<f32>(0f, (0.005f * _e256))), _e260, _e261, _e262, _e263, _e264);
    r = _e265;
    let _e268 = r;
    let _e270 = aa;
    rim = clamp((0.5f + (_e268.z / _e270)), 0f, 1f);
    let _e277 = r;
    let _e284 = glt_getFromColor(clamp(_e277.xy, vec2(0f), vec2(1f)));
    edge = _e284;
    let _e286 = edge;
    let _e288 = edge;
    let _e291 = (_e288.xyz * 0.45f);
    edge.x = _e291.x;
    edge.y = _e291.y;
    edge.z = _e291.z;
    let _e298 = uv_1;
    let _e299 = glt_getToColor(_e298);
    next = _e299;
    let _e303 = d_1;
    soft = (0.02f + (0.06f * _e303));
    let _e307 = P_2;
    let _e313 = f;
    let _e316 = d_1;
    let _e321 = g_2;
    let _e322 = frame_2;
    let _e323 = b_4;
    let _e324 = c_2;
    let _e325 = n_2;
    let _e326 = glt_unfold((_e307 - (vec2<f32>(0.02f, -0.04f) * ((0.3f + _e313) + (2f * _e316)))), _e321, _e322, _e323, _e324, _e325);
    sd = _e326.z;
    let _e329 = next;
    let _e331 = next;
    let _e336 = d_1;
    let _e340 = soft;
    let _e342 = soft;
    let _e343 = sd;
    let _e348 = f;
    let _e352 = (_e331.xyz * (1f - (((glt_shadow * (1f - (0.5f * _e336))) * smoothstep(-(_e340), _e342, _e343)) * smoothstep(0f, 0.15f, _e348))));
    next.x = _e352.x;
    next.y = _e352.y;
    next.z = _e352.z;
    let _e359 = next;
    let _e360 = edge;
    let _e361 = rim;
    let _e364 = sheet;
    let _e365 = cov;
    return mix(mix(_e359, _e360, vec4(_e361)), _e364, vec4(_e365));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
