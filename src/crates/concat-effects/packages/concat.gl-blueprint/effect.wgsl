// SPDX-License-Identifier: MIT
// Blueprint from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_lineWidth: f32 = 1.2f;

const glt_grid: f32 = 0.35f;

const glt_paper: vec4<f32> = vec4<f32>(0.11f, 0.28f, 0.56f, 1f);

const glt_ink: vec4<f32> = vec4<f32>(0.92f, 0.96f, 1f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(p_4: vec2<f32>) -> f32 {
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

fn glt_noise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e9 = p_7;
    i = floor(_e9);
    let _e12 = p_7;
    let _e13 = i;
    f = (_e12 - _e13);
    let _e16 = f;
    let _e17 = f;
    let _e21 = f;
    f = ((_e16 * _e17) * (vec2(3f) - (2f * _e21)));
    let _e26 = i;
    let _e27 = glt_hash(_e26);
    let _e28 = i;
    let _e33 = glt_hash((_e28 + vec2<f32>(1f, 0f)));
    let _e34 = f;
    let _e37 = i;
    let _e42 = glt_hash((_e37 + vec2<f32>(0f, 1f)));
    let _e43 = i;
    let _e47 = glt_hash((_e43 + vec2(1f)));
    let _e48 = f;
    let _e51 = f;
    return mix(mix(_e27, _e33, _e34.x), mix(_e42, _e47, _e48.x), _e51.y);
}

fn glt_luma(c: vec4<f32>) -> f32 {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e9 = c_1;
    return dot(_e9.xyz, vec3<f32>(0.299f, 0.587f, 0.114f));
}

fn glt_edge(xp: vec4<f32>, xm: vec4<f32>, yp: vec4<f32>, ym: vec4<f32>) -> f32 {
    var xp_1: vec4<f32>;
    var xm_1: vec4<f32>;
    var yp_1: vec4<f32>;
    var ym_1: vec4<f32>;

    xp_1 = xp;
    xm_1 = xm;
    yp_1 = yp;
    ym_1 = ym;
    let _e17 = xp_1;
    let _e18 = glt_luma(_e17);
    let _e19 = xm_1;
    let _e20 = glt_luma(_e19);
    let _e22 = yp_1;
    let _e23 = glt_luma(_e22);
    let _e24 = ym_1;
    let _e25 = glt_luma(_e24);
    return smoothstep(0.05f, 0.18f, length(vec2<f32>((_e18 - _e20), (_e23 - _e25))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_8: f32;
    var q: vec2<f32>;
    var e: vec2<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var n: f32;
    var erase: f32;
    var draw: f32;
    var ex: vec2<f32>;
    var ey: vec2<f32>;
    var lineA: f32;
    var lineB: f32;
    var lines: f32;
    var g: vec2<f32>;
    var gridLine: f32;
    var tone: f32;
    var bp: vec4<f32>;
    var inA: f32;
    var outB: f32;

    uv_1 = uv;
    let _e9 = glt_progress;
    p_8 = _e9;
    let _e11 = uv_1;
    let _e12 = glt_ratio;
    q = (_e11 * vec2<f32>(_e12, 1f));
    let _e18 = glt_ratio;
    e = (vec2<f32>((0.0025f / _e18), 0.0025f) * glt_lineWidth);
    let _e24 = uv_1;
    let _e25 = glt_getFromColor(_e24);
    a = _e25;
    let _e27 = uv_1;
    let _e28 = glt_getToColor(_e27);
    b = _e28;
    let _e30 = q;
    let _e33 = glt_noise((_e30 * 6f));
    let _e37 = q;
    let _e40 = glt_noise((_e37 * 23f));
    n = ((_e33 * 0.8f) + (0.2f * _e40));
    let _e46 = n;
    let _e47 = p_8;
    erase = smoothstep(0f, 0.08f, ((_e46 - ((_e47 - 0.3f) * 4f)) + 0.2f));
    let _e59 = p_8;
    let _e64 = n;
    draw = smoothstep(0f, 0.08f, ((((_e59 - 0.35f) * 4f) - _e64) + 0.2f));
    let _e70 = e;
    ex = vec2<f32>(_e70.x, 0f);
    let _e76 = e;
    ey = vec2<f32>(0f, _e76.y);
    let _e80 = uv_1;
    let _e81 = ex;
    let _e83 = glt_getFromColor((_e80 + _e81));
    let _e84 = uv_1;
    let _e85 = ex;
    let _e87 = glt_getFromColor((_e84 - _e85));
    let _e88 = uv_1;
    let _e89 = ey;
    let _e91 = glt_getFromColor((_e88 + _e89));
    let _e92 = uv_1;
    let _e93 = ey;
    let _e95 = glt_getFromColor((_e92 - _e93));
    let _e96 = glt_edge(_e83, _e87, _e91, _e95);
    lineA = _e96;
    let _e98 = uv_1;
    let _e99 = ex;
    let _e101 = glt_getToColor((_e98 + _e99));
    let _e102 = uv_1;
    let _e103 = ex;
    let _e105 = glt_getToColor((_e102 - _e103));
    let _e106 = uv_1;
    let _e107 = ey;
    let _e109 = glt_getToColor((_e106 + _e107));
    let _e110 = uv_1;
    let _e111 = ey;
    let _e113 = glt_getToColor((_e110 - _e111));
    let _e114 = glt_edge(_e101, _e105, _e109, _e113);
    lineB = _e114;
    let _e116 = lineA;
    let _e117 = erase;
    let _e119 = lineB;
    let _e120 = draw;
    lines = max((_e116 * _e117), (_e119 * _e120));
    let _e124 = q;
    g = abs((fract((_e124 * 16f)) - vec2(0.5f)));
    let _e135 = g;
    let _e137 = g;
    gridLine = (smoothstep(0.44f, 0.48f, max(_e135.x, _e137.y)) * glt_grid);
    let _e143 = a;
    let _e144 = glt_luma(_e143);
    let _e145 = b;
    let _e146 = glt_luma(_e145);
    let _e149 = p_8;
    tone = mix(_e144, _e146, smoothstep(0.35f, 0.65f, _e149));
    let _e161 = tone;
    let _e164 = (vec3<f32>(0.11f, 0.28f, 0.56f) * (0.8f + (0.35f * _e161)));
    bp = vec4<f32>(_e164.x, _e164.y, _e164.z, 1f);
    let _e175 = bp;
    let _e177 = bp;
    let _e181 = gridLine;
    let _e184 = (_e177.xyz * (1f - (0.6f * _e181)));
    bp.x = _e184.x;
    bp.y = _e184.y;
    bp.z = _e184.z;
    let _e191 = bp;
    let _e192 = lines;
    bp = mix(_e191, glt_ink, vec4((_e192 * 1f)));
    let _e203 = p_8;
    inA = smoothstep(0f, 0.25f, _e203);
    let _e208 = p_8;
    outB = smoothstep(0.75f, 1f, _e208);
    let _e211 = a;
    let _e212 = bp;
    let _e213 = inA;
    let _e216 = b;
    let _e217 = outB;
    return mix(mix(_e211, _e212, vec4(_e213)), _e216, vec4(_e217));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
