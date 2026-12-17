// SPDX-License-Identifier: MIT
// ParallaxSlices from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_slices: f32 = 6f;

const glt_shadowStrength: f32 = 0.45f;

const glt_depthSpread: f32 = 0.75f;

const glt_PI: f32 = 3.1415927f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_sliceDepth(idx: f32) -> f32 {
    var idx_1: f32;
    var h: f32;
    var wave: f32;

    idx_1 = idx;
    let _e9 = idx_1;
    h = fract((sin(((_e9 * 12.9898f) + 4.1414f)) * 43758.547f));
    let _e21 = idx_1;
    wave = (0.5f + (0.5f * sin(((_e21 * 2.1f) + 0.6f))));
    let _e31 = h;
    let _e32 = wave;
    return mix(0.5f, mix(_e31, _e32, 0.45f), glt_depthSpread);
}

fn glt_sliceProgress(depth: f32) -> f32 {
    var depth_1: f32;
    var duration: f32;
    var delay: f32;
    var p_4: f32;

    depth_1 = depth;
    let _e11 = depth_1;
    duration = mix(0.84f, 0.5f, _e11);
    let _e15 = duration;
    let _e20 = depth_1;
    delay = (((1f - _e15) * 0.5f) * (1f - _e20));
    let _e24 = glt_progress;
    let _e25 = delay;
    let _e27 = duration;
    p_4 = clamp(((_e24 - _e25) / _e27), 0f, 1f);
    let _e33 = p_4;
    let _e34 = p_4;
    let _e38 = p_4;
    return ((_e33 * _e34) * (3f - (2f * _e38)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var yScaled: f32;
    var idx_2: f32;
    var localY: f32;
    var depth_2: f32;
    var e: f32;
    var seamX: f32;
    var isIncoming: f32;
    var fromUV: vec2<f32>;
    var toUV: vec2<f32>;
    var col: vec4<f32>;
    var depthAbove: f32;
    var depthBelow: f32;
    var eAbove: f32;
    var eBelow: f32;
    var motionEnv: f32;
    var topCaster: f32;
    var botCaster: f32;
    var topShadow: f32;
    var botShadow: f32;
    var seamShadow: f32;
    var totalShadow: f32;

    uv_1 = uv;
    let _e9 = uv_1;
    yScaled = (_e9.y * glt_slices);
    let _e13 = yScaled;
    idx_2 = floor(_e13);
    let _e16 = yScaled;
    localY = fract(_e16);
    let _e19 = idx_2;
    let _e20 = glt_sliceDepth(_e19);
    depth_2 = _e20;
    let _e22 = depth_2;
    let _e23 = glt_sliceProgress(_e22);
    e = _e23;
    let _e28 = e;
    seamX = mix(1.002f, -0.002f, _e28);
    let _e31 = seamX;
    let _e34 = seamX;
    let _e37 = uv_1;
    isIncoming = smoothstep((_e31 - 0.001f), (_e34 + 0.001f), _e37.x);
    let _e41 = uv_1;
    let _e43 = e;
    let _e48 = uv_1;
    fromUV = vec2<f32>(clamp((_e41.x + _e43), 0f, 1f), _e48.y);
    let _e52 = uv_1;
    let _e55 = e;
    let _e61 = uv_1;
    toUV = vec2<f32>(clamp((_e52.x - (1f - _e55)), 0f, 1f), _e61.y);
    let _e65 = fromUV;
    let _e66 = glt_getFromColor(_e65);
    let _e67 = toUV;
    let _e68 = glt_getToColor(_e67);
    let _e69 = isIncoming;
    col = mix(_e66, _e68, vec4(_e69));
    let _e73 = idx_2;
    let _e80 = glt_sliceDepth(min((_e73 + 1f), 5f));
    depthAbove = _e80;
    let _e82 = idx_2;
    let _e87 = glt_sliceDepth(max((_e82 - 1f), 0f));
    depthBelow = _e87;
    let _e89 = depthAbove;
    let _e90 = glt_sliceProgress(_e89);
    eAbove = _e90;
    let _e92 = depthBelow;
    let _e93 = glt_sliceProgress(_e92);
    eBelow = _e93;
    let _e95 = glt_progress;
    motionEnv = sin((_e95 * glt_PI));
    let _e99 = depthAbove;
    let _e100 = depth_2;
    let _e104 = idx_2;
    topCaster = (max((_e99 - _e100), 0f) * step(_e104, 4.5f));
    let _e111 = depthBelow;
    let _e112 = depth_2;
    let _e117 = idx_2;
    botCaster = (max((_e111 - _e112), 0f) * step(0.5f, _e117));
    let _e122 = localY;
    let _e128 = topCaster;
    let _e130 = e;
    let _e133 = eAbove;
    topShadow = ((exp((-((1f - _e122)) * 7.5f)) * _e128) * max(sin((_e130 * glt_PI)), sin((_e133 * glt_PI))));
    let _e139 = localY;
    let _e144 = botCaster;
    let _e146 = e;
    let _e149 = eBelow;
    botShadow = ((exp((-(_e139) * 7.5f)) * _e144) * max(sin((_e146 * glt_PI)), sin((_e149 * glt_PI))));
    let _e155 = seamX;
    let _e156 = uv_1;
    let _e166 = isIncoming;
    let _e169 = e;
    seamShadow = (((exp((-(max((_e155 - _e156.x), 0f)) * 18f)) * (1f - _e166)) * sin((_e169 * glt_PI))) * 0.45f);
    let _e176 = topShadow;
    let _e177 = botShadow;
    let _e181 = seamShadow;
    let _e187 = motionEnv;
    totalShadow = ((clamp((((_e176 + _e177) * 1.4f) + _e181), 0f, 0.85f) * glt_shadowStrength) * _e187);
    let _e190 = col;
    let _e192 = col;
    let _e195 = totalShadow;
    let _e197 = (_e192.xyz * (1f - _e195));
    col.x = _e197.x;
    col.y = _e197.y;
    col.z = _e197.z;
    let _e204 = col;
    return _e204;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
