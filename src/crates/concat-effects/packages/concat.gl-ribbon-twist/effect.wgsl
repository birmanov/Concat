// SPDX-License-Identifier: MIT
// RibbonTwist from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_spread: f32 = 0.8f;

const glt_perspective: f32 = 0.4f;

const glt_shading: f32 = 0.6f;

const glt_vertical: bool = false;

const glt_backColor: vec4<f32> = vec4<f32>(0f, 0f, 0f, 1f);

const glt_PI: f32 = 3.1415927f;

const glt_EDGE: f32 = 0.002f;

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
    var local: vec2<f32>;
    var q: vec2<f32>;
    var local_1: f32;
    var halfSize: f32;
    var t: f32;
    var front: bool;
    var local_2: f32;
    var angle: f32;
    var c: f32;
    var s: f32;
    var w: f32;
    var den: f32;
    var v: f32;
    var edge: f32;
    var top: f32;
    var bottom: f32;
    var cover: f32;
    var p_4: vec2<f32>;
    var local_3: vec2<f32>;
    var local_4: vec4<f32>;
    var img: vec4<f32>;
    var lambert: f32;
    var color: vec4<f32>;

    uv_1 = uv;
    if glt_vertical {
        let _e13 = uv_1;
        let _e16 = uv_1;
        local = vec2<f32>((1f - _e13.y), _e16.x);
    } else {
        let _e19 = uv_1;
        local = _e19;
    }
    let _e21 = local;
    q = _e21;
    if glt_vertical {
        let _e24 = glt_ratio;
        local_1 = (0.5f * _e24);
    } else {
        local_1 = 0.5f;
    }
    let _e28 = local_1;
    halfSize = _e28;
    let _e32 = glt_progress;
    let _e37 = q;
    t = smoothstep(0f, 1f, (((_e32 * 1.8f) - _e37.x) / glt_spread));
    let _e43 = t;
    front = (_e43 < 0.5f);
    let _e47 = front;
    if _e47 {
        let _e48 = t;
        local_2 = _e48;
    } else {
        let _e49 = t;
        local_2 = (_e49 - 1f);
    }
    let _e53 = local_2;
    angle = (glt_PI * _e53);
    let _e56 = angle;
    c = cos(_e56);
    let _e59 = angle;
    s = sin(_e59);
    let _e63 = q;
    w = ((2f * _e63.y) - 1f);
    let _e69 = c;
    let _e70 = w;
    let _e72 = s;
    den = (_e69 + ((glt_perspective * _e70) * _e72));
    let _e76 = den;
    if (_e76 <= 0f) {
        return glt_backColor;
    }
    let _e79 = w;
    let _e80 = den;
    v = (_e79 / _e80);
    let _e83 = v;
    if (abs(_e83) >= 1f) {
        return glt_backColor;
    }
    let _e89 = s;
    edge = max((glt_EDGE * min(1f, (20f * abs(_e89)))), 0.0001f);
    let _e97 = c;
    let _e99 = s;
    top = (_e97 / (1f - (glt_perspective * _e99)));
    let _e104 = c;
    let _e107 = s;
    bottom = (-(_e104) / (1f + (glt_perspective * _e107)));
    let _e112 = top;
    let _e113 = w;
    let _e115 = w;
    let _e116 = bottom;
    let _e119 = halfSize;
    let _e121 = edge;
    cover = clamp(((min((_e112 - _e113), (_e115 - _e116)) * _e119) / _e121), 0f, 1f);
    let _e127 = q;
    let _e131 = v;
    p_4 = vec2<f32>(_e127.x, (0.5f + (0.5f * _e131)));
    if glt_vertical {
        let _e136 = p_4;
        let _e139 = p_4;
        local_3 = vec2<f32>(_e136.y, (1f - _e139.x));
    } else {
        let _e143 = p_4;
        local_3 = _e143;
    }
    let _e145 = local_3;
    p_4 = _e145;
    let _e146 = front;
    if _e146 {
        let _e147 = p_4;
        let _e148 = glt_getFromColor(_e147);
        local_4 = _e148;
    } else {
        let _e149 = p_4;
        let _e150 = glt_getToColor(_e149);
        local_4 = _e150;
    }
    let _e152 = local_4;
    img = _e152;
    let _e154 = c;
    let _e156 = s;
    lambert = clamp((_e154 - (0.25f * _e156)), 0f, 1f);
    let _e163 = img;
    let _e169 = lambert;
    let _e171 = (_e163.xyz * mix(0.39999998f, 1f, _e169));
    let _e172 = img;
    color = vec4<f32>(_e171.x, _e171.y, _e171.z, _e172.w);
    let _e179 = color;
    let _e180 = cover;
    return mix(glt_backColor, _e179, vec4(_e180));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
