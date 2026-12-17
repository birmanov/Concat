// SPDX-License-Identifier: MIT
// BoxClose from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_boxes: f32 = 5f;

const glt_thickness: f32 = 0.012f;

const glt_pen: vec4<f32> = vec4<f32>(0.08f, 0.08f, 0.1f, 1f);

const glt_DRAW: f32 = 0.06f;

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

fn glt_sideStart(id: vec2<f32>, vertical: f32) -> f32 {
    var id_1: vec2<f32>;
    var vertical_1: f32;
    var h: f32;

    id_1 = id;
    vertical_1 = vertical;
    let _e11 = id_1;
    let _e12 = vertical_1;
    let _e18 = glt_hash((_e11 + (_e12 * vec2<f32>(17f, 29f))));
    h = _e18;
    let _e22 = h;
    let _e24 = h;
    let _e26 = h;
    return (0.04f + (((0.74f * _e22) * _e24) * _e26));
}

fn glt_side(l: vec2<f32>, t0_: f32, w: f32, flip: f32, len: f32) -> f32 {
    var l_1: vec2<f32>;
    var t0_1: f32;
    var w_1: f32;
    var flip_1: f32;
    var len_1: f32;
    var k: f32;
    var x: f32;
    var d: f32;

    l_1 = l;
    t0_1 = t0_;
    w_1 = w;
    flip_1 = flip;
    len_1 = len;
    let _e17 = glt_progress;
    let _e18 = t0_1;
    k = clamp(((_e17 - _e18) / glt_DRAW), 0f, 1f);
    let _e25 = l_1;
    let _e28 = l_1;
    let _e31 = flip_1;
    let _e33 = len_1;
    x = (mix(_e25.x, (1f - _e28.x), _e31) * _e33);
    let _e36 = x;
    let _e37 = k;
    let _e38 = len_1;
    let _e43 = l_1;
    d = length(vec2<f32>(max((_e36 - (_e37 * _e38)), 0f), _e43.y));
    let _e49 = w_1;
    let _e54 = w_1;
    let _e59 = d;
    let _e63 = k;
    return ((1f - smoothstep(((_e49 * 0.5f) - 0.0012f), ((_e54 * 0.5f) + 0.0012f), _e59)) * step(0.0001f, _e63));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var n: f32 = 5f;
    var local: vec2<f32>;
    var frame: vec2<f32>;
    var grid: vec2<f32>;
    var cs: vec2<f32>;
    var p_6: vec2<f32>;
    var id_2: vec2<f32>;
    var q: vec2<f32>;
    var env: f32;
    var w_2: f32;
    var tB: f32;
    var tT: f32;
    var tL: f32;
    var tR: f32;
    var closed: f32;
    var k_1: f32;
    var c: vec2<f32>;
    var r: f32;
    var inBox: f32;
    var col: vec4<f32>;
    var ink: f32;
    var dc: vec2<f32>;

    uv_1 = uv;
    let _e12 = glt_ratio;
    if (_e12 < 1f) {
        let _e17 = glt_ratio;
        local = vec2<f32>(1f, (1f / _e17));
    } else {
        let _e20 = glt_ratio;
        local = vec2<f32>(_e20, 1f);
    }
    let _e24 = local;
    frame = _e24;
    let _e28 = n;
    let _e29 = frame;
    grid = max(vec2(1f), floor(((_e28 * _e29) + vec2(0.5f))));
    let _e37 = frame;
    let _e38 = grid;
    cs = (_e37 / _e38);
    let _e41 = uv_1;
    let _e42 = grid;
    p_6 = (_e41 * _e42);
    let _e45 = p_6;
    id_2 = floor(_e45);
    let _e48 = p_6;
    let _e49 = id_2;
    q = (_e48 - _e49);
    let _e54 = glt_progress;
    let _e59 = glt_progress;
    env = (smoothstep(0f, 0.03f, _e54) * (1f - smoothstep(0.93f, 1f, _e59)));
    let _e64 = env;
    w_2 = (glt_thickness * _e64);
    let _e67 = id_2;
    let _e69 = glt_sideStart(_e67, 0f);
    tB = _e69;
    let _e71 = id_2;
    let _e77 = glt_sideStart((_e71 + vec2<f32>(0f, 1f)), 0f);
    tT = _e77;
    let _e79 = id_2;
    let _e81 = glt_sideStart(_e79, 1f);
    tL = _e81;
    let _e83 = id_2;
    let _e89 = glt_sideStart((_e83 + vec2<f32>(1f, 0f)), 1f);
    tR = _e89;
    let _e91 = tB;
    let _e92 = tT;
    let _e94 = tL;
    let _e95 = tR;
    closed = (max(max(_e91, _e92), max(_e94, _e95)) + glt_DRAW);
    let _e100 = closed;
    let _e101 = closed;
    let _e104 = glt_progress;
    k_1 = smoothstep(_e100, (_e101 + 0.05f), _e104);
    let _e107 = q;
    let _e112 = cs;
    c = (abs((_e107 - vec2(0.5f))) * _e112);
    let _e115 = k_1;
    let _e118 = cs;
    let _e120 = cs;
    r = (((_e115 * 0.5f) * max(_e118.x, _e120.y)) * 1.5f);
    let _e128 = r;
    let _e131 = r;
    let _e132 = c;
    let _e134 = c;
    let _e138 = c;
    let _e140 = c;
    let _e145 = k_1;
    inBox = (1f - smoothstep((_e128 - 0.004f), _e131, (max(_e132.x, _e134.y) + ((0.3f * min(_e138.x, _e140.y)) * (1f - _e145)))));
    let _e152 = uv_1;
    let _e153 = glt_getFromColor(_e152);
    let _e154 = uv_1;
    let _e155 = glt_getToColor(_e154);
    let _e156 = inBox;
    col = mix(_e153, _e155, vec4(_e156));
    let _e160 = col;
    let _e162 = col;
    let _e169 = glt_progress;
    let _e170 = closed;
    let _e177 = k_1;
    let _e180 = (_e162.xyz * (1f + ((0.35f * (1f - smoothstep(0f, 0.08f, ((_e169 - _e170) - 0.05f)))) * _e177)));
    col.x = _e180.x;
    col.y = _e180.y;
    col.z = _e180.z;
    let _e187 = q;
    let _e189 = q;
    let _e191 = cs;
    let _e195 = tB;
    let _e196 = w_2;
    let _e198 = id_2;
    let _e203 = glt_hash((_e198 + vec2<f32>(41f, 73f)));
    let _e205 = cs;
    let _e207 = glt_side(vec2<f32>(_e187.x, (_e189.y * _e191.y)), _e195, _e196, step(0.5f, _e203), _e205.x);
    ink = _e207;
    let _e209 = ink;
    let _e210 = q;
    let _e213 = q;
    let _e216 = cs;
    let _e220 = tT;
    let _e221 = w_2;
    let _e223 = id_2;
    let _e228 = glt_hash((_e223 + vec2<f32>(41f, 74f)));
    let _e230 = cs;
    let _e232 = glt_side(vec2<f32>(_e210.x, ((1f - _e213.y) * _e216.y)), _e220, _e221, step(0.5f, _e228), _e230.x);
    ink = max(_e209, _e232);
    let _e234 = ink;
    let _e235 = q;
    let _e237 = q;
    let _e239 = cs;
    let _e243 = tL;
    let _e244 = w_2;
    let _e246 = id_2;
    let _e251 = glt_hash((_e246 + vec2<f32>(59f, 23f)));
    let _e253 = cs;
    let _e255 = glt_side(vec2<f32>(_e235.y, (_e237.x * _e239.x)), _e243, _e244, step(0.5f, _e251), _e253.y);
    ink = max(_e234, _e255);
    let _e257 = ink;
    let _e258 = q;
    let _e261 = q;
    let _e264 = cs;
    let _e268 = tR;
    let _e269 = w_2;
    let _e271 = id_2;
    let _e276 = glt_hash((_e271 + vec2<f32>(60f, 23f)));
    let _e278 = cs;
    let _e280 = glt_side(vec2<f32>(_e258.y, ((1f - _e261.x) * _e264.x)), _e268, _e269, step(0.5f, _e276), _e278.y);
    ink = max(_e257, _e280);
    let _e282 = q;
    let _e284 = q;
    let _e288 = cs;
    dc = (min(_e282, (vec2(1f) - _e284)) * _e288);
    let _e291 = ink;
    let _e293 = w_2;
    let _e298 = w_2;
    let _e303 = dc;
    ink = max(_e291, (1f - smoothstep(((_e293 * 1.1f) - 0.0012f), ((_e298 * 1.1f) + 0.0012f), length(_e303))));
    let _e308 = col;
    let _e309 = ink;
    let _e310 = env;
    return mix(_e308, glt_pen, vec4(((_e309 * _e310) * 1f)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
