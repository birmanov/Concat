// SPDX-License-Identifier: MIT
// GlitchFlicker from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by bread; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_frameRate: f32 = 24f;

const glt_rgbOffset: f32 = 0.014f;

const glt_blockAmount: f32 = 0.72f;

const glt_ghostAmount: f32 = 0.62f;

const glt_redCyan: f32 = 0.58f;

const glt_scanline: f32 = 0.075f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_sat(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e11 = x_1;
    return clamp(_e11, 0f, 1f);
}

fn glt_hash12_(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e11 = p_5;
    p_5 = fract((_e11 * vec2<f32>(443.8975f, 397.2973f)));
    let _e17 = p_5;
    let _e18 = p_5;
    let _e19 = p_5;
    p_5 = (_e17 + vec2(dot(_e18, (_e19.yx + vec2(19.19f)))));
    let _e27 = p_5;
    let _e29 = p_5;
    return fract((_e27.x * _e29.y));
}

fn glt_safeUv(uv: vec2<f32>) -> vec2<f32> {
    var uv_1: vec2<f32>;

    uv_1 = uv;
    let _e11 = uv_1;
    return clamp(_e11, vec2(0.001f), vec2(0.999f));
}

fn glt_frameReveal(f: f32) -> f32 {
    var f_1: f32;

    f_1 = f;
    let _e11 = f_1;
    if (_e11 < 0.5f) {
        return 0f;
    }
    let _e15 = f_1;
    if (_e15 < 1.5f) {
        return 0.28f;
    }
    let _e19 = f_1;
    if (_e19 < 2.5f) {
        return 0.43f;
    }
    let _e23 = f_1;
    if (_e23 < 3.5f) {
        return 0.46f;
    }
    let _e27 = f_1;
    if (_e27 < 4.5f) {
        return 0.38f;
    }
    let _e31 = f_1;
    if (_e31 < 5.5f) {
        return 0.48f;
    }
    let _e35 = f_1;
    if (_e35 < 6.5f) {
        return 0.26f;
    }
    let _e39 = f_1;
    if (_e39 < 7.5f) {
        return 0.1f;
    }
    let _e43 = f_1;
    if (_e43 < 8.5f) {
        return 0f;
    }
    let _e47 = f_1;
    if (_e47 < 9.5f) {
        return 0f;
    }
    let _e51 = f_1;
    if (_e51 < 10.5f) {
        return 0.3f;
    }
    let _e55 = f_1;
    if (_e55 < 11.5f) {
        return 0.58f;
    }
    let _e59 = f_1;
    if (_e59 < 12.5f) {
        return 1f;
    }
    let _e63 = f_1;
    if (_e63 < 13.5f) {
        return 0.7f;
    }
    let _e67 = f_1;
    if (_e67 < 14.5f) {
        return 0.42f;
    }
    let _e71 = f_1;
    if (_e71 < 15.5f) {
        return 0.55f;
    }
    let _e75 = f_1;
    if (_e75 < 16.5f) {
        return 0.72f;
    }
    let _e79 = f_1;
    if (_e79 < 17.5f) {
        return 0.88f;
    }
    let _e83 = f_1;
    if (_e83 < 18.5f) {
        return 0.34f;
    }
    let _e87 = f_1;
    if (_e87 < 19.5f) {
        return 0.48f;
    }
    let _e91 = f_1;
    if (_e91 < 20.5f) {
        return 0.56f;
    }
    let _e95 = f_1;
    if (_e95 < 21.5f) {
        return 0.76f;
    }
    let _e99 = f_1;
    if (_e99 < 22.5f) {
        return 0.93f;
    }
    return 1f;
}

fn glt_frameGlitch(f_2: f32) -> f32 {
    var f_3: f32;

    f_3 = f_2;
    let _e11 = f_3;
    if (_e11 < 0.5f) {
        return 0f;
    }
    let _e15 = f_3;
    if (_e15 < 6.5f) {
        return 0.92f;
    }
    let _e19 = f_3;
    if (_e19 < 10.5f) {
        return 0.38f;
    }
    let _e23 = f_3;
    if (_e23 < 11.5f) {
        return 0.78f;
    }
    let _e27 = f_3;
    if (_e27 < 12.5f) {
        return 0.12f;
    }
    let _e31 = f_3;
    if (_e31 < 17.5f) {
        return 0.74f;
    }
    let _e35 = f_3;
    if (_e35 < 22.5f) {
        return 0.88f;
    }
    let _e39 = f_3;
    if (_e39 < 23.5f) {
        return 0.28f;
    }
    return 0f;
}

fn glt_chromaFrom(uv_2: vec2<f32>, amt: f32) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var amt_1: f32;
    var o: vec2<f32>;
    var center: vec4<f32>;

    uv_3 = uv_2;
    amt_1 = amt;
    let _e13 = amt_1;
    o = vec2<f32>(_e13, 0f);
    let _e17 = uv_3;
    let _e18 = glt_safeUv(_e17);
    let _e19 = glt_getFromColor(_e18);
    center = _e19;
    let _e21 = uv_3;
    let _e22 = o;
    let _e24 = glt_safeUv((_e21 + _e22));
    let _e25 = glt_getFromColor(_e24);
    let _e27 = center;
    let _e29 = uv_3;
    let _e30 = o;
    let _e32 = glt_safeUv((_e29 - _e30));
    let _e33 = glt_getFromColor(_e32);
    let _e35 = center;
    return vec4<f32>(_e25.x, _e27.y, _e33.z, _e35.w);
}

fn glt_chromaTo(uv_4: vec2<f32>, amt_2: f32) -> vec4<f32> {
    var uv_5: vec2<f32>;
    var amt_3: f32;
    var o_1: vec2<f32>;
    var center_1: vec4<f32>;

    uv_5 = uv_4;
    amt_3 = amt_2;
    let _e13 = amt_3;
    o_1 = vec2<f32>(_e13, 0f);
    let _e17 = uv_5;
    let _e18 = glt_safeUv(_e17);
    let _e19 = glt_getToColor(_e18);
    center_1 = _e19;
    let _e21 = uv_5;
    let _e22 = o_1;
    let _e24 = glt_safeUv((_e21 - _e22));
    let _e25 = glt_getToColor(_e24);
    let _e27 = center_1;
    let _e29 = uv_5;
    let _e30 = o_1;
    let _e32 = glt_safeUv((_e29 + _e30));
    let _e33 = glt_getToColor(_e32);
    let _e35 = center_1;
    return vec4<f32>(_e25.x, _e27.y, _e33.z, _e35.w);
}

fn glt_blockMask(uv_6: vec2<f32>, f_4: f32) -> f32 {
    var uv_7: vec2<f32>;
    var f_5: f32;
    var big: vec2<f32>;
    var small: vec2<f32>;
    var wide: f32;
    var chunks: f32;
    var verticalCut: f32;

    uv_7 = uv_6;
    f_5 = f_4;
    let _e13 = uv_7;
    big = floor((_e13 * vec2<f32>(4f, 2f)));
    let _e20 = uv_7;
    small = floor((_e20 * vec2<f32>(8f, 4f)));
    let _e28 = big;
    let _e30 = f_5;
    let _e34 = glt_hash12_(vec2<f32>(_e28.x, (_e30 * 1.37f)));
    wide = step(0.48f, _e34);
    let _e38 = small;
    let _e39 = f_5;
    let _e42 = f_5;
    let _e47 = glt_hash12_((_e38 + vec2<f32>((_e39 * 2.11f), (_e42 * 0.73f))));
    chunks = step(0.56f, _e47);
    let _e53 = uv_7;
    let _e57 = f_5;
    let _e60 = glt_hash12_(vec2<f32>(_e57, 4.7f));
    verticalCut = smoothstep(-0.035f, 0.035f, (_e53.x - mix(0.18f, 0.78f, _e60)));
    let _e65 = wide;
    let _e66 = chunks;
    let _e71 = verticalCut;
    let _e75 = glt_sat(((mix(_e65, _e66, 0.38f) * 0.72f) + (_e71 * 0.28f)));
    return _e75;
}

fn glt_transition(uv_8: vec2<f32>) -> vec4<f32> {
    var uv_9: vec2<f32>;
    var f_6: f32;
    var step24_: f32;
    var reveal: f32;
    var glitch: f32;
    var rnd: f32;
    var jitter: vec2<f32>;
    var fromUv: vec2<f32>;
    var toUv: vec2<f32>;
    var block: f32;
    var localReveal: f32;
    var oldClip: vec4<f32>;
    var newClip: vec4<f32>;
    var color: vec4<f32>;
    var leftWash: f32;
    var cyanWash: f32;
    var redGhost: vec3<f32>;
    var cyanGhost: vec3<f32>;
    var oldReturn: f32;
    var lines: f32;
    var exposurePulse: f32;

    uv_9 = uv_8;
    let _e11 = glt_progress;
    f_6 = floor((_e11 * glt_frameRate));
    let _e15 = f_6;
    step24_ = ((_e15 * 24f) / 24f);
    let _e23 = step24_;
    let _e24 = glt_frameReveal(_e23);
    reveal = _e24;
    let _e26 = step24_;
    let _e27 = glt_frameGlitch(_e26);
    let _e31 = glt_progress;
    glitch = (_e27 * (1f - smoothstep(0.96f, 1f, _e31)));
    let _e36 = f_6;
    let _e39 = glt_hash12_(vec2<f32>(_e36, 9.13f));
    rnd = _e39;
    let _e41 = rnd;
    let _e46 = f_6;
    let _e49 = glt_hash12_(vec2<f32>(_e46, 2.71f));
    let _e55 = glitch;
    jitter = (vec2<f32>(((_e41 - 0.5f) * 0.042f), ((_e49 - 0.5f) * 0.01f)) * _e55);
    let _e58 = uv_9;
    let _e59 = jitter;
    let _e61 = glt_safeUv((_e58 + _e59));
    fromUv = _e61;
    let _e63 = uv_9;
    let _e64 = jitter;
    let _e68 = glt_safeUv((_e63 - (_e64 * 0.55f)));
    toUv = _e68;
    let _e70 = uv_9;
    let _e71 = f_6;
    let _e72 = glt_blockMask(_e70, _e71);
    block = _e72;
    let _e74 = reveal;
    let _e75 = block;
    let _e79 = glitch;
    let _e82 = f_6;
    let _e83 = uv_9;
    let _e89 = glt_hash12_(vec2<f32>(_e82, floor((_e83.y * 9f))));
    let _e94 = glitch;
    let _e97 = glt_sat(((_e74 + (((_e75 - 0.5f) * glt_blockAmount) * _e79)) + (((_e89 - 0.5f) * 0.18f) * _e94)));
    localReveal = _e97;
    let _e101 = localReveal;
    localReveal = smoothstep(0.22f, 0.78f, _e101);
    let _e103 = fromUv;
    let _e104 = glitch;
    let _e106 = glt_chromaFrom(_e103, (glt_rgbOffset * _e104));
    oldClip = _e106;
    let _e108 = toUv;
    let _e109 = glitch;
    let _e111 = glt_chromaTo(_e108, (glt_rgbOffset * _e109));
    newClip = _e111;
    let _e113 = oldClip;
    let _e114 = newClip;
    let _e115 = localReveal;
    color = mix(_e113, _e114, vec4(_e115));
    let _e122 = uv_9;
    let _e126 = glitch;
    leftWash = ((1f - smoothstep(0.1f, 0.78f, _e122.x)) * _e126);
    let _e131 = uv_9;
    let _e137 = uv_9;
    let _e142 = glitch;
    cyanWash = ((smoothstep(0.08f, 0.62f, _e131.x) * (1f - smoothstep(0.86f, 1f, _e137.x))) * _e142);
    let _e145 = oldClip;
    redGhost = (_e145.xyz * vec3<f32>(1.34f, 0.42f, 0.38f));
    let _e153 = newClip;
    cyanGhost = (_e153.xyz * vec3<f32>(0.48f, 1.12f, 1.24f));
    let _e161 = color;
    let _e163 = color;
    let _e165 = redGhost;
    let _e166 = leftWash;
    let _e171 = mix(_e163.xyz, _e165, vec3(((_e166 * glt_redCyan) * 0.42f)));
    color.x = _e171.x;
    color.y = _e171.y;
    color.z = _e171.z;
    let _e178 = color;
    let _e180 = color;
    let _e182 = cyanGhost;
    let _e183 = cyanWash;
    let _e188 = mix(_e180.xyz, _e182, vec3(((_e183 * glt_redCyan) * 0.3f)));
    color.x = _e188.x;
    color.y = _e188.y;
    color.z = _e188.z;
    let _e195 = glitch;
    let _e199 = reveal;
    oldReturn = (_e195 * (1f - smoothstep(0.94f, 1f, _e199)));
    let _e204 = oldReturn;
    let _e208 = localReveal;
    oldReturn = (_e204 * (0.18f + (0.52f * (1f - (abs((_e208 - 0.5f)) * 2f)))));
    let _e218 = color;
    let _e220 = color;
    let _e222 = oldClip;
    let _e224 = oldReturn;
    let _e227 = mix(_e220.xyz, _e222.xyz, vec3((_e224 * glt_ghostAmount)));
    color.x = _e227.x;
    color.y = _e227.y;
    color.z = _e227.z;
    let _e234 = uv_9;
    let _e236 = f_6;
    lines = sin(((_e234.y + (_e236 * 0.017f)) * 1080f));
    let _e244 = color;
    let _e246 = color;
    let _e248 = lines;
    let _e250 = glitch;
    let _e253 = (_e246.xyz + vec3(((_e248 * glt_scanline) * _e250)));
    color.x = _e253.x;
    color.y = _e253.y;
    color.z = _e253.z;
    let _e260 = f_6;
    let _e263 = glt_hash12_(vec2<f32>(_e260, 12.4f));
    let _e268 = glitch;
    exposurePulse = (((_e263 - 0.35f) * 0.1f) * _e268);
    let _e271 = color;
    let _e273 = color;
    let _e275 = exposurePulse;
    let _e277 = (_e273.xyz + vec3(_e275));
    color.x = _e277.x;
    color.y = _e277.y;
    color.z = _e277.z;
    let _e284 = color;
    let _e286 = glt_sat(_e284.x);
    let _e287 = color;
    let _e289 = glt_sat(_e287.y);
    let _e290 = color;
    let _e292 = glt_sat(_e290.z);
    let _e293 = color;
    return vec4<f32>(_e286, _e289, _e292, _e293.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
