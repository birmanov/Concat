// SPDX-License-Identifier: MIT
// SpeedLines from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_center: vec2<f32> = vec2<f32>(0.5f, 0.5f);

const glt_lineColor: vec4<f32> = vec4<f32>(1f, 1f, 1f, 1f);

const glt_density: f32 = 110f;

const glt_focus: f32 = 0.35f;

const glt_zoom: f32 = 0.12f;

const glt_PI: f32 = 3.1415927f;

const glt_AA: f32 = 0.0012f;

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
    let _e12 = p_5;
    p3_ = fract((vec3<f32>(_e12.xyx) * 0.1031f));
    let _e19 = p3_;
    let _e20 = p3_;
    let _e21 = p3_;
    p3_ = (_e19 + vec3(dot(_e20, (_e21.yzx + vec3(33.33f)))));
    let _e29 = p3_;
    let _e31 = p3_;
    let _e34 = p3_;
    return fract(((_e29.x + _e31.y) * _e34.z));
}

fn glt_reachOf(h: f32) -> f32 {
    var h_1: f32;
    var d: f32;
    var a: f32;
    var b: f32;

    h_1 = h;
    let _e13 = h_1;
    d = (0.05f * _e13);
    let _e17 = glt_progress;
    let _e18 = d;
    a = (1f - clamp(((_e17 - _e18) / 0.4f), 0f, 1f));
    let _e27 = glt_progress;
    let _e30 = d;
    b = clamp((((_e27 - 0.5f) - _e30) / 0.4f), 0f, 1f);
    let _e39 = a;
    let _e40 = a;
    let _e42 = a;
    let _e46 = b;
    let _e47 = b;
    let _e49 = b;
    return ((1f - ((_e39 * _e40) * _e42)) * (1f - ((_e46 * _e47) * _e49)));
}

fn glt_layer(a_1: f32, e: f32, r: f32, n: f32, seed: f32, E: f32) -> f32 {
    var a_2: f32;
    var e_1: f32;
    var r_1: f32;
    var n_1: f32;
    var seed_1: f32;
    var E_1: f32;
    var cell: f32;
    var h1_: f32;
    var h2_: f32;
    var h3_: f32;
    var on: f32;
    var h4_: f32;
    var len: f32;
    var tipPeak: f32;
    var tip: f32;
    var t: f32;
    var cellWidth: f32;
    var offset: f32;
    var width: f32;
    var across: f32;

    a_2 = a_1;
    e_1 = e;
    r_1 = r;
    n_1 = n;
    seed_1 = seed;
    E_1 = E;
    let _e22 = a_2;
    let _e23 = n_1;
    let _e25 = floor((_e22 * _e23));
    let _e26 = n_1;
    cell = (_e25 - (floor((_e25 / _e26)) * _e26));
    let _e32 = cell;
    let _e33 = seed_1;
    let _e35 = glt_hash12_(vec2<f32>(_e32, _e33));
    h1_ = _e35;
    let _e37 = cell;
    let _e38 = seed_1;
    let _e42 = glt_hash12_(vec2<f32>(_e37, (_e38 + 7f)));
    h2_ = _e42;
    let _e44 = cell;
    let _e45 = seed_1;
    let _e49 = glt_hash12_(vec2<f32>(_e44, (_e45 + 13f)));
    h3_ = _e49;
    let _e52 = h1_;
    on = step(0.22f, _e52);
    let _e55 = cell;
    let _e56 = seed_1;
    let _e59 = glt_progress;
    let _e65 = glt_hash12_(vec2<f32>(_e55, ((_e56 + 50f) + floor((_e59 * 12f)))));
    h4_ = _e65;
    let _e69 = h2_;
    let _e71 = h2_;
    let _e75 = h4_;
    len = ((1f - ((0.85f * _e69) * _e71)) - (0.15f * _e75));
    let _e79 = E_1;
    let _e86 = len;
    tipPeak = (_e79 * (1f - (0.65f * (0.55f + (0.45f * _e86)))));
    let _e93 = E_1;
    let _e96 = tipPeak;
    let _e97 = h3_;
    let _e98 = glt_reachOf(_e97);
    tip = mix((_e93 + 0.05f), _e96, _e98);
    let _e101 = e_1;
    let _e102 = tip;
    let _e104 = E_1;
    let _e107 = h2_;
    t = clamp(((_e101 - _e102) / max((_e104 * (0.2f + (0.5f * _e107))), 0.0001f)), 0f, 1f);
    let _e121 = r_1;
    let _e123 = n_1;
    cellWidth = ((6.2831855f * _e121) / _e123);
    let _e128 = h3_;
    offset = (0.3f + (0.4f * _e128));
    let _e132 = cellWidth;
    let _e135 = h1_;
    let _e139 = t;
    let _e143 = offset;
    let _e148 = cellWidth;
    width = min(((_e132 * (0.06f + (0.22f * _e135))) * sqrt(_e139)), (((0.5f - abs((_e143 - 0.5f))) * _e148) - glt_AA));
    let _e153 = a_2;
    let _e154 = n_1;
    let _e157 = offset;
    let _e160 = cellWidth;
    across = (abs((fract((_e153 * _e154)) - _e157)) * _e160);
    let _e163 = on;
    let _e165 = width;
    let _e167 = width;
    let _e169 = across;
    let _e173 = tip;
    let _e174 = e_1;
    return ((_e163 * (1f - smoothstep((_e165 - glt_AA), (_e167 + glt_AA), _e169))) * step(_e173, _e174));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_6: f32;
    var asp: vec2<f32>;
    var d_1: vec2<f32>;
    var r_2: f32;
    var a_3: f32;
    var e_2: f32;
    var w: vec2<f32>;
    var local: f32;
    var local_1: f32;
    var room: vec2<f32>;
    var exits: vec2<f32>;
    var E_2: f32;
    var local_2: f32;
    var k: f32;
    var s: f32;
    var q: vec2<f32>;
    var local_3: vec4<f32>;
    var c: vec4<f32>;
    var n_2: f32 = 110f;
    var l: f32;
    var pc: vec4<f32>;
    var local_4: vec4<f32>;

    uv_1 = uv;
    let _e12 = glt_progress;
    p_6 = _e12;
    let _e14 = glt_ratio;
    asp = vec2<f32>(_e14, 1f);
    let _e18 = uv_1;
    let _e20 = asp;
    d_1 = ((_e18 - glt_center) * _e20);
    let _e23 = d_1;
    r_2 = length(_e23);
    let _e26 = d_1;
    let _e28 = d_1;
    a_3 = ((atan2(_e26.y, (_e28.x + 0.000001f)) / 6.2831855f) + 0.5f);
    let _e40 = uv_1;
    e_2 = length(((_e40 - glt_center) * 2f));
    let _e46 = uv_1;
    w = (_e46 - glt_center);
    let _e49 = w;
    if (_e49.x > 0f) {
        local = 0.5f;
    } else {
        local = 0.5f;
    }
    let _e62 = local;
    let _e63 = w;
    if (_e63.y > 0f) {
        local_1 = 0.5f;
    } else {
        local_1 = 0.5f;
    }
    let _e76 = local_1;
    room = vec2<f32>(_e62, _e76);
    let _e79 = room;
    let _e80 = w;
    exits = (_e79 / max(abs(_e80), vec2(0.000001f)));
    let _e87 = e_2;
    let _e88 = exits;
    let _e90 = exits;
    E_2 = (_e87 * min(_e88.x, _e90.y));
    let _e95 = p_6;
    if (_e95 < 0.5f) {
        let _e100 = p_6;
        local_2 = smoothstep(0f, 0.5f, _e100);
    } else {
        let _e105 = p_6;
        local_2 = (1f - smoothstep(0.5f, 1f, _e105));
    }
    let _e109 = local_2;
    k = _e109;
    let _e112 = k;
    let _e114 = k;
    s = (1f - ((glt_zoom * _e112) * _e114));
    let _e118 = uv_1;
    let _e120 = s;
    q = (glt_center + ((_e118 - glt_center) * _e120));
    let _e124 = p_6;
    if (_e124 < 0.5f) {
        let _e127 = q;
        let _e128 = glt_getFromColor(_e127);
        local_3 = _e128;
    } else {
        let _e129 = q;
        let _e130 = glt_getToColor(_e129);
        local_3 = _e130;
    }
    let _e132 = local_3;
    c = _e132;
    let _e139 = a_3;
    let _e140 = e_2;
    let _e141 = r_2;
    let _e142 = n_2;
    let _e144 = E_2;
    let _e145 = glt_layer(_e139, _e140, _e141, _e142, 1f, _e144);
    l = _e145;
    let _e147 = l;
    let _e148 = a_3;
    let _e150 = n_2;
    let _e154 = e_2;
    let _e155 = r_2;
    let _e156 = n_2;
    let _e158 = E_2;
    let _e159 = glt_layer(fract((_e148 + (0.5f / _e150))), _e154, _e155, _e156, 31f, _e158);
    l = max(_e147, _e159);
    let _e161 = l;
    l = (_e161 * 1f);
    let _e168 = c;
    let _e170 = c;
    let _e172 = (_e168.xyz * _e170.w);
    let _e173 = c;
    pc = vec4<f32>(_e172.x, _e172.y, _e172.z, _e173.w);
    let _e180 = pc;
    let _e182 = l;
    let _e193 = l;
    pc = ((_e180 * (1f - _e182)) + (vec4<f32>(1f, 1f, 1f, 1f) * _e193));
    let _e196 = pc;
    if (_e196.w > 0f) {
        let _e200 = pc;
        let _e202 = pc;
        let _e205 = (_e200.xyz / vec3(_e202.w));
        let _e206 = pc;
        local_4 = vec4<f32>(_e205.x, _e205.y, _e205.z, _e206.w);
    } else {
        local_4 = vec4(0f);
    }
    let _e215 = local_4;
    return _e215;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
