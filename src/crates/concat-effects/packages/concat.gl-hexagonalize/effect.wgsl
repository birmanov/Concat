// SPDX-License-Identifier: MIT
// Hexagonalize from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Fernando Kuteken; license: MIT. Translated from GLSL to WGSL for Concat.

struct glt_Hexagon {
    q: f32,
    r: f32,
    s: f32,
}

const glt_steps: i32 = 50i;

const glt_horizontalHexagons: f32 = 20f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_createHexagon(q: f32, r: f32) -> glt_Hexagon {
    var q_1: f32;
    var r_1: f32;
    var hex: glt_Hexagon;

    q_1 = q;
    r_1 = r;
    let _e11 = q_1;
    hex.q = _e11;
    let _e13 = r_1;
    hex.r = _e13;
    let _e15 = q_1;
    let _e17 = r_1;
    hex.s = (-(_e15) - _e17);
    let _e19 = hex;
    return _e19;
}

fn glt_roundHexagon(hex_1: glt_Hexagon) -> glt_Hexagon {
    var hex_2: glt_Hexagon;
    var q_2: f32;
    var r_2: f32;
    var s: f32;
    var deltaQ: f32;
    var deltaR: f32;
    var deltaS: f32;

    hex_2 = hex_1;
    let _e7 = hex_2;
    q_2 = floor((_e7.q + 0.5f));
    let _e13 = hex_2;
    r_2 = floor((_e13.r + 0.5f));
    let _e19 = hex_2;
    s = floor((_e19.s + 0.5f));
    let _e25 = q_2;
    let _e26 = hex_2;
    deltaQ = abs((_e25 - _e26.q));
    let _e31 = r_2;
    let _e32 = hex_2;
    deltaR = abs((_e31 - _e32.r));
    let _e37 = s;
    let _e38 = hex_2;
    deltaS = abs((_e37 - _e38.s));
    let _e43 = deltaQ;
    let _e44 = deltaR;
    let _e46 = deltaQ;
    let _e47 = deltaS;
    if ((_e43 > _e44) && (_e46 > _e47)) {
        let _e50 = r_2;
        let _e52 = s;
        q_2 = (-(_e50) - _e52);
    } else {
        let _e54 = deltaR;
        let _e55 = deltaS;
        if (_e54 > _e55) {
            let _e57 = q_2;
            let _e59 = s;
            r_2 = (-(_e57) - _e59);
        } else {
            let _e61 = q_2;
            let _e63 = r_2;
            s = (-(_e61) - _e63);
        }
    }
    let _e65 = q_2;
    let _e66 = r_2;
    let _e67 = glt_createHexagon(_e65, _e66);
    return _e67;
}

fn glt_hexagonFromPoint(point: vec2<f32>, size: f32) -> glt_Hexagon {
    var point_1: vec2<f32>;
    var size_1: f32;
    var q_3: f32;
    var r_3: f32;
    var hex_3: glt_Hexagon;

    point_1 = point;
    size_1 = size;
    let _e10 = point_1;
    let _e12 = glt_ratio;
    point_1.y = (_e10.y / _e12);
    let _e14 = point_1;
    let _e18 = size_1;
    point_1 = ((_e14 - vec2(0.5f)) / vec2(_e18));
    let _e25 = point_1;
    let _e32 = point_1;
    q_3 = ((0.57735026f * _e25.x) + (-0.33333334f * _e32.y));
    let _e38 = point_1;
    let _e44 = point_1;
    r_3 = ((0f * _e38.x) + (0.6666667f * _e44.y));
    let _e49 = q_3;
    let _e50 = r_3;
    let _e51 = glt_createHexagon(_e49, _e50);
    hex_3 = _e51;
    let _e53 = hex_3;
    let _e54 = glt_roundHexagon(_e53);
    return _e54;
}

fn glt_pointFromHexagon(hex_4: glt_Hexagon, size_2: f32) -> vec2<f32> {
    var hex_5: glt_Hexagon;
    var size_3: f32;
    var x: f32;
    var y: f32;

    hex_5 = hex_4;
    size_3 = size_2;
    let _e11 = hex_5;
    let _e18 = hex_5;
    let _e22 = size_3;
    x = ((((1.7320508f * _e11.q) + (0.8660254f * _e18.r)) * _e22) + 0.5f);
    let _e28 = hex_5;
    let _e34 = hex_5;
    let _e38 = size_3;
    y = ((((0f * _e28.q) + (1.5f * _e34.r)) * _e38) + 0.5f);
    let _e43 = x;
    let _e44 = y;
    let _e45 = glt_ratio;
    return vec2<f32>(_e43, (_e44 * _e45));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var dist: f32;
    var local: f32;
    var size_4: f32;
    var local_1: vec2<f32>;
    var point_2: vec2<f32>;

    uv_1 = uv;
    let _e8 = glt_progress;
    let _e10 = glt_progress;
    dist = (2f * min(_e8, (1f - _e10)));
    if true {
        let _e18 = dist;
        local = (ceil((_e18 * 50f)) / 50f);
    } else {
        let _e26 = dist;
        local = _e26;
    }
    let _e28 = local;
    dist = _e28;
    let _e33 = dist;
    size_4 = ((0.57735026f * _e33) / glt_horizontalHexagons);
    let _e37 = dist;
    if (_e37 > 0f) {
        let _e40 = uv_1;
        let _e41 = size_4;
        let _e42 = glt_hexagonFromPoint(_e40, _e41);
        let _e43 = size_4;
        let _e44 = glt_pointFromHexagon(_e42, _e43);
        local_1 = _e44;
    } else {
        let _e45 = uv_1;
        local_1 = _e45;
    }
    let _e47 = local_1;
    point_2 = _e47;
    let _e49 = point_2;
    let _e50 = glt_getFromColor(_e49);
    let _e51 = point_2;
    let _e52 = glt_getToColor(_e51);
    let _e53 = glt_progress;
    return mix(_e50, _e52, vec4(_e53));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
