// SPDX-License-Identifier: MIT
// Honeycomb from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_size: f32 = 6f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hexDist(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e6 = p_5;
    p_5 = abs(_e6);
    let _e8 = p_5;
    let _e10 = p_5;
    return max(_e8.x, dot(_e10, vec2<f32>(0.5f, 0.8660254f)));
}

fn glt_rotation(a: f32) -> mat2x2<f32> {
    var a_1: f32;

    a_1 = a;
    let _e6 = a_1;
    let _e8 = a_1;
    let _e10 = a_1;
    let _e13 = a_1;
    return mat2x2<f32>(vec2<f32>(cos(_e6), sin(_e8)), vec2<f32>(-(sin(_e10)), cos(_e13)));
}

fn glt_hexMask(local: vec2<f32>, s: f32, a_2: f32, e: f32) -> f32 {
    var local_1: vec2<f32>;
    var s_1: f32;
    var a_3: f32;
    var e_1: f32;
    var r: f32;

    local_1 = local;
    s_1 = s;
    a_3 = a_2;
    e_1 = e;
    let _e13 = e_1;
    let _e15 = s_1;
    r = ((0.52f + _e13) * _e15);
    let _e19 = r;
    let _e20 = e_1;
    let _e22 = r;
    let _e23 = a_3;
    let _e25 = glt_rotation(-(_e23));
    let _e26 = local_1;
    let _e28 = glt_hexDist((_e25 * _e26));
    return (1f - smoothstep((_e19 - _e20), _e22, _e28));
}

fn glt_hexUv(uv: vec2<f32>, local_2: vec2<f32>, cellToUv: vec2<f32>, s_2: f32, a_4: f32) -> vec2<f32> {
    var uv_1: vec2<f32>;
    var local_3: vec2<f32>;
    var cellToUv_1: vec2<f32>;
    var s_3: f32;
    var a_5: f32;

    uv_1 = uv;
    local_3 = local_2;
    cellToUv_1 = cellToUv;
    s_3 = s_2;
    a_5 = a_4;
    let _e14 = uv_1;
    let _e15 = cellToUv_1;
    let _e16 = a_5;
    let _e18 = glt_rotation(-(_e16));
    let _e19 = local_3;
    let _e21 = s_3;
    let _e26 = local_3;
    return (_e14 + (_e15 * (((_e18 * _e19) / vec2(max(_e21, 0.001f))) - _e26)));
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var toCells: vec2<f32>;
    var p_6: vec2<f32>;
    var grid: vec2<f32> = vec2<f32>(1f, 1.7320508f);
    var a_6: vec2<f32>;
    var b: vec2<f32>;
    var local_4: vec2<f32>;
    var center: vec2<f32>;
    var local_5: vec2<f32>;
    var d: f32;
    var t: f32;
    var s_4: f32;
    var turn: f32;
    var fromTile: vec4<f32>;
    var below: vec4<f32>;

    uv_3 = uv_2;
    let _e6 = glt_ratio;
    let _e10 = glt_ratio;
    toCells = ((vec2<f32>(_e6, 1f) * glt_size) / vec2(min(_e10, 1f)));
    let _e16 = uv_3;
    let _e20 = toCells;
    p_6 = ((_e16 - vec2(0.5f)) * _e20);
    let _e27 = p_6;
    let _e28 = grid;
    let _e34 = grid;
    a_6 = ((floor((_e27 / _e28)) + vec2(0.5f)) * _e34);
    let _e37 = p_6;
    let _e39 = grid;
    let _e42 = grid;
    let _e48 = grid;
    b = ((floor(((_e37 - (0.5f * _e39)) / _e42)) + vec2(1f)) * _e48);
    let _e51 = p_6;
    let _e52 = a_6;
    let _e54 = p_6;
    let _e55 = a_6;
    let _e58 = p_6;
    let _e59 = b;
    let _e61 = p_6;
    let _e62 = b;
    if (dot((_e51 - _e52), (_e54 - _e55)) < dot((_e58 - _e59), (_e61 - _e62))) {
        let _e66 = a_6;
        local_4 = _e66;
    } else {
        let _e67 = b;
        local_4 = _e67;
    }
    let _e69 = local_4;
    center = _e69;
    let _e71 = p_6;
    let _e72 = center;
    local_5 = (_e71 - _e72);
    let _e75 = center;
    let _e76 = toCells;
    let _e78 = glt_ratio;
    let _e84 = glt_ratio;
    d = min((length(((_e75 / _e76) * vec2<f32>(_e78, 1f))) / (0.5f * length(vec2<f32>(_e84, 1f)))), 1f);
    let _e93 = glt_progress;
    let _e95 = d;
    t = clamp(((_e93 - (0.6f * _e95)) / 0.4f), 0f, 1f);
    let _e107 = t;
    s_4 = (1f - smoothstep(0.1f, 1f, _e107));
    let _e112 = t;
    let _e115 = t;
    turn = ((1.8f * _e112) * (2f - _e115));
    let _e119 = uv_3;
    let _e120 = local_5;
    let _e122 = toCells;
    let _e125 = s_4;
    let _e126 = turn;
    let _e127 = glt_hexUv(_e119, _e120, (vec2(1f) / _e122), _e125, _e126);
    let _e128 = glt_getFromColor(_e127);
    fromTile = _e128;
    let _e130 = fromTile;
    let _e132 = fromTile;
    let _e136 = t;
    let _e139 = (_e132.xyz * (1f - (0.3f * _e136)));
    fromTile.x = _e139.x;
    fromTile.y = _e139.y;
    fromTile.z = _e139.z;
    let _e146 = uv_3;
    let _e147 = glt_getToColor(_e146);
    below = _e147;
    let _e149 = below;
    let _e151 = below;
    let _e155 = local_5;
    let _e160 = s_4;
    let _e163 = s_4;
    let _e164 = turn;
    let _e166 = glt_hexMask((_e155 - (vec2<f32>(0.06f, -0.08f) * _e160)), _e163, _e164, 0.2f);
    let _e169 = (_e151.xyz * (1f - (0.5f * _e166)));
    below.x = _e169.x;
    below.y = _e169.y;
    below.z = _e169.z;
    let _e176 = below;
    let _e177 = fromTile;
    let _e178 = local_5;
    let _e179 = s_4;
    let _e180 = turn;
    let _e182 = glt_hexMask(_e178, _e179, _e180, 0.03f);
    return mix(_e176, _e177, vec4(_e182));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
