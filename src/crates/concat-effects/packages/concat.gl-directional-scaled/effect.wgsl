// SPDX-License-Identifier: MIT
// DirectionalScaled from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Thibaut Foussard; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: vec2<f32> = vec2<f32>(0f, 1f);

const glt_scale: f32 = 0.7f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_parabola(x: f32) -> f32 {
    var x_1: f32;
    var y: f32;

    x_1 = x;
    let _e7 = x_1;
    y = pow(sin((_e7 * 3.1415927f)), 1f);
    let _e16 = y;
    return _e16;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var easedProgress: f32;
    var p_4: vec2<f32>;
    var f: vec2<f32>;
    var s: f32;
    var mixer: f32;
    var col: vec4<f32>;
    var border: f32;

    uv_1 = uv;
    let _e7 = glt_progress;
    easedProgress = pow(sin(((_e7 * 3.1415927f) / 2f)), 3f);
    let _e18 = uv_1;
    let _e19 = easedProgress;
    p_4 = (_e18 + (_e19 * vec2<f32>(0f, 1f)));
    let _e30 = p_4;
    f = fract(_e30);
    let _e39 = glt_progress;
    let _e40 = glt_parabola(_e39);
    s = (1f - (-0.42857146f * _e40));
    let _e44 = f;
    let _e48 = s;
    f = (((_e44 - vec2(0.5f)) * _e48) + vec2(0.5f));
    let _e54 = p_4;
    let _e57 = p_4;
    let _e63 = p_4;
    let _e67 = p_4;
    mixer = (((step(0f, _e54.y) * step(_e57.y, 1f)) * step(0f, _e63.x)) * step(_e67.x, 1f));
    let _e73 = f;
    let _e74 = glt_getToColor(_e73);
    let _e75 = f;
    let _e76 = glt_getFromColor(_e75);
    let _e77 = mixer;
    col = mix(_e74, _e76, vec4(_e77));
    let _e82 = f;
    let _e87 = f;
    let _e93 = f;
    let _e99 = f;
    border = (((step(0f, _e82.x) * step(0f, (1f - _e87.x))) * step(0f, _e93.y)) * step(0f, (1f - _e99.y)));
    let _e105 = col;
    let _e106 = border;
    col = (_e105 * _e106);
    let _e108 = col;
    return _e108;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
