// SPDX-License-Identifier: MIT
// Woodcut from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_carveDensity: f32 = 54f;

const glt_inkColor: vec4<f32> = vec4<f32>(0.08f, 0.06f, 0.05f, 1f);

const glt_paperColor: vec4<f32> = vec4<f32>(0.95f, 0.91f, 0.82f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash21_(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e8 = p_5;
    p_5 = fract((_e8 * vec2<f32>(127.1f, 311.7f)));
    let _e14 = p_5;
    let _e15 = p_5;
    let _e16 = p_5;
    p_5 = (_e14 + vec2(dot(_e15, (_e16 + vec2(34.5f)))));
    let _e23 = p_5;
    let _e25 = p_5;
    return fract((_e23.x * _e25.y));
}

fn glt_valueNoise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;
    var a: f32;
    var b: f32;
    var c: f32;
    var d: f32;

    p_7 = p_6;
    let _e8 = p_7;
    i = floor(_e8);
    let _e11 = p_7;
    f = fract(_e11);
    let _e14 = f;
    let _e15 = f;
    let _e19 = f;
    f = ((_e14 * _e15) * (vec2(3f) - (2f * _e19)));
    let _e24 = i;
    let _e25 = glt_hash21_(_e24);
    a = _e25;
    let _e27 = i;
    let _e32 = glt_hash21_((_e27 + vec2<f32>(1f, 0f)));
    b = _e32;
    let _e34 = i;
    let _e39 = glt_hash21_((_e34 + vec2<f32>(0f, 1f)));
    c = _e39;
    let _e41 = i;
    let _e46 = glt_hash21_((_e41 + vec2<f32>(1f, 1f)));
    d = _e46;
    let _e48 = a;
    let _e49 = b;
    let _e50 = f;
    let _e53 = c;
    let _e54 = d;
    let _e55 = f;
    let _e58 = f;
    return mix(mix(_e48, _e49, _e50.x), mix(_e53, _e54, _e55.x), _e58.y);
}

fn glt_luma(c_1: vec3<f32>) -> f32 {
    var c_2: vec3<f32>;

    c_2 = c_1;
    let _e8 = c_2;
    return dot(_e8, vec3<f32>(0.299f, 0.587f, 0.114f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var env: f32;
    var morph: f32;
    var cC: vec4<f32>;
    var eps: f32 = 0.008f;
    var lC: f32;
    var lR: f32;
    var lU: f32;
    var grad: vec2<f32>;
    var rawTan: vec2<f32>;
    var gLen: f32;
    var gradTan: vec2<f32>;
    var tangent: vec2<f32>;
    var normal: vec2<f32>;
    var p_8: vec2<f32>;
    var grain: f32;
    var across: f32;
    var along: f32;
    var strokeWave: f32;
    var chiselDash: f32;
    var gouge: f32;
    var paperMask: f32;
    var contourInk: f32;
    var woodRgb: vec3<f32>;

    uv_1 = uv;
    let _e10 = glt_progress;
    let _e14 = glt_progress;
    env = (smoothstep(0f, 0.3f, _e10) * smoothstep(1f, 0.7f, _e14));
    let _e20 = glt_progress;
    morph = smoothstep(0.24f, 0.76f, _e20);
    let _e23 = uv_1;
    let _e24 = glt_getFromColor(_e23);
    let _e25 = uv_1;
    let _e26 = glt_getToColor(_e25);
    let _e27 = morph;
    cC = mix(_e24, _e26, vec4(_e27));
    let _e33 = cC;
    let _e35 = glt_luma(_e33.xyz);
    lC = _e35;
    let _e37 = uv_1;
    let _e38 = eps;
    let _e47 = glt_getFromColor(clamp((_e37 + vec2<f32>(_e38, 0f)), vec2(0f), vec2(1f)));
    let _e49 = uv_1;
    let _e50 = eps;
    let _e59 = glt_getToColor(clamp((_e49 + vec2<f32>(_e50, 0f)), vec2(0f), vec2(1f)));
    let _e61 = morph;
    let _e64 = glt_luma(mix(_e47.xyz, _e59.xyz, vec3(_e61)));
    lR = _e64;
    let _e66 = uv_1;
    let _e68 = eps;
    let _e76 = glt_getFromColor(clamp((_e66 + vec2<f32>(0f, _e68)), vec2(0f), vec2(1f)));
    let _e78 = uv_1;
    let _e80 = eps;
    let _e88 = glt_getToColor(clamp((_e78 + vec2<f32>(0f, _e80)), vec2(0f), vec2(1f)));
    let _e90 = morph;
    let _e93 = glt_luma(mix(_e76.xyz, _e88.xyz, vec3(_e90)));
    lU = _e93;
    let _e95 = lR;
    let _e96 = lC;
    let _e98 = lU;
    let _e99 = lC;
    grad = vec2<f32>((_e95 - _e96), (_e98 - _e99));
    let _e103 = grad;
    let _e106 = grad;
    rawTan = vec2<f32>(-(_e103.y), _e106.x);
    let _e110 = rawTan;
    gLen = length(_e110);
    let _e113 = rawTan;
    let _e114 = gLen;
    gradTan = (_e113 / vec2(max(_e114, 0.0001f)));
    let _e123 = gradTan;
    let _e126 = gLen;
    tangent = normalize(mix(vec2<f32>(0.866f, 0.5f), _e123, vec2(smoothstep(0.02f, 0.08f, _e126))));
    let _e132 = tangent;
    let _e135 = tangent;
    normal = vec2<f32>(-(_e132.y), _e135.x);
    let _e139 = uv_1;
    let _e140 = glt_ratio;
    p_8 = (_e139 * vec2<f32>(_e140, 1f));
    let _e145 = p_8;
    let _e148 = glt_valueNoise((_e145 * 16f));
    grain = _e148;
    let _e150 = p_8;
    let _e151 = normal;
    across = (dot(_e150, _e151) * glt_carveDensity);
    let _e155 = p_8;
    let _e156 = tangent;
    along = ((dot(_e155, _e156) * glt_carveDensity) * 0.16f);
    let _e164 = across;
    let _e165 = along;
    let _e168 = grain;
    strokeWave = (0.5f + (0.5f * sin((_e164 + (sin(((_e165 * 2.4f) + (_e168 * 3.8f))) * 0.65f)))));
    let _e182 = along;
    let _e185 = grain;
    chiselDash = (0.7f + (0.3f * sin(((_e182 * 3.6f) + (_e185 * 5.5f)))));
    let _e193 = strokeWave;
    let _e194 = chiselDash;
    gouge = (_e193 * _e194);
    let _e198 = lC;
    let _e203 = lC;
    let _e207 = gouge;
    paperMask = smoothstep((0.95f - (_e198 * 1.15f)), (1.1f - (_e203 * 1.15f)), _e207);
    let _e212 = grad;
    contourInk = smoothstep(0.05f, 0.2f, length(_e212));
    let _e216 = paperMask;
    let _e218 = contourInk;
    paperMask = (_e216 * (1f - (_e218 * 0.85f)));
    let _e237 = grain;
    let _e241 = paperMask;
    woodRgb = mix(vec3<f32>(0.08f, 0.06f, 0.05f), (vec3<f32>(0.95f, 0.91f, 0.82f) * (0.96f + (0.06f * _e237))), vec3(_e241));
    let _e245 = cC;
    let _e247 = woodRgb;
    let _e248 = env;
    let _e250 = mix(_e245.xyz, _e247, vec3(_e248));
    let _e251 = cC;
    return vec4<f32>(_e250.x, _e250.y, _e250.z, _e251.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
