// SPDX-License-Identifier: MIT
// SplitSlideInOutHorizontal from gl-transitions (https://github.com/gl-transitions/gl-transitions),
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
    var local_1: f32;
    var modifier: f32;
    var fromP: vec2<f32>;
    var toP: vec2<f32>;
    var local_2: vec4<f32>;

    uv_1 = uv;
    let _e8 = uv_1;
    if (_e8.y > 0.5f) {
        local = 1f;
    } else {
        local = -1f;
    }
    let _e16 = local;
    if glt_reverse {
        local_1 = -1f;
    } else {
        local_1 = 1f;
    }
    let _e21 = local_1;
    modifier = (_e16 * _e21);
    let _e24 = uv_1;
    let _e26 = glt_progress;
    let _e27 = modifier;
    let _e30 = uv_1;
    fromP = vec2<f32>((_e24.x + (_e26 * _e27)), _e30.y);
    let _e34 = uv_1;
    let _e36 = glt_progress;
    let _e37 = modifier;
    let _e40 = modifier;
    let _e42 = uv_1;
    toP = vec2<f32>(((_e34.x + (_e36 * _e37)) - _e40), _e42.y);
    let _e46 = fromP;
    let _e47 = glt_inBounds(_e46);
    if _e47 {
        let _e48 = fromP;
        let _e49 = glt_getFromColor(_e48);
        local_2 = _e49;
    } else {
        let _e50 = toP;
        let _e51 = glt_getToColor(_e50);
        local_2 = _e51;
    }
    let _e53 = local_2;
    return _e53;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
