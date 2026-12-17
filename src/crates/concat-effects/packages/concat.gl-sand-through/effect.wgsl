// SPDX-License-Identifier: MIT
// SandThrough from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_pad: f32 = 0.17f;

const glt_seed: f32 = 1f;

const glt_primer: vec4<f32> = vec4<f32>(0.93f, 0.91f, 0.86f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_noise(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;
    var h: vec4<f32>;

    p_5 = p_4;
    let _e8 = p_5;
    i = floor(_e8);
    let _e11 = p_5;
    f = fract(_e11);
    let _e14 = f;
    let _e15 = f;
    let _e19 = f;
    f = ((_e14 * _e15) * (vec2(3f) - (2f * _e19)));
    let _e24 = i;
    let _e26 = i;
    let _e31 = i;
    let _e35 = i;
    let _e40 = i;
    let _e42 = i;
    let _e49 = i;
    let _e53 = i;
    h = fract(((vec4<f32>((_e24.x + (_e26.y * 57f)), ((_e31.x + 1f) + (_e35.y * 57f)), (_e40.x + ((_e42.y + 1f) * 57f)), ((_e49.x + 1f) + ((_e53.y + 1f) * 57f))) * 0.1031f) + vec4(0.37f)));
    let _e70 = h;
    let _e71 = h;
    h = fract(((_e70 * (_e71 + vec4(33.33f))) * 4.17f));
    let _e79 = h;
    let _e81 = h;
    let _e83 = f;
    let _e86 = h;
    let _e88 = h;
    let _e90 = f;
    let _e93 = f;
    return mix(mix(_e79.x, _e81.y, _e83.x), mix(_e86.z, _e88.w, _e90.x), _e93.y);
}

fn glt_path(s: f32) -> vec2<f32> {
    var s_1: f32;

    s_1 = s;
    let _e12 = s_1;
    let _e24 = glt_ratio;
    let _e30 = s_1;
    return vec2<f32>(((0.5f + (0.42f * sin(((6.2832f * ((1.25f * _e12) + 0.07f)) - 1.2f)))) * _e24), (0.5f + (0.38f * sin(((6.2832f * ((2.1f * _e30) + 0.11f)) + 0.4f)))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t: f32;
    var p_6: vec2<f32>;
    var wear: f32 = 0f;
    var dust: f32 = 0f;
    var i_1: i32 = 0i;
    var s_2: f32;
    var c: vec2<f32>;
    var w: f32;
    var d2_: f32;
    var paint: f32;
    var aa: f32 = 0.04f;
    var primed: f32;
    var bare: f32;
    var a: vec4<f32>;
    var scuff: f32;
    var scratch: f32;
    var c_1: vec4<f32>;

    uv_1 = uv;
    let _e8 = glt_progress;
    t = _e8;
    let _e10 = uv_1;
    let _e12 = glt_ratio;
    let _e14 = uv_1;
    p_6 = vec2<f32>((_e10.x * _e12), _e14.y);
    loop {
        let _e24 = i_1;
        if !((_e24 < 14i)) {
            break;
        }
        {
            let _e31 = i_1;
            s_2 = (f32(_e31) / 13f);
            let _e36 = s_2;
            let _e37 = glt_path(_e36);
            c = _e37;
            let _e39 = t;
            let _e42 = s_2;
            w = clamp((((_e39 * 1.15f) - (_e42 * 0.8f)) / 0.24f), 0f, 1f);
            let _e52 = p_6;
            let _e53 = c;
            let _e55 = p_6;
            let _e56 = c;
            d2_ = (dot((_e52 - _e53), (_e55 - _e56)) / 0.028900001f);
            let _e64 = wear;
            let _e66 = w;
            let _e68 = w;
            let _e70 = d2_;
            wear = (_e64 + (((1.6f * _e66) * _e68) * exp(-(_e70))));
            let _e75 = dust;
            let _e76 = w;
            let _e78 = w;
            let _e83 = d2_;
            dust = (_e75 + (((_e76 * (1f - _e78)) * 4f) * exp((-(_e83) * 0.5f))));
        }
        continuing {
            let _e28 = i_1;
            i_1 = (_e28 + 1i);
        }
    }
    let _e92 = p_6;
    let _e95 = glt_noise((_e92 * 9f));
    let _e99 = p_6;
    let _e102 = glt_noise((_e99 * 31f));
    paint = ((0.85f + (0.3f * _e95)) + (0.1f * _e102));
    let _e106 = wear;
    let _e110 = t;
    wear = (_e106 + (1.6f * smoothstep(0.6f, 1f, _e110)));
    let _e116 = paint;
    let _e117 = aa;
    let _e119 = paint;
    let _e120 = aa;
    let _e122 = wear;
    primed = smoothstep((_e116 - _e117), (_e119 + _e120), _e122);
    let _e125 = paint;
    let _e128 = paint;
    let _e131 = aa;
    let _e135 = wear;
    bare = smoothstep((_e125 + 0.22f), ((_e128 + 0.22f) + (_e131 * 1.5f)), _e135);
    let _e138 = uv_1;
    let _e139 = glt_getFromColor(_e138);
    a = _e139;
    let _e142 = paint;
    let _e143 = wear;
    let _e146 = primed;
    scuff = (smoothstep(0f, _e142, _e143) * (1f - _e146));
    let _e152 = p_6;
    let _e159 = p_6;
    let _e162 = glt_noise((_e159 * 40f));
    scratch = (0.5f + (0.5f * sin(((dot(_e152, vec2<f32>(0.8f, 0.6f)) * 900f) + (_e162 * 20f)))));
    let _e170 = a;
    let _e172 = a;
    let _e174 = a;
    let _e188 = scuff;
    let _e191 = mix(_e172.xyz, ((vec3(dot(_e174.xyz, vec3<f32>(0.3f, 0.59f, 0.11f))) * 0.85f) + vec3(0.25f)), vec3((0.45f * _e188)));
    a.x = _e191.x;
    a.y = _e191.y;
    a.z = _e191.z;
    let _e198 = a;
    let _e200 = a;
    let _e203 = scuff;
    let _e205 = scratch;
    let _e208 = (_e200.xyz + vec3(((0.06f * _e203) * _e205)));
    a.x = _e208.x;
    a.y = _e208.y;
    a.z = _e208.z;
    let _e215 = a;
    let _e224 = p_6;
    let _e227 = glt_noise((_e224 * 60f));
    let _e230 = (vec3<f32>(0.93f, 0.91f, 0.86f) * (0.92f + (0.08f * _e227)));
    let _e240 = primed;
    c_1 = mix(_e215, vec4<f32>(_e230.x, _e230.y, _e230.z, 1f), vec4(_e240));
    let _e244 = c_1;
    let _e245 = uv_1;
    let _e246 = glt_getToColor(_e245);
    let _e247 = bare;
    c_1 = mix(_e244, _e246, vec4(_e247));
    let _e250 = c_1;
    let _e252 = c_1;
    let _e261 = dust;
    let _e269 = t;
    let _e274 = mix(_e252.xyz, vec3<f32>(0.93f, 0.91f, 0.86f), vec3(((0.35f * clamp(_e261, 0f, 1f)) * (1f - smoothstep(0.75f, 1f, _e269)))));
    c_1.x = _e274.x;
    c_1.y = _e274.y;
    c_1.z = _e274.z;
    let _e281 = c_1;
    return _e281;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
