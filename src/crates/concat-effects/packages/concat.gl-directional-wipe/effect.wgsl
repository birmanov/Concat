// SPDX-License-Identifier: MIT
// DirectionalWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: vec2<f32> = vec2<f32>(1f, -1f);

const glt_smoothness: f32 = 0.5f;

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
    var v: vec2<f32> = vec2<f32>(0.70710677f, -0.70710677f);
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
    let _e41 = glt_progress;
    let _e49 = v;
    let _e51 = uv_1;
    let _e54 = v;
    let _e56 = uv_1;
    let _e60 = d;
    let _e63 = glt_progress;
    m = ((1f - step(_e41, 0f)) * (1f - smoothstep(-0.5f, 0f, (((_e49.x * _e51.x) + (_e54.y * _e56.y)) - ((_e60 - 0.5f) + (_e63 * 1.5f))))));
    let _e74 = uv_1;
    let _e75 = glt_getFromColor(_e74);
    let _e76 = uv_1;
    let _e77 = glt_getToColor(_e76);
    let _e78 = m;
    return mix(_e75, _e77, vec4(_e78));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
