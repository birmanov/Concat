// SPDX-License-Identifier: MIT
// MicroBrickCascade from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Gilad Levi; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_tileSize: f32 = 0.018f;

const glt_fall: f32 = 1.1f;

const glt_drift: f32 = 0.35f;

const glt_diagonal: f32 = 0.82f;

const glt_stagger: f32 = 0.45f;

const glt_softness: f32 = 0.22f;

const glt_glow: f32 = 0.45f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash12_(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e12 = p_5;
    return fract((sin(dot(_e12, vec2<f32>(127.1f, 311.7f))) * 43758.547f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var s: f32 = 0.018f;
    var gridCount: vec2<f32>;
    var tile: vec2<f32>;
    var tileUV: vec2<f32>;
    var tileCenter: vec2<f32>;
    var waveCoord: f32;
    var r1_: f32;
    var r2_: f32;
    var r3_: f32;
    var start: f32;
    var t: f32;
    var sideways: f32;
    var downward: f32;
    var movedTileUV: vec2<f32>;
    var inside: f32;
    var fadeStart: f32;
    var fadeEnd: f32;
    var visibility: f32;
    var shiftedUV: vec2<f32>;
    var fromColor: vec4<f32>;
    var toColor: vec4<f32>;
    var color: vec4<f32>;
    var edgeDistance: f32;
    var edge: f32;
    var sparkle: f32;
    var edgeColor: vec3<f32>;

    uv_1 = uv;
    let _e18 = glt_ratio;
    let _e21 = s;
    gridCount = max(vec2(1f), floor((vec2<f32>(_e18, 1f) / vec2(_e21))));
    let _e27 = uv_1;
    let _e28 = gridCount;
    tile = floor((_e27 * _e28));
    let _e32 = uv_1;
    let _e33 = gridCount;
    tileUV = fract((_e32 * _e33));
    let _e37 = tile;
    let _e41 = gridCount;
    tileCenter = ((_e37 + vec2(0.5f)) / _e41);
    let _e44 = tileCenter;
    let _e47 = tileCenter;
    let _e52 = tileCenter;
    waveCoord = mix(_e44.x, ((0.65f * _e47.x) + (0.35f * (1f - _e52.y))), 0.82f);
    let _e63 = tile;
    let _e64 = glt_hash12_(_e63);
    r1_ = _e64;
    let _e66 = tile;
    let _e71 = glt_hash12_((_e66 + vec2<f32>(19.1f, 7.3f)));
    r2_ = _e71;
    let _e73 = tile;
    let _e78 = glt_hash12_((_e73 + vec2<f32>(41.7f, 13.9f)));
    r3_ = _e78;
    let _e82 = waveCoord;
    let _e88 = r1_;
    start = ((0.08f + (0.6f * _e82)) + (0.053999998f * (_e88 - 0.5f)));
    let _e94 = glt_progress;
    let _e95 = start;
    t = clamp(((_e94 - _e95) / 0.28f), 0f, 1f);
    let _e103 = r2_;
    let _e109 = t;
    sideways = ((((_e103 * 2f) - 1f) * glt_drift) * _e109);
    let _e112 = t;
    let _e114 = t;
    downward = ((glt_fall * _e112) * _e114);
    let _e117 = tileUV;
    let _e118 = sideways;
    let _e119 = downward;
    movedTileUV = (_e117 - vec2<f32>(_e118, -(_e119)));
    let _e125 = movedTileUV;
    let _e128 = movedTileUV;
    let _e134 = movedTileUV;
    let _e138 = movedTileUV;
    inside = (((step(0f, _e125.x) * step(_e128.x, 1f)) * step(0f, _e134.y)) * step(_e138.y, 1f));
    fadeStart = mix(0.4f, 0.15f, glt_softness);
    fadeEnd = mix(0.95f, 0.65f, glt_softness);
    let _e154 = inside;
    let _e156 = fadeStart;
    let _e157 = fadeEnd;
    let _e158 = t;
    visibility = (_e154 * (1f - smoothstep(_e156, _e157, _e158)));
    let _e163 = uv_1;
    let _e164 = sideways;
    let _e165 = downward;
    let _e168 = gridCount;
    shiftedUV = (_e163 - (vec2<f32>(_e164, -(_e165)) / _e168));
    let _e172 = shiftedUV;
    let _e178 = glt_getFromColor(clamp(_e172, vec2(0f), vec2(1f)));
    fromColor = _e178;
    let _e180 = uv_1;
    let _e181 = glt_getToColor(_e180);
    toColor = _e181;
    let _e183 = toColor;
    let _e184 = fromColor;
    let _e185 = visibility;
    color = mix(_e183, _e184, vec4(_e185));
    let _e189 = movedTileUV;
    let _e192 = movedTileUV;
    let _e196 = movedTileUV;
    let _e199 = movedTileUV;
    edgeDistance = min(min(_e189.x, (1f - _e192.x)), min(_e196.y, (1f - _e199.y)));
    let _e208 = edgeDistance;
    let _e211 = inside;
    edge = ((1f - smoothstep(0f, 0.08f, _e208)) * _e211);
    let _e214 = t;
    let _e219 = visibility;
    sparkle = ((sin((_e214 * 3.1415927f)) * glt_glow) * _e219);
    let _e230 = r3_;
    edgeColor = mix(vec3<f32>(0.12f, 0.9f, 1f), vec3<f32>(1f, 0.35f, 0.65f), vec3(_e230));
    let _e234 = color;
    let _e236 = color;
    let _e238 = edgeColor;
    let _e239 = edge;
    let _e241 = sparkle;
    let _e245 = (_e236.xyz + (((_e238 * _e239) * _e241) * 0.45f));
    color.x = _e245.x;
    color.y = _e245.y;
    color.z = _e245.z;
    let _e252 = color;
    let _e254 = color;
    let _e260 = clamp(_e254.xyz, vec3(0f), vec3(1f));
    color.x = _e260.x;
    color.y = _e260.y;
    color.z = _e260.z;
    let _e267 = color;
    return _e267;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
