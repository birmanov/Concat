// SPDX-License-Identifier: MIT
// Chessboard from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by lql; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_grid_num: f32 = 10f;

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
    var st: vec2<f32>;
    var idx: vec2<f32>;
    var grid: vec2<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var checker: f32;
    var mixFactor: f32;
    var local: f32;
    var local_1: f32;

    uv_1 = uv;
    let _e6 = uv_1;
    st = (_e6 * glt_grid_num);
    let _e9 = st;
    idx = floor(_e9);
    let _e12 = st;
    grid = fract(_e12);
    let _e15 = uv_1;
    let _e16 = glt_getFromColor(_e15);
    a = _e16;
    let _e18 = uv_1;
    let _e19 = glt_getToColor(_e18);
    b = _e19;
    let _e21 = idx;
    let _e23 = idx;
    let _e25 = (_e21.x + _e23.y);
    checker = (_e25 - (floor((_e25 / 2f)) * 2f));
    let _e33 = glt_progress;
    if (_e33 <= 0.5f) {
        {
            let _e36 = checker;
            if (_e36 > 0.5f) {
                let _e39 = grid;
                let _e41 = glt_progress;
                local = step(_e39.x, (_e41 * 2f));
            } else {
                local = 0f;
            }
            let _e47 = local;
            mixFactor = _e47;
        }
    } else {
        {
            let _e48 = checker;
            if (_e48 < 0.5f) {
                let _e51 = grid;
                let _e53 = glt_progress;
                local_1 = step(_e51.x, ((_e53 - 0.5f) * 2f));
            } else {
                local_1 = 1f;
            }
            let _e61 = local_1;
            mixFactor = _e61;
        }
    }
    let _e62 = a;
    let _e63 = b;
    let _e64 = mixFactor;
    return mix(_e62, _e63, vec4(_e64));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
