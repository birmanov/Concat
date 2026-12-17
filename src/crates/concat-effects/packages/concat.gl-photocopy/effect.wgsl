// SPDX-License-Identifier: MIT
// Photocopy from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_copies: f32 = 4f;

const glt_loss: f32 = 0.8f;

const glt_toner: vec4<f32> = vec4<f32>(0.07f, 0.07f, 0.08f, 1f);

const glt_lamp: vec4<f32> = vec4<f32>(0.86f, 1f, 0.9f, 0.55f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_h2_(p_4: vec2<f32>) -> f32 {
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

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e11 = v_1;
    let _e13 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e11 - (floor((_e11 / _e13)) * _e13)))));
}

fn glt_copyOf(uv: vec2<f32>, gen: f32, k: f32, incoming: bool) -> vec3<f32> {
    var uv_1: vec2<f32>;
    var gen_1: f32;
    var k_1: f32;
    var incoming_1: bool;
    var a: f32;
    var off: vec2<f32>;
    var z: f32;
    var p_6: vec2<f32>;
    var s: vec2<f32>;
    var local: vec3<f32>;
    var c: vec3<f32>;
    var o: vec2<f32>;
    var outside: f32;
    var l: f32;
    var w: f32;
    var cell: vec2<f32>;
    var grain: f32;
    var bw: f32;
    var printed: vec3<f32>;
    var col: vec3<f32>;
    var dust: f32;
    var streak: f32;

    uv_1 = uv;
    gen_1 = gen;
    k_1 = k;
    incoming_1 = incoming;
    let _e15 = k_1;
    let _e18 = glt_h2_(vec2<f32>(_e15, 3f));
    let _e23 = gen_1;
    a = (((_e18 - 0.5f) * 0.09f) * _e23);
    let _e26 = k_1;
    let _e29 = glt_h2_(vec2<f32>(_e26, 7f));
    let _e30 = k_1;
    let _e33 = glt_h2_(vec2<f32>(_e30, 9f));
    let _e40 = gen_1;
    off = (((vec2<f32>(_e29, _e33) - vec2(0.5f)) * 0.07f) * _e40);
    let _e45 = gen_1;
    z = (1f - (0.05f * _e45));
    let _e49 = uv_1;
    let _e53 = glt_ratio;
    p_6 = ((_e49 - vec2(0.5f)) * vec2<f32>(_e53, 1f));
    let _e58 = a;
    let _e60 = a;
    let _e62 = a;
    let _e65 = a;
    let _e70 = p_6;
    let _e72 = z;
    p_6 = ((mat2x2<f32>(vec2<f32>(cos(_e58), sin(_e60)), vec2<f32>(-(sin(_e62)), cos(_e65))) * _e70) / vec2(_e72));
    let _e75 = p_6;
    let _e76 = glt_ratio;
    let _e83 = off;
    s = (((_e75 / vec2<f32>(_e76, 1f)) + vec2(0.5f)) + _e83);
    let _e86 = incoming_1;
    if _e86 {
        let _e87 = s;
        let _e88 = glt_mirror(_e87);
        let _e89 = glt_getToColor(_e88);
        local = _e89.xyz;
    } else {
        let _e91 = s;
        let _e92 = glt_mirror(_e91);
        let _e93 = glt_getFromColor(_e92);
        local = _e93.xyz;
    }
    let _e96 = local;
    c = _e96;
    let _e98 = s;
    let _e100 = s;
    o = max(-(_e98), (_e100 - vec2(1f)));
    let _e109 = o;
    let _e111 = o;
    outside = smoothstep(-0.004f, 0.004f, max(_e109.x, _e111.y));
    let _e116 = c;
    l = dot(_e116, vec3<f32>(0.299f, 0.587f, 0.114f));
    let _e125 = gen_1;
    w = mix(0.5f, 0.07f, _e125);
    let _e128 = uv_1;
    let _e129 = glt_ratio;
    cell = (_e128 * vec2<f32>(_e129, 1f));
    let _e134 = cell;
    let _e138 = k_1;
    let _e141 = glt_h2_((floor((_e134 * 420f)) + vec2(_e138)));
    grain = (_e141 - 0.5f);
    let _e146 = w;
    let _e149 = w;
    let _e151 = l;
    let _e153 = gen_1;
    let _e155 = grain;
    bw = smoothstep((0.52f - _e146), (0.52f + _e149), (_e151 + ((0.18f * _e153) * _e155)));
    let _e170 = bw;
    printed = mix(vec3<f32>(0.07f, 0.07f, 0.08f), vec3<f32>(0.97f, 0.97f, 0.95f), vec3(_e170));
    let _e174 = c;
    let _e175 = printed;
    let _e178 = gen_1;
    col = mix(_e174, _e175, vec3(smoothstep(0f, 0.7f, _e178)));
    let _e183 = col;
    let _e190 = outside;
    let _e193 = gen_1;
    col = mix(_e183, vec3<f32>(0.07f, 0.07f, 0.08f), vec3((_e190 * smoothstep(0f, 0.3f, _e193))));
    let _e200 = gen_1;
    let _e203 = cell;
    let _e207 = k_1;
    let _e212 = glt_h2_((floor((_e203 * 260f)) + vec2((_e207 * 13f))));
    dust = step((1f - (0.012f * _e200)), _e212);
    let _e215 = col;
    let _e222 = dust;
    col = mix(_e215, vec3<f32>(0.07f, 0.07f, 0.08f), vec3(_e222));
    let _e227 = uv_1;
    let _e232 = k_1;
    let _e234 = glt_h2_(vec2<f32>(floor((_e227.x * 400f)), _e232));
    let _e236 = gen_1;
    streak = (smoothstep(0.985f, 1f, _e234) * _e236);
    let _e239 = col;
    let _e247 = streak;
    return mix(_e239, vec3<f32>(0.07f, 0.07f, 0.08f), vec3((0.6f * _e247)));
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var n: f32 = glt_copies;
    var s_1: f32;
    var k_2: f32;
    var f: f32;
    var stepped: f32;
    var local_1: f32;
    var gen_2: f32;
    var inc: bool;
    var local_2: f32;
    var col_1: vec3<f32>;
    var flash: f32;
    var local_3: f32;

    uv_3 = uv_2;
    let _e10 = glt_progress;
    let _e13 = n;
    s_1 = ((_e10 * 2f) * _e13);
    let _e16 = s_1;
    k_2 = floor(_e16);
    let _e19 = s_1;
    f = fract(_e19);
    let _e22 = k_2;
    let _e25 = f;
    let _e28 = n;
    stepped = ((_e22 + smoothstep(0f, 0.25f, _e25)) / _e28);
    let _e31 = glt_progress;
    if (_e31 < 0.5f) {
        let _e34 = stepped;
        local_1 = _e34;
    } else {
        let _e36 = stepped;
        local_1 = (2f - _e36);
    }
    let _e39 = local_1;
    gen_2 = min((_e39 * glt_loss), 1f);
    let _e44 = glt_progress;
    inc = (_e44 >= 0.5f);
    let _e48 = uv_3;
    let _e49 = gen_2;
    let _e50 = inc;
    if _e50 {
        let _e52 = n;
        let _e54 = k_2;
        local_2 = ((2f * _e52) - _e54);
    } else {
        let _e56 = k_2;
        local_2 = (_e56 + 1f);
    }
    let _e60 = local_2;
    let _e61 = inc;
    let _e62 = glt_copyOf(_e48, _e49, _e60, _e61);
    col_1 = _e62;
    let _e67 = f;
    let _e72 = f;
    let _e76 = glt_progress;
    flash = (((1f - smoothstep(0f, 0.25f, _e67)) * smoothstep(0f, 0.03f, _e72)) * sin((3.14159f * _e76)));
    let _e81 = col_1;
    let _e93 = flash;
    col_1 = mix(_e81, vec3<f32>(0.86f, 1f, 0.9f), vec3((0.55f * _e93)));
    let _e97 = col_1;
    let _e98 = inc;
    if _e98 {
        let _e99 = uv_3;
        let _e100 = glt_getToColor(_e99);
        local_3 = _e100.w;
    } else {
        let _e102 = uv_3;
        let _e103 = glt_getFromColor(_e102);
        local_3 = _e103.w;
    }
    let _e106 = local_3;
    return vec4<f32>(_e97.x, _e97.y, _e97.z, _e106);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
