// SPDX-License-Identifier: MIT
// GlitchMemories from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Gunnar Roth; license: MIT. Translated from GLSL to WGSL for Concat.

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_transition(p_4: vec2<f32>) -> vec4<f32> {
    var p_5: vec2<f32>;
    var block: vec2<f32>;
    var uv_noise: vec2<f32>;
    var dist: vec2<f32>;
    var red: vec2<f32>;
    var green: vec2<f32>;
    var blue: vec2<f32>;
    var center: vec4<f32>;

    p_5 = p_4;
    let _e5 = p_5;
    block = floor((_e5.xy / vec2(16f)));
    let _e13 = block;
    uv_noise = (_e13 / vec2(64f));
    let _e19 = uv_noise;
    let _e20 = glt_progress;
    uv_noise = (_e19 + (floor((vec2(_e20) * vec2<f32>(1200f, 3500f))) / vec2(64f)));
    let _e32 = uv_noise;
    let _e40 = glt_progress;
    let _e45 = glt_progress;
    dist = ((((fract(_e32) - vec2(0.5f)) * 0.3f) * (1f - _e40)) * smoothstep(0f, 0.05f, _e45));
    let _e49 = p_5;
    let _e50 = dist;
    red = (_e49 + (_e50 * 0.2f));
    let _e55 = p_5;
    let _e56 = dist;
    green = (_e55 + (_e56 * 0.3f));
    let _e61 = p_5;
    let _e62 = dist;
    blue = (_e61 + (_e62 * 0.5f));
    let _e67 = green;
    let _e68 = glt_getFromColor(_e67);
    let _e69 = green;
    let _e70 = glt_getToColor(_e69);
    let _e71 = glt_progress;
    center = mix(_e68, _e70, vec4(_e71));
    let _e75 = red;
    let _e76 = glt_getFromColor(_e75);
    let _e77 = red;
    let _e78 = glt_getToColor(_e77);
    let _e79 = glt_progress;
    let _e83 = center;
    let _e85 = blue;
    let _e86 = glt_getFromColor(_e85);
    let _e87 = blue;
    let _e88 = glt_getToColor(_e87);
    let _e89 = glt_progress;
    let _e93 = center;
    return vec4<f32>(mix(_e76, _e78, vec4(_e79)).x, _e83.y, mix(_e86, _e88, vec4(_e89)).z, _e93.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
