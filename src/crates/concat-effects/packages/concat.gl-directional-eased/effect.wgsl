// SPDX-License-Identifier: MIT
// DirectionalEased from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Max Plotnikov; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: vec2<f32> = vec2<f32>(0f, 1f);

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
    var easing: f32;
    var p_4: vec2<f32>;
    var f: vec2<f32>;

    uv_1 = uv;
    let _e7 = glt_progress;
    let _e9 = glt_progress;
    easing = sqrt(((2f - _e7) * _e9));
    let _e13 = uv_1;
    let _e14 = easing;
    p_4 = (_e13 + (_e14 * vec2<f32>(0f, 1f)));
    let _e25 = p_4;
    f = fract(_e25);
    let _e28 = f;
    let _e29 = glt_getToColor(_e28);
    let _e30 = f;
    let _e31 = glt_getFromColor(_e30);
    let _e33 = p_4;
    let _e36 = p_4;
    let _e42 = p_4;
    let _e46 = p_4;
    return mix(_e29, _e31, vec4((((step(0f, _e33.y) * step(_e36.y, 1f)) * step(0f, _e42.x)) * step(_e46.x, 1f))));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
