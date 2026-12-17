// SPDX-License-Identifier: MIT
// FalseReflection from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_ripples: f32 = 0.5f;

const glt_tint: f32 = 0.6f;

const glt_clockwise: bool = false;

const glt_PI: f32 = 3.1415927f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e11 = v_1;
    let _e13 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e11 - (floor((_e11 / _e13)) * _e13)))));
}

fn glt_pm(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e9 = c_1;
    let _e11 = c_1;
    let _e13 = (_e9.xyz * _e11.w);
    let _e14 = c_1;
    return vec4<f32>(_e13.x, _e13.y, _e13.z, _e14.w);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var asp: vec2<f32>;
    var near: f32;
    var local: f32;
    var a: f32;
    var ca: f32;
    var sa: f32;
    var zoom: f32;
    var q: vec2<f32>;
    var s: vec2<f32>;
    var d: f32;
    var low: f32;
    var upright: f32;
    var wet: f32;
    var lz: f32;
    var w1_: f32;
    var w2_: f32;
    var wave: f32;
    var field: f32;
    var x: vec2<f32>;
    var t: vec2<f32>;
    var shown: vec2<f32>;
    var m: f32;
    var c_2: vec4<f32>;
    var local_1: vec4<f32>;

    uv_1 = uv;
    let _e9 = glt_progress;
    p_4 = _e9;
    let _e11 = glt_ratio;
    asp = vec2<f32>(_e11, 1f);
    let _e17 = p_4;
    let _e22 = p_4;
    near = (smoothstep(0f, 0.22f, _e17) * (1f - smoothstep(0.78f, 1f, _e22)));
    let _e29 = p_4;
    if glt_clockwise {
        local = -1f;
    } else {
        local = 1f;
    }
    let _e36 = local;
    a = ((glt_PI * smoothstep(0.2f, 0.8f, _e29)) * _e36);
    let _e39 = a;
    ca = cos(_e39);
    let _e42 = a;
    sa = sin(_e42);
    let _e45 = ca;
    let _e46 = ca;
    let _e49 = sa;
    let _e51 = sa;
    let _e55 = sa;
    let _e57 = glt_ratio;
    let _e59 = glt_ratio;
    zoom = (sqrt(((_e45 * _e46) + ((0.02f * _e49) * _e51))) + (abs(_e55) * max(_e57, (1f / _e59))));
    let _e65 = uv_1;
    let _e69 = asp;
    let _e71 = zoom;
    q = (((_e65 - vec2(0.5f)) * _e69) / vec2(_e71));
    let _e75 = ca;
    let _e76 = q;
    let _e79 = sa;
    let _e80 = q;
    let _e84 = ca;
    let _e85 = q;
    let _e88 = sa;
    let _e89 = q;
    s = vec2<f32>(((_e75 * _e76.x) + (_e79 * _e80.y)), ((_e84 * _e85.y) - (_e88 * _e89.x)));
    let _e95 = s;
    d = abs(_e95.y);
    let _e103 = s;
    low = (1f - smoothstep(-0.0015f, 0.0015f, _e103.y));
    let _e111 = ca;
    upright = smoothstep(-0.4f, 0.4f, _e111);
    let _e114 = near;
    let _e116 = upright;
    let _e118 = upright;
    let _e119 = low;
    wet = (_e114 * mix((1f - _e116), _e118, _e119));
    let _e123 = d;
    lz = log((_e123 + 0.04f));
    let _e128 = lz;
    let _e131 = p_4;
    let _e136 = s;
    let _e140 = p_4;
    w1_ = sin((((_e128 * 17f) + (_e131 * 34f)) + (2.5f * sin(((_e136.x * 4f) + (_e140 * 6f))))));
    let _e149 = lz;
    let _e152 = p_4;
    let _e156 = s;
    let _e162 = s;
    let _e166 = p_4;
    w2_ = sin(((((_e149 * 31f) + (_e152 * 47f)) - (_e156.x * 9f)) + (2f * sin(((_e162.x * 7f) - (_e166 * 5f))))));
    let _e175 = w1_;
    let _e177 = w2_;
    wave = (_e175 + (0.6f * _e177));
    let _e181 = s;
    let _e185 = wave;
    let _e187 = wet;
    let _e192 = d;
    s = (_e181 + ((((vec2<f32>(0.012f, 0.02f) * _e185) * _e187) * glt_ripples) * smoothstep(0f, 0.2f, _e192)));
    let _e197 = lz;
    let _e200 = p_4;
    let _e205 = s;
    let _e217 = lz;
    let _e220 = p_4;
    let _e224 = s;
    let _e233 = w2_;
    field = (((0.5f * sin((((_e197 * 9f) + (_e200 * 10f)) + (2f * sin(((_e205.x * 3.5f) + 1f)))))) + (0.35f * sin((((_e217 * 15f) - (_e220 * 9f)) + (_e224.x * 8f))))) + (0.15f * _e233));
    let _e238 = p_4;
    let _e240 = p_4;
    x = clamp((vec2<f32>((1f - _e238), _e240) / vec2(0.3f)), vec2(0f), vec2(1f));
    let _e251 = x;
    let _e253 = x;
    let _e256 = x;
    let _e257 = x;
    t = (_e251 * ((vec2(1f) + _e253) - (_e256 * _e257)));
    let _e264 = t;
    t.x = (1f - _e264.x);
    let _e270 = field;
    let _e274 = t;
    shown = smoothstep(vec2(-0.25f), vec2(0.25f), (vec2((_e270 - 1.26f)) + (2.52f * _e274)));
    let _e282 = shown;
    let _e284 = shown;
    let _e286 = low;
    m = mix(_e282.x, _e284.y, _e286);
    let _e289 = s;
    let _e290 = asp;
    let _e295 = glt_mirror(((_e289 / _e290) + vec2(0.5f)));
    let _e296 = glt_getFromColor(_e295);
    let _e297 = glt_pm(_e296);
    let _e299 = s;
    let _e300 = asp;
    let _e304 = glt_mirror((vec2(0.5f) - (_e299 / _e300)));
    let _e305 = glt_getToColor(_e304);
    let _e306 = glt_pm(_e305);
    let _e307 = m;
    c_2 = mix(_e297, _e306, vec4(_e307));
    let _e311 = c_2;
    let _e313 = c_2;
    let _e321 = wet;
    let _e325 = (_e313.xyz * mix(vec3(1f), vec3<f32>(0.66f, 0.84f, 0.95f), vec3((_e321 * glt_tint))));
    c_2.x = _e325.x;
    c_2.y = _e325.y;
    c_2.z = _e325.z;
    let _e332 = c_2;
    let _e334 = c_2;
    let _e338 = wet;
    let _e341 = d;
    let _e348 = (_e334.xyz * (1f - (((0.5f * _e338) * glt_tint) * exp((-(_e341) * 25f)))));
    c_2.x = _e348.x;
    c_2.y = _e348.y;
    c_2.z = _e348.z;
    let _e355 = c_2;
    let _e357 = c_2;
    let _e360 = c_2;
    let _e363 = wet;
    let _e368 = wave;
    let _e373 = d;
    let _e377 = (_e357.xyz + vec3((((((0.12f * _e360.w) * _e363) * glt_ripples) * smoothstep(0.8f, 1.5f, _e368)) * smoothstep(0f, 0.1f, _e373))));
    c_2.x = _e377.x;
    c_2.y = _e377.y;
    c_2.z = _e377.z;
    let _e384 = c_2;
    let _e386 = c_2;
    let _e389 = c_2;
    let _e393 = near;
    let _e395 = d;
    let _e402 = (_e386.xyz + vec3(((((0.5f * _e389.w) * glt_ripples) * _e393) * exp((-(_e395) * 180f)))));
    c_2.x = _e402.x;
    c_2.y = _e402.y;
    c_2.z = _e402.z;
    let _e409 = c_2;
    if (_e409.w > 0f) {
        let _e413 = c_2;
        let _e415 = c_2;
        let _e418 = (_e413.xyz / vec3(_e415.w));
        let _e419 = c_2;
        local_1 = vec4<f32>(_e418.x, _e418.y, _e418.z, _e419.w);
    } else {
        local_1 = vec4(0f);
    }
    let _e428 = local_1;
    return _e428;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
