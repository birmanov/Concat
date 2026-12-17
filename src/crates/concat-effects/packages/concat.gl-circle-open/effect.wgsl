// SPDX-License-Identifier: MIT
// CircleOpen from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_smoothness: f32 = 0.3f;

const glt_opening: bool = true;

const glt_center: vec2<f32> = vec2<f32>(0.5f, 0.5f);

const glt_SQRT_2_: f32 = 1.4142135f;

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
    var local: f32;
    var x: f32;
    var m: f32;
    var local_1: f32;

    uv_1 = uv;
    if glt_opening {
        let _e9 = glt_progress;
        local = _e9;
    } else {
        let _e11 = glt_progress;
        local = (1f - _e11);
    }
    let _e14 = local;
    x = _e14;
    let _e19 = uv_1;
    let _e22 = x;
    m = smoothstep(-0.3f, 0f, ((glt_SQRT_2_ * distance(glt_center, _e19)) - (_e22 * 1.3f)));
    let _e30 = uv_1;
    let _e31 = glt_getFromColor(_e30);
    let _e32 = uv_1;
    let _e33 = glt_getToColor(_e32);
    if glt_opening {
        let _e35 = m;
        local_1 = (1f - _e35);
    } else {
        let _e37 = m;
        local_1 = _e37;
    }
    let _e39 = local_1;
    return mix(_e31, _e33, vec4(_e39));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
