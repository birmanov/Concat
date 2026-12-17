// SPDX-License-Identifier: MIT
// StaticFade from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Ben Lucas; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_n_noise_pixels: f32 = 200f;

const glt_static_luminosity: f32 = 0.8f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_rnd(st: vec2<f32>) -> f32 {
    var st_1: vec2<f32>;

    st_1 = st;
    let _e7 = st_1;
    return fract((sin(dot(_e7.xy, vec2<f32>(10.530234f, 70.23493f))) * 12345.545f));
}

fn glt_staticNoise(st_2: vec2<f32>, offset: f32, luminosity: f32, alpha: f32) -> vec4<f32> {
    var st_3: vec2<f32>;
    var offset_1: f32;
    var luminosity_1: f32;
    var alpha_1: f32;
    var staticR: f32;
    var staticG: f32;
    var staticB: f32;

    st_3 = st_2;
    offset_1 = offset;
    luminosity_1 = luminosity;
    alpha_1 = alpha;
    let _e13 = luminosity_1;
    let _e14 = st_3;
    let _e15 = offset_1;
    let _e18 = offset_1;
    let _e23 = glt_rnd((_e14 * vec2<f32>((_e15 * 2f), (_e18 * 3f))));
    staticR = (_e13 * _e23);
    let _e26 = luminosity_1;
    let _e27 = st_3;
    let _e28 = offset_1;
    let _e31 = offset_1;
    let _e36 = glt_rnd((_e27 * vec2<f32>((_e28 * 3f), (_e31 * 5f))));
    staticG = (_e26 * _e36);
    let _e39 = luminosity_1;
    let _e40 = st_3;
    let _e41 = offset_1;
    let _e44 = offset_1;
    let _e49 = glt_rnd((_e40 * vec2<f32>((_e41 * 5f), (_e44 * 7f))));
    staticB = (_e39 * _e49);
    let _e52 = staticR;
    let _e53 = staticG;
    let _e54 = staticB;
    let _e55 = alpha_1;
    return vec4<f32>(_e52, _e53, _e54, _e55);
}

fn glt_staticIntensity(t: f32) -> f32 {
    var t_1: f32;
    var transitionProgress: f32;
    var transformedThreshold: f32;

    t_1 = t;
    let _e8 = t_1;
    transitionProgress = abs((2f * (_e8 - 0.5f)));
    let _e16 = transitionProgress;
    transformedThreshold = ((1.2f * (1f - _e16)) - 0.1f);
    let _e23 = transformedThreshold;
    return min(1f, _e23);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var baseMix: f32;
    var transitionMix: vec4<f32>;
    var uvStatic: vec2<f32>;
    var staticColor: vec4<f32>;
    var staticThresh: f32;
    var staticMix: f32;

    uv_1 = uv;
    let _e8 = glt_progress;
    baseMix = step(0.5f, _e8);
    let _e11 = uv_1;
    let _e12 = glt_getFromColor(_e11);
    let _e13 = uv_1;
    let _e14 = glt_getToColor(_e13);
    let _e15 = baseMix;
    transitionMix = mix(_e12, _e14, vec4(_e15));
    let _e19 = uv_1;
    uvStatic = (floor((_e19 * glt_n_noise_pixels)) / vec2(200f));
    let _e26 = uvStatic;
    let _e27 = glt_progress;
    let _e28 = transitionMix;
    let _e30 = glt_staticNoise(_e26, _e27, glt_static_luminosity, _e28.w);
    staticColor = _e30;
    let _e32 = glt_progress;
    let _e33 = glt_staticIntensity(_e32);
    staticThresh = _e33;
    let _e35 = uvStatic;
    let _e36 = glt_rnd(_e35);
    let _e37 = staticThresh;
    staticMix = step(_e36, _e37);
    let _e40 = transitionMix;
    let _e41 = staticColor;
    let _e42 = staticMix;
    return mix(_e40, _e41, vec4(_e42));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
