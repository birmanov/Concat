// SPDX-License-Identifier: MIT
// Accordion from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_pleats: i32 = 4i;

const glt_direction: vec2<f32> = vec2<f32>(-1f, 0f);

const glt_shading: f32 = 0.7f;

const glt_perspective: f32 = 1.5f;

const glt_backColor: vec4<f32> = vec4<f32>(0f, 0f, 0f, 1f);

const glt_LIGHT_SIDE: f32 = 0.55f;

const glt_LIGHT_FRONT: f32 = 0.835f;

const glt_EDGE: f32 = 0.0015f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_panelLight(c: f32, s: f32, facing: f32) -> f32 {
    var c_1: f32;
    var s_1: f32;
    var facing_1: f32;
    var lambert: f32;

    c_1 = c;
    s_1 = s;
    facing_1 = facing;
    let _e17 = c_1;
    let _e19 = facing_1;
    let _e20 = s_1;
    lambert = (((_e17 * glt_LIGHT_FRONT) + ((_e19 * _e20) * glt_LIGHT_SIDE)) / glt_LIGHT_FRONT);
    let _e27 = lambert;
    return mix(1f, clamp(_e27, 0.08f, 1.25f), glt_shading);
}

fn glt_pleated(f: f32, c_2: f32, len: f32, b: f32, bLen: f32, incoming: bool, flipA: bool, vertical: bool) -> vec4<f32> {
    var f_1: f32;
    var c_3: f32;
    var len_1: f32;
    var b_1: f32;
    var bLen_1: f32;
    var incoming_1: bool;
    var flipA_1: bool;
    var vertical_1: bool;
    var local: i32;
    var m: f32;
    var s_2: f32;
    var u: f32;
    var panel: f32;
    var fu: f32;
    var tri: f32;
    var panelLen: f32;
    var z: f32;
    var scale: f32;
    var bb: f32;
    var edge: f32;
    var cover: f32;
    var local_1: f32;
    var a: f32;
    var local_2: vec2<f32>;
    var st: vec2<f32>;
    var local_3: vec4<f32>;
    var img: vec4<f32>;
    var local_4: f32;
    var facing_2: f32;
    var toEdge: f32;
    var k: f32;
    var light: f32;
    var valley: f32;

    f_1 = f;
    c_3 = c_2;
    len_1 = len;
    b_1 = b;
    bLen_1 = bLen;
    incoming_1 = incoming;
    flipA_1 = flipA;
    vertical_1 = vertical;
    if true {
        local = glt_pleats;
    } else {
        local = 1i;
    }
    let _e33 = local;
    m = (2f * f32(_e33));
    let _e38 = c_3;
    let _e39 = c_3;
    s_2 = sqrt(max((1f - (_e38 * _e39)), 0f));
    let _e46 = f_1;
    let _e47 = m;
    u = (_e46 * _e47);
    let _e50 = u;
    let _e52 = m;
    panel = min(floor(_e50), (_e52 - 1f));
    let _e57 = u;
    let _e58 = panel;
    fu = (_e57 - _e58);
    let _e62 = u;
    tri = (1f - abs(((_e62 - (floor((_e62 / 2f)) * 2f)) - 1f)));
    let _e73 = len_1;
    let _e74 = m;
    panelLen = (_e73 / _e74);
    let _e77 = panelLen;
    let _e78 = s_2;
    let _e81 = tri;
    z = ((_e77 * _e78) * (1f - _e81));
    let _e87 = z;
    scale = (1f / (1f + (glt_perspective * _e87)));
    let _e92 = b_1;
    let _e94 = bLen_1;
    let _e97 = scale;
    let _e99 = bLen_1;
    bb = ((((_e92 - (0.5f * _e94)) / _e97) / _e99) + 0.5f);
    let _e106 = s_2;
    let _e108 = c_3;
    edge = ((glt_EDGE * min(1f, ((20f * _e106) * _e108))) + 0.000001f);
    let _e115 = bb;
    let _e117 = bb;
    let _e120 = bLen_1;
    let _e122 = scale;
    let _e124 = edge;
    cover = clamp((((min(_e115, (1f - _e117)) * _e120) * _e122) / _e124), 0f, 1f);
    let _e130 = flipA_1;
    if _e130 {
        let _e132 = f_1;
        local_1 = (1f - _e132);
    } else {
        let _e134 = f_1;
        local_1 = _e134;
    }
    let _e136 = local_1;
    a = _e136;
    let _e138 = vertical_1;
    if _e138 {
        let _e139 = bb;
        let _e140 = a;
        local_2 = vec2<f32>(_e139, _e140);
    } else {
        let _e142 = a;
        let _e143 = bb;
        local_2 = vec2<f32>(_e142, _e143);
    }
    let _e146 = local_2;
    st = clamp(_e146, vec2(0f), vec2(1f));
    let _e153 = incoming_1;
    if _e153 {
        let _e154 = st;
        let _e155 = glt_getToColor(_e154);
        local_3 = _e155;
    } else {
        let _e156 = st;
        let _e157 = glt_getFromColor(_e156);
        local_3 = _e157;
    }
    let _e159 = local_3;
    img = _e159;
    let _e161 = panel;
    if ((_e161 - (floor((_e161 / 2f)) * 2f)) < 0.5f) {
        local_4 = 1f;
    } else {
        local_4 = -1f;
    }
    let _e173 = local_4;
    facing_2 = _e173;
    let _e175 = fu;
    let _e177 = fu;
    let _e180 = panelLen;
    let _e182 = c_3;
    toEdge = ((min(_e175, (1f - _e177)) * _e180) * _e182);
    let _e187 = toEdge;
    k = (0.5f + (0.5f * clamp((_e187 / glt_EDGE), 0f, 1f)));
    let _e195 = c_3;
    let _e196 = s_2;
    let _e197 = facing_2;
    let _e199 = glt_panelLight(_e195, _e196, -(_e197));
    let _e200 = c_3;
    let _e201 = s_2;
    let _e202 = facing_2;
    let _e203 = glt_panelLight(_e200, _e201, _e202);
    let _e204 = k;
    light = mix(_e199, _e203, _e204);
    let _e208 = tri;
    valley = (1f - _e208);
    let _e211 = light;
    let _e216 = s_2;
    let _e218 = valley;
    let _e220 = valley;
    light = (_e211 * (1f - (((0.28f * _e216) * _e218) * _e220)));
    let _e224 = img;
    let _e226 = light;
    let _e227 = (_e224.xyz * _e226);
    let _e228 = img;
    let _e234 = cover;
    return mix(glt_backColor, vec4<f32>(_e227.x, _e227.y, _e227.z, _e228.w), vec4(_e234));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var vertical_2: bool = false;
    var local_5: bool;
    var positive: bool;
    var local_6: f32;
    var a_1: f32;
    var local_7: f32;
    var b_2: f32;
    var local_8: f32;
    var len_2: f32;
    var local_9: f32;
    var bLen_2: f32;
    var p_4: f32;
    var e: f32;
    var cFrom: f32;
    var cTo: f32;

    uv_1 = uv;
    let _e23 = vertical_2;
    if _e23 {
        local_5 = false;
    } else {
        local_5 = false;
    }
    let _e35 = local_5;
    positive = _e35;
    let _e37 = vertical_2;
    if _e37 {
        let _e38 = uv_1;
        local_6 = _e38.y;
    } else {
        let _e40 = uv_1;
        local_6 = _e40.x;
    }
    let _e43 = local_6;
    a_1 = _e43;
    let _e45 = positive;
    if _e45 {
        let _e47 = a_1;
        a_1 = (1f - _e47);
    }
    let _e49 = vertical_2;
    if _e49 {
        let _e50 = uv_1;
        local_7 = _e50.x;
    } else {
        let _e52 = uv_1;
        local_7 = _e52.y;
    }
    let _e55 = local_7;
    b_2 = _e55;
    let _e57 = vertical_2;
    if _e57 {
        local_8 = 1f;
    } else {
        let _e59 = glt_ratio;
        local_8 = _e59;
    }
    let _e61 = local_8;
    len_2 = _e61;
    let _e63 = vertical_2;
    if _e63 {
        let _e64 = glt_ratio;
        local_9 = _e64;
    } else {
        local_9 = 1f;
    }
    let _e67 = local_9;
    bLen_2 = _e67;
    let _e69 = glt_progress;
    p_4 = _e69;
    let _e71 = p_4;
    let _e72 = p_4;
    let _e76 = p_4;
    e = ((_e71 * _e72) * (3f - (2f * _e76)));
    let _e81 = p_4;
    let _e82 = e;
    e = mix(_e81, _e82, 0.8f);
    let _e86 = e;
    cFrom = (1f - _e86);
    let _e89 = e;
    cTo = _e89;
    let _e91 = a_1;
    let _e92 = cFrom;
    let _e94 = cTo;
    if ((_e91 < _e92) || (_e94 <= 0f)) {
        {
            let _e98 = a_1;
            let _e99 = cFrom;
            let _e101 = cFrom;
            let _e102 = len_2;
            let _e103 = b_2;
            let _e104 = bLen_2;
            let _e106 = bLen_2;
            let _e108 = positive;
            let _e109 = vertical_2;
            let _e110 = glt_pleated((_e98 / _e99), _e101, _e102, (_e103 * _e104), _e106, false, _e108, _e109);
            return _e110;
        }
    }
    let _e113 = a_1;
    let _e115 = cTo;
    let _e118 = cTo;
    let _e119 = len_2;
    let _e120 = b_2;
    let _e121 = bLen_2;
    let _e123 = bLen_2;
    let _e125 = positive;
    let _e126 = vertical_2;
    let _e127 = glt_pleated((1f - ((1f - _e113) / _e115)), _e118, _e119, (_e120 * _e121), _e123, true, _e125, _e126);
    return _e127;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
