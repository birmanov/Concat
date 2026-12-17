// SPDX-License-Identifier: MIT
// SnakeBlockWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_grid: vec2<i32> = vec2<i32>(8i, 6i);

const glt_vertical: bool = false;

const glt_smoothness: f32 = 0.5f;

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
    var a: vec4<f32>;
    var b: vec4<f32>;
    var g: vec2<f32> = vec2<f32>(8f, 6f);
    var cell: vec2<f32>;
    var local: f32;
    var lines: f32;
    var local_1: f32;
    var len: f32;
    var local_2: f32;
    var line: f32;
    var local_3: f32;
    var pos: f32;
    var order: f32;
    var n: f32;
    var w: f32 = 0.5f;
    var m: f32;
    var c: vec4<f32>;
    var local_4: vec4<f32>;

    uv_1 = uv;
    let _e8 = uv_1;
    let _e9 = glt_getFromColor(_e8);
    a = _e9;
    let _e11 = uv_1;
    let _e12 = glt_getToColor(_e11);
    b = _e12;
    let _e28 = uv_1;
    let _e31 = uv_1;
    let _e35 = g;
    let _e38 = g;
    cell = min(floor((vec2<f32>(_e28.x, (1f - _e31.y)) * _e35)), (_e38 - vec2(1f)));
    if glt_vertical {
        let _e44 = g;
        local = _e44.x;
    } else {
        let _e46 = g;
        local = _e46.y;
    }
    let _e49 = local;
    lines = _e49;
    if glt_vertical {
        let _e51 = g;
        local_1 = _e51.y;
    } else {
        let _e53 = g;
        local_1 = _e53.x;
    }
    let _e56 = local_1;
    len = _e56;
    if glt_vertical {
        let _e58 = cell;
        local_2 = _e58.x;
    } else {
        let _e60 = cell;
        local_2 = _e60.y;
    }
    let _e63 = local_2;
    line = _e63;
    if glt_vertical {
        let _e65 = cell;
        local_3 = _e65.y;
    } else {
        let _e67 = cell;
        local_3 = _e67.x;
    }
    let _e70 = local_3;
    pos = _e70;
    let _e72 = line;
    if ((_e72 - (floor((_e72 / 2f)) * 2f)) > 0.5f) {
        let _e80 = len;
        let _e83 = pos;
        pos = ((_e80 - 1f) - _e83);
    }
    let _e85 = line;
    let _e86 = len;
    let _e88 = pos;
    order = ((_e85 * _e86) + _e88);
    let _e91 = lines;
    let _e92 = len;
    n = (_e91 * _e92);
    let _e99 = glt_progress;
    let _e100 = n;
    let _e103 = w;
    let _e106 = order;
    let _e108 = w;
    m = clamp((((_e99 * ((_e100 - 1f) + _e103)) - _e106) / _e108), 0f, 1f);
    let _e114 = a;
    let _e116 = a;
    let _e118 = (_e114.xyz * _e116.w);
    let _e119 = a;
    let _e125 = b;
    let _e127 = b;
    let _e129 = (_e125.xyz * _e127.w);
    let _e130 = b;
    let _e136 = m;
    c = mix(vec4<f32>(_e118.x, _e118.y, _e118.z, _e119.w), vec4<f32>(_e129.x, _e129.y, _e129.z, _e130.w), vec4(_e136));
    let _e140 = c;
    if (_e140.w > 0f) {
        let _e144 = c;
        let _e146 = c;
        let _e149 = (_e144.xyz / vec3(_e146.w));
        let _e150 = c;
        local_4 = vec4<f32>(_e149.x, _e149.y, _e149.z, _e150.w);
    } else {
        local_4 = vec4(0f);
    }
    let _e159 = local_4;
    return _e159;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
