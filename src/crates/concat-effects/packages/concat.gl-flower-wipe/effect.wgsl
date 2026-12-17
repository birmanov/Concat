// SPDX-License-Identifier: MIT
// FlowerWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Fernando Kuteken; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_segments: i32 = 5i;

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
    var angle: f32;
    var normalized: f32;
    var radius: f32;
    var difference: f32;

    uv_1 = uv;
    let _e6 = uv_1;
    let _e10 = uv_1;
    angle = (atan2((_e6.y - 0.5f), (_e10.x - 0.5f)) - 1.5707964f);
    let _e20 = angle;
    normalized = ((_e20 + 4.712389f) * 6.2831855f);
    let _e32 = angle;
    radius = ((cos((5f * _e32)) + 4f) / 4f);
    let _e40 = uv_1;
    difference = length((_e40 - vec2<f32>(0.5f, 0.5f)));
    let _e47 = difference;
    let _e48 = radius;
    let _e49 = glt_progress;
    if (_e47 > (_e48 * _e49)) {
        let _e52 = uv_1;
        let _e53 = glt_getFromColor(_e52);
        return _e53;
    } else {
        let _e54 = uv_1;
        let _e55 = glt_getToColor(_e54);
        return _e55;
    }
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
