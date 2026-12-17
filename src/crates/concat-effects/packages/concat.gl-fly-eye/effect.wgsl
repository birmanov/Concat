// SPDX-License-Identifier: MIT
// FlyEye from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_size: f32 = 0.04f;

const glt_zoom: f32 = 50f;

const glt_colorSeparation: f32 = 0.3f;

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
    var inv: f32;
    var disp: vec2<f32>;
    var texTo: vec4<f32>;
    var fromCenter: vec4<f32>;
    var texFrom: vec4<f32>;

    p_5 = p_4;
    let _e9 = glt_progress;
    inv = (1f - _e9);
    let _e12 = p_5;
    let _e16 = p_5;
    disp = (glt_size * vec2<f32>(cos((glt_zoom * _e12.x)), sin((glt_zoom * _e16.y))));
    let _e23 = p_5;
    let _e24 = inv;
    let _e25 = disp;
    let _e28 = glt_getToColor((_e23 + (_e24 * _e25)));
    texTo = _e28;
    let _e30 = p_5;
    let _e31 = glt_progress;
    let _e32 = disp;
    let _e35 = glt_getFromColor((_e30 + (_e31 * _e32)));
    fromCenter = _e35;
    let _e37 = p_5;
    let _e38 = glt_progress;
    let _e39 = disp;
    let _e46 = glt_getFromColor((_e37 + ((_e38 * _e39) * 0.7f)));
    let _e48 = fromCenter;
    let _e50 = p_5;
    let _e51 = glt_progress;
    let _e52 = disp;
    let _e59 = glt_getFromColor((_e50 + ((_e51 * _e52) * 1.3f)));
    let _e61 = fromCenter;
    texFrom = vec4<f32>(_e46.x, _e48.y, _e59.z, _e61.w);
    let _e65 = texTo;
    let _e66 = glt_progress;
    let _e68 = texFrom;
    let _e69 = inv;
    return ((_e65 * _e66) + (_e68 * _e69));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
