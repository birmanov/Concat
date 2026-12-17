// SPDX-License-Identifier: MIT
// DirectionalWarp from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by pschroen; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_smoothness: f32 = 0.1f;

const glt_direction: vec2<f32> = vec2<f32>(-1f, 1f);

const glt_center: vec2<f32> = vec2<f32>(0.5f, 0.5f);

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
    var v: vec2<f32> = vec2<f32>(-0.70710677f, 0.70710677f);
    var d: f32;
    var m: f32;

    uv_1 = uv;
    let _e16 = v;
    let _e17 = v;
    let _e20 = v;
    v = (_e16 / vec2((abs(_e17.x) + abs(_e20.y))));
    let _e26 = v;
    let _e32 = v;
    d = ((_e26.x * 0.5f) + (_e32.y * 0.5f));
    let _e44 = v;
    let _e46 = uv_1;
    let _e49 = v;
    let _e51 = uv_1;
    let _e55 = d;
    let _e58 = glt_progress;
    m = (1f - smoothstep(-0.1f, 0f, (((_e44.x * _e46.x) + (_e49.y * _e51.y)) - ((_e55 - 0.5f) + (_e58 * 1.1f)))));
    let _e68 = uv_1;
    let _e73 = m;
    let _e79 = glt_getFromColor((((_e68 - vec2(0.5f)) * (1f - _e73)) + vec2(0.5f)));
    let _e80 = uv_1;
    let _e84 = m;
    let _e89 = glt_getToColor((((_e80 - vec2(0.5f)) * _e84) + vec2(0.5f)));
    let _e90 = m;
    return mix(_e79, _e89, vec4(_e90));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
