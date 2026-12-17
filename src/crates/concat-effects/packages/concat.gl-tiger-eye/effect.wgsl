// SPDX-License-Identifier: MIT
// TigerEye from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_strength: f32 = 1f;

const glt_fibers: f32 = 62f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash2_(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;
    var q: vec3<f32>;

    p_5 = p_4;
    let _e7 = p_5;
    q = fract((_e7.xyx * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e16 = q;
    let _e17 = q;
    let _e18 = q;
    q = (_e16 + vec3(dot(_e17, (_e18.yzx + vec3(33.33f)))));
    let _e26 = q;
    let _e28 = q;
    let _e31 = q;
    return fract(((_e26.xx + _e28.yz) * _e31.zy));
}

fn glt_noise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e7 = p_7;
    i = floor(_e7);
    let _e10 = p_7;
    let _e11 = i;
    f = (_e10 - _e11);
    let _e14 = f;
    let _e15 = f;
    let _e19 = f;
    f = ((_e14 * _e15) * (vec2(3f) - (2f * _e19)));
    let _e24 = i;
    let _e25 = glt_hash2_(_e24);
    let _e27 = i;
    let _e32 = glt_hash2_((_e27 + vec2<f32>(1f, 0f)));
    let _e34 = f;
    let _e37 = i;
    let _e42 = glt_hash2_((_e37 + vec2<f32>(0f, 1f)));
    let _e44 = i;
    let _e48 = glt_hash2_((_e44 + vec2(1f)));
    let _e50 = f;
    let _e53 = f;
    return mix(mix(_e25.x, _e32.x, _e34.x), mix(_e42.x, _e48.x, _e50.x), _e53.y);
}

fn glt_fold(p_8: vec2<f32>) -> vec2<f32> {
    var p_9: vec2<f32>;

    p_9 = p_8;
    let _e9 = p_9;
    let _e11 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e9 - (floor((_e9 / _e11)) * _e11)))));
}

fn glt_bend(p_10: vec2<f32>) -> f32 {
    var p_11: vec2<f32>;

    p_11 = p_10;
    let _e8 = p_11;
    let _e17 = p_11;
    let _e23 = glt_noise(((_e17 * 1.9f) + vec2(3f)));
    let _e29 = p_11;
    let _e32 = glt_noise((_e29 * 4.6f));
    return (((0.2f * sin(((_e8.x * 2.6f) + 1f))) + (0.42f * (_e23 - 0.5f))) + (0.1f * _e32));
}

fn glt_fiber(uv: vec2<f32>, i_1: f32, v: f32, slope: f32, env: f32) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var i_2: f32;
    var v_1: f32;
    var slope_1: f32;
    var env_1: f32;
    var s: f32;
    var h: f32;
    var slide: f32;
    var facing: f32;
    var y: f32;
    var off: vec2<f32>;
    var q_1: vec2<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var c: vec4<f32>;
    var silk: f32;
    var uneven: f32;

    uv_1 = uv;
    i_2 = i_1;
    v_1 = v;
    slope_1 = slope;
    env_1 = env;
    let _e15 = i_2;
    s = ((_e15 + 0.5f) / glt_fibers);
    let _e20 = i_2;
    let _e23 = glt_hash2_(vec2<f32>(_e20, 2f));
    h = (_e23.x - 0.5f);
    let _e29 = h;
    let _e32 = i_2;
    let _e37 = glt_noise(vec2<f32>((_e32 * 0.31f), 8f));
    slide = ((0.4f * _e29) + (0.7f * (_e37 - 0.5f)));
    let _e43 = slope_1;
    let _e45 = h;
    let _e49 = s;
    let _e54 = glt_noise(vec2<f32>((_e49 * 6f), 3f));
    facing = clamp(((_e43 + (0.5f * _e45)) + (0.9f * (_e54 - 0.5f))), -2.4f, 2.4f);
    let _e67 = glt_progress;
    let _e69 = facing;
    y = (mix(-2.6f, 2.6f, _e67) - _e69);
    let _e72 = env_1;
    let _e75 = slope_1;
    let _e81 = slide;
    let _e86 = v_1;
    off = ((glt_strength * _e72) * (((normalize(vec2<f32>(1f, -(_e75))) * 0.1f) * _e81) + (vec2<f32>(0f, 0.016f) * _e86)));
    let _e91 = uv_1;
    let _e93 = off;
    let _e97 = off;
    let _e102 = off;
    let _e106 = off;
    let _e111 = glt_ratio;
    let _e116 = glt_fold((_e91 + (vec2<f32>(((0.87758f * _e93.x) + (0.47943f * _e97.y)), ((0.87758f * _e102.y) - (0.47943f * _e106.x))) / vec2<f32>(_e111, 1f))));
    q_1 = _e116;
    let _e118 = q_1;
    let _e119 = glt_getFromColor(_e118);
    a = _e119;
    let _e121 = q_1;
    let _e122 = glt_getToColor(_e121);
    b = _e122;
    let _e124 = a;
    let _e126 = a;
    let _e128 = a;
    let _e130 = (_e126.xyz * _e128.w);
    a.x = _e130.x;
    a.y = _e130.y;
    a.z = _e130.z;
    let _e137 = b;
    let _e139 = b;
    let _e141 = b;
    let _e143 = (_e139.xyz * _e141.w);
    b.x = _e143.x;
    b.y = _e143.y;
    b.z = _e143.z;
    let _e150 = a;
    let _e151 = b;
    let _e155 = y;
    c = mix(_e150, _e151, vec4(smoothstep(-0.14f, 0.14f, _e155)));
    let _e162 = v_1;
    let _e164 = v_1;
    silk = (1f - ((4f * _e162) * _e164));
    let _e170 = i_2;
    let _e173 = glt_hash2_(vec2<f32>(_e170, 5f));
    uneven = (0.4f + (1.2f * _e173.y));
    let _e178 = c;
    let _e180 = c;
    let _e183 = env_1;
    let _e188 = y;
    let _e190 = y;
    let _e196 = silk;
    let _e201 = uneven;
    let _e203 = silk;
    let _e210 = (_e180.xyz * (1f + ((glt_strength * _e183) * (((0.55f * exp(((-7f * _e188) * _e190))) * (0.5f + (0.5f * _e196))) + ((0.26f * _e201) * (_e203 - 0.75f))))));
    c.x = _e210.x;
    c.y = _e210.y;
    c.z = _e210.z;
    let _e217 = c;
    return _e217;
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var p_12: vec2<f32>;
    var env_2: f32;
    var slope_2: f32;
    var k: f32;
    var i_3: f32;
    var f_1: f32;
    var c_1: vec4<f32>;
    var local: vec4<f32>;

    uv_3 = uv_2;
    let _e7 = uv_3;
    let _e11 = glt_ratio;
    p_12 = ((_e7 - vec2(0.5f)) * vec2<f32>(_e11, 1f));
    let _e17 = p_12;
    let _e21 = p_12;
    let _e26 = p_12;
    let _e30 = p_12;
    p_12 = vec2<f32>(((0.87758f * _e17.x) - (0.47943f * _e21.y)), ((0.47943f * _e26.x) + (0.87758f * _e30.y)));
    let _e37 = glt_progress;
    let _e42 = glt_progress;
    env_2 = (smoothstep(0f, 0.3f, _e37) * (1f - smoothstep(0.7f, 1f, _e42)));
    let _e47 = p_12;
    let _e52 = glt_bend((_e47 + vec2<f32>(0.03f, 0f)));
    let _e53 = p_12;
    let _e58 = glt_bend((_e53 - vec2<f32>(0.03f, 0f)));
    slope_2 = ((_e52 - _e58) / 0.06f);
    let _e63 = p_12;
    let _e65 = p_12;
    let _e66 = glt_bend(_e65);
    k = ((_e63.y + _e66) * glt_fibers);
    let _e70 = k;
    let _e72 = k;
    let _e77 = glt_noise(vec2<f32>((_e72 * 0.4f), 6f));
    k = (_e70 + ((0.8f * _e77) - 0.5f));
    let _e82 = k;
    i_3 = floor(_e82);
    let _e85 = k;
    let _e86 = i_3;
    f_1 = (_e85 - _e86);
    let _e89 = uv_3;
    let _e90 = i_3;
    let _e91 = f_1;
    let _e94 = slope_2;
    let _e95 = env_2;
    let _e96 = glt_fiber(_e89, _e90, min(_e91, 0.5f), _e94, _e95);
    let _e97 = uv_3;
    let _e98 = i_3;
    let _e101 = f_1;
    let _e107 = slope_2;
    let _e108 = env_2;
    let _e109 = glt_fiber(_e97, (_e98 + 1f), max((_e101 - 1f), -0.5f), _e107, _e108);
    let _e112 = f_1;
    c_1 = mix(_e96, _e109, vec4(smoothstep(0.25f, 0.75f, _e112)));
    let _e117 = c_1;
    if (_e117.w > 0f) {
        let _e121 = c_1;
        let _e123 = c_1;
        let _e129 = min((_e121.xyz / vec3(_e123.w)), vec3(1f));
        let _e130 = c_1;
        local = vec4<f32>(_e129.x, _e129.y, _e129.z, _e130.w);
    } else {
        local = vec4(0f);
    }
    let _e139 = local;
    return _e139;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
