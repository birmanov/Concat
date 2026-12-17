// SPDX-License-Identifier: MIT
// ButterflyFlight from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_beats: f32 = 5f;

const glt_PI: f32 = 3.1415927f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_ellipse(p_4: vec2<f32>, c: vec2<f32>, r: vec2<f32>, a: f32) -> f32 {
    var p_5: vec2<f32>;
    var c_1: vec2<f32>;
    var r_1: vec2<f32>;
    var a_1: f32;

    p_5 = p_4;
    c_1 = c;
    r_1 = r;
    a_1 = a;
    let _e13 = p_5;
    let _e14 = c_1;
    p_5 = (_e13 - _e14);
    let _e16 = a_1;
    let _e18 = a_1;
    let _e21 = a_1;
    let _e23 = a_1;
    let _e28 = p_5;
    p_5 = (mat2x2<f32>(vec2<f32>(cos(_e16), -(sin(_e18))), vec2<f32>(sin(_e21), cos(_e23))) * _e28);
    let _e30 = p_5;
    let _e31 = r_1;
    let _e36 = r_1;
    let _e38 = r_1;
    return ((length((_e30 / _e31)) - 1f) * min(_e36.x, _e38.y));
}

fn glt_wing(v: vec2<f32>, hw: f32, h: f32, m: f32) -> f32 {
    var v_1: vec2<f32>;
    var hw_1: f32;
    var h_1: f32;
    var m_1: f32;
    var b: vec2<f32>;
    var rect: f32;
    var w: vec2<f32>;
    var fore: f32;
    var hind: f32;
    var body: f32;

    v_1 = v;
    hw_1 = hw;
    h_1 = h;
    m_1 = m;
    let _e13 = v_1;
    let _e15 = hw_1;
    b = (abs(_e13) - vec2<f32>(_e15, 0.5f));
    let _e20 = b;
    let _e25 = b;
    let _e27 = b;
    rect = (length(max(_e20, vec2(0f))) + min(max(_e25.x, _e27.y), 0f));
    let _e34 = v_1;
    let _e35 = hw_1;
    let _e36 = h_1;
    w = (_e34 / vec2<f32>(_e35, _e36));
    let _e40 = w;
    let _e48 = glt_ellipse(_e40, vec2<f32>(0.5f, 0.15f), vec2<f32>(0.56f, 0.33f), 0.45f);
    fore = _e48;
    let _e50 = w;
    let _e60 = glt_ellipse(_e50, vec2<f32>(0.36f, -0.2f), vec2<f32>(0.4f, 0.28f), -0.6f);
    hind = _e60;
    let _e62 = w;
    let _e71 = glt_ellipse(_e62, vec2<f32>(0f, -0.04f), vec2<f32>(0.06f, 0.4f), 0f);
    body = _e71;
    let _e73 = rect;
    let _e74 = fore;
    let _e75 = hind;
    let _e77 = body;
    let _e79 = hw_1;
    let _e80 = h_1;
    let _e83 = m_1;
    return mix(_e73, (min(min(_e74, _e75), _e77) * min(_e79, _e80)), _e83);
}

fn glt_butterfly(p_6: vec2<f32>, t: f32, blur: f32) -> vec4<f32> {
    var p_7: vec2<f32>;
    var t_1: f32;
    var blur_1: f32;
    var fly: f32;
    var S: f32;
    var c_2: vec2<f32>;
    var tilt: f32;
    var q: vec2<f32>;
    var amp: f32;
    var th: f32;
    var sn: f32;
    var cs: f32;
    var hw_2: f32;
    var h_2: f32;
    var f: f32;
    var X: f32;
    var d: f32;
    var y: f32;
    var m_2: f32;
    var sd: f32;
    var px: f32;
    var cov: f32;
    var bd: f32;
    var body_1: f32;

    p_7 = p_6;
    t_1 = t;
    blur_1 = blur;
    let _e11 = t_1;
    fly = clamp(((_e11 - 0.08f) / 0.92f), 0f, 1f);
    let _e24 = fly;
    S = mix(1f, 0.15f, smoothstep(0f, 0.8f, _e24));
    let _e29 = glt_ratio;
    let _e35 = fly;
    let _e37 = fly;
    let _e44 = t_1;
    let _e48 = fly;
    let _e51 = fly;
    c_2 = (((vec2<f32>(((0.5f * _e29) + 0.2f), 0.66f) * _e35) * _e37) + vec2<f32>(0f, (((0.24f * sin((15.707964f * _e44))) * _e48) * (1f - _e51))));
    let _e59 = fly;
    tilt = (-0.35f * _e59);
    let _e62 = tilt;
    let _e64 = tilt;
    let _e66 = tilt;
    let _e69 = tilt;
    let _e74 = p_7;
    let _e75 = c_2;
    let _e78 = S;
    q = ((mat2x2<f32>(vec2<f32>(cos(_e62), sin(_e64)), vec2<f32>(-(sin(_e66)), cos(_e69))) * (_e74 - _e75)) / vec2(_e78));
    let _e85 = t_1;
    let _e91 = t_1;
    amp = ((1.15f * smoothstep(0f, 0.25f, _e85)) * (1f - smoothstep(0.9f, 1f, _e91)));
    let _e96 = amp;
    let _e104 = t_1;
    th = (_e96 * (0.5f - (0.5f * cos((31.415928f * _e104)))));
    let _e111 = th;
    sn = sin(_e111);
    let _e114 = th;
    cs = cos(_e114);
    let _e118 = glt_ratio;
    hw_2 = (0.5f * _e118);
    let _e123 = hw_2;
    h_2 = min(1f, (1.15f * _e123));
    let _e128 = hw_2;
    let _e129 = h_2;
    f = (2.5f * max(_e128, _e129));
    let _e133 = q;
    X = abs(_e133.x);
    let _e137 = X;
    let _e138 = f;
    let _e140 = cs;
    let _e141 = f;
    let _e143 = X;
    let _e144 = sn;
    d = ((_e137 * _e138) / ((_e140 * _e141) + (_e143 * _e144)));
    let _e149 = q;
    let _e151 = f;
    let _e152 = d;
    let _e153 = sn;
    let _e157 = f;
    y = ((_e149.y * (_e151 - (_e152 * _e153))) / _e157);
    let _e162 = t_1;
    m_2 = smoothstep(0f, 0.12f, _e162);
    let _e165 = d;
    let _e166 = y;
    let _e168 = hw_2;
    let _e169 = h_2;
    let _e170 = m_2;
    let _e171 = glt_wing(vec2<f32>(_e165, _e166), _e168, _e169, _e170);
    sd = _e171;
    let _e174 = blur_1;
    let _e176 = S;
    let _e180 = t_1;
    px = ((((0.003f + _e174) / _e176) * smoothstep(0f, 0.04f, _e180)) + 0.0001f);
    let _e186 = sd;
    let _e188 = px;
    let _e194 = t_1;
    cov = clamp((((-(_e186) / _e188) + 1f) - (smoothstep(0f, 0.04f, _e194) * 0.5f)), 0f, 1f);
    let _e203 = q;
    let _e209 = hw_2;
    let _e212 = h_2;
    let _e216 = glt_ellipse(_e203, vec2<f32>(0f, -0.02f), vec2<f32>((0.025f * _e209), (0.38f * _e212)), 0f);
    bd = _e216;
    let _e218 = m_2;
    let _e220 = px;
    let _e222 = px;
    let _e223 = bd;
    body_1 = (_e218 * (1f - smoothstep(-(_e220), _e222, _e223)));
    let _e228 = q;
    let _e231 = d;
    let _e233 = glt_ratio;
    let _e237 = y;
    let _e240 = vec2<f32>((((sign(_e228.x) * _e231) / _e233) + 0.5f), (_e237 + 0.5f));
    let _e241 = cov;
    let _e243 = sn;
    let _e245 = body_1;
    return vec4<f32>(_e240.x, _e240.y, _e241, max((0.45f * _e243), _e245));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t_2: f32;
    var p_8: vec2<f32>;
    var bf: vec4<f32>;
    var shadowBf: vec4<f32>;
    var b_1: vec4<f32>;
    var a_2: vec4<f32>;

    uv_1 = uv;
    let _e7 = glt_progress;
    t_2 = _e7;
    let _e9 = uv_1;
    let _e13 = glt_ratio;
    p_8 = ((_e9 - vec2(0.5f)) * vec2<f32>(_e13, 1f));
    let _e18 = p_8;
    let _e19 = t_2;
    let _e21 = glt_butterfly(_e18, _e19, 0f);
    bf = _e21;
    let _e23 = p_8;
    let _e30 = t_2;
    let _e34 = t_2;
    let _e38 = t_2;
    let _e41 = glt_butterfly((_e23 - (vec2<f32>(0.03f, -0.05f) * smoothstep(0f, 0.3f, _e30))), _e34, (0.02f * smoothstep(0f, 0.3f, _e38)));
    shadowBf = _e41;
    let _e43 = uv_1;
    let _e44 = glt_getToColor(_e43);
    b_1 = _e44;
    let _e46 = b_1;
    let _e48 = b_1;
    let _e52 = shadowBf;
    let _e57 = t_2;
    let _e63 = t_2;
    let _e68 = (_e48.xyz * (1f - (((0.45f * _e52.z) * smoothstep(0f, 0.2f, _e57)) * (1f - smoothstep(0.85f, 1f, _e63)))));
    b_1.x = _e68.x;
    b_1.y = _e68.y;
    b_1.z = _e68.z;
    let _e75 = bf;
    let _e82 = glt_getFromColor(clamp(_e75.xy, vec2(0f), vec2(1f)));
    a_2 = _e82;
    let _e84 = a_2;
    let _e86 = a_2;
    let _e90 = bf;
    let _e94 = (_e86.xyz * (1f - (0.8f * _e90.w)));
    a_2.x = _e94.x;
    a_2.y = _e94.y;
    a_2.z = _e94.z;
    let _e101 = b_1;
    let _e102 = a_2;
    let _e103 = bf;
    return mix(_e101, _e102, vec4(_e103.z));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
