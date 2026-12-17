// SPDX-License-Identifier: MIT
// StippleDissolve from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_stippleDensity: f32 = 110f;

const glt_inkColor: vec4<f32> = vec4<f32>(0.1f, 0.08f, 0.07f, 1f);

const glt_paperColor: vec4<f32> = vec4<f32>(0.96f, 0.93f, 0.86f, 1f);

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
    p_5 = fract((_e8 * vec2<f32>(123.34f, 456.21f)));
    let _e14 = p_5;
    let _e15 = p_5;
    let _e16 = p_5;
    p_5 = (_e14 + vec2(dot(_e15, (_e16 + vec2(45.32f)))));
    let _e23 = p_5;
    let _e25 = p_5;
    return fract((_e23.x * _e25.y));
}

fn glt_hash22_(p_6: vec2<f32>) -> vec2<f32> {
    var p_7: vec2<f32>;
    var p3_: vec3<f32>;

    p_7 = p_6;
    let _e8 = p_7;
    p3_ = fract((vec3<f32>(_e8.xyx) * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e18 = p3_;
    let _e19 = p3_;
    let _e20 = p3_;
    p3_ = (_e18 + vec3(dot(_e19, (_e20.yzx + vec3(33.33f)))));
    let _e28 = p3_;
    let _e30 = p3_;
    let _e33 = p3_;
    return fract(((_e28.xx + _e30.yz) * _e33.zy));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var env: f32;
    var morph: f32;
    var bell: f32;
    var scatterEnv: f32;
    var baseCol: vec4<f32>;
    var grid: vec2<f32>;
    var p1_: vec2<f32>;
    var cell1_: vec2<f32>;
    var local1_: vec2<f32>;
    var h1_: vec2<f32>;
    var center1_: vec2<f32>;
    var d1_: f32;
    var cellUv1_: vec2<f32>;
    var c1_: vec3<f32>;
    var dark1_: f32;
    var r1_: f32;
    var active1_: f32;
    var ink1_: f32;
    var p2_: vec2<f32>;
    var cell2_: vec2<f32>;
    var local2_: vec2<f32>;
    var h2_: vec2<f32>;
    var center2_: vec2<f32>;
    var d2_: f32;
    var dark2_: f32;
    var r2_: f32;
    var active2_: f32;
    var ink2_: f32;
    var inkMask: f32;
    var paperGrain: f32;
    var stippleRgb: vec3<f32>;

    uv_1 = uv;
    let _e10 = glt_progress;
    let _e14 = glt_progress;
    env = (smoothstep(0f, 0.28f, _e10) * smoothstep(1f, 0.72f, _e14));
    let _e20 = glt_progress;
    morph = smoothstep(0.24f, 0.76f, _e20);
    let _e24 = glt_progress;
    let _e27 = glt_progress;
    bell = ((4f * _e24) * (1f - _e27));
    let _e31 = bell;
    let _e32 = bell;
    scatterEnv = (_e31 * _e32);
    let _e35 = uv_1;
    let _e36 = glt_getFromColor(_e35);
    let _e37 = uv_1;
    let _e38 = glt_getToColor(_e37);
    let _e39 = morph;
    baseCol = mix(_e36, _e38, vec4(_e39));
    let _e43 = glt_ratio;
    grid = vec2<f32>((glt_stippleDensity * _e43), glt_stippleDensity);
    let _e47 = uv_1;
    let _e48 = grid;
    p1_ = (_e47 * _e48);
    let _e51 = p1_;
    cell1_ = floor(_e51);
    let _e54 = p1_;
    local1_ = fract(_e54);
    let _e57 = cell1_;
    let _e58 = glt_hash22_(_e57);
    h1_ = _e58;
    let _e62 = h1_;
    let _e66 = h1_;
    let _e72 = scatterEnv;
    center1_ = ((vec2(0.22f) + (0.56f * _e62)) + (((_e66 - vec2(0.5f)) * 0.72f) * _e72));
    let _e76 = local1_;
    let _e77 = center1_;
    d1_ = length((_e76 - _e77));
    let _e81 = cell1_;
    let _e85 = grid;
    cellUv1_ = clamp(((_e81 + vec2(0.5f)) / _e85), vec2(0f), vec2(1f));
    let _e93 = cellUv1_;
    let _e94 = glt_getFromColor(_e93);
    let _e96 = cellUv1_;
    let _e97 = glt_getToColor(_e96);
    let _e99 = morph;
    c1_ = mix(_e94.xyz, _e97.xyz, vec3(_e99));
    let _e104 = c1_;
    dark1_ = (1f - dot(_e104, vec3<f32>(0.299f, 0.587f, 0.114f)));
    let _e116 = dark1_;
    r1_ = mix(0f, 0.44f, smoothstep(0.06f, 0.92f, _e116));
    let _e120 = h1_;
    let _e124 = h1_;
    let _e130 = dark1_;
    active1_ = step(fract(((_e120.x * 19.3f) + (_e124.y * 7.1f))), (_e130 * 1.15f));
    let _e135 = r1_;
    let _e138 = r1_;
    let _e141 = d1_;
    let _e143 = active1_;
    ink1_ = (smoothstep((_e135 + 0.08f), (_e138 - 0.04f), _e141) * _e143);
    let _e146 = uv_1;
    let _e147 = grid;
    p2_ = (((_e146 * _e147) * 0.66f) + vec2<f32>(13.7f, 29.1f));
    let _e156 = p2_;
    cell2_ = floor(_e156);
    let _e159 = p2_;
    local2_ = fract(_e159);
    let _e162 = cell2_;
    let _e166 = glt_hash22_((_e162 + vec2(41f)));
    h2_ = _e166;
    let _e170 = h2_;
    let _e174 = h2_;
    let _e180 = scatterEnv;
    center2_ = ((vec2(0.24f) + (0.52f * _e170)) - (((_e174 - vec2(0.5f)) * 0.62f) * _e180));
    let _e184 = local2_;
    let _e185 = center2_;
    d2_ = length((_e184 - _e185));
    let _e190 = baseCol;
    dark2_ = (1f - dot(_e190.xyz, vec3<f32>(0.299f, 0.587f, 0.114f)));
    let _e203 = dark2_;
    r2_ = mix(0f, 0.4f, smoothstep(0.24f, 0.95f, _e203));
    let _e207 = h2_;
    let _e211 = h2_;
    let _e217 = dark2_;
    active2_ = step(fract(((_e207.x * 11.7f) + (_e211.y * 23.3f))), (_e217 * 0.95f));
    let _e222 = r2_;
    let _e225 = r2_;
    let _e228 = d2_;
    let _e230 = active2_;
    ink2_ = (smoothstep((_e222 + 0.08f), (_e225 - 0.04f), _e228) * _e230);
    let _e233 = ink1_;
    let _e234 = ink2_;
    inkMask = clamp(max(_e233, _e234), 0f, 1f);
    let _e242 = uv_1;
    let _e246 = glt_hash21_(floor((_e242 * 280f)));
    paperGrain = (0.97f + (0.04f * _e246));
    let _e256 = paperGrain;
    let _e264 = inkMask;
    stippleRgb = mix((vec3<f32>(0.96f, 0.93f, 0.86f) * _e256), vec3<f32>(0.1f, 0.08f, 0.07f), vec3(_e264));
    let _e268 = baseCol;
    let _e270 = stippleRgb;
    let _e271 = env;
    let _e273 = mix(_e268.xyz, _e270, vec3(_e271));
    let _e274 = baseCol;
    return vec4<f32>(_e273.x, _e273.y, _e273.z, _e274.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
