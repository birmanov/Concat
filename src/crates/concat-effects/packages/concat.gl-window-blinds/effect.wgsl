// SPDX-License-Identifier: MIT
// WindowBlinds from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Fabien Benetou; license: MIT. Translated from GLSL to WGSL for Concat.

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
    var t: f32;

    uv_1 = uv;
    let _e5 = glt_progress;
    t = _e5;
    let _e7 = uv_1;
    let _e11 = glt_progress;
    let _e13 = floor(((_e7.y * 100f) * _e11));
    if ((_e13 - (floor((_e13 / 2f)) * 2f)) == 0f) {
        let _e21 = t;
        t = (_e21 * 1.5f);
    }
    let _e26 = uv_1;
    let _e27 = glt_getFromColor(_e26);
    let _e28 = uv_1;
    let _e29 = glt_getToColor(_e28);
    let _e30 = t;
    let _e31 = glt_progress;
    let _e34 = glt_progress;
    return mix(_e27, _e29, vec4(mix(_e30, _e31, smoothstep(0.8f, 1f, _e34))));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
