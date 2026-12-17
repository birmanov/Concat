// SPDX-License-Identifier: MIT
// SquaresWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_squares: vec2<i32> = vec2<i32>(10i, 10i);

const glt_direction: vec2<f32> = vec2<f32>(1f, -0.5f);

const glt_smoothness: f32 = 1.6f;

const glt_center: vec2<f32> = vec2<f32>(0.5f, 0.5f);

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
    var v: vec2<f32> = vec2<f32>(0.8944272f, -0.4472136f);
    var d: f32;
    var offset: f32 = glt_smoothness;
    var pr: f32;
    var squarep: vec2<f32>;
    var squaremin: vec2<f32>;
    var squaremax: vec2<f32>;
    var a: f32;

    p_5 = p_4;
    let _e17 = v;
    let _e18 = v;
    let _e21 = v;
    v = (_e17 / vec2((abs(_e18.x) + abs(_e21.y))));
    let _e27 = v;
    let _e33 = v;
    d = ((_e27.x * 0.5f) + (_e33.y * 0.5f));
    let _e42 = offset;
    let _e45 = v;
    let _e47 = p_5;
    let _e50 = v;
    let _e52 = p_5;
    let _e56 = d;
    let _e59 = glt_progress;
    let _e61 = offset;
    pr = smoothstep(-(_e42), 0f, (((_e45.x * _e47.x) + (_e50.y * _e52.y)) - ((_e56 - 0.5f) + (_e59 * (1f + _e61)))));
    let _e68 = p_5;
    squarep = fract((_e68 * vec2<f32>(10f, 10f)));
    let _e78 = pr;
    squaremin = vec2((_e78 / 2f));
    let _e84 = pr;
    squaremax = vec2((1f - (_e84 / 2f)));
    let _e91 = glt_progress;
    let _e95 = squaremin;
    let _e97 = squarep;
    let _e101 = squaremin;
    let _e103 = squarep;
    let _e107 = squarep;
    let _e109 = squaremax;
    let _e113 = squarep;
    let _e115 = squaremax;
    a = (((((1f - step(_e91, 0f)) * step(_e95.x, _e97.x)) * step(_e101.y, _e103.y)) * step(_e107.x, _e109.x)) * step(_e113.y, _e115.y));
    let _e120 = p_5;
    let _e121 = glt_getFromColor(_e120);
    let _e122 = p_5;
    let _e123 = glt_getToColor(_e122);
    let _e124 = a;
    return mix(_e121, _e123, vec4(_e124));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
