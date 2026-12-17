// SPDX-License-Identifier: MIT
// SplitSlideInHorizontal from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by OllyOllyOlly; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_reverse: bool = false;

const glt_boundMin: vec2<f32> = vec2<f32>(0f, 0f);

const glt_boundMax: vec2<f32> = vec2<f32>(1f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_inBounds(p_4: vec2<f32>) -> bool {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e8 = p_5;
    let _e11 = p_5;
    return (all((glt_boundMin < _e8)) && all((_e11 < glt_boundMax)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var local: f32;
    var modifier: f32;
    var local_1: vec2<f32>;
    var toP: vec2<f32>;
    var fromP: vec2<f32>;
    var local_2: vec4<f32>;

    uv_1 = uv;
    if glt_reverse {
        local = -1f;
    } else {
        local = 1f;
    }
    let _e12 = local;
    modifier = _e12;
    let _e14 = uv_1;
    if (_e14.y > 0.5f) {
        let _e18 = uv_1;
        let _e20 = glt_progress;
        let _e21 = modifier;
        let _e24 = modifier;
        let _e26 = uv_1;
        local_1 = vec2<f32>(((_e18.x - (_e20 * _e21)) + _e24), _e26.y);
    } else {
        let _e29 = uv_1;
        let _e31 = glt_progress;
        let _e32 = modifier;
        let _e35 = modifier;
        let _e37 = uv_1;
        local_1 = vec2<f32>(((_e29.x + (_e31 * _e32)) - _e35), _e37.y);
    }
    let _e41 = local_1;
    toP = _e41;
    let _e43 = uv_1;
    fromP = _e43;
    let _e45 = toP;
    let _e46 = glt_inBounds(_e45);
    if _e46 {
        let _e47 = toP;
        let _e48 = glt_getToColor(_e47);
        local_2 = _e48;
    } else {
        let _e49 = fromP;
        let _e50 = glt_getFromColor(_e49);
        local_2 = _e50;
    }
    let _e52 = local_2;
    return _e52;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
