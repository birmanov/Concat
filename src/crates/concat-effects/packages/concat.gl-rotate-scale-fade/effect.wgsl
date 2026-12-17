// SPDX-License-Identifier: MIT
// RotateScaleFade from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Fernando Kuteken; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_center: vec2<f32> = vec2<f32>(0.5f, 0.5f);

const glt_rotations: f32 = 1f;

const glt_scale: f32 = 8f;

const glt_backColor: vec4<f32> = vec4<f32>(0.15f, 0.15f, 0.15f, 1f);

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
    var difference: vec2<f32>;
    var dir: vec2<f32>;
    var dist: f32;
    var angle: f32;
    var c: f32;
    var s: f32;
    var currentScale: f32;
    var rotatedDir: vec2<f32>;
    var rotatedUv: vec2<f32>;

    uv_1 = uv;
    let _e9 = uv_1;
    difference = (_e9 - glt_center);
    let _e12 = difference;
    dir = normalize(_e12);
    let _e15 = difference;
    dist = length(_e15);
    let _e23 = glt_progress;
    angle = (6.2831855f * _e23);
    let _e26 = angle;
    c = cos(_e26);
    let _e29 = angle;
    s = sin(_e29);
    let _e34 = glt_progress;
    currentScale = mix(glt_scale, 1f, (2f * abs((_e34 - 0.5f))));
    let _e41 = dir;
    let _e43 = c;
    let _e45 = dir;
    let _e47 = s;
    let _e50 = dir;
    let _e52 = s;
    let _e54 = dir;
    let _e56 = c;
    rotatedDir = vec2<f32>(((_e41.x * _e43) - (_e45.y * _e47)), ((_e50.x * _e52) + (_e54.y * _e56)));
    let _e61 = rotatedDir;
    let _e62 = dist;
    let _e64 = currentScale;
    rotatedUv = (glt_center + ((_e61 * _e62) / vec2(_e64)));
    let _e69 = rotatedUv;
    let _e73 = rotatedUv;
    let _e78 = rotatedUv;
    let _e83 = rotatedUv;
    if ((((_e69.x < 0f) || (_e73.x > 1f)) || (_e78.y < 0f)) || (_e83.y > 1f)) {
        return glt_backColor;
    }
    let _e88 = rotatedUv;
    let _e89 = glt_getFromColor(_e88);
    let _e90 = rotatedUv;
    let _e91 = glt_getToColor(_e90);
    let _e92 = glt_progress;
    return mix(_e89, _e91, vec4(_e92));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
