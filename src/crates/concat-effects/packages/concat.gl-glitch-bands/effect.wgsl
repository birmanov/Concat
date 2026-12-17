// SPDX-License-Identifier: MIT
// GlitchBands from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Yoni Maltsman @friendlyspinach; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_ampx: f32 = 1f;

const glt_ampy: f32 = 1f;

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
    var from_: vec4<f32>;
    var to: vec4<f32>;
    var r: f32;
    var g: f32;
    var b: f32;
    var sphere: f32;
    var spiralX: f32;
    var spiralY: f32;
    var st: vec2<f32>;
    var diff: vec2<f32>;

    uv_1 = uv;
    let _e7 = uv_1;
    let _e8 = glt_getFromColor(_e7);
    from_ = _e8;
    let _e10 = uv_1;
    let _e11 = glt_getToColor(_e10);
    to = _e11;
    let _e13 = from_;
    r = _e13.x;
    let _e16 = from_;
    g = _e16.y;
    let _e19 = from_;
    b = _e19.z;
    let _e22 = r;
    let _e23 = r;
    let _e25 = g;
    let _e26 = g;
    let _e29 = b;
    let _e30 = b;
    sphere = ((((_e22 * _e23) + (_e25 * _e26)) + (_e29 * _e30)) - 1f);
    let _e36 = sphere;
    let _e37 = uv_1;
    let _e39 = glt_progress;
    spiralX = cos((_e36 - (_e37.x / (_e39 + 0.01f))));
    let _e46 = sphere;
    let _e47 = uv_1;
    let _e49 = glt_progress;
    spiralY = sin((_e46 - (_e47.y / (_e49 + 0.01f))));
    let _e56 = uv_1;
    st = _e56;
    let _e59 = st;
    let _e62 = spiralX;
    st.x = fract(((glt_ampx * _e59.x) * _e62));
    let _e66 = st;
    let _e69 = spiralY;
    st.y = fract(((glt_ampy * _e66.y) * _e69));
    let _e72 = uv_1;
    let _e73 = st;
    diff = (_e72 - _e73);
    let _e76 = uv_1;
    let _e77 = glt_progress;
    let _e78 = diff;
    let _e81 = glt_getFromColor((_e76 + (_e77 * _e78)));
    from_ = _e81;
    let _e82 = from_;
    let _e83 = to;
    let _e84 = glt_progress;
    return mix(_e82, _e83, vec4(_e84));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
