// SPDX-License-Identifier: MIT
// SlitScan from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_ribbonWidth: f32 = 0.24f;

const glt_slitGlow: f32 = 0.75f;

const glt_PI: f32 = 3.1415927f;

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
    var pad: f32 = 0.06f;
    var slitX: f32;
    var trailX: f32;
    var inRibbon: f32;
    var aheadMask: f32;
    var behindMask: f32;
    var ribbonMask: f32;
    var scanWave: f32;
    var fromSampleX: f32;
    var toSampleX: f32;
    var fromCol: vec4<f32>;
    var toCol: vec4<f32>;
    var chromaShift: f32;
    var fromR: f32;
    var fromB: f32;
    var ribbonMix: f32;
    var ribbonCol: vec4<f32>;
    var result: vec4<f32>;
    var bDist: f32;
    var hDist: f32;
    var beam: f32;
    var halo: f32;
    var glowEnv: f32;
    var slitLight: vec3<f32>;

    uv_1 = uv;
    let _e10 = pad;
    let _e15 = pad;
    let _e17 = glt_progress;
    slitX = mix(-(_e10), (1.24f + _e15), _e17);
    let _e20 = slitX;
    trailX = (_e20 - glt_ribbonWidth);
    let _e23 = uv_1;
    let _e25 = trailX;
    inRibbon = clamp(((_e23.x - _e25) / 0.24f), 0f, 1f);
    let _e35 = slitX;
    let _e38 = slitX;
    let _e41 = uv_1;
    aheadMask = smoothstep((_e35 - 0.004f), (_e38 + 0.004f), _e41.x);
    let _e45 = trailX;
    let _e48 = trailX;
    let _e51 = uv_1;
    behindMask = smoothstep((_e45 + 0.004f), (_e48 - 0.004f), _e51.x);
    let _e56 = aheadMask;
    let _e58 = behindMask;
    ribbonMask = clamp(((1f - _e56) - _e58), 0f, 1f);
    let _e64 = uv_1;
    let _e68 = glt_progress;
    let _e75 = ribbonMask;
    scanWave = ((sin(((_e64.y * 28f) + (_e68 * 10f))) * 0.004f) * _e75);
    let _e78 = uv_1;
    let _e80 = slitX;
    let _e81 = scanWave;
    let _e86 = ribbonMask;
    fromSampleX = mix(_e78.x, clamp((_e80 + _e81), 0f, 1f), (_e86 * 0.92f));
    let _e91 = uv_1;
    let _e93 = trailX;
    let _e94 = scanWave;
    let _e99 = ribbonMask;
    toSampleX = mix(_e91.x, clamp((_e93 - _e94), 0f, 1f), (_e99 * 0.85f));
    let _e104 = fromSampleX;
    let _e105 = uv_1;
    let _e108 = glt_getFromColor(vec2<f32>(_e104, _e105.y));
    fromCol = _e108;
    let _e110 = toSampleX;
    let _e111 = uv_1;
    let _e114 = glt_getToColor(vec2<f32>(_e110, _e111.y));
    toCol = _e114;
    let _e117 = ribbonMask;
    let _e119 = inRibbon;
    chromaShift = ((0.006f * _e117) * sin((_e119 * glt_PI)));
    let _e124 = fromSampleX;
    let _e125 = chromaShift;
    let _e130 = uv_1;
    let _e133 = glt_getFromColor(vec2<f32>(clamp((_e124 + _e125), 0f, 1f), _e130.y));
    fromR = _e133.x;
    let _e136 = fromSampleX;
    let _e137 = chromaShift;
    let _e142 = uv_1;
    let _e145 = glt_getFromColor(vec2<f32>(clamp((_e136 - _e137), 0f, 1f), _e142.y));
    fromB = _e145.z;
    let _e149 = fromCol;
    let _e151 = fromR;
    fromCol.x = mix(_e149.x, _e151, 0.65f);
    let _e155 = fromCol;
    let _e157 = fromB;
    fromCol.z = mix(_e155.z, _e157, 0.65f);
    let _e162 = inRibbon;
    ribbonMix = smoothstep(0.72f, 0.12f, _e162);
    let _e165 = fromCol;
    let _e166 = toCol;
    let _e167 = ribbonMix;
    ribbonCol = mix(_e165, _e166, vec4(_e167));
    let _e171 = fromCol;
    let _e172 = aheadMask;
    let _e174 = toCol;
    let _e175 = behindMask;
    let _e178 = ribbonCol;
    let _e179 = ribbonMask;
    result = (((_e171 * _e172) + (_e174 * _e175)) + (_e178 * _e179));
    let _e183 = uv_1;
    let _e185 = slitX;
    bDist = ((_e183.x - _e185) / 0.014f);
    let _e190 = uv_1;
    let _e192 = slitX;
    hDist = ((_e190.x - _e192) / 0.055f);
    let _e197 = bDist;
    let _e199 = bDist;
    beam = exp((-(_e197) * _e199));
    let _e203 = hDist;
    let _e205 = hDist;
    halo = (exp((-(_e203) * _e205)) * 0.35f);
    let _e213 = glt_progress;
    let _e217 = glt_progress;
    glowEnv = (smoothstep(0f, 0.05f, _e213) * smoothstep(1f, 0.95f, _e217));
    let _e225 = beam;
    let _e226 = halo;
    let _e230 = glowEnv;
    slitLight = (((vec3<f32>(1f, 0.96f, 0.88f) * (_e225 + _e226)) * glt_slitGlow) * _e230);
    let _e233 = result;
    let _e235 = result;
    let _e237 = slitLight;
    let _e238 = result;
    let _e241 = (_e235.xyz + (_e237 * _e238.w));
    result.x = _e241.x;
    result.y = _e241.y;
    result.z = _e241.z;
    let _e248 = result;
    return _e248;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
