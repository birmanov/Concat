// SPDX-License-Identifier: MIT
// ClockWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Fernando Kuteken; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_startingAngle: f32 = 90f;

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
    var offset: f32 = 1.5707964f;
    var angle: f32;
    var normalizedAngle: f32;

    uv_1 = uv;
    let _e12 = uv_1;
    let _e16 = uv_1;
    let _e21 = offset;
    angle = (atan2((_e12.y - 0.5f), (_e16.x - 0.5f)) + _e21);
    let _e24 = angle;
    normalizedAngle = ((_e24 + 3.1415927f) / 6.2831855f);
    let _e32 = normalizedAngle;
    let _e33 = normalizedAngle;
    normalizedAngle = (_e32 - floor(_e33));
    let _e36 = uv_1;
    let _e37 = glt_getFromColor(_e36);
    let _e38 = uv_1;
    let _e39 = glt_getToColor(_e38);
    let _e40 = normalizedAngle;
    let _e41 = glt_progress;
    return mix(_e37, _e39, vec4(step(_e40, _e41)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
