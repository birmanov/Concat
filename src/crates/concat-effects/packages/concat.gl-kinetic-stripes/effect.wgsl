// SPDX-License-Identifier: MIT
// KineticStripes from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_stripes: f32 = 8f;

const glt_angle: f32 = 0.65f;

const glt_twist: f32 = 0.6f;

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
    var env: f32;
    var p_4: vec2<f32>;
    var theta: f32;
    var dir: vec2<f32>;
    var perp: vec2<f32>;
    var across: f32;
    var along: f32;
    var scaled: f32;
    var bandId: f32;
    var bandPos: f32;
    var alt: f32;
    var aa: f32 = 0.015f;
    var ripple: f32;
    var halfWidth: f32;
    var dist: f32;
    var mask: f32;
    var driftDir: vec2<f32>;
    var fromUV: vec2<f32>;
    var toUV: vec2<f32>;
    var fromCol: vec4<f32>;
    var toCol: vec4<f32>;
    var result: vec4<f32>;
    var edge: f32;

    uv_1 = uv;
    let _e9 = glt_progress;
    env = sin((_e9 * glt_PI));
    let _e13 = uv_1;
    let _e17 = glt_ratio;
    p_4 = ((_e13 - vec2(0.5f)) * vec2<f32>(_e17, 1f));
    let _e22 = p_4;
    let _e25 = glt_progress;
    theta = (glt_angle + ((glt_twist * length(_e22)) * _e25));
    let _e29 = theta;
    let _e31 = theta;
    dir = vec2<f32>(cos(_e29), sin(_e31));
    let _e35 = dir;
    let _e38 = dir;
    perp = vec2<f32>(-(_e35.y), _e38.x);
    let _e42 = p_4;
    let _e43 = dir;
    across = dot(_e42, _e43);
    let _e46 = p_4;
    let _e47 = perp;
    along = dot(_e46, _e47);
    let _e50 = across;
    scaled = (_e50 * glt_stripes);
    let _e53 = scaled;
    bandId = floor(_e53);
    let _e56 = scaled;
    bandPos = fract(_e56);
    let _e59 = bandId;
    alt = (((_e59 - (floor((_e59 / 2f)) * 2f)) * 2f) - 1f);
    let _e73 = along;
    let _e76 = alt;
    let _e78 = glt_progress;
    let _e81 = alt;
    let _e86 = env;
    ripple = ((0.04f * sin((((_e73 * 5f) * _e76) + ((_e78 * 6.2831855f) * _e81)))) * _e86);
    let _e92 = glt_progress;
    let _e94 = ripple;
    halfWidth = (mix(-0.02f, 0.52f, _e92) + _e94);
    let _e97 = bandPos;
    dist = abs((_e97 - 0.5f));
    let _e102 = halfWidth;
    let _e103 = aa;
    let _e105 = halfWidth;
    let _e106 = aa;
    let _e108 = dist;
    mask = smoothstep((_e102 + _e103), (_e105 - _e106), _e108);
    let _e111 = perp;
    let _e112 = alt;
    driftDir = ((_e111 * _e112) * 0.045f);
    let _e117 = uv_1;
    let _e118 = driftDir;
    let _e119 = glt_progress;
    fromUV = clamp((_e117 - (_e118 * _e119)), vec2(0f), vec2(1f));
    let _e128 = uv_1;
    let _e129 = driftDir;
    let _e131 = glt_progress;
    toUV = clamp((_e128 + (_e129 * (1f - _e131))), vec2(0f), vec2(1f));
    let _e141 = fromUV;
    let _e142 = glt_getFromColor(_e141);
    fromCol = _e142;
    let _e144 = toUV;
    let _e145 = glt_getToColor(_e144);
    toCol = _e145;
    let _e147 = fromCol;
    let _e148 = toCol;
    let _e149 = mask;
    result = mix(_e147, _e148, vec4(_e149));
    let _e153 = aa;
    let _e157 = dist;
    let _e158 = halfWidth;
    let _e162 = env;
    edge = (smoothstep((_e153 * 2.8f), 0f, abs((_e157 - _e158))) * _e162);
    let _e165 = result;
    let _e167 = result;
    let _e171 = edge;
    let _e173 = result;
    let _e176 = (_e167.xyz + ((vec3(0.14f) * _e171) * _e173.w));
    result.x = _e176.x;
    result.y = _e176.y;
    result.z = _e176.z;
    let _e183 = result;
    return _e183;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
