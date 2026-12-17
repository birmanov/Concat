// SPDX-License-Identifier: MIT
// SourceSink from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_source: vec2<f32> = vec2<f32>(0.1f, 0.5f);

const glt_sink: vec2<f32> = vec2<f32>(0.9f, 0.5f);

const glt_flow: f32 = 1.4f;

const glt_swirl: f32 = 0f;

const glt_shading: f32 = 0.6f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_cmul(a: vec2<f32>, b: vec2<f32>) -> vec2<f32> {
    var a_1: vec2<f32>;
    var b_1: vec2<f32>;

    a_1 = a;
    b_1 = b;
    let _e12 = a_1;
    let _e14 = b_1;
    let _e17 = a_1;
    let _e19 = b_1;
    let _e23 = a_1;
    let _e25 = b_1;
    let _e28 = a_1;
    let _e30 = b_1;
    return vec2<f32>(((_e12.x * _e14.x) - (_e17.y * _e19.y)), ((_e23.x * _e25.y) + (_e28.y * _e30.x)));
}

fn glt_cdiv(a_2: vec2<f32>, b_2: vec2<f32>) -> vec2<f32> {
    var a_3: vec2<f32>;
    var b_3: vec2<f32>;

    a_3 = a_2;
    b_3 = b_2;
    let _e12 = a_3;
    let _e14 = b_3;
    let _e17 = a_3;
    let _e19 = b_3;
    let _e23 = a_3;
    let _e25 = b_3;
    let _e28 = a_3;
    let _e30 = b_3;
    let _e35 = b_3;
    let _e36 = b_3;
    return (vec2<f32>(((_e12.x * _e14.x) + (_e17.y * _e19.y)), ((_e23.y * _e25.x) - (_e28.x * _e30.y))) / vec2(max(dot(_e35, _e36), 0.000000000001f)));
}

fn glt_mirrorUv(uv: vec2<f32>) -> vec2<f32> {
    var uv_1: vec2<f32>;

    uv_1 = uv;
    let _e12 = uv_1;
    let _e14 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e12 - (floor((_e12 / _e14)) * _e14)))));
}

fn glt_unflow(w: vec2<f32>, A: vec2<f32>, B: vec2<f32>, asp: vec2<f32>, s: f32, a_4: f32) -> vec2<f32> {
    var w_1: vec2<f32>;
    var A_1: vec2<f32>;
    var B_1: vec2<f32>;
    var asp_1: vec2<f32>;
    var s_1: f32;
    var a_5: f32;
    var v: vec2<f32>;

    w_1 = w;
    A_1 = A;
    B_1 = B;
    asp_1 = asp;
    s_1 = s;
    a_5 = a_4;
    let _e20 = w_1;
    let _e21 = s_1;
    let _e23 = a_5;
    let _e25 = a_5;
    let _e29 = glt_cmul(_e20, (exp(_e21) * vec2<f32>(cos(_e23), sin(_e25))));
    v = _e29;
    let _e31 = A_1;
    let _e32 = B_1;
    let _e33 = v;
    let _e34 = glt_cmul(_e32, _e33);
    let _e39 = v;
    let _e41 = glt_cdiv((_e31 - _e34), (vec2<f32>(1f, 0f) - _e39));
    let _e42 = asp_1;
    let _e47 = glt_mirrorUv(((_e41 / _e42) + vec2(0.5f)));
    return _e47;
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var t: f32;
    var asp_2: vec2<f32>;
    var A_2: vec2<f32>;
    var B_2: vec2<f32>;
    var ab: f32;
    var z: vec2<f32>;
    var w_2: vec2<f32>;
    var e: f32;
    var h: f32;
    var a_6: f32;
    var from_: vec4<f32>;
    var to: vec4<f32>;
    var p0_: f32;
    var p1_: f32;
    var q: f32;
    var za: vec2<f32>;
    var zb: vec2<f32>;
    var d: f32;
    var radius: f32;
    var rim: f32;
    var m: f32;
    var env: f32;

    uv_3 = uv_2;
    let _e10 = glt_progress;
    t = _e10;
    let _e12 = glt_ratio;
    asp_2 = vec2<f32>(_e12, 1f);
    let _e26 = asp_2;
    A_2 = (vec2<f32>(-0.4f, 0f) * _e26);
    let _e39 = asp_2;
    B_2 = (vec2<f32>(0.39999998f, 0f) * _e39);
    let _e42 = B_2;
    let _e43 = A_2;
    if (length((_e42 - _e43)) < 0.01f) {
        let _e48 = A_2;
        B_2 = (_e48 + vec2<f32>(0.01f, 0f));
    }
    let _e53 = B_2;
    let _e54 = A_2;
    ab = length((_e53 - _e54));
    let _e58 = uv_3;
    let _e62 = asp_2;
    z = ((_e58 - vec2(0.5f)) * _e62);
    let _e65 = z;
    let _e66 = A_2;
    let _e68 = z;
    let _e69 = B_2;
    let _e71 = glt_cdiv((_e65 - _e66), (_e68 - _e69));
    w_2 = _e71;
    let _e73 = t;
    let _e74 = t;
    let _e78 = t;
    e = ((_e73 * _e74) * (3f - (2f * _e78)));
    let _e85 = w_2;
    let _e88 = w_2;
    let _e89 = w_2;
    h = (0.5f - ((0.5f * _e85.x) * inverseSqrt(max(dot(_e88, _e89), 0.000000000001f))));
    let _e102 = h;
    a_6 = (0f * _e102);
    let _e105 = w_2;
    let _e106 = A_2;
    let _e107 = B_2;
    let _e108 = asp_2;
    let _e111 = h;
    let _e113 = e;
    let _e115 = a_6;
    let _e117 = e;
    let _e119 = glt_unflow(_e105, _e106, _e107, _e108, ((-1.4f * _e111) * _e113), (-(_e115) * _e117));
    let _e120 = glt_getFromColor(_e119);
    from_ = _e120;
    let _e122 = w_2;
    let _e123 = A_2;
    let _e124 = B_2;
    let _e125 = asp_2;
    let _e126 = h;
    let _e129 = e;
    let _e132 = a_6;
    let _e134 = e;
    let _e137 = glt_unflow(_e122, _e123, _e124, _e125, ((glt_flow * _e126) * (1f - _e129)), (_e132 * (1f - _e134)));
    let _e138 = glt_getToColor(_e137);
    to = _e138;
    let _e140 = t;
    p0_ = pow(_e140, 3.6f);
    let _e145 = t;
    p1_ = pow((1f - _e145), 3.6f);
    let _e150 = p0_;
    let _e151 = p0_;
    let _e152 = p1_;
    q = (_e150 / (_e151 + _e152));
    let _e156 = z;
    let _e157 = A_2;
    za = (_e156 - _e157);
    let _e160 = z;
    let _e161 = B_2;
    zb = (_e160 - _e161);
    let _e165 = q;
    let _e167 = za;
    let _e168 = za;
    let _e171 = q;
    let _e172 = zb;
    let _e173 = zb;
    let _e179 = q;
    let _e182 = z;
    let _e185 = q;
    let _e187 = A_2;
    let _e190 = q;
    let _e191 = B_2;
    let _e195 = q;
    let _e197 = q;
    let _e201 = ab;
    d = ((((1f - _e165) * dot(_e167, _e168)) - (_e171 * dot(_e172, _e173))) / (length(((((1f - (2f * _e179)) * _e182) - ((1f - _e185) * _e187)) + (_e190 * _e191))) + (sqrt((_e195 * (1f - _e197))) * _e201)));
    let _e206 = q;
    let _e208 = q;
    let _e212 = ab;
    let _e216 = q;
    radius = ((sqrt((_e206 * (1f - _e208))) * _e212) / max(abs((1f - (2f * _e216))), 0.0001f));
    let _e225 = radius;
    rim = clamp((0.3f * _e225), 0.0001f, 0.07f);
    let _e234 = d;
    let _e238 = t;
    m = smoothstep(-0.003f, 0.003f, (_e234 + (0.003f * (1f - (2f * _e238)))));
    let _e248 = t;
    let _e251 = t;
    env = ((2.4f * _e248) * (1f - _e251));
    let _e255 = from_;
    let _e257 = from_;
    let _e261 = env;
    let _e263 = d;
    let _e267 = rim;
    let _e272 = (_e257.xyz * (1f - ((0.55f * _e261) * exp((-(max(_e263, 0f)) / _e267)))));
    from_.x = _e272.x;
    from_.y = _e272.y;
    from_.z = _e272.z;
    let _e279 = to;
    let _e281 = to;
    let _e284 = env;
    let _e286 = d;
    let _e288 = d;
    let _e291 = rim;
    let _e293 = rim;
    let _e299 = m;
    let _e303 = (_e281.xyz + vec3((((0.3f * _e284) * exp(((-(_e286) * _e288) / ((0.08f * _e291) * _e293)))) * (1f - _e299))));
    to.x = _e303.x;
    to.y = _e303.y;
    to.z = _e303.z;
    let _e310 = to;
    let _e311 = from_;
    let _e312 = m;
    return mix(_e310, _e311, vec4(_e312));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
