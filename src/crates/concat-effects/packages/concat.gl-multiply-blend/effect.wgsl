// SPDX-License-Identifier: MIT
// MultiplyBlend from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Fernando Kuteken; license: MIT. Translated from GLSL to WGSL for Concat.

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_blend(a: vec4<f32>, b: vec4<f32>) -> vec4<f32> {
    var a_1: vec4<f32>;
    var b_1: vec4<f32>;

    a_1 = a;
    b_1 = b;
    let _e7 = a_1;
    let _e8 = b_1;
    return (_e7 * _e8);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var blended: vec4<f32>;

    uv_1 = uv;
    let _e5 = uv_1;
    let _e6 = glt_getFromColor(_e5);
    let _e7 = uv_1;
    let _e8 = glt_getToColor(_e7);
    let _e9 = glt_blend(_e6, _e8);
    blended = _e9;
    let _e11 = glt_progress;
    if (_e11 < 0.5f) {
        let _e14 = uv_1;
        let _e15 = glt_getFromColor(_e14);
        let _e16 = blended;
        let _e18 = glt_progress;
        return mix(_e15, _e16, vec4((2f * _e18)));
    } else {
        let _e22 = blended;
        let _e23 = uv_1;
        let _e24 = glt_getToColor(_e23);
        let _e26 = glt_progress;
        return mix(_e22, _e24, vec4(((2f * _e26) - 1f)));
    }
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
