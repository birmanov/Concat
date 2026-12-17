// SPDX-License-Identifier: MIT
// DotMatrix from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_pixelCount: f32 = 64f;

const glt_darkShade: vec4<f32> = vec4<f32>(0.06f, 0.22f, 0.06f, 1f);

const glt_lightShade: vec4<f32> = vec4<f32>(0.61f, 0.74f, 0.06f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var lcdEnv: f32;
    var grid: vec2<f32>;
    var cell: vec2<f32>;
    var cellUv: vec2<f32>;
    var pUv: vec2<f32>;
    var rowNorm: f32;
    var scanPos: f32;
    var wipeFront: f32;
    var swapMask: f32;
    var fromFull: vec4<f32>;
    var toFull: vec4<f32>;
    var fullCol: vec4<f32>;
    var fromPix: vec4<f32>;
    var toPix: vec4<f32>;
    var pixCol: vec4<f32>;
    var bx: f32;
    var by: f32;
    var bayer: f32;
    var luma: f32;
    var shade: f32;
    var lcdRgb: vec3<f32>;
    var pixelBody: f32;
    var innerShadow: f32;
    var substrate: vec3<f32>;
    var finalRgb: vec3<f32>;
    var finalAlpha: f32;

    uv_1 = uv;
    let _e10 = glt_progress;
    let _e14 = glt_progress;
    lcdEnv = (smoothstep(0f, 0.28f, _e10) * smoothstep(1f, 0.72f, _e14));
    let _e18 = glt_ratio;
    grid = vec2<f32>((glt_pixelCount * _e18), glt_pixelCount);
    let _e22 = uv_1;
    let _e23 = grid;
    cell = floor((_e22 * _e23));
    let _e27 = uv_1;
    let _e28 = grid;
    cellUv = fract((_e27 * _e28));
    let _e32 = cell;
    let _e36 = grid;
    pUv = clamp(((_e32 + vec2(0.5f)) / _e36), vec2(0f), vec2(1f));
    let _e45 = cell;
    let _e49 = grid;
    rowNorm = (1f - ((_e45.y + 0.5f) / _e49.y));
    let _e54 = rowNorm;
    let _e55 = cell;
    let _e57 = grid;
    let _e60 = grid;
    scanPos = (_e54 + ((_e55.x / _e57.x) / _e60.y));
    let _e70 = glt_progress;
    wipeFront = mix(-0.04f, 1.04f, smoothstep(0.2f, 0.8f, _e70));
    let _e74 = scanPos;
    let _e77 = scanPos;
    let _e80 = wipeFront;
    swapMask = smoothstep((_e74 - 0.012f), (_e77 + 0.012f), _e80);
    let _e83 = uv_1;
    let _e84 = glt_getFromColor(_e83);
    fromFull = _e84;
    let _e86 = uv_1;
    let _e87 = glt_getToColor(_e86);
    toFull = _e87;
    let _e89 = fromFull;
    let _e90 = toFull;
    let _e91 = swapMask;
    fullCol = mix(_e89, _e90, vec4(_e91));
    let _e95 = pUv;
    let _e96 = glt_getFromColor(_e95);
    fromPix = _e96;
    let _e98 = pUv;
    let _e99 = glt_getToColor(_e98);
    toPix = _e99;
    let _e101 = fromPix;
    let _e102 = toPix;
    let _e103 = swapMask;
    pixCol = mix(_e101, _e102, vec4(_e103));
    let _e107 = cell;
    bx = (_e107.x - (floor((_e107.x / 2f)) * 2f));
    let _e115 = cell;
    by = (_e115.y - (floor((_e115.y / 2f)) * 2f));
    let _e123 = bx;
    let _e126 = by;
    let _e130 = bx;
    let _e131 = by;
    bayer = (((((_e123 * 2f) + (_e126 * 3f)) - ((_e130 * _e131) * 4f)) * 0.25f) - 0.375f);
    let _e141 = pixCol;
    luma = dot(_e141.xyz, vec3<f32>(0.299f, 0.587f, 0.114f));
    let _e149 = luma;
    let _e150 = bayer;
    shade = (floor((clamp((_e149 + (_e150 * 0.16f)), 0f, 0.999f) * 4f)) / 3f);
    let _e175 = shade;
    lcdRgb = mix(vec3<f32>(0.06f, 0.22f, 0.06f), vec3<f32>(0.61f, 0.74f, 0.06f), vec3(_e175));
    let _e181 = cellUv;
    let _e186 = cellUv;
    let _e192 = cellUv;
    let _e198 = cellUv;
    pixelBody = (((smoothstep(0.06f, 0.14f, _e181.x) * smoothstep(0.06f, 0.14f, _e186.y)) * smoothstep(0.98f, 0.9f, _e192.x)) * smoothstep(0.98f, 0.9f, _e198.y));
    let _e205 = cellUv;
    let _e210 = cellUv;
    innerShadow = (smoothstep(0.1f, 0.26f, _e205.x) * smoothstep(0.9f, 0.74f, _e210.y));
    substrate = mix(vec3<f32>(0.51850003f, 0.629f, 0.051f), vec3<f32>(0.06f, 0.22f, 0.06f), vec3(0.14f));
    let _e237 = substrate;
    let _e238 = lcdRgb;
    let _e241 = innerShadow;
    let _e244 = pixelBody;
    lcdRgb = mix(_e237, (_e238 * mix(0.86f, 1f, _e241)), vec3(_e244));
    let _e247 = fullCol;
    let _e249 = lcdRgb;
    let _e250 = lcdEnv;
    finalRgb = mix(_e247.xyz, _e249, vec3(_e250));
    let _e254 = fullCol;
    let _e256 = pixCol;
    let _e258 = lcdEnv;
    finalAlpha = mix(_e254.w, _e256.w, _e258);
    let _e261 = finalRgb;
    let _e262 = finalAlpha;
    return vec4<f32>(_e261.x, _e261.y, _e261.z, _e262);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
