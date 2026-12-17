// SPDX-License-Identifier: MIT
// Crosshatch from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by pthrasher; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_center: vec2<f32> = vec2(0.5f);

const glt_threshold: f32 = 3f;

const glt_fadeEdge: f32 = 0.1f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_rand(co: vec2<f32>) -> f32 {
    var co_1: vec2<f32>;

    co_1 = co;
    let _e8 = co_1;
    return fract((sin(dot(_e8.xy, vec2<f32>(12.9898f, 78.233f))) * 43758.547f));
}

fn glt_transition(p_4: vec2<f32>) -> vec4<f32> {
    var p_5: vec2<f32>;
    var dist: f32;
    var r: f32;

    p_5 = p_4;
    let _e8 = p_5;
    dist = (distance(glt_center, _e8) / glt_threshold);
    let _e12 = glt_progress;
    let _e13 = p_5;
    let _e17 = glt_rand(vec2<f32>(_e13.y, 0f));
    let _e19 = p_5;
    let _e22 = glt_rand(vec2<f32>(0f, _e19.x));
    r = (_e12 - min(_e17, _e22));
    let _e26 = p_5;
    let _e27 = glt_getFromColor(_e26);
    let _e28 = p_5;
    let _e29 = glt_getToColor(_e28);
    let _e31 = dist;
    let _e32 = r;
    let _e39 = glt_progress;
    let _e43 = glt_progress;
    return mix(_e27, _e29, vec4(mix(0f, mix(step(_e31, _e32), 1f, smoothstep(0.9f, 1f, _e39)), smoothstep(0f, glt_fadeEdge, _e43))));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
