// SPDX-License-Identifier: MIT
// CircleBurst from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_center: vec2<f32> = vec2<f32>(0.5f, 0.5f);

const glt_color1_: vec4<f32> = vec4<f32>(0.99f, 0.79f, 0.29f, 1f);

const glt_color2_: vec4<f32> = vec4<f32>(0.95f, 0.38f, 0.33f, 1f);

const glt_color3_: vec4<f32> = vec4<f32>(0.13f, 0.15f, 0.3f, 1f);

const glt_stagger: f32 = 0.3f;

const glt_AA: f32 = 0.0015f;

const glt_SW: f32 = 0.03f;

const glt_SO: f32 = 0.32f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_phase(s: f32, d: f32) -> f32 {
    var s_1: f32;
    var d_1: f32;

    s_1 = s;
    d_1 = d;
    let _e15 = glt_progress;
    let _e16 = s_1;
    let _e18 = d_1;
    return clamp(((_e15 - _e16) / _e18), 0f, 1f);
}

fn glt_radius(t: f32, R: f32) -> f32 {
    var t_1: f32;
    var R_1: f32;
    var u: f32;

    t_1 = t;
    R_1 = R;
    let _e16 = t_1;
    u = (1f - _e16);
    let _e23 = R_1;
    let _e24 = t_1;
    let _e26 = u;
    let _e27 = u;
    let _e29 = u;
    return mix(-0.0315f, _e23, mix(_e24, (1f - ((_e26 * _e27) * _e29)), 0.8f));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e15 = v_1;
    let _e16 = abs(_e15);
    let _e18 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e16 - (floor((_e16 / _e18)) * _e18)))));
}

fn glt_layer(p_4: vec4<f32>, c: vec4<f32>, r: f32, x: f32) -> vec4<f32> {
    var p_5: vec4<f32>;
    var c_1: vec4<f32>;
    var r_1: f32;
    var x_1: f32;
    var k: f32;
    var s_2: f32;

    p_5 = p_4;
    c_1 = c;
    r_1 = r;
    x_1 = x;
    let _e19 = r_1;
    let _e21 = r_1;
    let _e23 = x_1;
    k = smoothstep((_e19 - glt_AA), (_e21 + glt_AA), _e23);
    let _e26 = c_1;
    let _e29 = k;
    let _e33 = x_1;
    let _e34 = r_1;
    s_2 = (((glt_SO * _e26.w) * _e29) * (1f - smoothstep(0f, glt_SW, (_e33 - _e34))));
    let _e40 = p_5;
    let _e42 = s_2;
    let _e48 = s_2;
    p_5 = ((_e40 * (1f - _e42)) + vec4<f32>(0f, 0f, 0f, _e48));
    let _e51 = c_1;
    let _e54 = k;
    k = (_e51.w * (1f - _e54));
    let _e57 = p_5;
    let _e59 = k;
    let _e62 = c_1;
    let _e63 = _e62.xyz;
    let _e69 = k;
    return ((_e57 * (1f - _e59)) + (vec4<f32>(_e63.x, _e63.y, _e63.z, 1f) * _e69));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var asp: vec2<f32>;
    var x_2: f32;
    var R_2: f32;
    var k_1: f32 = 0.3f;
    var d_2: f32;
    var t_2: f32;
    var a: vec4<f32>;
    var p_6: vec4<f32>;
    var r_2: f32;
    var h: f32;
    var u_1: f32;
    var b: vec4<f32>;
    var s_3: f32;
    var q: vec4<f32>;
    var local: vec4<f32>;

    uv_1 = uv;
    let _e13 = glt_ratio;
    asp = vec2<f32>(_e13, 1f);
    let _e17 = uv_1;
    let _e19 = asp;
    x_2 = length(((_e17 - glt_center) * _e19));
    let _e41 = asp;
    R_2 = ((length((vec2<f32>(0.5f, 0.5f) * _e41)) + glt_SW) + glt_AA);
    let _e55 = k_1;
    d_2 = (1f / (1f + (3f * _e55)));
    let _e61 = d_2;
    let _e62 = glt_phase(0f, _e61);
    t_2 = _e62;
    let _e64 = uv_1;
    let _e68 = t_2;
    let _e71 = t_2;
    let _e78 = glt_mirror((glt_center + ((_e64 - glt_center) / vec2((1f + ((0.06f * _e68) * (2f - _e71)))))));
    let _e79 = glt_getFromColor(_e78);
    a = _e79;
    let _e81 = a;
    let _e83 = a;
    let _e85 = (_e81.xyz * _e83.w);
    let _e86 = a;
    p_6 = vec4<f32>(_e85.x, _e85.y, _e85.z, _e86.w);
    let _e93 = p_6;
    let _e94 = t_2;
    let _e95 = R_2;
    let _e96 = glt_radius(_e94, _e95);
    let _e97 = x_2;
    let _e98 = glt_layer(_e93, glt_color1_, _e96, _e97);
    p_6 = _e98;
    let _e99 = p_6;
    let _e100 = k_1;
    let _e101 = d_2;
    let _e103 = d_2;
    let _e104 = glt_phase((_e100 * _e101), _e103);
    let _e105 = R_2;
    let _e106 = glt_radius(_e104, _e105);
    let _e107 = x_2;
    let _e108 = glt_layer(_e99, glt_color2_, _e106, _e107);
    p_6 = _e108;
    let _e110 = k_1;
    let _e112 = d_2;
    let _e114 = d_2;
    let _e115 = glt_phase(((2f * _e110) * _e112), _e114);
    let _e116 = R_2;
    let _e117 = glt_radius(_e115, _e116);
    r_2 = _e117;
    let _e119 = p_6;
    let _e120 = r_2;
    let _e121 = x_2;
    let _e122 = glt_layer(_e119, glt_color3_, _e120, _e121);
    p_6 = _e122;
    let _e124 = k_1;
    let _e126 = d_2;
    let _e128 = d_2;
    let _e129 = glt_phase(((3f * _e124) * _e126), _e128);
    t_2 = _e129;
    let _e130 = t_2;
    let _e131 = R_2;
    let _e132 = glt_radius(_e130, _e131);
    h = _e132;
    let _e135 = t_2;
    u_1 = (1f - _e135);
    let _e138 = uv_1;
    let _e142 = u_1;
    let _e144 = u_1;
    let _e148 = t_2;
    let _e156 = glt_mirror((glt_center + ((_e138 - glt_center) / vec2((1f + (((0.14f * _e142) * _e144) * (1f - (2.4f * _e148))))))));
    let _e157 = glt_getToColor(_e156);
    b = _e157;
    let _e166 = r_2;
    let _e167 = h;
    let _e176 = h;
    let _e177 = x_2;
    s_3 = ((0.32f * clamp(((_e166 - _e167) / glt_SW), 0f, 1f)) * (1f - smoothstep(0f, glt_SW, (_e176 - _e177))));
    let _e183 = b;
    let _e185 = b;
    let _e189 = s_3;
    let _e191 = ((_e183.xyz * _e185.w) * (1f - _e189));
    let _e192 = b;
    let _e195 = s_3;
    let _e198 = s_3;
    q = vec4<f32>(_e191.x, _e191.y, _e191.z, ((_e192.w * (1f - _e195)) + _e198));
    let _e205 = p_6;
    let _e206 = q;
    let _e208 = h;
    let _e210 = h;
    let _e212 = x_2;
    p_6 = mix(_e205, _e206, vec4((1f - smoothstep((_e208 - glt_AA), (_e210 + glt_AA), _e212))));
    let _e217 = p_6;
    if (_e217.w > 0f) {
        let _e221 = p_6;
        let _e223 = p_6;
        let _e226 = (_e221.xyz / vec3(_e223.w));
        let _e227 = p_6;
        local = vec4<f32>(_e226.x, _e226.y, _e226.z, _e227.w);
    } else {
        local = vec4(0f);
    }
    let _e236 = local;
    return _e236;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
