// SPDX-License-Identifier: MIT
// SimpleZoomOut from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Tianshuo; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_zoom_quickness: f32 = 0.8f;

const glt_fade: bool = true;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_zoom(uv: vec2<f32>, amount: f32) -> vec2<f32> {
    var uv_1: vec2<f32>;
    var amount_1: f32;

    uv_1 = uv;
    amount_1 = amount;
    let _e10 = uv_1;
    let _e15 = amount_1;
    return (vec2(0.5f) + ((_e10 - vec2(0.5f)) * (1f - _e15)));
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var nQuick: f32 = 0.8f;
    var local: f32;
    var local_1: f32;

    uv_3 = uv_2;
    let _e12 = uv_3;
    let _e13 = glt_getFromColor(_e12);
    let _e14 = uv_3;
    let _e17 = nQuick;
    let _e20 = glt_progress;
    let _e23 = glt_zoom(_e14, (1f - smoothstep((1f - _e17), 1f, _e20)));
    let _e24 = glt_getToColor(_e23);
    if glt_fade {
        let _e26 = nQuick;
        let _e29 = glt_progress;
        local_1 = smoothstep((1f - _e26), 1f, _e29);
    } else {
        let _e31 = glt_progress;
        let _e33 = nQuick;
        if (_e31 < (1f - _e33)) {
            local = 0f;
        } else {
            local = 1f;
        }
        let _e39 = local;
        local_1 = _e39;
    }
    let _e41 = local_1;
    return mix(_e13, _e24, vec4(_e41));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
