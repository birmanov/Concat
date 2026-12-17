// SPDX-License-Identifier: MIT
// Shockwave from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Gilad Levi, github @Giladx; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_tileSize: f32 = 0.035f;

const glt_scatter: f32 = 0.85f;

const glt_diagonal: f32 = 0.9f;

const glt_prism: f32 = 0.65f;

const glt_glow: f32 = 0.75f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_toseeHash(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e10 = p_5;
    return fract((sin(dot(_e10, vec2<f32>(127.1f, 311.7f))) * 43758.547f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var size: f32 = 0.035f;
    var grid: vec2<f32>;
    var cell: vec2<f32>;
    var cellUV: vec2<f32>;
    var centerUV: vec2<f32>;
    var sweep: f32;
    var noise: f32;
    var start: f32;
    var t: f32;
    var movement: f32;
    var wobble: f32;
    var drift: vec2<f32>;
    var movingCellUV: vec2<f32>;
    var inside: f32;
    var tileShape: f32;
    var oldVisibility: f32;
    var oldMask: f32;
    var oldUV: vec2<f32>;
    var oldColor: vec4<f32>;
    var flare: f32;
    var shift: vec2<f32>;
    var offsetColor: vec4<f32>;
    var result: vec4<f32>;
    var edgeDistance: f32;
    var edge: f32;
    var cyan: vec3<f32> = vec3<f32>(0.12f, 0.95f, 1f);
    var pink: vec3<f32> = vec3<f32>(1f, 0.2f, 0.65f);
    var rimColor: vec3<f32>;

    uv_1 = uv;
    let _e16 = glt_ratio;
    let _e19 = size;
    grid = max(vec2(1f), floor((vec2<f32>(_e16, 1f) / vec2(_e19))));
    let _e25 = uv_1;
    let _e26 = grid;
    cell = floor((_e25 * _e26));
    let _e30 = uv_1;
    let _e31 = grid;
    cellUV = fract((_e30 * _e31));
    let _e35 = cell;
    let _e39 = grid;
    centerUV = ((_e35 + vec2(0.5f)) / _e39);
    let _e42 = centerUV;
    let _e45 = centerUV;
    let _e50 = centerUV;
    sweep = mix(_e42.x, ((0.64f * _e45.x) + (0.36f * (1f - _e50.y))), 0.9f);
    let _e61 = cell;
    let _e62 = glt_toseeHash(_e61);
    noise = _e62;
    let _e65 = sweep;
    let _e68 = noise;
    start = ((0.62f * _e65) + (0.07f * _e68));
    let _e72 = glt_progress;
    let _e73 = start;
    t = clamp(((_e72 - _e73) / 0.29f), 0f, 1f);
    let _e81 = t;
    movement = (_e81 * 0.85f);
    let _e88 = cell;
    let _e93 = glt_toseeHash((_e88 + vec2<f32>(19.3f, 7.7f)));
    wobble = ((_e93 * 2f) - 1f);
    let _e100 = wobble;
    let _e105 = movement;
    drift = (vec2<f32>((0.65f * _e100), -0.95f) * _e105);
    let _e108 = cellUV;
    let _e109 = drift;
    movingCellUV = (_e108 - _e109);
    let _e113 = movingCellUV;
    let _e116 = movingCellUV;
    let _e122 = movingCellUV;
    let _e126 = movingCellUV;
    inside = (((step(0.012f, _e113.x) * step(_e116.x, 0.988f)) * step(0.012f, _e122.y)) * step(_e126.y, 0.988f));
    let _e133 = inside;
    let _e136 = t;
    tileShape = mix(1f, _e133, smoothstep(0f, 0.13f, _e136));
    let _e143 = t;
    oldVisibility = (1f - smoothstep(0.48f, 0.87f, _e143));
    let _e147 = tileShape;
    let _e148 = oldVisibility;
    oldMask = (_e147 * _e148);
    let _e151 = uv_1;
    let _e152 = drift;
    let _e153 = grid;
    oldUV = clamp((_e151 - (_e152 / _e153)), vec2(0f), vec2(1f));
    let _e162 = oldUV;
    let _e163 = glt_getFromColor(_e162);
    oldColor = _e163;
    let _e166 = t;
    flare = sin((3.1415927f * _e166));
    let _e179 = flare;
    shift = (vec2<f32>(0.0039f, -0.0013f) * _e179);
    let _e182 = oldUV;
    let _e183 = shift;
    let _e190 = glt_getFromColor(clamp((_e182 + _e183), vec2(0f), vec2(1f)));
    offsetColor = _e190;
    let _e193 = offsetColor;
    oldColor.x = _e193.x;
    let _e195 = uv_1;
    let _e196 = glt_getToColor(_e195);
    let _e197 = oldColor;
    let _e198 = oldMask;
    result = mix(_e196, _e197, vec4(_e198));
    let _e202 = movingCellUV;
    let _e205 = movingCellUV;
    let _e209 = movingCellUV;
    let _e212 = movingCellUV;
    edgeDistance = min(min(_e202.x, (1f - _e205.x)), min(_e209.y, (1f - _e212.y)));
    let _e221 = edgeDistance;
    let _e224 = inside;
    edge = ((1f - smoothstep(0f, 0.1f, _e221)) * _e224);
    let _e237 = cyan;
    let _e238 = pink;
    let _e239 = cell;
    let _e244 = glt_toseeHash((_e239 + vec2<f32>(5.4f, 28.6f)));
    rimColor = mix(_e237, _e238, vec3(_e244));
    let _e248 = result;
    let _e250 = result;
    let _e252 = rimColor;
    let _e253 = edge;
    let _e255 = flare;
    let _e258 = oldMask;
    let _e267 = clamp((_e250.xyz + (((((_e252 * _e253) * _e255) * glt_glow) * _e258) * 0.6f)), vec3(0f), vec3(1f));
    result.x = _e267.x;
    result.y = _e267.y;
    result.z = _e267.z;
    let _e274 = result;
    return _e274;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
