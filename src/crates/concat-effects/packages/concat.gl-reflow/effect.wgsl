// SPDX-License-Identifier: MIT
// Reflow from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_lines: i32 = 7i;

const glt_paper: vec4<f32> = vec4<f32>(0.96f, 0.95f, 0.92f, 1f);

const glt_EDGE: f32 = 0.002f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_ease(x: f32) -> f32 {
    var x_1: f32;
    var local: f32;

    x_1 = x;
    let _e8 = x_1;
    if (_e8 < 0.5f) {
        let _e12 = x_1;
        let _e14 = x_1;
        let _e16 = x_1;
        local = (((4f * _e12) * _e14) * _e16);
    } else {
        let _e21 = x_1;
        let _e25 = x_1;
        let _e29 = x_1;
        local = (1f - (((4f * (1f - _e21)) * (1f - _e25)) * (1f - _e29)));
    }
    let _e34 = local;
    return _e34;
}

fn glt_box(uv: vec2<f32>, x0_: f32, w: f32, env: f32, incoming: bool) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var x0_1: f32;
    var w_1: f32;
    var env_1: f32;
    var incoming_1: bool;
    var n: f32 = 7f;
    var row: f32;
    var line: f32;
    var yin: f32;
    var space: f32;
    var q: f32;
    var src: f32;
    var xin: f32;
    var s: vec2<f32>;
    var local_1: vec4<f32>;
    var c: vec4<f32>;
    var lead: f32;
    var d: f32;
    var ink: f32;
    var inBox: f32;
    var local_2: f32;
    var below: f32;
    var bg: vec4<f32> = glt_paper;

    uv_1 = uv;
    x0_1 = x0_;
    w_1 = w;
    env_1 = env;
    incoming_1 = incoming;
    let _e22 = uv_1;
    let _e25 = n;
    row = ((1f - _e22.y) * _e25);
    let _e28 = row;
    line = floor(_e28);
    let _e31 = row;
    let _e32 = line;
    yin = (_e31 - _e32);
    let _e36 = env_1;
    space = (0.04f * _e36);
    let _e39 = line;
    let _e40 = w_1;
    let _e42 = uv_1;
    let _e44 = x0_1;
    let _e47 = w_1;
    q = ((_e39 * _e40) + clamp((_e42.x - _e44), 0f, _e47));
    let _e51 = q;
    let _e53 = space;
    src = floor((_e51 / (1f + _e53)));
    let _e58 = q;
    let _e59 = src;
    let _e61 = space;
    xin = (_e58 - (_e59 * (1f + _e61)));
    let _e66 = xin;
    let _e69 = space;
    if (_e66 > (1f + (0.5f * _e69))) {
        {
            let _e73 = src;
            src = (_e73 + 1f);
            let _e76 = xin;
            let _e78 = space;
            xin = (_e76 - (1f + _e78));
        }
    }
    let _e81 = xin;
    let _e86 = src;
    let _e87 = yin;
    let _e89 = n;
    s = vec2<f32>(clamp(_e81, 0f, 1f), (1f - ((_e86 + _e87) / _e89)));
    let _e94 = incoming_1;
    if _e94 {
        let _e95 = s;
        let _e96 = glt_getToColor(_e95);
        local_1 = _e96;
    } else {
        let _e97 = s;
        let _e98 = glt_getFromColor(_e97);
        local_1 = _e98;
    }
    let _e100 = local_1;
    c = _e100;
    let _e103 = env_1;
    lead = (0.06f * _e103);
    let _e106 = yin;
    let _e108 = yin;
    d = min(_e106, (1f - _e108));
    let _e112 = d;
    let _e113 = lead;
    let _e115 = n;
    ink = clamp((((_e112 - _e113) / (glt_EDGE * _e115)) + 1f), 0f, 1f);
    let _e124 = ink;
    let _e125 = xin;
    let _e127 = xin;
    ink = (_e124 * clamp(((min(_e125, (1f - _e127)) / glt_EDGE) + 1f), 0f, 1f));
    let _e137 = uv_1;
    let _e139 = x0_1;
    let _e141 = x0_1;
    let _e142 = w_1;
    let _e144 = uv_1;
    inBox = clamp(((min((_e137.x - _e139), ((_e141 + _e142) - _e144.x)) / glt_EDGE) + 1f), 0f, 1f);
    let _e155 = ink;
    let _e156 = inBox;
    ink = (_e155 * _e156);
    let _e158 = c;
    let _e160 = c;
    let _e164 = env_1;
    let _e169 = d;
    let _e174 = (_e160.xyz * (1f - ((0.2f * _e164) * (1f - smoothstep(0f, 0.2f, _e169)))));
    c.x = _e174.x;
    c.y = _e174.y;
    c.z = _e174.z;
    let _e181 = yin;
    if (_e181 < 0.5f) {
        let _e184 = yin;
        let _e185 = lead;
        local_2 = (_e184 + _e185);
    } else {
        let _e187 = yin;
        let _e189 = lead;
        local_2 = (_e187 - (1f - _e189));
    }
    let _e193 = local_2;
    below = _e193;
    let _e196 = bg;
    let _e198 = bg;
    let _e202 = env_1;
    let _e204 = inBox;
    let _e207 = below;
    let _e211 = row;
    let _e214 = below;
    let _e221 = (_e198.xyz * (1f - (((((0.3f * _e202) * _e204) * step(0f, _e207)) * step(0.5f, _e211)) * exp((-(_e214) / 0.04f)))));
    bg.x = _e221.x;
    bg.y = _e221.y;
    bg.z = _e221.z;
    let _e228 = bg;
    let _e229 = c;
    let _e230 = ink;
    return mix(_e228, _e229, vec4(_e230));
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var w_2: f32;
    var env_2: f32;
    var g: f32;
    var local_3: vec4<f32>;

    uv_3 = uv_2;
    let _e9 = glt_progress;
    let _e10 = glt_ease(_e9);
    w_2 = (1f - _e10);
    let _e14 = w_2;
    let _e17 = w_2;
    env_2 = ((4f * _e14) * (1f - _e17));
    let _e22 = env_2;
    g = (0.012f * _e22);
    let _e25 = uv_3;
    let _e27 = w_2;
    if (_e25.x < _e27) {
        let _e29 = uv_3;
        let _e31 = w_2;
        let _e32 = g;
        let _e34 = env_2;
        let _e36 = glt_box(_e29, 0f, (_e31 - _e32), _e34, false);
        local_3 = _e36;
    } else {
        let _e37 = uv_3;
        let _e38 = w_2;
        let _e39 = g;
        let _e42 = w_2;
        let _e44 = g;
        let _e46 = env_2;
        let _e48 = glt_box(_e37, (_e38 + _e39), ((1f - _e42) - _e44), _e46, true);
        local_3 = _e48;
    }
    let _e50 = local_3;
    return _e50;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
