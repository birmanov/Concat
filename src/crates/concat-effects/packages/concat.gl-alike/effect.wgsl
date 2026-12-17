// SPDX-License-Identifier: MIT
// Alike from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

struct glt_Group {
    color: vec4<f32>,
    strength: f32,
}

const glt_size: f32 = 0.14f;

const glt_likeness: f32 = 45f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_fold(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e9 = p_5;
    let _e11 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e9 - (floor((_e9 / _e11)) * _e11)))));
}

fn glt_hash2_(p_6: vec2<f32>) -> vec2<f32> {
    var p_7: vec2<f32>;
    var q: vec3<f32>;

    p_7 = p_6;
    let _e7 = p_7;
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

fn glt_turning(h: f32) -> f32 {
    var h_1: f32;

    h_1 = h;
    let _e7 = glt_progress;
    let _e11 = h_1;
    return (((_e7 - 0.34f) - (0.2f * _e11)) / 0.12f);
}

fn glt_site(id: vec2<f32>, toUv: vec4<f32>) -> vec4<f32> {
    var id_1: vec2<f32>;
    var toUv_1: vec4<f32>;
    var h_2: vec2<f32>;
    var c: vec2<f32>;
    var q_1: vec2<f32>;
    var local: vec4<f32>;
    var s: vec4<f32>;

    id_1 = id;
    toUv_1 = toUv;
    let _e9 = id_1;
    let _e10 = glt_hash2_(_e9);
    h_2 = _e10;
    let _e12 = id_1;
    let _e14 = h_2;
    c = (_e12 + (0.5f * _e14));
    let _e18 = toUv_1;
    let _e20 = c;
    let _e22 = toUv_1;
    let _e24 = c;
    let _e30 = glt_fold((vec2<f32>(dot(_e18.xy, _e20), dot(_e22.zw, _e24)) + vec2(0.5f)));
    q_1 = _e30;
    let _e32 = h_2;
    let _e34 = glt_turning(_e32.x);
    if (_e34 > 0.5f) {
        let _e37 = q_1;
        let _e38 = glt_getToColor(_e37);
        local = _e38;
    } else {
        let _e39 = q_1;
        let _e40 = glt_getFromColor(_e39);
        local = _e40;
    }
    let _e42 = local;
    s = _e42;
    let _e44 = s;
    let _e46 = s;
    let _e48 = (_e44.xyz * _e46.w);
    let _e49 = s;
    return vec4<f32>(_e48.x, _e48.y, _e48.z, _e49.w);
}

fn glt_near(g: vec2<f32>, id_2: vec2<f32>) -> f32 {
    var g_1: vec2<f32>;
    var id_3: vec2<f32>;
    var h_3: vec2<f32>;
    var d: vec2<f32>;
    var k: f32;

    g_1 = g;
    id_3 = id_2;
    let _e9 = id_3;
    let _e10 = glt_hash2_(_e9);
    h_3 = _e10;
    let _e12 = g_1;
    let _e13 = id_3;
    let _e16 = h_3;
    d = ((_e12 - _e13) - (0.5f * _e16));
    let _e21 = d;
    let _e22 = d;
    k = max((1f - (dot(_e21, _e22) / 2f)), 0f);
    let _e30 = k;
    let _e31 = k;
    let _e33 = k;
    let _e38 = h_3;
    let _e40 = glt_turning(_e38.x);
    return sqrt(((((_e30 * _e31) * _e33) * smoothstep(0f, 1f, abs(((2f * _e40) - 1f)))) + 0.00001f));
}

fn glt_nears(g_2: vec2<f32>, id_4: vec2<f32>) -> vec3<f32> {
    var g_3: vec2<f32>;
    var id_5: vec2<f32>;

    g_3 = g_2;
    id_5 = id_4;
    let _e9 = g_3;
    let _e10 = id_5;
    let _e11 = glt_near(_e9, _e10);
    let _e12 = g_3;
    let _e13 = id_5;
    let _e18 = glt_near(_e12, (_e13 + vec2<f32>(1f, 0f)));
    let _e19 = g_3;
    let _e20 = id_5;
    let _e25 = glt_near(_e19, (_e20 + vec2<f32>(2f, 0f)));
    return vec3<f32>(_e11, _e18, _e25);
}

fn glt_alike(c_1: vec4<f32>, x: vec4<f32>, y: vec4<f32>, z: vec4<f32>, w: vec3<f32>) -> vec3<f32> {
    var c_2: vec4<f32>;
    var x_1: vec4<f32>;
    var y_1: vec4<f32>;
    var z_1: vec4<f32>;
    var w_1: vec3<f32>;
    var dx: vec4<f32>;
    var dy: vec4<f32>;
    var dz: vec4<f32>;

    c_2 = c_1;
    x_1 = x;
    y_1 = y;
    z_1 = z;
    w_1 = w;
    let _e15 = x_1;
    let _e16 = c_2;
    dx = (_e15 - _e16);
    let _e19 = y_1;
    let _e20 = c_2;
    dy = (_e19 - _e20);
    let _e23 = z_1;
    let _e24 = c_2;
    dz = (_e23 - _e24);
    let _e27 = w_1;
    let _e32 = dx;
    let _e33 = dx;
    let _e35 = dy;
    let _e36 = dy;
    let _e38 = dz;
    let _e39 = dz;
    return (_e27 * exp((-22.5f * vec3<f32>(dot(_e32, _e33), dot(_e35, _e36), dot(_e38, _e39)))));
}

fn glt_group(c_3: vec4<f32>, c00_: vec4<f32>, c01_: vec4<f32>, c02_: vec4<f32>, c10_: vec4<f32>, c11_: vec4<f32>, c12_: vec4<f32>, c20_: vec4<f32>, c21_: vec4<f32>, c22_: vec4<f32>, w0_: vec3<f32>, w1_: vec3<f32>, w2_: vec3<f32>) -> glt_Group {
    var c_4: vec4<f32>;
    var c00_1: vec4<f32>;
    var c01_1: vec4<f32>;
    var c02_1: vec4<f32>;
    var c10_1: vec4<f32>;
    var c11_1: vec4<f32>;
    var c12_1: vec4<f32>;
    var c20_1: vec4<f32>;
    var c21_1: vec4<f32>;
    var c22_1: vec4<f32>;
    var w0_1: vec3<f32>;
    var w1_1: vec3<f32>;
    var w2_1: vec3<f32>;
    var k0_: vec3<f32>;
    var k1_: vec3<f32>;
    var k2_: vec3<f32>;
    var sum: vec4<f32>;
    var strength: f32;

    c_4 = c_3;
    c00_1 = c00_;
    c01_1 = c01_;
    c02_1 = c02_;
    c10_1 = c10_;
    c11_1 = c11_;
    c12_1 = c12_;
    c20_1 = c20_;
    c21_1 = c21_;
    c22_1 = c22_;
    w0_1 = w0_;
    w1_1 = w1_;
    w2_1 = w2_;
    let _e31 = c_4;
    let _e32 = c00_1;
    let _e33 = c01_1;
    let _e34 = c02_1;
    let _e35 = w0_1;
    let _e36 = glt_alike(_e31, _e32, _e33, _e34, _e35);
    k0_ = _e36;
    let _e38 = c_4;
    let _e39 = c10_1;
    let _e40 = c11_1;
    let _e41 = c12_1;
    let _e42 = w1_1;
    let _e43 = glt_alike(_e38, _e39, _e40, _e41, _e42);
    k1_ = _e43;
    let _e45 = c_4;
    let _e46 = c20_1;
    let _e47 = c21_1;
    let _e48 = c22_1;
    let _e49 = w2_1;
    let _e50 = glt_alike(_e45, _e46, _e47, _e48, _e49);
    k2_ = _e50;
    let _e52 = k0_;
    let _e54 = c00_1;
    let _e56 = k0_;
    let _e58 = c01_1;
    let _e61 = k0_;
    let _e63 = c02_1;
    let _e66 = k1_;
    let _e68 = c10_1;
    let _e71 = k1_;
    let _e73 = c11_1;
    let _e76 = k1_;
    let _e78 = c12_1;
    let _e81 = k2_;
    let _e83 = c20_1;
    let _e86 = k2_;
    let _e88 = c21_1;
    let _e91 = k2_;
    let _e93 = c22_1;
    sum = (((((((((_e52.x * _e54) + (_e56.y * _e58)) + (_e61.z * _e63)) + (_e66.x * _e68)) + (_e71.y * _e73)) + (_e76.z * _e78)) + (_e81.x * _e83)) + (_e86.y * _e88)) + (_e91.z * _e93));
    let _e97 = k0_;
    let _e98 = k0_;
    let _e100 = k1_;
    let _e101 = k1_;
    let _e104 = k2_;
    let _e105 = k2_;
    strength = ((pow(((dot(_e97, _e98) + dot(_e100, _e101)) + dot(_e104, _e105)), 40f) * 100000000f) + 0.000000000001f);
    let _e115 = sum;
    let _e116 = k0_;
    let _e117 = k1_;
    let _e119 = k2_;
    let _e126 = strength;
    return glt_Group((_e115 / vec4(dot(((_e116 + _e117) + _e119), vec3(1f)))), _e126);
}

fn glt_gathered(a: glt_Group, b: glt_Group, c_5: glt_Group) -> vec4<f32> {
    var a_1: glt_Group;
    var b_1: glt_Group;
    var c_6: glt_Group;

    a_1 = a;
    b_1 = b;
    c_6 = c_5;
    let _e11 = a_1;
    let _e13 = a_1;
    let _e16 = b_1;
    let _e18 = b_1;
    let _e22 = c_6;
    let _e24 = c_6;
    return (((_e11.color * _e13.strength) + (_e16.color * _e18.strength)) + (_e22.color * _e24.strength));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var asp: vec2<f32>;
    var u: f32;
    var s_1: f32;
    var turn: f32;
    var r: vec2<f32>;
    var p_8: vec2<f32>;
    var g_4: vec2<f32>;
    var toUv_2: vec4<f32>;
    var id0_: vec2<f32>;
    var id1_: vec2<f32>;
    var id2_: vec2<f32>;
    var c00_2: vec4<f32>;
    var c01_2: vec4<f32>;
    var c02_2: vec4<f32>;
    var c10_2: vec4<f32>;
    var c11_2: vec4<f32>;
    var c12_2: vec4<f32>;
    var c20_2: vec4<f32>;
    var c21_2: vec4<f32>;
    var c22_2: vec4<f32>;
    var w0_2: vec3<f32>;
    var w1_2: vec3<f32>;
    var w2_2: vec3<f32>;
    var g00_: glt_Group;
    var g01_: glt_Group;
    var g02_: glt_Group;
    var g10_: glt_Group;
    var g11_: glt_Group;
    var g12_: glt_Group;
    var g20_: glt_Group;
    var g21_: glt_Group;
    var g22_: glt_Group;
    var areas: vec4<f32>;
    var local_1: vec4<f32>;

    uv_1 = uv;
    let _e7 = glt_ratio;
    asp = vec2<f32>(_e7, 1f);
    let _e13 = glt_progress;
    u = (1f - abs(((2f * _e13) - 1f)));
    let _e26 = u;
    s_1 = (0.004f * pow(35f, smoothstep(0f, 0.8f, _e26)));
    let _e33 = glt_progress;
    turn = (0.5f + (0.7f * _e33));
    let _e37 = turn;
    let _e39 = turn;
    r = vec2<f32>(cos(_e37), sin(_e39));
    let _e43 = uv_1;
    let _e47 = asp;
    let _e49 = s_1;
    p_8 = (((_e43 - vec2(0.5f)) * _e47) / vec2(_e49));
    let _e53 = r;
    let _e55 = p_8;
    let _e58 = r;
    let _e60 = p_8;
    let _e64 = r;
    let _e66 = p_8;
    let _e69 = r;
    let _e71 = p_8;
    g_4 = vec2<f32>(((_e53.x * _e55.x) - (_e58.y * _e60.y)), ((_e64.y * _e66.x) + (_e69.x * _e71.y)));
    let _e77 = s_1;
    let _e78 = r;
    let _e80 = r;
    let _e82 = r;
    let _e85 = r;
    let _e89 = asp;
    let _e90 = _e89.xx;
    let _e91 = asp;
    let _e92 = _e91.yy;
    toUv_2 = ((_e77 * vec4<f32>(_e78.x, _e80.y, -(_e82.y), _e85.x)) / vec4<f32>(_e90.x, _e90.y, _e92.x, _e92.y));
    let _e100 = g_4;
    id0_ = (floor((_e100 + vec2(0.25f))) - vec2(1f));
    let _e109 = id0_;
    id1_ = (_e109 + vec2<f32>(0f, 1f));
    let _e115 = id0_;
    id2_ = (_e115 + vec2<f32>(0f, 2f));
    let _e121 = id0_;
    let _e122 = toUv_2;
    let _e123 = glt_site(_e121, _e122);
    c00_2 = _e123;
    let _e125 = id0_;
    let _e130 = toUv_2;
    let _e131 = glt_site((_e125 + vec2<f32>(1f, 0f)), _e130);
    c01_2 = _e131;
    let _e133 = id0_;
    let _e138 = toUv_2;
    let _e139 = glt_site((_e133 + vec2<f32>(2f, 0f)), _e138);
    c02_2 = _e139;
    let _e141 = id1_;
    let _e142 = toUv_2;
    let _e143 = glt_site(_e141, _e142);
    c10_2 = _e143;
    let _e145 = id1_;
    let _e150 = toUv_2;
    let _e151 = glt_site((_e145 + vec2<f32>(1f, 0f)), _e150);
    c11_2 = _e151;
    let _e153 = id1_;
    let _e158 = toUv_2;
    let _e159 = glt_site((_e153 + vec2<f32>(2f, 0f)), _e158);
    c12_2 = _e159;
    let _e161 = id2_;
    let _e162 = toUv_2;
    let _e163 = glt_site(_e161, _e162);
    c20_2 = _e163;
    let _e165 = id2_;
    let _e170 = toUv_2;
    let _e171 = glt_site((_e165 + vec2<f32>(1f, 0f)), _e170);
    c21_2 = _e171;
    let _e173 = id2_;
    let _e178 = toUv_2;
    let _e179 = glt_site((_e173 + vec2<f32>(2f, 0f)), _e178);
    c22_2 = _e179;
    let _e181 = g_4;
    let _e182 = id0_;
    let _e183 = glt_nears(_e181, _e182);
    w0_2 = _e183;
    let _e185 = g_4;
    let _e186 = id1_;
    let _e187 = glt_nears(_e185, _e186);
    w1_2 = _e187;
    let _e189 = g_4;
    let _e190 = id2_;
    let _e191 = glt_nears(_e189, _e190);
    w2_2 = _e191;
    let _e193 = c00_2;
    let _e194 = c00_2;
    let _e195 = c01_2;
    let _e196 = c02_2;
    let _e197 = c10_2;
    let _e198 = c11_2;
    let _e199 = c12_2;
    let _e200 = c20_2;
    let _e201 = c21_2;
    let _e202 = c22_2;
    let _e203 = w0_2;
    let _e204 = w1_2;
    let _e205 = w2_2;
    let _e206 = glt_group(_e193, _e194, _e195, _e196, _e197, _e198, _e199, _e200, _e201, _e202, _e203, _e204, _e205);
    g00_ = _e206;
    let _e208 = c01_2;
    let _e209 = c00_2;
    let _e210 = c01_2;
    let _e211 = c02_2;
    let _e212 = c10_2;
    let _e213 = c11_2;
    let _e214 = c12_2;
    let _e215 = c20_2;
    let _e216 = c21_2;
    let _e217 = c22_2;
    let _e218 = w0_2;
    let _e219 = w1_2;
    let _e220 = w2_2;
    let _e221 = glt_group(_e208, _e209, _e210, _e211, _e212, _e213, _e214, _e215, _e216, _e217, _e218, _e219, _e220);
    g01_ = _e221;
    let _e223 = c02_2;
    let _e224 = c00_2;
    let _e225 = c01_2;
    let _e226 = c02_2;
    let _e227 = c10_2;
    let _e228 = c11_2;
    let _e229 = c12_2;
    let _e230 = c20_2;
    let _e231 = c21_2;
    let _e232 = c22_2;
    let _e233 = w0_2;
    let _e234 = w1_2;
    let _e235 = w2_2;
    let _e236 = glt_group(_e223, _e224, _e225, _e226, _e227, _e228, _e229, _e230, _e231, _e232, _e233, _e234, _e235);
    g02_ = _e236;
    let _e238 = c10_2;
    let _e239 = c00_2;
    let _e240 = c01_2;
    let _e241 = c02_2;
    let _e242 = c10_2;
    let _e243 = c11_2;
    let _e244 = c12_2;
    let _e245 = c20_2;
    let _e246 = c21_2;
    let _e247 = c22_2;
    let _e248 = w0_2;
    let _e249 = w1_2;
    let _e250 = w2_2;
    let _e251 = glt_group(_e238, _e239, _e240, _e241, _e242, _e243, _e244, _e245, _e246, _e247, _e248, _e249, _e250);
    g10_ = _e251;
    let _e253 = c11_2;
    let _e254 = c00_2;
    let _e255 = c01_2;
    let _e256 = c02_2;
    let _e257 = c10_2;
    let _e258 = c11_2;
    let _e259 = c12_2;
    let _e260 = c20_2;
    let _e261 = c21_2;
    let _e262 = c22_2;
    let _e263 = w0_2;
    let _e264 = w1_2;
    let _e265 = w2_2;
    let _e266 = glt_group(_e253, _e254, _e255, _e256, _e257, _e258, _e259, _e260, _e261, _e262, _e263, _e264, _e265);
    g11_ = _e266;
    let _e268 = c12_2;
    let _e269 = c00_2;
    let _e270 = c01_2;
    let _e271 = c02_2;
    let _e272 = c10_2;
    let _e273 = c11_2;
    let _e274 = c12_2;
    let _e275 = c20_2;
    let _e276 = c21_2;
    let _e277 = c22_2;
    let _e278 = w0_2;
    let _e279 = w1_2;
    let _e280 = w2_2;
    let _e281 = glt_group(_e268, _e269, _e270, _e271, _e272, _e273, _e274, _e275, _e276, _e277, _e278, _e279, _e280);
    g12_ = _e281;
    let _e283 = c20_2;
    let _e284 = c00_2;
    let _e285 = c01_2;
    let _e286 = c02_2;
    let _e287 = c10_2;
    let _e288 = c11_2;
    let _e289 = c12_2;
    let _e290 = c20_2;
    let _e291 = c21_2;
    let _e292 = c22_2;
    let _e293 = w0_2;
    let _e294 = w1_2;
    let _e295 = w2_2;
    let _e296 = glt_group(_e283, _e284, _e285, _e286, _e287, _e288, _e289, _e290, _e291, _e292, _e293, _e294, _e295);
    g20_ = _e296;
    let _e298 = c21_2;
    let _e299 = c00_2;
    let _e300 = c01_2;
    let _e301 = c02_2;
    let _e302 = c10_2;
    let _e303 = c11_2;
    let _e304 = c12_2;
    let _e305 = c20_2;
    let _e306 = c21_2;
    let _e307 = c22_2;
    let _e308 = w0_2;
    let _e309 = w1_2;
    let _e310 = w2_2;
    let _e311 = glt_group(_e298, _e299, _e300, _e301, _e302, _e303, _e304, _e305, _e306, _e307, _e308, _e309, _e310);
    g21_ = _e311;
    let _e313 = c22_2;
    let _e314 = c00_2;
    let _e315 = c01_2;
    let _e316 = c02_2;
    let _e317 = c10_2;
    let _e318 = c11_2;
    let _e319 = c12_2;
    let _e320 = c20_2;
    let _e321 = c21_2;
    let _e322 = c22_2;
    let _e323 = w0_2;
    let _e324 = w1_2;
    let _e325 = w2_2;
    let _e326 = glt_group(_e313, _e314, _e315, _e316, _e317, _e318, _e319, _e320, _e321, _e322, _e323, _e324, _e325);
    g22_ = _e326;
    let _e328 = g00_;
    let _e329 = g01_;
    let _e330 = g02_;
    let _e331 = glt_gathered(_e328, _e329, _e330);
    let _e332 = g10_;
    let _e333 = g11_;
    let _e334 = g12_;
    let _e335 = glt_gathered(_e332, _e333, _e334);
    let _e337 = g20_;
    let _e338 = g21_;
    let _e339 = g22_;
    let _e340 = glt_gathered(_e337, _e338, _e339);
    areas = ((_e331 + _e335) + _e340);
    let _e343 = areas;
    let _e344 = g00_;
    let _e346 = g01_;
    let _e349 = g02_;
    let _e352 = g10_;
    let _e355 = g11_;
    let _e358 = g12_;
    let _e361 = g20_;
    let _e364 = g21_;
    let _e367 = g22_;
    areas = (_e343 / vec4(((((((((_e344.strength + _e346.strength) + _e349.strength) + _e352.strength) + _e355.strength) + _e358.strength) + _e361.strength) + _e364.strength) + _e367.strength)));
    let _e372 = areas;
    let _e374 = areas;
    let _e376 = areas;
    let _e381 = (_e374.xyz / vec3(max(_e376.w, 0.0001f)));
    areas.x = _e381.x;
    areas.y = _e381.y;
    areas.z = _e381.z;
    let _e388 = glt_progress;
    if (_e388 < 0.5f) {
        let _e391 = uv_1;
        let _e392 = glt_getFromColor(_e391);
        local_1 = _e392;
    } else {
        let _e393 = uv_1;
        let _e394 = glt_getToColor(_e393);
        local_1 = _e394;
    }
    let _e396 = local_1;
    let _e397 = areas;
    let _e400 = u;
    return mix(_e396, _e397, vec4(smoothstep(0f, 0.15f, _e400)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
