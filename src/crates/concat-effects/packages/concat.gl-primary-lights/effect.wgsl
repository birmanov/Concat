// SPDX-License-Identifier: MIT
// PrimaryLights from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_darkness: f32 = 0.6f;

const glt_softness: f32 = 0.06f;

const glt_glow: f32 = 0.5f;

const glt_PI: f32 = 3.1415927f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_beam(p_4: vec2<f32>, k: f32, t: f32, size: f32, s: f32, g: f32, far: f32) -> vec3<f32> {
    var p_5: vec2<f32>;
    var k_1: f32;
    var t_1: f32;
    var size_1: f32;
    var s_1: f32;
    var g_1: f32;
    var far_1: f32;
    var u: f32;
    var v: f32;
    var travel: f32;
    var a: f32;
    var c: vec2<f32>;
    var r: f32;
    var l: f32;
    var d: f32;
    var m: f32;
    var hot: f32;
    var halo: f32;

    p_5 = p_4;
    k_1 = k;
    t_1 = t;
    size_1 = size;
    s_1 = s;
    g_1 = g;
    far_1 = far;
    let _e21 = t_1;
    let _e23 = k_1;
    u = clamp(((_e21 - (0.06f * _e23)) / 0.62f), 0f, 1f);
    let _e33 = u;
    v = (1f - _e33);
    let _e37 = v;
    let _e38 = v;
    let _e40 = v;
    let _e44 = u;
    let _e48 = u;
    let _e50 = v;
    travel = ((1f - ((_e37 * _e38) * _e40)) - (((0.9f * sin((glt_PI * _e44))) * _e48) * _e50));
    let _e56 = k_1;
    let _e63 = travel;
    a = ((glt_PI * (0.5f + ((2f * _e56) / 3f))) + (0.6f * _e63));
    let _e68 = glt_ratio;
    let _e72 = a;
    let _e74 = a;
    let _e77 = far_1;
    let _e79 = size_1;
    let _e84 = travel;
    c = (vec2<f32>((0.5f * _e68), 0.5f) + ((vec2<f32>(cos(_e72), sin(_e74)) * (_e77 + (0.4f * _e79))) * (1f - _e84)));
    let _e90 = size_1;
    let _e94 = u;
    let _e97 = far_1;
    let _e99 = s_1;
    let _e102 = g_1;
    r = mix(((0.38f * _e90) * smoothstep(0f, 0.25f, _e94)), (_e97 + (2f * _e99)), _e102);
    let _e105 = p_5;
    let _e106 = c;
    l = length((_e105 - _e106));
    let _e110 = l;
    let _e111 = r;
    d = (_e110 - _e111);
    let _e115 = s_1;
    let _e117 = s_1;
    let _e118 = d;
    let _e119 = s_1;
    let _e124 = t_1;
    m = (1f - smoothstep(-(_e115), _e117, (_e118 + (_e119 * (1f - (2f * smoothstep(0.9f, 1f, _e124)))))));
    let _e138 = l;
    let _e139 = r;
    hot = (1f + (0.35f * (1f - smoothstep(0f, 1f, (_e138 / max(_e139, 0.001f))))));
    let _e148 = d;
    let _e154 = size_1;
    let _e158 = m;
    let _e163 = r;
    halo = ((exp(((-(max(_e148, 0f)) * 6f) / _e154)) * (1f - _e158)) * smoothstep(0f, 0.1f, _e163));
    let _e167 = m;
    let _e168 = m;
    let _e169 = hot;
    let _e171 = halo;
    return vec3<f32>(_e167, (_e168 * _e169), _e171);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_6: vec2<f32>;
    var size_2: f32;
    var s_2: f32;
    var g_2: f32;
    var far_2: f32;
    var R: vec3<f32>;
    var G: vec3<f32>;
    var B: vec3<f32>;
    var m_1: vec3<f32>;
    var a_1: vec4<f32>;
    var b: vec4<f32>;
    var lit: f32;
    var env: f32;
    var dim: f32;
    var settle: f32;
    var base: vec3<f32>;
    var light: vec3<f32>;
    var haze: vec3<f32>;
    var cover: f32;
    var alpha: f32;
    var pre: vec3<f32>;
    var local: vec3<f32>;
    var c_1: vec3<f32>;

    uv_1 = uv;
    let _e9 = uv_1;
    let _e11 = glt_ratio;
    let _e13 = uv_1;
    p_6 = vec2<f32>((_e9.x * _e11), _e13.y);
    let _e19 = glt_ratio;
    size_2 = min(1f, (1.25f * _e19));
    let _e23 = size_2;
    s_2 = max((glt_softness * _e23), 0.002f);
    let _e30 = glt_progress;
    g_2 = smoothstep(0.6f, 0.97f, _e30);
    let _e34 = glt_ratio;
    far_2 = (0.5f * length(vec2<f32>(_e34, 1f)));
    let _e40 = p_6;
    let _e42 = glt_progress;
    let _e43 = size_2;
    let _e44 = s_2;
    let _e45 = g_2;
    let _e46 = far_2;
    let _e47 = glt_beam(_e40, 0f, _e42, _e43, _e44, _e45, _e46);
    R = _e47;
    let _e49 = p_6;
    let _e51 = glt_progress;
    let _e52 = size_2;
    let _e53 = s_2;
    let _e54 = g_2;
    let _e55 = far_2;
    let _e56 = glt_beam(_e49, 1f, _e51, _e52, _e53, _e54, _e55);
    G = _e56;
    let _e58 = p_6;
    let _e60 = glt_progress;
    let _e61 = size_2;
    let _e62 = s_2;
    let _e63 = g_2;
    let _e64 = far_2;
    let _e65 = glt_beam(_e58, 2f, _e60, _e61, _e62, _e63, _e64);
    B = _e65;
    let _e67 = R;
    let _e69 = G;
    let _e71 = B;
    m_1 = vec3<f32>(_e67.x, _e69.x, _e71.x);
    let _e75 = uv_1;
    let _e76 = glt_getFromColor(_e75);
    a_1 = _e76;
    let _e78 = uv_1;
    let _e79 = glt_getToColor(_e78);
    b = _e79;
    let _e81 = m_1;
    let _e83 = m_1;
    let _e85 = m_1;
    lit = max(_e81.x, max(_e83.y, _e85.z));
    let _e90 = glt_progress;
    env = sin((glt_PI * _e90));
    let _e96 = glt_progress;
    let _e101 = glt_progress;
    dim = (smoothstep(0f, 0.25f, _e96) * (1f - smoothstep(0.75f, 1f, _e101)));
    let _e108 = glt_progress;
    settle = smoothstep(0.85f, 1f, _e108);
    let _e111 = a_1;
    let _e114 = dim;
    let _e120 = lit;
    base = ((_e111.xyz * (1f - (glt_darkness * _e114))) * (1f - (0.85f * _e120)));
    let _e125 = R;
    let _e127 = G;
    let _e129 = B;
    let _e132 = m_1;
    let _e133 = settle;
    light = mix(vec3<f32>(_e125.y, _e127.y, _e129.y), _e132, vec3(_e133));
    let _e137 = env;
    let _e139 = light;
    let _e141 = b;
    let _e147 = R;
    let _e149 = G;
    let _e151 = B;
    let _e155 = a_1;
    haze = (_e137 * (((0.08f * _e139) * _e141.w) + ((0.25f * vec3<f32>(_e147.z, _e149.z, _e151.z)) * _e155.w)));
    let _e161 = m_1;
    let _e163 = m_1;
    let _e166 = m_1;
    let _e172 = settle;
    cover = mix((((_e161.x + _e163.y) + _e166.z) / 3f), 1f, _e172);
    let _e175 = a_1;
    let _e177 = b;
    let _e179 = cover;
    alpha = mix(_e175.w, _e177.w, _e179);
    let _e182 = base;
    let _e183 = a_1;
    let _e186 = light;
    let _e187 = b;
    let _e190 = b;
    let _e194 = haze;
    let _e196 = b;
    let _e198 = b;
    let _e201 = settle;
    pre = mix((((_e182 * _e183.w) + ((_e186 * _e187.xyz) * _e190.w)) + _e194), (_e196.xyz * _e198.w), vec3(_e201));
    let _e205 = alpha;
    if (_e205 > 0f) {
        let _e208 = pre;
        let _e209 = alpha;
        local = (_e208 / vec3(_e209));
    } else {
        let _e212 = a_1;
        let _e214 = b;
        let _e216 = cover;
        local = mix(_e212.xyz, _e214.xyz, vec3(_e216));
    }
    let _e220 = local;
    c_1 = _e220;
    let _e222 = c_1;
    let _e225 = min(_e222, vec3(1f));
    let _e226 = alpha;
    return vec4<f32>(_e225.x, _e225.y, _e225.z, _e226);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
