// SPDX-License-Identifier: MIT
// WedgeWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_angle: f32 = 0f;

const glt_smoothness: f32 = 0.01f;

const glt_center: vec2<f32> = vec2(0.5f);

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
    var q: vec2<f32>;
    var a: f32 = 0f;
    var p_4: vec2<f32>;
    var spread: f32;
    var hand: vec2<f32>;
    var l: f32;
    var d: f32;
    var s: f32 = 0.01f;
    var m: f32;

    uv_1 = uv;
    let _e8 = uv_1;
    let _e10 = glt_ratio;
    q = ((_e8 - glt_center) * vec2<f32>(_e10, 1f));
    let _e18 = q;
    let _e20 = a;
    let _e23 = q;
    let _e25 = a;
    let _e30 = q;
    let _e32 = a;
    let _e35 = q;
    let _e37 = a;
    p_4 = vec2<f32>(abs(((_e18.x * cos(_e20)) - (_e23.y * sin(_e25)))), ((_e30.x * sin(_e32)) + (_e35.y * cos(_e37))));
    let _e44 = glt_progress;
    spread = (3.1415927f * _e44);
    let _e47 = spread;
    let _e51 = spread;
    hand = vec2<f32>(max(sin(_e47), 0f), cos(_e51));
    let _e55 = p_4;
    l = length(_e55);
    let _e58 = p_4;
    let _e59 = hand;
    let _e60 = p_4;
    let _e61 = hand;
    let _e64 = l;
    let _e69 = hand;
    let _e71 = p_4;
    let _e74 = hand;
    let _e76 = p_4;
    d = (length((_e58 - (_e59 * clamp(dot(_e60, _e61), 0f, _e64)))) * sign(((_e69.y * _e71.x) - (_e74.x * _e76.y))));
    let _e89 = s;
    let _e90 = d;
    let _e91 = s;
    let _e93 = glt_progress;
    m = (1f - smoothstep(0f, _e89, (_e90 + (_e91 * (1f - _e93)))));
    let _e100 = uv_1;
    let _e101 = glt_getFromColor(_e100);
    let _e102 = uv_1;
    let _e103 = glt_getToColor(_e102);
    let _e104 = m;
    return mix(_e101, _e103, vec4(_e104));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
