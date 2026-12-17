// SPDX-License-Identifier: MIT
// Cymatics from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_modeX: f32 = 3f;

const glt_modeY: f32 = 5f;

const glt_lineWidth: f32 = 0.45f;

const glt_PI: f32 = 3.1415927f;

const glt_GRAINS: f32 = 140f;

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
    let _e10 = p_5;
    p3_ = fract((vec3<f32>(_e10.xyx) * 0.1031f));
    let _e17 = p3_;
    let _e18 = p3_;
    let _e19 = p3_;
    p3_ = (_e17 + vec3(dot(_e18, (_e19.yzx + vec3(33.33f)))));
    let _e27 = p3_;
    let _e29 = p3_;
    let _e32 = p3_;
    return fract(((_e27.x + _e29.y) * _e32.z));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e12 = v_1;
    let _e14 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e12 - (floor((_e12 / _e14)) * _e14)))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t: f32;
    var side: f32;
    var toPlate: vec2<f32>;
    var p_6: vec2<f32>;
    var n: f32 = 9.424778f;
    var m: f32 = 15.707964f;
    var c: f32;
    var cn: vec2<f32>;
    var cm: vec2<f32>;
    var sn: vec2<f32>;
    var sm: vec2<f32>;
    var f: f32;
    var g: vec2<f32>;
    var gl2_: f32;
    var x: f32;
    var gather: f32;
    var w: f32;
    var shake: f32;
    var gid: vec2<f32>;
    var r1_: f32;
    var r2_: f32;
    var r3_: f32;
    var k: f32;
    var d: vec2<f32>;
    var jit: vec2<f32>;
    var sand: vec4<f32>;
    var gn: f32;
    var even: f32;
    var s: f32;
    var lit: f32;
    var relief: f32;
    var hop: f32;
    var thr: f32;
    var a: f32;
    var plate: vec4<f32>;
    var sh: f32;

    uv_1 = uv;
    let _e10 = glt_progress;
    t = _e10;
    let _e12 = glt_ratio;
    side = min(_e12, 1f);
    let _e16 = glt_ratio;
    let _e19 = side;
    toPlate = (vec2<f32>(_e16, 1f) / vec2(_e19));
    let _e23 = uv_1;
    let _e27 = toPlate;
    p_6 = (((_e23 - vec2(0.5f)) * _e27) + vec2(0.5f));
    c = (1f - (2f * smoothstep(0f, 1f, 2f)));
    let _e53 = n;
    let _e54 = p_6;
    cn = cos((_e53 * _e54));
    let _e58 = m;
    let _e59 = p_6;
    cm = cos((_e58 * _e59));
    let _e63 = n;
    let _e64 = p_6;
    sn = sin((_e63 * _e64));
    let _e68 = m;
    let _e69 = p_6;
    sm = sin((_e68 * _e69));
    let _e73 = cn;
    let _e75 = cm;
    let _e78 = c;
    let _e79 = cm;
    let _e82 = cn;
    f = ((_e73.x * _e75.y) + ((_e78 * _e79.x) * _e82.y));
    let _e87 = n;
    let _e88 = sn;
    let _e91 = cm;
    let _e94 = c;
    let _e95 = m;
    let _e97 = sm;
    let _e100 = cn;
    let _e104 = m;
    let _e105 = cn;
    let _e108 = sm;
    let _e111 = c;
    let _e112 = n;
    let _e114 = cm;
    let _e117 = sn;
    g = -(vec2<f32>((((_e87 * _e88.x) * _e91.y) + (((_e94 * _e95) * _e97.x) * _e100.y)), (((_e104 * _e105.x) * _e108.y) + (((_e111 * _e112) * _e114.x) * _e117.y))));
    let _e124 = g;
    let _e125 = g;
    gl2_ = max(dot(_e124, _e125), 0.001f);
    let _e130 = t;
    x = clamp((_e130 / 0.55f), 0f, 1f);
    let _e137 = x;
    let _e140 = x;
    gather = (_e137 * (1.6f - (0.6f * _e140)));
    let _e146 = gather;
    let _e151 = t;
    w = (mix(3.2f, glt_lineWidth, _e146) * (1f - smoothstep(0.5f, 0.97f, _e151)));
    let _e158 = t;
    let _e164 = t;
    shake = (smoothstep(0f, 0.08f, _e158) * (1f - (0.6f * smoothstep(0.4f, 0.75f, _e164))));
    let _e170 = uv_1;
    let _e171 = glt_ratio;
    gid = floor(((_e170 * vec2<f32>(_e171, 1f)) * glt_GRAINS));
    let _e178 = gid;
    let _e179 = glt_hash12_(_e178);
    r1_ = _e179;
    let _e181 = gid;
    let _e185 = glt_hash12_((_e181 + vec2(17.3f)));
    r2_ = _e185;
    let _e187 = gid;
    let _e191 = glt_hash12_((_e187 + vec2(41.7f)));
    r3_ = _e191;
    let _e194 = w;
    k = (3.2f / max(_e194, glt_lineWidth));
    let _e198 = g;
    let _e199 = gl2_;
    let _e202 = f;
    let _e203 = k;
    let _e209 = f;
    d = ((_e198 / vec2(_e199)) * (clamp((_e202 * _e203), -2f, 2f) - _e209));
    let _e213 = d;
    let _e216 = t;
    let _e219 = d;
    d = (_e213 * (smoothstep(0f, 0.1f, _e216) / (1f + (length(_e219) / 0.1f))));
    let _e226 = r1_;
    let _e227 = r2_;
    let _e234 = shake;
    let _e236 = t;
    let _e239 = r1_;
    jit = ((((vec2<f32>(_e226, _e227) - vec2(0.5f)) * 0.004f) * _e234) * sin(((_e236 * 48f) + (_e239 * 6.28f))));
    let _e246 = uv_1;
    let _e247 = d;
    let _e248 = jit;
    let _e250 = toPlate;
    let _e253 = glt_mirror((_e246 + ((_e247 + _e248) / _e250)));
    let _e254 = glt_getFromColor(_e253);
    sand = _e254;
    let _e256 = gl2_;
    gn = sqrt(_e256);
    let _e260 = gn;
    let _e272 = gather;
    even = mix(1f, clamp((_e260 / 12.01176f), 0.45f, 1.6f), _e272);
    let _e275 = f;
    let _e277 = w;
    let _e278 = even;
    s = (abs(_e275) / max((_e277 * _e278), 0.0001f));
    let _e284 = s;
    let _e287 = f;
    let _e290 = g;
    let _e292 = gn;
    lit = (dot((((min(_e284, 1.2f) * sign(_e287)) * _e290) / vec2(_e292)), vec2<f32>(-0.7071f, 0.7071f)) * 0.3f);
    let _e305 = t;
    relief = smoothstep(0.08f, 0.4f, _e305);
    let _e308 = sand;
    let _e310 = sand;
    let _e313 = shake;
    let _e314 = r1_;
    let _e321 = relief;
    let _e322 = lit;
    let _e325 = (_e310.xyz * ((1f + ((_e313 * (_e314 - 0.5f)) * 0.14f)) + (_e321 * _e322)));
    sand.x = _e325.x;
    sand.y = _e325.y;
    sand.z = _e325.z;
    let _e334 = t;
    hop = smoothstep(0.6f, 0.97f, _e334);
    let _e339 = r2_;
    thr = (0.72f + (0.4f * _e339));
    let _e344 = thr;
    let _e347 = thr;
    let _e350 = s;
    let _e353 = hop;
    let _e354 = r3_;
    a = ((1f - smoothstep((_e344 - 0.06f), (_e347 + 0.06f), _e350)) * step(_e353, ((_e354 * 0.9f) + 0.05f)));
    let _e362 = uv_1;
    let _e363 = glt_getToColor(_e362);
    plate = _e363;
    let _e368 = s;
    let _e373 = gather;
    let _e376 = hop;
    sh = ((((1f - smoothstep(1f, 1.7f, _e368)) * 0.3f) * _e373) * (1f - _e376));
    let _e380 = plate;
    let _e382 = plate;
    let _e385 = sh;
    let _e387 = (_e382.xyz * (1f - _e385));
    plate.x = _e387.x;
    plate.y = _e387.y;
    plate.z = _e387.z;
    let _e394 = plate;
    let _e395 = sand;
    let _e396 = a;
    return mix(_e394, _e395, vec4(_e396));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
