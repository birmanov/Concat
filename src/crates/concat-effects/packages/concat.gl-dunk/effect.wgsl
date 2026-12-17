// SPDX-License-Identifier: MIT
// Dunk from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_hold: f32 = 0.8f;

const glt_stain: f32 = 0.85f;

const glt_coffee: vec4<f32> = vec4<f32>(0.45f, 0.27f, 0.13f, 1f);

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
    var q: vec3<f32>;

    p_5 = p_4;
    let _e8 = p_5;
    q = fract((_e8.xyx * 0.1031f));
    let _e14 = q;
    let _e15 = q;
    let _e16 = q;
    q = (_e14 + vec3(dot(_e15, (_e16.yzx + vec3(33.33f)))));
    let _e24 = q;
    let _e26 = q;
    let _e29 = q;
    return fract(((_e24.x + _e26.y) * _e29.z));
}

fn glt_noise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e8 = p_7;
    i = floor(_e8);
    let _e11 = p_7;
    f = fract(_e11);
    let _e14 = f;
    let _e15 = f;
    let _e19 = f;
    f = ((_e14 * _e15) * (vec2(3f) - (2f * _e19)));
    let _e24 = i;
    let _e25 = glt_hash(_e24);
    let _e26 = i;
    let _e31 = glt_hash((_e26 + vec2<f32>(1f, 0f)));
    let _e32 = f;
    let _e35 = i;
    let _e40 = glt_hash((_e35 + vec2<f32>(0f, 1f)));
    let _e41 = i;
    let _e45 = glt_hash((_e41 + vec2(1f)));
    let _e46 = f;
    let _e49 = f;
    return mix(mix(_e25, _e31, _e32.x), mix(_e40, _e45, _e46.x), _e49.y);
}

fn glt_luma(c: vec3<f32>) -> f32 {
    var c_1: vec3<f32>;

    c_1 = c;
    let _e8 = c_1;
    return dot(_e8, vec3<f32>(0.299f, 0.587f, 0.114f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var R: vec2<f32>;
    var P: vec2<f32>;
    var slow: f32 = 0f;
    var wsum: f32 = 0f;
    var k: i32 = 0i;
    var t: f32;
    var q_1: vec2<f32>;
    var wk: f32;
    var g: f32 = 0f;
    var k_1: i32 = 0i;
    var c_2: vec2<f32>;
    var rough: f32;
    var h: f32;
    var e: f32;
    var A: f32;
    var front: f32;
    var s: f32;
    var wet: f32;
    var age: f32;
    var fade: f32;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var tone: vec3<f32> = vec3<f32>(1f, 0.6f, 0.28888887f);
    var damp: f32;
    var dry: vec3<f32>;
    var tint: f32;
    var sepia: vec3<f32>;
    var soaked: vec3<f32>;
    var tide: f32;

    uv_1 = uv;
    let _e8 = glt_ratio;
    R = vec2<f32>(_e8, 1f);
    let _e12 = uv_1;
    let _e13 = R;
    P = (_e12 * _e13);
    loop {
        let _e22 = k;
        if !((_e22 < 12i)) {
            break;
        }
        {
            let _e29 = k;
            t = ((f32(_e29) + 0.5f) / 12f);
            let _e36 = P;
            let _e37 = k;
            let _e46 = t;
            let _e52 = t;
            q_1 = (_e36 + vec2<f32>(((fract((f32(_e37) * 0.618f)) - 0.5f) * (0.12f + (0.5f * _e46))), (-0.4f * _e52)));
            let _e58 = t;
            wk = (1.5f - _e58);
            let _e61 = slow;
            let _e62 = wk;
            let _e66 = q_1;
            let _e67 = R;
            let _e75 = glt_getFromColor((vec2(1f) - abs((vec2(1f) - abs((_e66 / _e67))))));
            let _e77 = glt_luma(_e75.xyz);
            slow = (_e61 + (_e62 * (1f - _e77)));
            let _e81 = wsum;
            let _e82 = wk;
            wsum = (_e81 + _e82);
        }
        continuing {
            let _e26 = k;
            k = (_e26 + 1i);
        }
    }
    let _e84 = slow;
    let _e85 = wsum;
    slow = (_e84 / _e85);
    loop {
        let _e91 = k_1;
        if !((_e91 < 9i)) {
            break;
        }
        {
            let _e98 = k_1;
            let _e99 = f32(_e98);
            let _e105 = k_1;
            c_2 = ((vec2<f32>((_e99 - (floor((_e99 / 3f)) * 3f)), floor((f32(_e105) / 3f))) + vec2(0.5f)) / vec2(3f));
            let _e118 = g;
            let _e120 = c_2;
            let _e121 = glt_getFromColor(_e120);
            let _e123 = glt_luma(_e121.xyz);
            g = (_e118 + (1f - _e123));
        }
        continuing {
            let _e95 = k_1;
            k_1 = (_e95 + 1i);
        }
    }
    let _e126 = g;
    g = (_e126 / 9f);
    let _e130 = P;
    let _e133 = glt_noise((_e130 * 5f));
    let _e135 = P;
    let _e138 = glt_noise((_e135 * 19f));
    let _e142 = P;
    let _e145 = glt_noise((_e142 * 47f));
    rough = (0.08f * (((_e133 + (0.5f * _e138)) + (0.3f * _e145)) - 0.9f));
    let _e152 = uv_1;
    let _e154 = rough;
    h = clamp((_e152.y + _e154), 0.0001f, 1f);
    let _e164 = slow;
    let _e165 = g;
    let _e174 = uv_1;
    e = exp(((-2.5600002f * clamp((_e164 - _e165), -0.5f, 0.5f)) * smoothstep(0f, 0.35f, _e174.y)));
    let _e180 = h;
    let _e181 = e;
    A = pow(_e180, _e181);
    let _e187 = glt_progress;
    front = (1.02f * (1f - pow((1f - _e187), 1.6f)));
    let _e194 = front;
    let _e195 = A;
    let _e197 = h;
    let _e199 = e;
    let _e200 = A;
    s = (((_e194 - _e195) * _e197) / max((_e199 * _e200), 0.000001f));
    let _e208 = s;
    wet = smoothstep(0f, 0.004f, _e208);
    let _e211 = s;
    age = clamp((_e211 / 0.6f), 0f, 1f);
    let _e219 = glt_progress;
    let _e220 = glt_progress;
    let _e222 = glt_progress;
    fade = (1f - ((_e219 * _e220) * _e222));
    let _e226 = uv_1;
    let _e227 = glt_getFromColor(_e226);
    a = _e227;
    let _e229 = uv_1;
    let _e230 = glt_getToColor(_e229);
    b = _e230;
    let _e268 = s;
    let _e273 = wet;
    let _e276 = glt_progress;
    damp = ((((1f - smoothstep(0f, 0.05f, -(_e268))) * (1f - _e273)) * min((_e276 * 12f), 1f)) * 1f);
    let _e289 = a;
    let _e293 = tone;
    let _e297 = damp;
    let _e299 = damp;
    dry = (_e289.xyz * mix(vec3(1f), (_e293 * 0.75f), vec3(((0.45f * _e297) * _e299))));
    let _e314 = age;
    let _e315 = age;
    let _e319 = fade;
    let _e323 = P;
    let _e329 = glt_noise(((_e323 * 5f) + vec2(3f)));
    tint = min(1f, (((0.85f * (1f - (_e314 * _e315))) * _e319) * (0.7f + (0.6f * _e329))));
    let _e335 = b;
    let _e337 = glt_luma(_e335.xyz);
    let _e339 = tone;
    sepia = ((vec3(_e337) * _e339) + vec3<f32>(0.0675f, 0.040500004f, 0.0195f));
    let _e355 = b;
    let _e357 = b;
    let _e359 = tone;
    let _e363 = sepia;
    let _e367 = tint;
    soaked = mix(_e355.xyz, mix(((_e357.xyz * _e359) * 0.9f), _e363, vec3(0.6f)), vec3(_e367));
    let _e371 = wet;
    let _e375 = s;
    let _e379 = fade;
    tide = (((_e371 * (1f - smoothstep(0.004f, 0.03f, _e375))) * _e379) * 1f);
    let _e388 = soaked;
    let _e396 = tide;
    soaked = mix(_e388, vec3<f32>(0.45f, 0.27f, 0.13f), vec3((0.8f * _e396)));
    let _e400 = dry;
    let _e401 = soaked;
    let _e402 = wet;
    let _e404 = mix(_e400, _e401, vec3(_e402));
    let _e405 = a;
    let _e407 = b;
    let _e409 = wet;
    return vec4<f32>(_e404.x, _e404.y, _e404.z, mix(_e405.w, _e407.w, _e409));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
