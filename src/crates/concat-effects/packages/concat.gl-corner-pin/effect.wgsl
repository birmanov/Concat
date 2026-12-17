// SPDX-License-Identifier: MIT
// CornerPin from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_start: f32 = 0.2f;

const glt_overshoot: f32 = 1.2f;

const glt_shadow: f32 = 0.5f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_cross2_(a: vec2<f32>, b: vec2<f32>) -> f32 {
    var a_1: vec2<f32>;
    var b_1: vec2<f32>;

    a_1 = a;
    b_1 = b;
    let _e10 = a_1;
    let _e12 = b_1;
    let _e15 = a_1;
    let _e17 = b_1;
    return ((_e10.x * _e12.y) - (_e15.y * _e17.x));
}

fn glt_snap(x: f32) -> f32 {
    var x_1: f32;
    var c: f32 = 2.041896f;

    x_1 = x;
    let _e8 = x_1;
    x_1 = (_e8 - 1f);
    let _e16 = c;
    let _e19 = x_1;
    let _e21 = x_1;
    let _e23 = x_1;
    let _e26 = c;
    let _e27 = x_1;
    let _e29 = x_1;
    return ((1f + ((((_e16 + 1f) * _e19) * _e21) * _e23)) + ((_e26 * _e27) * _e29));
}

fn glt_corner(target_: vec2<f32>, x_2: f32, grow: f32) -> vec2<f32> {
    var target_1: vec2<f32>;
    var x_3: f32;
    var grow_1: f32;

    target_1 = target_;
    x_3 = x_2;
    grow_1 = grow;
    let _e13 = target_1;
    let _e18 = grow_1;
    let _e22 = target_1;
    let _e23 = x_3;
    let _e24 = glt_snap(_e23);
    return mix((vec2(0.5f) + (((_e13 - vec2(0.5f)) * glt_start) * _e18)), _e22, vec2(_e24));
}

fn glt_edge(p_4: vec2<f32>, e0_: vec2<f32>, e1_: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var e0_1: vec2<f32>;
    var e1_1: vec2<f32>;

    p_5 = p_4;
    e0_1 = e0_;
    e1_1 = e1_;
    let _e12 = e1_1;
    let _e13 = e0_1;
    let _e15 = p_5;
    let _e16 = e0_1;
    let _e18 = glt_cross2_((_e12 - _e13), (_e15 - _e16));
    let _e19 = e1_1;
    let _e20 = e0_1;
    return (_e18 / max(length((_e19 - _e20)), 0.000001f));
}

fn glt_cover(dist: f32, x0_: f32, x1_: f32) -> f32 {
    var dist_1: f32;
    var x0_1: f32;
    var x1_1: f32;

    dist_1 = dist;
    x0_1 = x0_;
    x1_1 = x1_;
    let _e12 = dist_1;
    let _e15 = x0_1;
    let _e16 = x1_1;
    return clamp(((_e12 / ((0.002f * sqrt((1f - min(_e15, _e16)))) + 0.000001f)) + 0.5f), 0f, 1f);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t: f32;
    var asp: vec2<f32>;
    var appear: f32;
    var grow_2: f32;
    var xa: f32;
    var xb: f32;
    var xc: f32;
    var xd: f32;
    var a_2: vec2<f32>;
    var b_2: vec2<f32>;
    var c_1: vec2<f32>;
    var d: vec2<f32>;
    var p_6: vec2<f32>;
    var s: vec2<f32>;
    var e1_2: vec2<f32>;
    var e2_: vec2<f32>;
    var den: f32;
    var g: f32;
    var h: f32;
    var cu: vec3<f32>;
    var cv: vec3<f32>;
    var c1_: vec3<f32>;
    var hp: vec3<f32>;
    var w: f32;
    var local: f32;
    var q: vec2<f32>;
    var inside: f32;
    var lift: f32;
    var ps: vec2<f32>;
    var blur: f32;
    var sd: f32;
    var sh: f32;
    var from_: vec4<f32>;

    uv_1 = uv;
    let _e8 = glt_progress;
    t = _e8;
    let _e10 = glt_ratio;
    asp = vec2<f32>(_e10, 1f);
    let _e16 = t;
    appear = smoothstep(0f, 0.12f, _e16);
    let _e19 = appear;
    grow_2 = max(_e19, 0.001f);
    let _e23 = t;
    xa = clamp(((_e23 - 0.1f) / 0.32f), 0f, 1f);
    let _e32 = t;
    xb = clamp(((_e32 - 0.28f) / 0.32f), 0f, 1f);
    let _e41 = t;
    xc = clamp(((_e41 - 0.46f) / 0.32f), 0f, 1f);
    let _e50 = t;
    xd = clamp(((_e50 - 0.64f) / 0.32f), 0f, 1f);
    let _e62 = xa;
    let _e63 = grow_2;
    let _e64 = glt_corner(vec2<f32>(0f, 1f), _e62, _e63);
    let _e65 = asp;
    a_2 = (_e64 * _e65);
    let _e71 = xb;
    let _e72 = grow_2;
    let _e73 = glt_corner(vec2<f32>(1f, 1f), _e71, _e72);
    let _e74 = asp;
    b_2 = (_e73 * _e74);
    let _e80 = xc;
    let _e81 = grow_2;
    let _e82 = glt_corner(vec2<f32>(1f, 0f), _e80, _e81);
    let _e83 = asp;
    c_1 = (_e82 * _e83);
    let _e89 = xd;
    let _e90 = grow_2;
    let _e91 = glt_corner(vec2<f32>(0f, 0f), _e89, _e90);
    let _e92 = asp;
    d = (_e91 * _e92);
    let _e95 = uv_1;
    let _e96 = asp;
    p_6 = (_e95 * _e96);
    let _e99 = d;
    let _e100 = c_1;
    let _e102 = b_2;
    let _e104 = a_2;
    s = (((_e99 - _e100) + _e102) - _e104);
    let _e107 = c_1;
    let _e108 = b_2;
    e1_2 = (_e107 - _e108);
    let _e111 = a_2;
    let _e112 = b_2;
    e2_ = (_e111 - _e112);
    let _e115 = e1_2;
    let _e116 = e2_;
    let _e117 = glt_cross2_(_e115, _e116);
    den = _e117;
    let _e119 = s;
    let _e120 = e2_;
    let _e121 = glt_cross2_(_e119, _e120);
    let _e122 = den;
    g = (_e121 / _e122);
    let _e125 = e1_2;
    let _e126 = s;
    let _e127 = glt_cross2_(_e125, _e126);
    let _e128 = den;
    h = (_e127 / _e128);
    let _e131 = c_1;
    let _e132 = d;
    let _e134 = g;
    let _e135 = c_1;
    let _e137 = ((_e131 - _e132) + (_e134 * _e135));
    let _e138 = g;
    cu = vec3<f32>(_e137.x, _e137.y, _e138);
    let _e143 = a_2;
    let _e144 = d;
    let _e146 = h;
    let _e147 = a_2;
    let _e149 = ((_e143 - _e144) + (_e146 * _e147));
    let _e150 = h;
    cv = vec3<f32>(_e149.x, _e149.y, _e150);
    let _e155 = d;
    c1_ = vec3<f32>(_e155.x, _e155.y, 1f);
    let _e161 = p_6;
    hp = vec3<f32>(_e161.x, _e161.y, 1f);
    let _e167 = cu;
    let _e168 = cv;
    let _e170 = hp;
    w = dot(cross(_e167, _e168), _e170);
    let _e173 = w;
    if (_e173 < 0f) {
        let _e176 = w;
        local = min(_e176, -0.000001f);
    } else {
        let _e180 = w;
        local = max(_e180, 0.000001f);
    }
    let _e184 = local;
    w = _e184;
    let _e185 = cv;
    let _e186 = c1_;
    let _e188 = hp;
    let _e190 = c1_;
    let _e191 = cu;
    let _e193 = hp;
    let _e196 = w;
    q = (vec2<f32>(dot(cross(_e185, _e186), _e188), dot(cross(_e190, _e191), _e193)) / vec2(_e196));
    let _e200 = p_6;
    let _e201 = d;
    let _e202 = c_1;
    let _e203 = glt_edge(_e200, _e201, _e202);
    let _e204 = xd;
    let _e205 = xc;
    let _e206 = glt_cover(_e203, _e204, _e205);
    let _e207 = p_6;
    let _e208 = c_1;
    let _e209 = b_2;
    let _e210 = glt_edge(_e207, _e208, _e209);
    let _e211 = xc;
    let _e212 = xb;
    let _e213 = glt_cover(_e210, _e211, _e212);
    let _e215 = p_6;
    let _e216 = b_2;
    let _e217 = a_2;
    let _e218 = glt_edge(_e215, _e216, _e217);
    let _e219 = xb;
    let _e220 = xa;
    let _e221 = glt_cover(_e218, _e219, _e220);
    let _e222 = p_6;
    let _e223 = a_2;
    let _e224 = d;
    let _e225 = glt_edge(_e222, _e223, _e224);
    let _e226 = xa;
    let _e227 = xd;
    let _e228 = glt_cover(_e225, _e226, _e227);
    inside = min(min(_e206, _e213), min(_e221, _e228));
    let _e232 = inside;
    let _e235 = t;
    inside = (_e232 * smoothstep(0f, 0.02f, _e235));
    let _e241 = xd;
    lift = (1f - smoothstep(0.3f, 1f, _e241));
    let _e245 = p_6;
    let _e250 = lift;
    let _e252 = grow_2;
    ps = (_e245 - ((vec2<f32>(0.012f, -0.02f) * _e250) * _e252));
    let _e257 = grow_2;
    blur = (0.025f * _e257);
    let _e260 = ps;
    let _e261 = d;
    let _e262 = c_1;
    let _e263 = glt_edge(_e260, _e261, _e262);
    let _e264 = ps;
    let _e265 = c_1;
    let _e266 = b_2;
    let _e267 = glt_edge(_e264, _e265, _e266);
    let _e269 = ps;
    let _e270 = b_2;
    let _e271 = a_2;
    let _e272 = glt_edge(_e269, _e270, _e271);
    let _e273 = ps;
    let _e274 = a_2;
    let _e275 = d;
    let _e276 = glt_edge(_e273, _e274, _e275);
    sd = min(min(_e263, _e267), min(_e272, _e276));
    let _e280 = lift;
    let _e282 = appear;
    let _e284 = blur;
    let _e286 = blur;
    let _e287 = sd;
    sh = (((glt_shadow * _e280) * _e282) * smoothstep(-(_e284), _e286, _e287));
    let _e291 = uv_1;
    let _e292 = glt_getFromColor(_e291);
    from_ = _e292;
    let _e294 = from_;
    let _e296 = from_;
    let _e299 = sh;
    let _e301 = (_e296.xyz * (1f - _e299));
    from_.x = _e301.x;
    from_.y = _e301.y;
    from_.z = _e301.z;
    let _e308 = from_;
    let _e309 = q;
    let _e315 = glt_getToColor(clamp(_e309, vec2(0f), vec2(1f)));
    let _e316 = inside;
    return mix(_e308, _e315, vec4(_e316));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
