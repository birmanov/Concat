// SPDX-License-Identifier: MIT
// RectangleCover from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by martiniti; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_bgcolor: vec4<f32> = vec4<f32>(0f, 0f, 0f, 1f);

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
    var s: f32;
    var sq: vec2<f32>;
    var bl: vec2<f32>;
    var dist: f32;
    var tr: vec2<f32>;
    var local: vec4<f32>;

    p_5 = p_4;
    let _e7 = glt_progress;
    s = pow((2f * abs((_e7 - 0.5f))), 3f);
    let _e15 = p_5;
    sq = (_e15.xy / vec2(1f));
    let _e24 = glt_progress;
    let _e29 = sq;
    bl = step(vec2(abs((1f - (2f * _e24)))), (_e29 + vec2(0.25f)));
    let _e35 = bl;
    let _e37 = bl;
    dist = (_e35.x * _e37.y);
    let _e43 = glt_progress;
    let _e49 = sq;
    tr = step(vec2(abs((1f - (2f * _e43)))), (vec2(1.25f) - _e49));
    let _e54 = dist;
    let _e56 = tr;
    let _e59 = tr;
    dist = (_e54 * ((1f * _e56.x) * _e59.y));
    let _e63 = glt_progress;
    if (_e63 < 0.5f) {
        let _e66 = p_5;
        let _e67 = glt_getFromColor(_e66);
        local = _e67;
    } else {
        let _e68 = p_5;
        let _e69 = glt_getToColor(_e68);
        local = _e69;
    }
    let _e71 = local;
    let _e72 = s;
    let _e73 = dist;
    return mix(_e71, glt_bgcolor, vec4(step(_e72, _e73)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
