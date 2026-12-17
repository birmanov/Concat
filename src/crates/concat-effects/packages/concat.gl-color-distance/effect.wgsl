// SPDX-License-Identifier: MIT
// ColorDistance from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by P-Seebauer; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_power: f32 = 5f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_transition(p_4: vec2<f32>) -> vec4<f32> {
    var p_5: vec2<f32>;
    var fTex: vec4<f32>;
    var tTex: vec4<f32>;
    var m: f32;

    p_5 = p_4;
    let _e6 = p_5;
    let _e7 = glt_getFromColor(_e6);
    fTex = _e7;
    let _e9 = p_5;
    let _e10 = glt_getToColor(_e9);
    tTex = _e10;
    let _e12 = fTex;
    let _e13 = tTex;
    let _e15 = glt_progress;
    m = step(distance(_e12, _e13), _e15);
    let _e18 = fTex;
    let _e19 = tTex;
    let _e20 = m;
    let _e23 = tTex;
    let _e24 = glt_progress;
    return mix(mix(_e18, _e19, vec4(_e20)), _e23, vec4(pow(_e24, glt_power)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
