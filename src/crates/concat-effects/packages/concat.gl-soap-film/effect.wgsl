// SPDX-License-Identifier: MIT
// SoapFilm from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_swirl: f32 = 0.4f;

const glt_iridescence: f32 = 0.8f;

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
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e7 = p_5;
    p3_ = fract((vec3<f32>(_e7.xyx) * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e17 = p3_;
    let _e18 = p3_;
    let _e19 = p3_;
    p3_ = (_e17 + vec3(dot(_e18, (_e19.yxz + vec3(33.33f)))));
    let _e27 = p3_;
    let _e29 = p3_;
    let _e32 = p3_;
    return fract(((_e27.x + _e29.y) * _e32.z));
}

fn glt_noise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e7 = p_7;
    i = floor(_e7);
    let _e10 = p_7;
    f = fract(_e10);
    let _e13 = f;
    let _e14 = f;
    let _e18 = f;
    f = ((_e13 * _e14) * (vec2(3f) - (2f * _e18)));
    let _e23 = i;
    let _e24 = glt_hash(_e23);
    let _e25 = i;
    let _e30 = glt_hash((_e25 + vec2<f32>(1f, 0f)));
    let _e31 = f;
    let _e34 = i;
    let _e39 = glt_hash((_e34 + vec2<f32>(0f, 1f)));
    let _e40 = i;
    let _e44 = glt_hash((_e40 + vec2(1f)));
    let _e45 = f;
    let _e48 = f;
    return mix(mix(_e24, _e30, _e31.x), mix(_e39, _e44, _e45.x), _e48.y);
}

fn glt_flow(q: vec2<f32>) -> vec2<f32> {
    var q_1: vec2<f32>;
    var r: mat2x2<f32> = mat2x2<f32>(vec2<f32>(0.88f, 0.48f), vec2<f32>(-0.48f, 0.88f));
    var a: vec2<f32>;
    var v: vec2<f32>;
    var b: vec2<f32>;

    q_1 = q;
    let _e16 = r;
    let _e17 = q_1;
    a = (((_e16 * _e17) * vec2<f32>(5f, 4.2f)) + vec2<f32>(0f, 0.7f));
    let _e29 = a;
    let _e33 = a;
    let _e37 = a;
    let _e41 = a;
    let _e46 = r;
    v = (vec2<f32>(((0.84f * sin(_e29.x)) * cos(_e33.y)), (-(cos(_e37.x)) * sin(_e41.y))) * _e46);
    let _e49 = q_1;
    b = ((_e49 * vec2<f32>(2.3f, 2.9f)) + vec2(1.7f));
    let _e58 = v;
    let _e61 = b;
    let _e65 = b;
    let _e70 = b;
    let _e74 = b;
    return (_e58 + vec2<f32>(((-0.6f * sin(_e61.x)) * cos(_e65.y)), ((0.476f * cos(_e70.x)) * sin(_e74.y))));
}

fn glt_advect(q_2: vec2<f32>, t: f32) -> vec2<f32> {
    var q_3: vec2<f32>;
    var t_1: f32;
    var o: vec2<f32>;
    var i_1: i32 = 0i;

    q_3 = q_2;
    t_1 = t;
    let _e9 = q_3;
    o = _e9;
    loop {
        let _e13 = i_1;
        if !((_e13 < 5i)) {
            break;
        }
        let _e20 = o;
        let _e21 = o;
        let _e22 = glt_flow(_e21);
        let _e23 = t_1;
        o = (_e20 - (_e22 * (_e23 / 5f)));
        continuing {
            let _e17 = i_1;
            i_1 = (_e17 + 1i);
        }
    }
    let _e28 = o;
    let _e29 = q_3;
    return (_e28 - _e29);
}

fn glt_toUv(uv: vec2<f32>, o_1: vec2<f32>) -> vec2<f32> {
    var uv_1: vec2<f32>;
    var o_2: vec2<f32>;

    uv_1 = uv;
    o_2 = o_1;
    let _e11 = uv_1;
    let _e12 = o_2;
    let _e13 = glt_ratio;
    let _e17 = (_e11 + (_e12 / vec2<f32>(_e13, 1f)));
    let _e19 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e17 - (floor((_e17 / _e19)) * _e19)))));
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var q_4: vec2<f32>;
    var p_8: f32;
    var oa: vec2<f32>;
    var ob: vec2<f32>;
    var qt: vec2<f32>;
    var nn: f32;
    var h: f32;
    var d: f32;
    var refl: vec3<f32>;
    var clear: f32;
    var film: f32;
    var a_1: vec4<f32>;
    var b_1: vec4<f32>;
    var c: vec4<f32>;
    var local: vec3<f32>;
    var tint: vec3<f32>;

    uv_3 = uv_2;
    let _e7 = uv_3;
    let _e9 = glt_ratio;
    let _e11 = uv_3;
    q_4 = vec2<f32>((_e7.x * _e9), _e11.y);
    let _e15 = glt_progress;
    p_8 = _e15;
    let _e17 = q_4;
    let _e18 = p_8;
    let _e20 = p_8;
    let _e24 = glt_advect(_e17, (((glt_swirl * _e18) * _e20) * 1.6f));
    oa = _e24;
    let _e26 = q_4;
    let _e30 = p_8;
    let _e34 = p_8;
    let _e39 = glt_advect(_e26, (((-0.4f * (1f - _e30)) * (1f - _e34)) * 1.6f));
    ob = _e39;
    let _e41 = q_4;
    let _e42 = q_4;
    let _e49 = p_8;
    let _e52 = glt_advect(_e42, (0.3f + (1.1200001f * _e49)));
    qt = (_e41 + _e52);
    let _e56 = qt;
    let _e59 = glt_noise((_e56 * 3f));
    let _e62 = qt;
    let _e68 = glt_noise(((_e62 * 6.5f) + vec2(3.1f)));
    let _e72 = qt;
    let _e78 = glt_noise(((_e72 * 13f) - vec2(5.7f)));
    nn = (((0.6f * _e59) + (0.3f * _e68)) + (0.1f * _e78));
    let _e84 = p_8;
    let _e88 = nn;
    let _e94 = uv_3;
    h = clamp((((1.1f - (1.9f * _e84)) + (0.8f * (_e88 - 0.5f))) - (0.3f * (_e94.y - 0.5f))), 0f, 1f);
    let _e105 = h;
    d = (0.85f * _e105);
    let _e109 = d;
    refl = sin((vec3((8.357f * _e109)) / vec3<f32>(0.62f, 0.53f, 0.45f)));
    let _e119 = refl;
    let _e120 = refl;
    refl = (_e119 * _e120);
    let _e122 = refl;
    let _e123 = refl;
    let _e131 = d;
    refl = mix(_e122, vec3(dot(_e123, vec3(0.3333f))), vec3((0.65f * smoothstep(0.35f, 0.85f, _e131))));
    let _e139 = h;
    clear = (1f - smoothstep(0f, 0.3f, _e139));
    let _e145 = p_8;
    let _e149 = clear;
    film = ((glt_iridescence * smoothstep(0f, 0.35f, _e145)) * (1f - _e149));
    let _e153 = uv_3;
    let _e154 = oa;
    let _e155 = glt_toUv(_e153, _e154);
    let _e156 = glt_getFromColor(_e155);
    a_1 = _e156;
    let _e158 = uv_3;
    let _e159 = ob;
    let _e160 = glt_toUv(_e158, _e159);
    let _e161 = glt_getToColor(_e160);
    b_1 = _e161;
    let _e163 = a_1;
    let _e165 = a_1;
    let _e167 = (_e163.xyz * _e165.w);
    let _e168 = a_1;
    let _e174 = b_1;
    let _e176 = b_1;
    let _e178 = (_e174.xyz * _e176.w);
    let _e179 = b_1;
    let _e185 = clear;
    c = mix(vec4<f32>(_e167.x, _e167.y, _e167.z, _e168.w), vec4<f32>(_e178.x, _e178.y, _e178.z, _e179.w), vec4(_e185));
    let _e189 = c;
    let _e191 = c;
    if (_e191.w > 0f) {
        let _e195 = c;
        let _e197 = c;
        local = (_e195.xyz / vec3(_e197.w));
    } else {
        local = vec3(0f);
    }
    let _e204 = local;
    c.x = _e204.x;
    c.y = _e204.y;
    c.z = _e204.z;
    let _e211 = c;
    let _e217 = refl;
    let _e223 = d;
    let _e229 = refl;
    tint = ((_e211.xyz * mix(vec3(1f), (vec3(0.6f) + (0.75f * _e217)), vec3(smoothstep(0.08f, 0.3f, _e223)))) + (0.14f * _e229));
    let _e233 = c;
    let _e235 = c;
    let _e237 = tint;
    let _e238 = film;
    let _e240 = mix(_e235.xyz, _e237, vec3(_e238));
    c.x = _e240.x;
    c.y = _e240.y;
    c.z = _e240.z;
    let _e247 = c;
    return _e247;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
