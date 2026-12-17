// SPDX-License-Identifier: MIT
// Tinsel from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_strands: f32 = 90f;

const glt_sway: f32 = 0.5f;

const glt_glintColor: vec4<f32> = vec4<f32>(1f, 0.95f, 0.85f, 1f);

const glt_PI: f32 = 3.1415927f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash12_(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e9 = p_5;
    p3_ = fract((vec3<f32>(_e9.xyx) * 0.1031f));
    let _e16 = p3_;
    let _e17 = p3_;
    let _e18 = p3_;
    p3_ = (_e16 + vec3(dot(_e17, (_e18.yzx + vec3(33.33f)))));
    let _e26 = p3_;
    let _e28 = p3_;
    let _e31 = p3_;
    return fract(((_e26.x + _e28.y) * _e31.z));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var env: f32;
    var drop: f32;
    var swing: f32;
    var x: f32;
    var n: f32 = glt_strands;
    var i: f32;
    var u: f32;
    var h: f32;
    var t: f32;
    var c: f32;
    var w: f32;
    var px: f32;
    var face: f32;
    var suv: vec2<f32>;
    var local: vec4<f32>;
    var col: vec4<f32>;
    var s2_: f32;
    var crinkle: f32;
    var shade: f32;
    var glint: f32;
    var behind: vec4<f32>;

    uv_1 = uv;
    let _e9 = glt_progress;
    env = sin((glt_PI * _e9));
    let _e14 = uv_1;
    drop = (1f - _e14.y);
    let _e21 = env;
    let _e23 = drop;
    let _e25 = drop;
    let _e27 = uv_1;
    let _e31 = glt_progress;
    let _e35 = uv_1;
    swing = ((((0.02f * _e21) * _e23) * _e25) * sin((((_e27.x * 9f) - (_e31 * 14f)) + (_e35.y * 2f))));
    let _e43 = uv_1;
    let _e45 = swing;
    let _e46 = glt_ratio;
    x = (_e43.x + (_e45 / _e46));
    let _e51 = x;
    let _e52 = n;
    i = floor((_e51 * _e52));
    let _e56 = x;
    let _e57 = n;
    u = (fract((_e56 * _e57)) - 0.5f);
    let _e63 = i;
    let _e66 = glt_hash12_(vec2<f32>(_e63, 3f));
    h = _e66;
    let _e68 = glt_progress;
    let _e70 = h;
    let _e74 = uv_1;
    t = clamp((((_e68 - (0.3f * _e70)) - (0.3f * _e74.y)) / 0.38f), 0f, 1f);
    let _e86 = t;
    c = (1f - (2f * _e86));
    let _e90 = c;
    w = max(abs(_e90), 0.02f);
    let _e96 = n;
    let _e98 = glt_ratio;
    px = ((1.2f * _e96) / (_e98 * 900f));
    let _e104 = w;
    let _e106 = u;
    let _e109 = px;
    face = clamp(((((0.5f * _e104) - abs(_e106)) / _e109) + 1f), 0f, 1f);
    let _e117 = i;
    let _e120 = u;
    let _e121 = w;
    let _e124 = n;
    let _e126 = swing;
    let _e127 = glt_ratio;
    let _e130 = uv_1;
    suv = vec2<f32>(((((_e117 + 0.5f) + (_e120 / _e121)) / _e124) - (_e126 / _e127)), _e130.y);
    let _e137 = suv;
    suv.x = (1f - abs((1f - (_e137.x - (floor((_e137.x / 2f)) * 2f)))));
    let _e147 = c;
    if (_e147 > 0f) {
        let _e150 = suv;
        let _e151 = glt_getFromColor(_e150);
        local = _e151;
    } else {
        let _e152 = suv;
        let _e153 = glt_getToColor(_e152);
        local = _e153;
    }
    let _e155 = local;
    col = _e155;
    let _e158 = c;
    let _e159 = c;
    s2_ = (1f - (_e158 * _e159));
    let _e163 = i;
    let _e164 = uv_1;
    let _e168 = h;
    let _e174 = glt_hash12_(vec2<f32>(_e163, floor(((_e164.y * 90f) + (_e168 * 40f)))));
    crinkle = _e174;
    let _e178 = s2_;
    let _e181 = c;
    let _e187 = s2_;
    let _e189 = crinkle;
    shade = ((1f - ((0.45f * _e178) * (1f - abs(_e181)))) + ((0.25f * _e187) * (_e189 - 0.5f)));
    let _e195 = s2_;
    let _e196 = crinkle;
    let _e205 = u;
    let _e207 = w;
    glint = (((_e195 * pow(_e196, 12f)) * 2.5f) * (1f - smoothstep(0f, 0.3f, ((abs(_e205) / _e207) - 0.2f))));
    let _e215 = col;
    let _e217 = col;
    let _e219 = shade;
    let _e221 = glint;
    let _e235 = ((_e217.xyz * _e219) + ((_e221 * vec3<f32>(1f, 0.95f, 0.85f)) * 1f));
    col.x = _e235.x;
    col.y = _e235.y;
    col.z = _e235.z;
    let _e242 = uv_1;
    let _e243 = glt_getFromColor(_e242);
    let _e244 = uv_1;
    let _e245 = glt_getToColor(_e244);
    let _e248 = glt_progress;
    behind = mix(_e243, _e245, vec4(smoothstep(0.35f, 0.65f, _e248)));
    let _e253 = behind;
    let _e255 = behind;
    let _e258 = (_e255.xyz * 0.3f);
    behind.x = _e258.x;
    behind.y = _e258.y;
    behind.z = _e258.z;
    let _e265 = behind;
    let _e266 = col;
    let _e267 = face;
    return mix(_e265, _e266, vec4(_e267));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
