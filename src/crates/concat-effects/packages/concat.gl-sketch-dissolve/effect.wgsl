// SPDX-License-Identifier: MIT
// SketchDissolve from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_lineWidth: f32 = 1.5f;

const glt_edges: f32 = 1f;

const glt_hatching: f32 = 0.6f;

const glt_paper: vec4<f32> = vec4<f32>(0.96f, 0.94f, 0.89f, 1f);

const glt_ink: vec4<f32> = vec4<f32>(0.16f, 0.16f, 0.2f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_sdHash(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e10 = p_5;
    p3_ = fract((vec3<f32>(_e10.xyx) * 0.1031f));
    let _e17 = p3_;
    let _e18 = p3_;
    let _e19 = p3_;
    p3_ = (_e17 + vec3(dot(_e18, (_e19.yzx + vec3(33.33f)))));
    let _e27 = p3_;
    let _e29 = p3_;
    let _e32 = p3_;
    return fract(((_e27.x + _e29.y) * _e32.z));
}

fn glt_sdNoise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e10 = p_7;
    i = floor(_e10);
    let _e13 = p_7;
    f = fract(_e13);
    let _e16 = f;
    let _e17 = f;
    let _e21 = f;
    f = ((_e16 * _e17) * (vec2(3f) - (2f * _e21)));
    let _e26 = i;
    let _e27 = glt_sdHash(_e26);
    let _e28 = i;
    let _e33 = glt_sdHash((_e28 + vec2<f32>(1f, 0f)));
    let _e34 = f;
    let _e37 = i;
    let _e42 = glt_sdHash((_e37 + vec2<f32>(0f, 1f)));
    let _e43 = i;
    let _e48 = glt_sdHash((_e43 + vec2<f32>(1f, 1f)));
    let _e49 = f;
    let _e52 = f;
    return mix(mix(_e27, _e33, _e34.x), mix(_e42, _e48, _e49.x), _e52.y);
}

fn glt_sdTone(uv: vec2<f32>) -> vec2<f32> {
    var uv_1: vec2<f32>;
    var c: vec4<f32>;

    uv_1 = uv;
    let _e10 = uv_1;
    let _e11 = glt_getToColor(_e10);
    c = _e11;
    let _e13 = c;
    let _e20 = c;
    return vec2<f32>(dot(_e13.xyz, vec3<f32>(0.299f, 0.587f, 0.114f)), _e20.w);
}

fn glt_sdHatch(q: vec2<f32>, d: vec2<f32>, dark: f32) -> f32 {
    var q_1: vec2<f32>;
    var d_1: vec2<f32>;
    var dark_1: f32;
    var s: f32;
    var row: f32;
    var along: f32;
    var cell: f32;
    var k: f32;
    var gap: f32;
    var w: f32;

    q_1 = q;
    d_1 = d;
    dark_1 = dark;
    let _e14 = q_1;
    let _e15 = d_1;
    let _e20 = q_1;
    let _e23 = d_1;
    let _e27 = glt_sdNoise(((_e20 * 9f) + (_e23 * 13f)));
    s = ((dot(_e14, _e15) * 60f) + (0.5f * _e27));
    let _e31 = s;
    row = floor(_e31);
    let _e34 = q_1;
    let _e35 = d_1;
    let _e38 = d_1;
    let _e44 = row;
    let _e45 = d_1;
    let _e50 = glt_sdHash(vec2<f32>(_e44, (_e45.y * 7f)));
    along = ((dot(_e34, vec2<f32>(-(_e35.y), _e38.x)) * 8f) + (_e50 * 5f));
    let _e55 = along;
    cell = floor(_e55);
    let _e58 = row;
    let _e59 = cell;
    let _e61 = d_1;
    let _e65 = glt_sdHash((vec2<f32>(_e58, _e59) + (_e61 * 31f)));
    k = _e65;
    let _e69 = along;
    let _e75 = k;
    let _e79 = along;
    gap = (smoothstep(0f, 0.12f, fract(_e69)) * (1f - smoothstep((0.75f - (0.2f * _e75)), 1f, fract(_e79))));
    let _e86 = dark_1;
    let _e93 = k;
    w = ((0.5f * clamp(_e86, 0f, 1f)) * (0.7f + (0.3f * _e93)));
    let _e99 = w;
    let _e102 = w;
    let _e103 = s;
    let _e110 = gap;
    let _e114 = k;
    return (((1f - smoothstep((_e99 - 0.24f), _e102, abs((fract(_e103) - 0.5f)))) * _e110) * (0.6f + (0.4f * _e114)));
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var q_2: vec2<f32>;
    var wob: vec2<f32>;
    var su: vec2<f32>;
    var dx: vec2<f32>;
    var dy: vec2<f32> = vec2<f32>(0f, 0.0015f);
    var tl: vec2<f32>;
    var tm: vec2<f32>;
    var tr: vec2<f32>;
    var ml: vec2<f32>;
    var mr: vec2<f32>;
    var bl: vec2<f32>;
    var bm: vec2<f32>;
    var br: vec2<f32>;
    var gx: vec2<f32>;
    var gy: vec2<f32>;
    var g: f32;
    var outline: f32;
    var toC: vec4<f32>;
    var l: f32;
    var grain: f32;
    var order: f32;
    var fine: f32;
    var drawOutline: f32;
    var drawHatch: f32;
    var fill: f32;
    var dark_2: f32;
    var h1_: f32;
    var h2_: f32;
    var hatch: f32;
    var pencil: f32;
    var base: vec4<f32>;
    var sat: f32;
    var tone: vec4<f32>;
    var col: vec4<f32>;

    uv_3 = uv_2;
    let _e10 = uv_3;
    let _e12 = glt_ratio;
    let _e14 = uv_3;
    q_2 = vec2<f32>((_e10.x * _e12), _e14.y);
    let _e18 = q_2;
    let _e21 = glt_sdNoise((_e18 * 6f));
    let _e22 = q_2;
    let _e28 = glt_sdNoise(((_e22 * 6f) + vec2(17f)));
    wob = ((vec2<f32>(_e21, _e28) - vec2(0.5f)) * 0.004f);
    let _e36 = uv_3;
    let _e37 = wob;
    let _e39 = glt_progress;
    su = (_e36 + (_e37 * (1f - _e39)));
    let _e47 = glt_ratio;
    dx = vec2<f32>((0.0015f / _e47), 0f);
    let _e58 = su;
    let _e59 = dx;
    let _e61 = dy;
    let _e63 = glt_sdTone(((_e58 - _e59) + _e61));
    tl = _e63;
    let _e65 = su;
    let _e66 = dy;
    let _e68 = glt_sdTone((_e65 + _e66));
    tm = _e68;
    let _e70 = su;
    let _e71 = dx;
    let _e73 = dy;
    let _e75 = glt_sdTone(((_e70 + _e71) + _e73));
    tr = _e75;
    let _e77 = su;
    let _e78 = dx;
    let _e80 = glt_sdTone((_e77 - _e78));
    ml = _e80;
    let _e82 = su;
    let _e83 = dx;
    let _e85 = glt_sdTone((_e82 + _e83));
    mr = _e85;
    let _e87 = su;
    let _e88 = dx;
    let _e90 = dy;
    let _e92 = glt_sdTone(((_e87 - _e88) - _e90));
    bl = _e92;
    let _e94 = su;
    let _e95 = dy;
    let _e97 = glt_sdTone((_e94 - _e95));
    bm = _e97;
    let _e99 = su;
    let _e100 = dx;
    let _e102 = dy;
    let _e104 = glt_sdTone(((_e99 + _e100) - _e102));
    br = _e104;
    let _e106 = tr;
    let _e108 = mr;
    let _e111 = br;
    let _e113 = tl;
    let _e115 = ml;
    let _e118 = bl;
    gx = (((_e106 + (2f * _e108)) + _e111) - ((_e113 + (2f * _e115)) + _e118));
    let _e122 = tl;
    let _e124 = tm;
    let _e127 = tr;
    let _e129 = bl;
    let _e131 = bm;
    let _e134 = br;
    gy = (((_e122 + (2f * _e124)) + _e127) - ((_e129 + (2f * _e131)) + _e134));
    let _e138 = gx;
    let _e140 = gy;
    let _e144 = gx;
    let _e146 = gy;
    g = (max(length(vec2<f32>(_e138.x, _e140.x)), length(vec2<f32>(_e144.y, _e146.y))) * 1f);
    let _e158 = g;
    outline = smoothstep(0.12f, 0.5f, _e158);
    let _e161 = uv_3;
    let _e162 = glt_getToColor(_e161);
    toC = _e162;
    let _e164 = tm;
    let _e166 = bm;
    let _e169 = ml;
    let _e172 = mr;
    l = clamp(((((_e164.x + _e166.x) + _e169.x) + _e172.x) * 0.25f), 0f, 1f);
    let _e183 = q_2;
    let _e188 = glt_sdNoise((_e183 * vec2<f32>(180f, 60f)));
    grain = (0.65f + (0.35f * _e188));
    let _e192 = q_2;
    let _e198 = glt_sdNoise(((_e192 * 3f) + vec2(4f)));
    order = _e198;
    let _e200 = q_2;
    let _e203 = glt_sdNoise((_e200 * 24f));
    fine = _e203;
    let _e207 = glt_progress;
    let _e209 = order;
    let _e212 = fine;
    drawOutline = smoothstep(0f, 0.1f, (_e207 - ((0.22f * _e209) + (0.05f * _e212))));
    let _e220 = glt_progress;
    let _e223 = order;
    let _e227 = fine;
    drawHatch = smoothstep(0f, 0.12f, (_e220 - ((0.2f + (0.2f * _e223)) + (0.05f * _e227))));
    let _e235 = glt_progress;
    let _e238 = l;
    let _e242 = order;
    fill = smoothstep(0f, 0.22f, (_e235 - ((0.4f + (0.25f * _e238)) + (0.1f * _e242))));
    let _e249 = l;
    dark_2 = (1f - _e249);
    let _e252 = q_2;
    let _e258 = dark_2;
    let _e260 = glt_sdHatch(_e252, vec2<f32>(0.7071f, 0.7071f), smoothstep(0.35f, 0.9f, _e258));
    h1_ = _e260;
    let _e262 = q_2;
    let _e269 = dark_2;
    let _e271 = glt_sdHatch(_e262, vec2<f32>(0.7071f, -0.7071f), smoothstep(0.65f, 1f, _e269));
    h2_ = _e271;
    let _e276 = h1_;
    let _e278 = h2_;
    let _e282 = toC;
    hatch = ((0.48000002f * max(_e276, (0.8f * _e278))) * _e282.w);
    let _e286 = hatch;
    let _e287 = drawHatch;
    let _e290 = fill;
    hatch = (_e286 * (_e287 * (1f - (0.6f * _e290))));
    let _e295 = outline;
    let _e296 = drawOutline;
    let _e298 = hatch;
    let _e300 = grain;
    pencil = (max((_e295 * _e296), _e298) * _e300);
    let _e303 = pencil;
    let _e307 = glt_progress;
    pencil = (_e303 * (1f - smoothstep(0.7f, 1f, _e307)));
    let _e311 = uv_3;
    let _e312 = glt_getFromColor(_e311);
    let _e315 = glt_progress;
    base = mix(_e312, glt_paper, vec4(smoothstep(0.02f, 0.38f, _e315)));
    let _e322 = glt_progress;
    sat = smoothstep(0.55f, 1f, _e322);
    let _e333 = l;
    let _e335 = (vec3<f32>(0.96f, 0.94f, 0.89f) * mix(0.3f, 1f, _e333));
    let _e341 = toC;
    tone = vec4<f32>(_e335.x, _e335.y, _e335.z, (1f * _e341.w));
    let _e349 = tone;
    let _e350 = toC;
    let _e351 = sat;
    col = mix(_e349, _e350, vec4(_e351));
    let _e355 = base;
    let _e356 = col;
    let _e357 = fill;
    base = mix(_e355, _e356, vec4(_e357));
    let _e360 = base;
    let _e361 = pencil;
    return mix(_e360, glt_ink, vec4(_e361));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
