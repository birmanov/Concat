// SPDX-License-Identifier: MIT
// DiamondWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_center: vec2<f32> = vec2(0.5f);

const glt_smoothness: f32 = 0.03f;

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
    var d: vec2<f32>;
    var far: vec2<f32>;
    var dist: f32;
    var s: f32 = 0.03f;
    var m: f32;

    uv_1 = uv;
    let _e7 = uv_1;
    let _e10 = glt_ratio;
    d = (abs((_e7 - glt_center)) * vec2<f32>(_e10, 1f));
    let _e31 = glt_ratio;
    far = (vec2<f32>(0.5f, 0.5f) * vec2<f32>(_e31, 1f));
    let _e36 = d;
    let _e38 = d;
    let _e41 = far;
    let _e43 = far;
    dist = ((_e36.x + _e38.y) / (_e41.x + _e43.y));
    let _e53 = s;
    let _e54 = glt_progress;
    let _e56 = s;
    let _e59 = dist;
    m = smoothstep(0f, _e53, ((_e54 * (1f + _e56)) - _e59));
    let _e63 = uv_1;
    let _e64 = glt_getFromColor(_e63);
    let _e65 = uv_1;
    let _e66 = glt_getToColor(_e65);
    let _e67 = m;
    return mix(_e64, _e66, vec4(_e67));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
