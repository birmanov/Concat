// SPDX-License-Identifier: MIT
// ProgressiveLoad from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_blocks: i32 = 18i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_luma(c: vec3<f32>) -> f32 {
    var c_1: vec3<f32>;

    c_1 = c;
    let _e6 = c_1;
    return dot(_e6, vec3<f32>(0.299f, 0.587f, 0.114f));
}

fn glt_decoded(row: f32, rows: f32, start: f32, dur: f32) -> f32 {
    var row_1: f32;
    var rows_1: f32;
    var start_1: f32;
    var dur_1: f32;

    row_1 = row;
    rows_1 = rows;
    start_1 = start;
    dur_1 = dur;
    let _e12 = row_1;
    let _e15 = glt_progress;
    let _e16 = start_1;
    let _e18 = dur_1;
    let _e23 = rows_1;
    return step((_e12 + 1f), floor((clamp(((_e15 - _e16) / _e18), 0f, 1f) * (_e23 + 0.999f))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var rows_2: f32 = 18f;
    var grid: vec2<f32>;
    var bs: vec2<f32>;
    var cell: vec2<f32>;
    var org: vec2<f32>;
    var f: vec2<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var c_2: vec4<f32>;
    var d: vec4<f32>;
    var dc: vec4<f32>;
    var w: vec2<f32>;
    var lo: vec4<f32>;
    var s0_: f32;
    var s1_: f32;
    var s2_: f32;
    var s3_: f32;
    var col: vec4<f32>;

    uv_1 = uv;
    let _e11 = rows_2;
    let _e12 = glt_ratio;
    let _e19 = rows_2;
    grid = vec2<f32>(max(floor(((_e11 * _e12) + 0.5f)), 1f), _e19);
    let _e23 = grid;
    bs = (vec2(1f) / _e23);
    let _e27 = uv_1;
    let _e30 = uv_1;
    let _e34 = grid;
    let _e37 = grid;
    cell = min(floor((vec2<f32>(_e27.x, (1f - _e30.y)) * _e34)), (_e37 - vec2(1f)));
    let _e43 = cell;
    let _e45 = bs;
    let _e49 = cell;
    let _e53 = bs;
    org = vec2<f32>((_e43.x * _e45.x), (1f - ((_e49.y + 1f) * _e53.y)));
    let _e59 = uv_1;
    let _e60 = org;
    let _e62 = bs;
    f = ((_e59 - _e60) / _e62);
    let _e65 = org;
    let _e66 = bs;
    let _e72 = glt_getToColor((_e65 + (_e66 * vec2<f32>(0.25f, 0.25f))));
    a = _e72;
    let _e74 = org;
    let _e75 = bs;
    let _e81 = glt_getToColor((_e74 + (_e75 * vec2<f32>(0.75f, 0.25f))));
    b = _e81;
    let _e83 = org;
    let _e84 = bs;
    let _e90 = glt_getToColor((_e83 + (_e84 * vec2<f32>(0.25f, 0.75f))));
    c_2 = _e90;
    let _e92 = org;
    let _e93 = bs;
    let _e99 = glt_getToColor((_e92 + (_e93 * vec2<f32>(0.75f, 0.75f))));
    d = _e99;
    let _e102 = a;
    let _e103 = b;
    let _e105 = c_2;
    let _e107 = d;
    dc = (0.25f * (((_e102 + _e103) + _e105) + _e107));
    let _e111 = f;
    w = clamp(((_e111 * 2f) - vec2(0.5f)), vec2(-0.5f), vec2(1.5f));
    let _e124 = a;
    let _e125 = b;
    let _e126 = w;
    let _e130 = c_2;
    let _e131 = d;
    let _e132 = w;
    let _e136 = w;
    lo = clamp(mix(mix(_e124, _e125, vec4(_e126.x)), mix(_e130, _e131, vec4(_e132.x)), vec4(_e136.y)), vec4(0f), vec4(1f));
    let _e146 = cell;
    let _e148 = rows_2;
    let _e151 = glt_decoded(_e146.y, _e148, 0.02f, 0.32f);
    s0_ = _e151;
    let _e153 = cell;
    let _e155 = rows_2;
    let _e158 = glt_decoded(_e153.y, _e155, 0.34f, 0.2f);
    s1_ = _e158;
    let _e160 = cell;
    let _e162 = rows_2;
    let _e165 = glt_decoded(_e160.y, _e162, 0.54f, 0.2f);
    s2_ = _e165;
    let _e167 = cell;
    let _e169 = rows_2;
    let _e172 = glt_decoded(_e167.y, _e169, 0.74f, 0.24f);
    s3_ = _e172;
    let _e174 = uv_1;
    let _e175 = glt_getFromColor(_e174);
    col = _e175;
    let _e177 = col;
    let _e178 = dc;
    let _e180 = glt_luma(_e178.xyz);
    let _e181 = vec3(_e180);
    let _e182 = dc;
    let _e188 = s0_;
    col = mix(_e177, vec4<f32>(_e181.x, _e181.y, _e181.z, _e182.w), vec4(_e188));
    let _e191 = col;
    let _e192 = dc;
    let _e193 = s1_;
    col = mix(_e191, _e192, vec4(_e193));
    let _e196 = col;
    let _e197 = lo;
    let _e198 = s2_;
    col = mix(_e196, _e197, vec4(_e198));
    let _e201 = col;
    let _e202 = uv_1;
    let _e203 = glt_getToColor(_e202);
    let _e204 = s3_;
    return mix(_e201, _e203, vec4(_e204));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
