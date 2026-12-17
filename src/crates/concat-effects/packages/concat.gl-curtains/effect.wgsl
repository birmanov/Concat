// SPDX-License-Identifier: MIT
// Curtains from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_folds: f32 = 7f;

const glt_shading: f32 = 0.7f;

const glt_bunch: f32 = 0.12f;

const glt_sway: f32 = 0.4f;

const glt_PI: f32 = 3.1415927f;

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
    var lag: f32;
    var p_4: f32;
    var open: f32;
    var edge: f32;
    var w: f32;
    var x: f32;
    var to: vec4<f32>;
    var shadow: f32;
    var t: f32;
    var n: f32;
    var a: f32;
    var f: f32;
    var gather: f32;
    var s: f32;
    var local: f32;
    var c: vec4<f32>;
    var local_1: f32;
    var slope: f32;
    var diffuse: f32;
    var crease: f32;
    var light: f32;

    uv_1 = uv;
    let _e11 = uv_1;
    lag = (glt_sway * (1f - _e11.y));
    let _e16 = glt_progress;
    let _e18 = lag;
    let _e20 = glt_progress;
    p_4 = (_e16 * (1f - (_e18 * (1f - _e20))));
    let _e26 = p_4;
    let _e27 = p_4;
    let _e28 = p_4;
    let _e32 = p_4;
    open = mix(_e26, ((_e27 * _e28) * (3f - (2f * _e32))), 0.75f);
    let _e41 = open;
    let _e43 = open;
    edge = ((-0.12f * _e41) * _e43);
    let _e47 = open;
    w = mix(0.5f, glt_bunch, _e47);
    let _e50 = uv_1;
    let _e53 = uv_1;
    let _e57 = edge;
    x = (min(_e50.x, (1f - _e53.x)) - _e57);
    let _e60 = x;
    let _e61 = w;
    if (_e60 >= _e61) {
        {
            let _e63 = uv_1;
            let _e64 = glt_getToColor(_e63);
            to = _e64;
            let _e67 = w;
            let _e68 = x;
            let _e74 = edge;
            let _e75 = w;
            shadow = ((0.4f * exp(((_e67 - _e68) * 25f))) * clamp(((_e74 + _e75) * 20f), 0f, 1f));
            let _e84 = to;
            let _e87 = shadow;
            let _e88 = open;
            let _e91 = (_e84.xyz * (1f - (_e87 * _e88)));
            let _e92 = to;
            return vec4<f32>(_e91.x, _e91.y, _e91.z, _e92.w);
        }
    }
    let _e98 = x;
    let _e99 = w;
    t = (_e98 / _e99);
    let _e103 = glt_ratio;
    n = max(1f, floor(((glt_folds * min(_e103, 1f)) + 0.5f)));
    let _e115 = n;
    let _e117 = t;
    a = ((6.2831855f * _e115) * _e117);
    let _e122 = open;
    let _e125 = open;
    let _e129 = open;
    f = (1f - (((1f - _e122) * (1f - _e125)) * (1f - _e129)));
    let _e135 = f;
    gather = (0.92f * _e135);
    let _e139 = t;
    let _e140 = gather;
    let _e141 = a;
    let _e147 = n;
    s = (0.5f * (_e139 + ((_e140 * sin(_e141)) / (6.2831855f * _e147))));
    let _e153 = uv_1;
    if (_e153.x < 0.5f) {
        let _e157 = s;
        local = _e157;
    } else {
        let _e159 = s;
        local = (1f - _e159);
    }
    let _e162 = local;
    let _e163 = uv_1;
    let _e166 = glt_getFromColor(vec2<f32>(_e162, _e163.y));
    c = _e166;
    let _e169 = gather;
    let _e171 = a;
    let _e174 = uv_1;
    if (_e174.x < 0.5f) {
        local_1 = 1f;
    } else {
        local_1 = -1f;
    }
    let _e182 = local_1;
    slope = (((3f * _e169) * cos(_e171)) * _e182);
    let _e187 = slope;
    let _e192 = slope;
    let _e193 = slope;
    diffuse = ((1f + (0.5f * _e187)) / sqrt((1.25f * (1f + (_e192 * _e193)))));
    let _e202 = a;
    crease = (0.5f + (0.5f * sin(_e202)));
    let _e208 = diffuse;
    let _e211 = crease;
    let _e213 = crease;
    let _e217 = f;
    light = mix(1f, (_e208 * (1f - ((0.6f * _e211) * _e213))), (glt_shading * _e217));
    let _e221 = c;
    let _e223 = light;
    let _e224 = (_e221.xyz * _e223);
    let _e225 = c;
    return vec4<f32>(_e224.x, _e224.y, _e224.z, _e225.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
