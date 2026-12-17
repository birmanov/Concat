// SPDX-License-Identifier: MIT
// CardStunt from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_columns: f32 = 40f;

const glt_sloppiness: f32 = 0.5f;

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
    let _e8 = p_5;
    p3_ = fract((vec3<f32>(_e8.xyx) * 0.1031f));
    let _e15 = p3_;
    let _e16 = p3_;
    let _e17 = p3_;
    p3_ = (_e15 + vec3(dot(_e16, (_e17.yzx + vec3(33.33f)))));
    let _e25 = p3_;
    let _e27 = p3_;
    let _e30 = p3_;
    return fract(((_e25.x + _e27.y) * _e30.z));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var grid: vec2<f32>;
    var cell: vec2<f32>;
    var f: vec2<f32>;
    var center: vec2<f32>;
    var h: f32;
    var h2_: f32;
    var mosaic: f32;
    var along: f32;
    var tFlip: f32;
    var angle: f32;
    var wv: f32;
    var crest: f32;
    var tilt: f32;
    var lift: f32;
    var g: vec2<f32>;
    var c: f32;
    var edge: f32;
    var sy: f32;
    var local: vec2<f32>;
    var px: f32;
    var card: f32;
    var back: bool;
    var faceFrom: vec4<f32>;
    var faceTo: vec4<f32>;
    var local_1: vec4<f32>;
    var face: vec4<f32>;
    var shade: f32;
    var stands: vec4<f32>;

    uv_1 = uv;
    let _e8 = glt_ratio;
    grid = vec2<f32>(glt_columns, floor(((glt_columns / _e8) + 0.5f)));
    let _e15 = uv_1;
    let _e16 = grid;
    cell = floor((_e15 * _e16));
    let _e20 = uv_1;
    let _e21 = grid;
    f = (fract((_e20 * _e21)) - vec2(0.5f));
    let _e28 = cell;
    let _e32 = grid;
    center = ((_e28 + vec2(0.5f)) / _e32);
    let _e35 = cell;
    let _e39 = glt_hash12_((_e35 + vec2(7f)));
    h = _e39;
    let _e41 = cell;
    let _e46 = glt_hash12_((_e41 + vec2<f32>(41f, 17f)));
    h2_ = _e46;
    let _e50 = glt_progress;
    let _e55 = glt_progress;
    mosaic = (smoothstep(0f, 0.2f, _e50) * (1f - smoothstep(0.8f, 1f, _e55)));
    let _e60 = cell;
    let _e63 = cell;
    let _e67 = grid;
    let _e70 = grid;
    along = ((_e60.x + (0.35f * _e63.y)) / (_e67.x + (0.35f * _e70.y)));
    let _e76 = glt_progress;
    let _e79 = along;
    let _e83 = h;
    tFlip = clamp(((((_e76 - 0.16f) - (_e79 * 0.55f)) - (((_e83 - 0.5f) * 0.12f) * glt_sloppiness)) / 0.11f), 0f, 1f);
    let _e96 = tFlip;
    let _e98 = tFlip;
    let _e102 = tFlip;
    angle = (((glt_PI * _e96) * _e98) * (3f - (2f * _e102)));
    let _e107 = glt_progress;
    let _e110 = along;
    wv = (((_e107 - 0.21f) - (_e110 * 0.55f)) / 0.07f);
    let _e117 = wv;
    let _e119 = wv;
    crest = exp((-(_e117) * _e119));
    let _e123 = h2_;
    let _e129 = mosaic;
    tilt = ((((_e123 - 0.5f) * 0.25f) * glt_sloppiness) * _e129);
    let _e132 = crest;
    let _e135 = mosaic;
    lift = ((_e132 * 0.16f) * _e135);
    let _e138 = f;
    let _e140 = lift;
    g = (_e138 - vec2<f32>(0f, _e140));
    let _e144 = tilt;
    let _e146 = tilt;
    let _e148 = tilt;
    let _e151 = tilt;
    let _e156 = g;
    g = (mat2x2<f32>(vec2<f32>(cos(_e144), sin(_e146)), vec2<f32>(-(sin(_e148)), cos(_e151))) * _e156);
    let _e158 = angle;
    c = cos(_e158);
    let _e163 = mosaic;
    edge = mix(0.5f, 0.41f, _e163);
    let _e166 = c;
    sy = max(abs(_e166), 0.001f);
    let _e171 = g;
    let _e173 = g;
    let _e175 = sy;
    local = vec2<f32>(_e171.x, (_e173.y / _e175));
    let _e179 = grid;
    px = (((_e179.x * 0.6f) / 300f) + 0.004f);
    let _e189 = edge;
    let _e190 = px;
    let _e192 = edge;
    let _e193 = px;
    let _e195 = local;
    let _e201 = edge;
    let _e202 = px;
    let _e203 = sy;
    let _e206 = edge;
    let _e207 = px;
    let _e208 = sy;
    let _e211 = local;
    card = ((1f - smoothstep((_e189 - _e190), (_e192 + _e193), abs(_e195.x))) * (1f - smoothstep((_e201 - (_e202 / _e203)), (_e206 + (_e207 / _e208)), abs(_e211.y))));
    let _e218 = c;
    back = (_e218 < 0f);
    let _e222 = uv_1;
    let _e223 = glt_getFromColor(_e222);
    let _e224 = center;
    let _e225 = glt_getFromColor(_e224);
    let _e226 = mosaic;
    faceFrom = mix(_e223, _e225, vec4(_e226));
    let _e230 = uv_1;
    let _e231 = glt_getToColor(_e230);
    let _e232 = center;
    let _e233 = glt_getToColor(_e232);
    let _e234 = mosaic;
    faceTo = mix(_e231, _e233, vec4(_e234));
    let _e238 = back;
    if _e238 {
        let _e239 = faceTo;
        local_1 = _e239;
    } else {
        let _e240 = faceFrom;
        local_1 = _e240;
    }
    let _e242 = local_1;
    face = _e242;
    let _e247 = c;
    let _e252 = h;
    let _e257 = mosaic;
    shade = mix(1f, ((0.55f + (0.45f * abs(_e247))) + (0.12f * (_e252 - 0.5f))), _e257);
    let _e260 = face;
    let _e262 = face;
    let _e264 = shade;
    let _e266 = crest;
    let _e269 = mosaic;
    let _e273 = (_e262.xyz * (_e264 * (1f + ((_e266 * 0.25f) * _e269))));
    face.x = _e273.x;
    face.y = _e273.y;
    face.z = _e273.z;
    let _e280 = uv_1;
    let _e281 = glt_getFromColor(_e280);
    let _e282 = uv_1;
    let _e283 = glt_getToColor(_e282);
    let _e285 = tFlip;
    stands = mix(_e281, _e283, vec4(step(0.5f, _e285)));
    let _e290 = stands;
    let _e292 = stands;
    let _e296 = mosaic;
    let _e299 = (_e292.xyz * (1f - (0.8f * _e296)));
    stands.x = _e299.x;
    stands.y = _e299.y;
    stands.z = _e299.z;
    let _e306 = stands;
    let _e307 = face;
    let _e308 = card;
    return mix(_e306, _e307, vec4(_e308));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
