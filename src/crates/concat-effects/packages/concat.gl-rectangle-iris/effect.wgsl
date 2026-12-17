// SPDX-License-Identifier: MIT
// RectangleIris from gl-transitions (https://github.com/gl-transitions/gl-transitions),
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

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var s: f32;
    var q: vec2<f32>;
    var bl: vec2<f32>;
    var tr: vec2<f32>;
    var dist: f32;
    var local: vec4<f32>;

    uv_1 = uv;
    let _e7 = glt_progress;
    s = pow((2f * abs((_e7 - 0.5f))), 3f);
    let _e15 = uv_1;
    q = (_e15.xy / vec2(1f));
    let _e24 = glt_progress;
    let _e31 = q;
    bl = step(vec2((1f - (2f * abs((_e24 - 0.5f))))), (_e31 + vec2(0.25f)));
    let _e39 = glt_progress;
    let _e47 = q;
    tr = step(vec2((1f - (2f * abs((_e39 - 0.5f))))), (vec2(1.25f) - _e47));
    let _e53 = bl;
    let _e55 = bl;
    let _e58 = tr;
    let _e61 = tr;
    dist = length((1f - (((_e53.x * _e55.y) * _e58.x) * _e61.y)));
    let _e67 = glt_progress;
    if (_e67 < 0.5f) {
        let _e70 = uv_1;
        let _e71 = glt_getFromColor(_e70);
        local = _e71;
    } else {
        let _e72 = uv_1;
        let _e73 = glt_getToColor(_e72);
        local = _e73;
    }
    let _e75 = local;
    let _e76 = s;
    let _e77 = dist;
    return mix(_e75, glt_bgcolor, vec4(step(_e76, _e77)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
