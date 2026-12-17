// SPDX-License-Identifier: MIT
// CircleIris from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Fernando Kuteken; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_center: vec2<f32> = vec2<f32>(0.5f, 0.5f);

const glt_backColor: vec4<f32> = vec4<f32>(0.1f, 0.1f, 0.1f, 1f);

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
    var distance_: f32;
    var radius: f32;

    uv_1 = uv;
    let _e7 = uv_1;
    distance_ = length((_e7 - glt_center));
    let _e13 = glt_progress;
    radius = (2.828427f * abs((_e13 - 0.5f)));
    let _e19 = distance_;
    let _e20 = radius;
    if (_e19 > _e20) {
        {
            return glt_backColor;
        }
    } else {
        {
            let _e22 = glt_progress;
            if (_e22 < 0.5f) {
                let _e25 = uv_1;
                let _e26 = glt_getFromColor(_e25);
                return _e26;
            } else {
                let _e27 = uv_1;
                let _e28 = glt_getToColor(_e27);
                return _e28;
            }
        }
    }
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
