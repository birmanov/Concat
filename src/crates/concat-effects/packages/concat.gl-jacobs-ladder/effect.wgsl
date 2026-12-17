// SPDX-License-Identifier: MIT
// JacobsLadder from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_bow: f32 = 0.22f;

const glt_crackle: f32 = 0.6f;

const glt_glowColor: vec4<f32> = vec4<f32>(0.62f, 0.48f, 1f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_jlHash(p_4: vec2<f32>) -> f32 {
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

fn glt_jlNoise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e8 = p_7;
    i = floor(_e8);
    let _e11 = p_7;
    let _e12 = i;
    f = (_e11 - _e12);
    let _e15 = f;
    let _e16 = f;
    let _e20 = f;
    f = ((_e15 * _e16) * (vec2(3f) - (2f * _e20)));
    let _e25 = i;
    let _e26 = glt_jlHash(_e25);
    let _e27 = i;
    let _e32 = glt_jlHash((_e27 + vec2<f32>(1f, 0f)));
    let _e33 = f;
    let _e36 = i;
    let _e41 = glt_jlHash((_e36 + vec2<f32>(0f, 1f)));
    let _e42 = i;
    let _e47 = glt_jlHash((_e42 + vec2<f32>(1f, 1f)));
    let _e48 = f;
    let _e51 = f;
    return ((mix(mix(_e26, _e32, _e33.x), mix(_e41, _e47, _e48.x), _e51.y) * 2f) - 1f);
}

fn glt_jlJag(x: f32, t: f32) -> f32 {
    var x_1: f32;
    var t_1: f32;

    x_1 = x;
    t_1 = t;
    let _e10 = x_1;
    let _e13 = t_1;
    let _e15 = glt_jlNoise(vec2<f32>((_e10 * 4f), _e13));
    let _e18 = x_1;
    let _e21 = t_1;
    let _e27 = glt_jlNoise(vec2<f32>((_e18 * 13f), ((_e21 * 1.7f) + 3.1f)));
    let _e31 = x_1;
    let _e34 = t_1;
    let _e40 = glt_jlNoise(vec2<f32>((_e31 * 38f), ((_e34 * 2.9f) + 7.4f)));
    return (((_e15 * 0.45f) + (_e27 * 0.33f)) + (_e40 * 0.22f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t_2: f32;
    var u: f32;
    var amp: f32 = 0.048f;
    var b: f32;
    var climb: f32;
    var y0_: f32;
    var c: f32;
    var dy: f32;
    var slope: f32;
    var norm: f32;
    var d: f32;
    var c2_: f32;
    var d2_: f32;
    var env: f32;
    var buzz: f32;
    var heat: f32;
    var sx: f32;
    var col: vec4<f32>;
    var after: f32;
    var g: vec3<f32> = vec3<f32>(0.62f, 0.48f, 1f);
    var ga: f32 = 1f;
    var q: vec2<f32>;
    var roots: f32;
    var core: f32;
    var halo: f32;
    var light: vec3<f32>;

    uv_1 = uv;
    let _e8 = glt_progress;
    t_2 = (_e8 * 40f);
    let _e12 = uv_1;
    u = ((_e12.x * 2f) - 1f);
    let _e25 = glt_progress;
    b = (glt_bow * (0.4f + (0.6f * _e25)));
    let _e30 = glt_progress;
    let _e31 = glt_progress;
    let _e32 = glt_progress;
    climb = mix(_e30, (_e31 * _e32), 0.35f);
    let _e37 = b;
    let _e39 = amp;
    let _e44 = amp;
    let _e48 = climb;
    y0_ = mix(((-(_e37) - _e39) - 0.06f), ((1f + _e44) + 0.06f), _e48);
    let _e51 = y0_;
    let _e52 = b;
    let _e54 = u;
    let _e55 = u;
    let _e60 = amp;
    let _e61 = uv_1;
    let _e63 = glt_ratio;
    let _e65 = t_2;
    let _e66 = glt_jlJag((_e61.x * _e63), _e65);
    c = ((_e51 + (_e52 * (1f - (_e54 * _e55)))) + (_e60 * _e66));
    let _e70 = uv_1;
    let _e72 = c;
    dy = (_e70.y - _e72);
    let _e77 = b;
    let _e79 = u;
    let _e81 = glt_ratio;
    slope = (((-4f * _e77) * _e79) / _e81);
    let _e85 = slope;
    let _e86 = slope;
    norm = inverseSqrt((1f + (_e85 * _e86)));
    let _e91 = dy;
    let _e93 = norm;
    d = (abs(_e91) * _e93);
    let _e96 = c;
    let _e97 = amp;
    let _e100 = uv_1;
    let _e102 = glt_ratio;
    let _e108 = t_2;
    let _e113 = glt_jlJag((((_e100.x * _e102) * 0.7f) + 5.3f), ((_e108 * 0.8f) + 20f));
    let _e116 = u;
    let _e117 = u;
    c2_ = (_e96 + (((_e97 * 1.4f) * _e113) * (1f - (_e116 * _e117))));
    let _e123 = uv_1;
    let _e125 = c2_;
    let _e128 = norm;
    d2_ = (abs((_e123.y - _e125)) * _e128);
    let _e133 = glt_progress;
    let _e138 = glt_progress;
    env = (smoothstep(0f, 0.06f, _e133) * (1f - smoothstep(0.94f, 1f, _e138)));
    let _e143 = env;
    let _e146 = t_2;
    let _e151 = glt_jlNoise(vec2<f32>((_e146 * 3f), 1f));
    buzz = (_e143 * (0.85f + (0.15f * _e151)));
    let _e156 = env;
    let _e157 = dy;
    let _e167 = dy;
    heat = ((_e156 * exp((-(max(_e157, 0f)) / 0.12f))) * smoothstep(0f, 0.01f, _e167));
    let _e171 = uv_1;
    let _e173 = uv_1;
    let _e175 = glt_ratio;
    let _e179 = uv_1;
    let _e183 = t_2;
    let _e188 = glt_jlNoise(vec2<f32>(((_e173.x * _e175) * 14f), ((_e179.y * 20f) - (_e183 * 0.6f))));
    let _e191 = heat;
    sx = (_e171.x + ((_e188 * 0.012f) * _e191));
    let _e195 = uv_1;
    let _e196 = glt_getToColor(_e195);
    let _e199 = sx;
    let _e204 = uv_1;
    let _e207 = glt_getFromColor(vec2<f32>((1f - abs((1f - abs(_e199)))), _e204.y));
    let _e211 = dy;
    col = mix(_e196, _e207, vec4(smoothstep(-0.06f, 0f, _e211)));
    let _e216 = env;
    let _e217 = dy;
    let _e228 = dy;
    after = ((_e216 * exp((min(_e217, 0f) / 0.18f))) * (1f - smoothstep(-0.02f, 0f, _e228)));
    let _e246 = col;
    let _e248 = col;
    let _e252 = ga;
    let _e254 = buzz;
    let _e256 = d;
    let _e264 = col;
    let _e267 = min((_e248.xyz * (1f + (((0.2f * _e252) * _e254) * exp((-(_e256) / 0.06f))))), vec3(_e264.w));
    col.x = _e267.x;
    col.y = _e267.y;
    col.z = _e267.z;
    let _e274 = col;
    let _e276 = col;
    let _e278 = col;
    let _e282 = g;
    let _e284 = col;
    let _e293 = col;
    let _e299 = after;
    let _e300 = ga;
    let _e305 = mix(_e276.xyz, ((_e278.xyz * 0.75f) + (_e282 * ((0.35f * dot(_e284.xyz, vec3<f32>(0.3f, 0.59f, 0.11f))) + (0.1f * _e293.w)))), vec3(((_e299 * _e300) * 0.6f)));
    col.x = _e305.x;
    col.y = _e305.y;
    col.z = _e305.z;
    let _e312 = uv_1;
    let _e315 = uv_1;
    let _e319 = glt_ratio;
    let _e321 = dy;
    q = vec2<f32>((min(_e312.x, (1f - _e315.x)) * _e319), _e321);
    let _e324 = q;
    roots = exp((-(length(_e324)) / 0.02f));
    let _e331 = ga;
    let _e332 = buzz;
    let _e337 = d;
    let _e341 = d;
    let _e352 = d2_;
    let _e358 = roots;
    core = ((_e331 * _e332) * ((((1f - smoothstep(0f, 0.0035f, _e337)) + (0.5f * exp((-(_e341) / 0.006f)))) + (0.5f * (1f - smoothstep(0f, 0.0025f, _e352)))) + (0.8f * _e358)));
    let _e363 = ga;
    let _e364 = buzz;
    let _e367 = d;
    let _e374 = d;
    let _e382 = d2_;
    let _e390 = q;
    halo = ((_e363 * _e364) * ((((0.5f * exp((-(_e367) / 0.025f))) + (0.25f * exp((-(_e374) / 0.09f)))) + (0.25f * exp((-(_e382) / 0.012f)))) + (0.6f * exp((-(length(_e390)) / 0.06f)))));
    let _e402 = g;
    let _e406 = core;
    let _e408 = g;
    let _e409 = halo;
    light = clamp(((mix(vec3(1f), _e402, vec3(0.15f)) * _e406) + (_e408 * _e409)), vec3(0f), vec3(1f));
    let _e418 = col;
    let _e420 = col;
    let _e422 = light;
    let _e424 = col;
    let _e429 = (_e420.xyz + (_e422 * (vec3(1f) - _e424.xyz)));
    col.x = _e429.x;
    col.y = _e429.y;
    col.z = _e429.z;
    let _e437 = col;
    let _e439 = light;
    let _e441 = light;
    let _e443 = light;
    let _e448 = col;
    col.w = (_e437.w + (max(_e439.x, max(_e441.y, _e443.z)) * (1f - _e448.w)));
    let _e453 = col;
    return _e453;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
