// SPDX-License-Identifier: MIT
// PlusWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_smoothness: f32 = 0.01f;

const glt_reverse: bool = false;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_boxDist(p_4: vec2<f32>, halfSize: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var halfSize_1: vec2<f32>;
    var d: vec2<f32>;

    p_5 = p_4;
    halfSize_1 = halfSize;
    let _e9 = p_5;
    let _e11 = halfSize_1;
    d = (abs(_e9) - _e11);
    let _e14 = d;
    let _e19 = d;
    let _e21 = d;
    return (length(max(_e14, vec2(0f))) + min(max(_e19.x, _e21.y), 0f));
}

fn glt_plus(q: vec2<f32>, t: f32, s: f32) -> f32 {
    var q_1: vec2<f32>;
    var t_1: f32;
    var s_1: f32;
    var frame: vec2<f32>;
    var k: f32;
    var halfWidth: vec2<f32>;
    var halfLength: f32;
    var d_1: f32;

    q_1 = q;
    t_1 = t;
    s_1 = s;
    let _e12 = glt_ratio;
    frame = vec2<f32>((0.5f * _e12), 0.5f);
    let _e17 = frame;
    let _e19 = frame;
    k = min(_e17.x, _e19.y);
    let _e23 = k;
    let _e24 = t_1;
    let _e26 = frame;
    let _e27 = k;
    let _e30 = t_1;
    let _e32 = t_1;
    halfWidth = (vec2((_e23 * _e24)) + (((_e26 - vec2(_e27)) * _e30) * _e32));
    let _e38 = frame;
    let _e40 = frame;
    let _e44 = t_1;
    halfLength = ((3f * max(_e38.x, _e40.y)) * _e44);
    let _e47 = q_1;
    let _e48 = halfLength;
    let _e49 = halfWidth;
    let _e52 = glt_boxDist(_e47, vec2<f32>(_e48, _e49.y));
    let _e53 = q_1;
    let _e54 = halfWidth;
    let _e56 = halfLength;
    let _e58 = glt_boxDist(_e53, vec2<f32>(_e54.x, _e56));
    d_1 = min(_e52, _e58);
    let _e63 = s_1;
    let _e64 = d_1;
    let _e65 = s_1;
    let _e67 = t_1;
    return (1f - smoothstep(0f, _e63, (_e64 + (_e65 * (1f - _e67)))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var q_2: vec2<f32>;
    var s_2: f32 = 0.01f;
    var local: f32;
    var m: f32;

    uv_1 = uv;
    let _e7 = uv_1;
    let _e11 = glt_ratio;
    q_2 = ((_e7 - vec2(0.5f)) * vec2<f32>(_e11, 1f));
    if glt_reverse {
        let _e21 = q_2;
        let _e23 = glt_progress;
        let _e25 = s_2;
        let _e26 = glt_plus(_e21, (1f - _e23), _e25);
        local = (1f - _e26);
    } else {
        let _e28 = q_2;
        let _e29 = glt_progress;
        let _e30 = s_2;
        let _e31 = glt_plus(_e28, _e29, _e30);
        local = _e31;
    }
    let _e33 = local;
    m = _e33;
    let _e35 = uv_1;
    let _e36 = glt_getFromColor(_e35);
    let _e37 = uv_1;
    let _e38 = glt_getToColor(_e37);
    let _e39 = m;
    return mix(_e36, _e38, vec4(_e39));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
