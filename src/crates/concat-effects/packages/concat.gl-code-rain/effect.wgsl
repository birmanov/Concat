// SPDX-License-Identifier: MIT
// CodeRain from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_cellSize: f32 = 0.045f;

const glt_trail: f32 = 0.5f;

const glt_tint: f32 = 0.5f;

const glt_glow: vec4<f32> = vec4<f32>(0.2f, 1f, 0.4f, 1f);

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

fn glt_hash42_(p_6: vec2<f32>) -> vec4<f32> {
    var p_7: vec2<f32>;
    var p4_: vec4<f32>;

    p_7 = p_6;
    let _e9 = p_7;
    p4_ = fract((vec4<f32>(_e9.xyxy) * vec4<f32>(0.1031f, 0.103f, 0.0973f, 0.1099f)));
    let _e20 = p4_;
    let _e21 = p4_;
    let _e22 = p4_;
    p4_ = (_e20 + vec4(dot(_e21, (_e22.wzxy + vec4(33.33f)))));
    let _e30 = p4_;
    let _e32 = p4_;
    let _e35 = p4_;
    return fract(((_e30.xxyz + _e32.yzzw) * _e35.zywx));
}

fn glt_band(d: vec4<f32>) -> vec4<f32> {
    var d_1: vec4<f32>;

    d_1 = d;
    let _e12 = d_1;
    return (vec4(1f) - smoothstep(vec4(0.3f), vec4(0.6f), _e12));
}

fn glt_glyph(cell: vec2<f32>, t: f32, local: vec2<f32>) -> f32 {
    var cell_1: vec2<f32>;
    var t_1: f32;
    var local_1: vec2<f32>;
    var b: vec2<f32>;
    var x: f32;
    var y: f32;
    var d_2: f32;
    var x04_: f32;
    var y06_: f32;
    var y03_: f32;
    var y36_: f32;
    var seed: vec2<f32>;
    var sa: vec4<f32>;
    var sb: vec4<f32>;
    var sc: vec4<f32>;
    var on: f32;

    cell_1 = cell;
    t_1 = t;
    local_1 = local;
    let _e13 = local_1;
    b = ((_e13 * vec2<f32>(6f, 8f)) - vec2(0.5f));
    let _e22 = b;
    x = _e22.x;
    let _e25 = b;
    y = _e25.y;
    let _e29 = y;
    d_2 = (0.667f * _e29);
    let _e32 = x;
    x04_ = (abs((_e32 - 2f)) - 2f);
    let _e39 = y;
    y06_ = (abs((_e39 - 3f)) - 3f);
    let _e46 = y;
    y03_ = (abs((_e46 - 1.5f)) - 1.5f);
    let _e53 = y;
    y36_ = (abs((_e53 - 4.5f)) - 1.5f);
    let _e60 = cell_1;
    let _e61 = t_1;
    seed = (_e60 + (_e61 * vec2<f32>(37f, 61f)));
    let _e68 = y;
    let _e69 = y;
    let _e72 = y;
    let _e75 = x;
    let _e76 = d_2;
    let _e80 = glt_band(abs(vec4<f32>(_e68, (_e69 - 3f), (_e72 - 6f), (_e75 - _e76))));
    let _e81 = x04_;
    let _e82 = x04_;
    let _e83 = x04_;
    let _e84 = y06_;
    let _e86 = glt_band(vec4<f32>(_e81, _e82, _e83, _e84));
    sa = (_e80 * _e86);
    let _e89 = x;
    let _e90 = x;
    let _e91 = x;
    let _e94 = x;
    let _e99 = glt_band(abs(vec4<f32>(_e89, _e90, (_e91 - 4f), (_e94 - 4f))));
    let _e100 = y03_;
    let _e101 = y36_;
    let _e102 = y03_;
    let _e103 = y36_;
    let _e105 = glt_band(vec4<f32>(_e100, _e101, _e102, _e103));
    sb = (_e99 * _e105);
    let _e108 = x;
    let _e111 = x;
    let _e114 = x;
    let _e115 = d_2;
    let _e119 = y;
    let _e124 = glt_band(abs(vec4<f32>((_e108 - 2f), (_e111 - 2f), ((_e114 + _e115) - 4f), (_e119 - 1f))));
    let _e125 = y03_;
    let _e126 = y36_;
    let _e127 = y06_;
    let _e128 = x;
    let _e135 = glt_band(vec4<f32>(_e125, _e126, _e127, (abs((_e128 - 2f)) - 1f)));
    sc = (_e124 * _e135);
    let _e139 = seed;
    let _e140 = glt_hash42_(_e139);
    let _e143 = sa;
    on = dot(step(vec4(0.68f), _e140), _e143);
    let _e146 = on;
    let _e148 = seed;
    let _e152 = glt_hash42_((_e148 + vec2(41f)));
    let _e155 = sb;
    on = (_e146 + dot(step(vec4(0.68f), _e152), _e155));
    let _e158 = on;
    let _e160 = seed;
    let _e164 = glt_hash42_((_e160 + vec2(83f)));
    let _e167 = sc;
    on = (_e158 + dot(step(vec4(0.68f), _e164), _e167));
    let _e170 = on;
    return min(_e170, 1f);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var h: f32 = 0.045f;
    var dims: vec2<f32>;
    var fp: vec2<f32>;
    var grid: vec2<f32>;
    var cell_2: vec2<f32>;
    var local_2: vec2<f32>;
    var rc: f32;
    var r1_: f32;
    var r2_: f32;
    var r3_: f32;
    var T: f32;
    var len: f32;
    var u: f32;
    var head: f32;
    var dy: f32;
    var a: vec4<f32>;
    var b_1: vec4<f32>;
    var cuv: vec2<f32>;
    var ca: vec4<f32>;
    var lum: f32;
    var hue: vec3<f32>;
    var ink: vec3<f32>;
    var near: f32;
    var dim: f32;
    var g: f32;
    var passed: f32;
    var slow: f32;
    var fast: f32;
    var chr: f32;
    var code: vec3<f32>;
    var fade: f32;
    var shade: f32;
    var hot: f32;
    var col: vec3<f32>;
    var stream: vec3<f32>;
    var yy: f32;
    var halo: f32;
    var rgb: vec3<f32>;

    uv_1 = uv;
    let _e14 = h;
    let _e16 = h;
    dims = vec2<f32>((0.75f * _e14), _e16);
    let _e19 = uv_1;
    let _e21 = glt_ratio;
    let _e24 = uv_1;
    fp = vec2<f32>((_e19.x * _e21), (1f - _e24.y));
    let _e29 = fp;
    let _e30 = dims;
    grid = ((_e29 / _e30) + vec2<f32>(0.389f, 0.278f));
    let _e37 = grid;
    cell_2 = floor(_e37);
    let _e40 = grid;
    let _e41 = cell_2;
    local_2 = (_e40 - _e41);
    let _e44 = cell_2;
    let _e49 = glt_hash12_((_e44 + vec2<f32>(97f, 131f)));
    rc = _e49;
    let _e51 = cell_2;
    let _e55 = glt_hash12_(vec2<f32>(_e51.x, 11f));
    r1_ = _e55;
    let _e57 = cell_2;
    let _e61 = glt_hash12_(vec2<f32>(_e57.x, 23f));
    r2_ = _e61;
    let _e63 = cell_2;
    let _e67 = glt_hash12_(vec2<f32>(_e63.x, 37f));
    r3_ = _e67;
    let _e69 = glt_progress;
    let _e70 = glt_progress;
    let _e71 = glt_progress;
    let _e75 = glt_progress;
    T = mix(_e69, ((_e70 * _e71) * (3f - (2f * _e75))), 0.5f);
    let _e86 = r3_;
    len = (0.5f * (0.5f + _e86));
    let _e90 = T;
    let _e94 = r1_;
    let _e99 = r2_;
    u = clamp((((_e90 - 0.03f) - (0.5f * _e94)) / (0.3f + (0.12f * _e99))), 0f, 1f);
    let _e110 = h;
    let _e112 = len;
    let _e114 = u;
    let _e117 = u;
    head = mix(-0.2f, ((1f + _e110) + _e112), (_e114 * (0.7f + (0.3f * _e117))));
    let _e123 = head;
    let _e124 = cell_2;
    let _e128 = h;
    dy = (_e123 - ((_e124.y - 0.278f) * _e128));
    let _e132 = uv_1;
    let _e133 = glt_getFromColor(_e132);
    a = _e133;
    let _e135 = uv_1;
    let _e136 = glt_getToColor(_e135);
    b_1 = _e136;
    let _e138 = cell_2;
    let _e142 = dims;
    let _e145 = glt_ratio;
    let _e148 = cell_2;
    let _e152 = h;
    cuv = clamp(vec2<f32>((((_e138.x + 0.111f) * _e142.x) / _e145), (1f - ((_e148.y + 0.222f) * _e152))), vec2(0f), vec2(1f));
    let _e162 = cuv;
    let _e163 = glt_getFromColor(_e162);
    ca = _e163;
    let _e165 = ca;
    lum = dot(_e165.xyz, vec3<f32>(0.299f, 0.587f, 0.114f));
    let _e173 = ca;
    let _e175 = ca;
    let _e177 = ca;
    let _e179 = ca;
    hue = (_e173.xyz / vec3(max(max(_e175.x, max(_e177.y, _e179.z)), 0.05f)));
    let _e204 = hue;
    let _e210 = lum;
    ink = (mix(vec3<f32>(0.2f, 1f, 0.4f), _e204, vec3(0.5f)) * (0.1f + (0.6f * _e210)));
    let _e218 = dy;
    near = smoothstep(-0.15f, 0f, _e218);
    let _e223 = T;
    let _e225 = near;
    dim = max(smoothstep(0f, 0.3f, _e223), _e225);
    let _e230 = T;
    let _e232 = rc;
    let _e236 = near;
    g = max(smoothstep(0f, 0.2f, (_e230 - (0.12f * _e232))), _e236);
    let _e240 = dy;
    passed = step(0f, _e240);
    let _e243 = T;
    let _e246 = rc;
    let _e250 = floor(((_e243 * 12f) + (_e246 * 7f)));
    slow = (_e250 - (floor((_e250 / 32f)) * 32f));
    let _e258 = T;
    let _e261 = rc;
    let _e265 = floor(((_e258 * 40f) + (_e261 * 13f)));
    fast = (32f + (_e265 - (floor((_e265 / 32f)) * 32f)));
    let _e273 = cell_2;
    let _e274 = slow;
    let _e275 = fast;
    let _e276 = passed;
    let _e278 = local_2;
    let _e279 = glt_glyph(_e273, mix(_e274, _e275, _e276), _e278);
    chr = _e279;
    let _e281 = a;
    let _e285 = dim;
    let _e289 = ink;
    let _e290 = chr;
    let _e292 = g;
    code = ((_e281.xyz * (1f - (0.8f * _e285))) + ((_e289 * _e290) * _e292));
    let _e297 = dy;
    let _e298 = len;
    fade = clamp((1f - (_e297 / _e298)), 0f, 1f);
    let _e307 = len;
    let _e309 = len;
    let _e310 = dy;
    shade = (1f - smoothstep((0.3f * _e307), _e309, _e310));
    let _e315 = h;
    let _e317 = h;
    let _e319 = dy;
    hot = (1f - smoothstep(_e315, (3f * _e317), _e319));
    let _e338 = hot;
    col = (mix(vec3<f32>(0.24000001f, 1.2f, 0.48000002f), vec3(1f), vec3((0.8f * _e338))) * 1f);
    let _e349 = b_1;
    let _e353 = shade;
    let _e357 = col;
    let _e358 = chr;
    let _e360 = fade;
    let _e362 = fade;
    let _e365 = hot;
    let _e366 = fade;
    stream = ((_e349.xyz * (1f - (0.8f * _e353))) + ((_e357 * _e358) * ((_e360 * (2f - _e362)) + (_e365 * _e366))));
    let _e372 = head;
    let _e373 = fp;
    let _e377 = h;
    yy = ((_e372 - _e373.y) / (1.5f * _e377));
    let _e382 = u;
    let _e385 = u;
    let _e388 = yy;
    let _e390 = yy;
    let _e397 = local_2;
    halo = ((((1.6f * _e382) * (1f - _e385)) * exp((-(_e388) * _e390))) * (1f - smoothstep(0.25f, 0.5f, abs((_e397.x - 0.5f)))));
    let _e406 = code;
    let _e407 = stream;
    let _e408 = passed;
    let _e427 = halo;
    rgb = (mix(_e406, _e407, vec3(_e408)) + (vec3<f32>(0.2f, 1f, 0.4f) * _e427));
    let _e431 = rgb;
    let _e436 = clamp(_e431, vec3(0f), vec3(1f));
    let _e437 = a;
    let _e439 = b_1;
    let _e441 = a;
    let _e443 = shade;
    let _e445 = passed;
    return vec4<f32>(_e436.x, _e436.y, _e436.z, mix(_e437.w, mix(_e439.w, _e441.w, _e443), _e445));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
