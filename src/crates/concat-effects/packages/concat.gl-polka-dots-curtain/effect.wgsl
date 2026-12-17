// SPDX-License-Identifier: MIT
// PolkaDotsCurtain from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by bobylito; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_SQRT_2_: f32 = 1.4142135f;

const glt_dots: f32 = 20f;

const glt_center: vec2<f32> = vec2<f32>(0f, 0f);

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
    var nextImage: bool;
    var local: vec4<f32>;

    uv_1 = uv;
    let _e8 = uv_1;
    let _e15 = glt_progress;
    let _e16 = uv_1;
    nextImage = (distance(fract((_e8 * glt_dots)), vec2<f32>(0.5f, 0.5f)) < (_e15 / distance(_e16, glt_center)));
    let _e21 = nextImage;
    if _e21 {
        let _e22 = uv_1;
        let _e23 = glt_getToColor(_e22);
        local = _e23;
    } else {
        let _e24 = uv_1;
        let _e25 = glt_getFromColor(_e24);
        local = _e25;
    }
    let _e27 = local;
    return _e27;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
