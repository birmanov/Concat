// SPDX-License-Identifier: MIT
// Pixelize from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_squaresMin: vec2<i32> = vec2(20i);

const glt_steps: i32 = 50i;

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
    var d: f32;
    var local: f32;
    var dist: f32;
    var squareSize: vec2<f32>;
    var local_1: vec2<f32>;
    var p_4: vec2<f32>;

    uv_1 = uv;
    let _e7 = glt_progress;
    let _e9 = glt_progress;
    d = min(_e7, (1f - _e9));
    if true {
        let _e16 = d;
        local = (ceil((_e16 * 50f)) / 50f);
    } else {
        let _e24 = d;
        local = _e24;
    }
    let _e26 = local;
    dist = _e26;
    let _e29 = dist;
    squareSize = (vec2((2f * _e29)) / vec2(20f));
    let _e38 = dist;
    if (_e38 > 0f) {
        let _e41 = uv_1;
        let _e42 = squareSize;
        let _e48 = squareSize;
        local_1 = ((floor((_e41 / _e42)) + vec2(0.5f)) * _e48);
    } else {
        let _e50 = uv_1;
        local_1 = _e50;
    }
    let _e52 = local_1;
    p_4 = _e52;
    let _e54 = p_4;
    let _e55 = glt_getFromColor(_e54);
    let _e56 = p_4;
    let _e57 = glt_getToColor(_e56);
    let _e58 = glt_progress;
    return mix(_e55, _e57, vec4(_e58));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
