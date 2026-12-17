// SPDX-License-Identifier: MIT
// Bounce from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Adrian Purser; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_shadow_colour: vec4<f32> = vec4<f32>(0f, 0f, 0f, 0.6f);

const glt_shadow_height: f32 = 0.075f;

const glt_bounces: f32 = 3f;

const glt_PI: f32 = 3.1415927f;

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
    var time: f32;
    var stime: f32;
    var phase: f32;
    var y: f32;
    var d: f32;
    var to: vec4<f32>;

    uv_1 = uv;
    let _e9 = glt_progress;
    time = _e9;
    let _e11 = time;
    stime = sin(((_e11 * glt_PI) / 2f));
    let _e17 = time;
    phase = ((_e17 * glt_PI) * glt_bounces);
    let _e21 = phase;
    let _e25 = stime;
    y = (abs(cos(_e21)) * (1f - _e25));
    let _e29 = uv_1;
    let _e31 = y;
    d = (_e29.y - _e31);
    let _e34 = uv_1;
    let _e35 = glt_getToColor(_e34);
    to = _e35;
    let _e37 = to;
    let _e46 = d;
    let _e49 = d;
    let _e68 = glt_progress;
    let _e73 = to;
    let _e78 = uv_1;
    let _e80 = uv_1;
    let _e83 = y;
    let _e87 = glt_getFromColor(vec2<f32>(_e78.x, (_e80.y + (1f - _e83))));
    let _e88 = d;
    return mix(mix(_e37, vec4<f32>(0f, 0f, 0f, 1f), vec4(((step(_e46, glt_shadow_height) * (1f - mix((((_e49 / glt_shadow_height) * 0.6f) + 0.39999998f), 1f, smoothstep(0.95f, 1f, _e68)))) * _e73.w))), _e87, vec4(step(_e88, 0f)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
