// SPDX-License-Identifier: MIT
// FieldReversal from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

struct glt_Needle {
    rank: f32,
    cover: f32,
    side: f32,
    lit: f32,
    at: vec2<f32>,
}

const glt_needles: f32 = 34f;

const glt_stretch: f32 = 1.6f;

const glt_relief: f32 = 0.7f;

const glt_PI: f32 = 3.1415927f;

const glt_START: f32 = 0.35f;

const glt_POLE: f32 = 0.3f;

const glt_LIGHT: vec2<f32> = vec2<f32>(0.5547f, 0.8321f);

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
    let _e12 = p_5;
    q = fract((vec3<f32>(_e12.xyx) * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e22 = q;
    let _e23 = q;
    let _e24 = q;
    q = (_e22 + vec3(dot(_e23, (_e24.yzx + vec3(33.33f)))));
    let _e32 = q;
    let _e34 = q;
    let _e37 = q;
    return fract(((_e32.xx + _e34.yz) * _e37.zy));
}

fn glt_pole(a: f32) -> vec2<f32> {
    var a_1: f32;

    a_1 = a;
    let _e12 = a_1;
    let _e14 = a_1;
    return (glt_POLE * vec2<f32>(cos(_e12), sin(_e14)));
}

fn glt_field(x: vec2<f32>, d: vec2<f32>) -> vec2<f32> {
    var x_1: vec2<f32>;
    var d_1: vec2<f32>;
    var u: vec2<f32>;
    var v: vec2<f32>;
    var f: vec2<f32>;

    x_1 = x;
    d_1 = d;
    let _e14 = x_1;
    let _e15 = d_1;
    u = (_e14 - _e15);
    let _e18 = x_1;
    let _e19 = d_1;
    v = (_e18 + _e19);
    let _e22 = u;
    let _e23 = u;
    let _e24 = u;
    let _e30 = v;
    let _e31 = v;
    let _e32 = v;
    f = ((_e22 / vec2((dot(_e23, _e24) + 0.004f))) - (_e30 / vec2((dot(_e31, _e32) + 0.004f))));
    let _e40 = f;
    let _e41 = f;
    return (_e40 / vec2(max(length(_e41), 0.0001f)));
}

fn glt_hold(x_2: vec2<f32>, d_2: vec2<f32>) -> f32 {
    var x_3: vec2<f32>;
    var d_3: vec2<f32>;
    var far: f32;
    var late: f32;
    var y: f32;

    x_3 = x_2;
    d_3 = d_2;
    let _e14 = x_3;
    let _e15 = d_3;
    let _e18 = x_3;
    let _e19 = d_3;
    far = min(length((_e14 - _e15)), length((_e18 + _e19)));
    let _e25 = far;
    let _e27 = far;
    late = ((0.08f * _e25) / (_e27 + 0.4f));
    let _e32 = glt_progress;
    let _e34 = glt_progress;
    let _e37 = late;
    y = clamp(((min(_e32, (1f - _e34)) - _e37) / 0.2f), 0f, 1f);
    let _e45 = y;
    let _e47 = y;
    let _e49 = y;
    let _e50 = y;
    return (_e45 * ((1f + _e47) - (_e49 * _e50)));
}

fn glt_pm(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e12 = c_1;
    let _e14 = c_1;
    let _e16 = (_e12.xyz * _e14.w);
    let _e17 = c_1;
    return vec4<f32>(_e16.x, _e16.y, _e16.z, _e17.w);
}

fn glt_over(col: vec4<f32>, k: glt_Needle, s: vec2<f32>) -> vec4<f32> {
    var col_1: vec4<f32>;
    var k_1: glt_Needle;
    var s_1: vec2<f32>;
    var uv: vec2<f32>;
    var local: vec4<f32>;
    var c_2: vec4<f32>;

    col_1 = col;
    k_1 = k;
    s_1 = s;
    let _e16 = k_1;
    let _e18 = s_1;
    uv = clamp(((_e16.at / _e18) + vec2(0.5f)), vec2(0f), vec2(1f));
    let _e29 = k_1;
    if (_e29.side > 0f) {
        let _e33 = uv;
        let _e34 = glt_getFromColor(_e33);
        local = _e34;
    } else {
        let _e35 = uv;
        let _e36 = glt_getToColor(_e35);
        local = _e36;
    }
    let _e38 = local;
    let _e39 = glt_pm(_e38);
    c_2 = _e39;
    let _e41 = c_2;
    let _e43 = c_2;
    let _e46 = k_1;
    let _e49 = (_e43.xyz * (1f + _e46.lit));
    c_2.x = _e49.x;
    c_2.y = _e49.y;
    c_2.z = _e49.z;
    let _e56 = col_1;
    let _e57 = c_2;
    let _e58 = k_1;
    return mix(_e56, _e57, vec4(_e58.cover));
}

fn glt_transition(uv_1: vec2<f32>) -> vec4<f32> {
    var uv_2: vec2<f32>;
    var s_2: vec2<f32>;
    var x_4: vec2<f32>;
    var n: f32 = 34f;
    var e: f32;
    var d0_: vec2<f32>;
    var d1_: vec2<f32>;
    var cell: vec2<f32>;
    var px: f32;
    var k1_: glt_Needle;
    var k2_: glt_Needle;
    var k3_: glt_Needle;
    var j: i32 = -2i;
    var i: i32;
    var id: vec2<f32>;
    var h: vec2<f32>;
    var c_3: vec2<f32>;
    var b: vec2<f32>;
    var d_4: vec2<f32>;
    var u_1: f32;
    var v_1: f32;
    var turned: f32;
    var w: f32;
    var cov: f32;
    var g: f32;
    var sheen: f32;
    var lit: f32;
    var k_2: glt_Needle;
    var g_1: f32;
    var col_2: vec4<f32>;
    var local_1: vec4<f32>;

    uv_2 = uv_1;
    let _e12 = glt_ratio;
    let _e15 = glt_ratio;
    s_2 = (vec2<f32>(_e12, 1f) / vec2(min(_e15, 1f)));
    let _e21 = uv_2;
    let _e25 = s_2;
    x_4 = ((_e21 - vec2(0.5f)) * _e25);
    let _e34 = glt_progress;
    e = smoothstep(0.09f, 0.91f, _e34);
    let _e37 = glt_pole(glt_START);
    d0_ = _e37;
    let _e39 = e;
    let _e44 = e;
    let _e51 = glt_pole((glt_START + (glt_PI * (_e39 + (0.03f * sin((6.2831855f * _e44)))))));
    d1_ = _e51;
    let _e53 = x_4;
    let _e54 = n;
    cell = floor((_e53 * _e54));
    let _e60 = n;
    px = (0.04f + (0.002f * _e60));
    let _e69 = x_4;
    k1_ = glt_Needle(-1f, 0f, 1f, 0f, _e69);
    let _e72 = k1_;
    k2_ = _e72;
    let _e74 = k1_;
    k3_ = _e74;
    loop {
        let _e79 = j;
        if !((_e79 <= 2i)) {
            break;
        }
        {
            i = -2i;
            loop {
                let _e89 = i;
                if !((_e89 <= 2i)) {
                    break;
                }
                {
                    let _e96 = cell;
                    let _e97 = i;
                    let _e99 = j;
                    id = (_e96 + vec2<f32>(f32(_e97), f32(_e99)));
                    let _e104 = id;
                    let _e108 = glt_hash2_((_e104 + vec2(107f)));
                    h = _e108;
                    let _e110 = h;
                    let _e112 = k3_;
                    if (_e110.x <= _e112.rank) {
                        continue;
                    }
                    let _e115 = id;
                    let _e120 = h;
                    let _e123 = n;
                    c_3 = (((_e115 + vec2(0.15f)) + (0.7f * _e120)) / vec2(_e123));
                    let _e127 = c_3;
                    let _e128 = d1_;
                    let _e129 = glt_field(_e127, _e128);
                    b = _e129;
                    let _e131 = x_4;
                    let _e132 = c_3;
                    let _e134 = n;
                    d_4 = ((_e131 - _e132) * _e134);
                    let _e137 = d_4;
                    let _e138 = b;
                    u_1 = (dot(_e137, _e138) / 1.6f);
                    let _e146 = b;
                    let _e148 = d_4;
                    let _e151 = b;
                    let _e153 = d_4;
                    v_1 = ((_e146.x * _e148.y) - (_e151.y * _e153.x));
                    let _e158 = u_1;
                    let _e162 = v_1;
                    if ((abs(_e158) >= 1f) || (abs(_e162) >= 0.5f)) {
                        continue;
                    }
                    let _e167 = b;
                    let _e168 = c_3;
                    let _e169 = d0_;
                    let _e170 = glt_field(_e168, _e169);
                    turned = dot(_e167, _e170);
                    let _e178 = turned;
                    w = (0.5f * mix(0.45f, 1f, smoothstep(0f, 0.5f, abs(_e178))));
                    let _e184 = w;
                    let _e186 = u_1;
                    let _e187 = u_1;
                    let _e192 = v_1;
                    let _e195 = px;
                    cov = clamp((((_e184 * sqrt((1f - (_e186 * _e187)))) - abs(_e192)) / _e195), 0f, 1f);
                    let _e201 = cov;
                    if (_e201 <= 0f) {
                        continue;
                    }
                    let _e204 = c_3;
                    let _e205 = d0_;
                    let _e206 = glt_hold(_e204, _e205);
                    g = _e206;
                    let _e209 = b;
                    let _e211 = b;
                    sheen = (1f - (dot(_e209, glt_LIGHT) * dot(_e211, glt_LIGHT)));
                    let _e216 = g;
                    let _e219 = sheen;
                    let _e221 = sheen;
                    let _e227 = v_1;
                    let _e228 = w;
                    let _e235 = v_1;
                    let _e237 = w;
                    let _e239 = b;
                    let _e244 = u_1;
                    lit = ((_e216 * glt_relief) * (((((((0.28f * _e219) * _e221) + 0.1f) * (1f - (2f * abs((_e227 / _e228))))) + (((0.35f * _e235) / _e237) * _e239.x)) + (0.1f * _e244)) - 0.06f));
                    let _e251 = h;
                    let _e253 = cov;
                    let _e254 = turned;
                    let _e255 = lit;
                    let _e256 = x_4;
                    let _e257 = c_3;
                    let _e258 = g;
                    k_2 = glt_Needle(_e251.x, _e253, _e254, _e255, mix(_e256, _e257, vec2(_e258)));
                    let _e263 = h;
                    let _e265 = k1_;
                    if (_e263.x > _e265.rank) {
                        {
                            let _e268 = k2_;
                            k3_ = _e268;
                            let _e269 = k1_;
                            k2_ = _e269;
                            let _e270 = k_2;
                            k1_ = _e270;
                        }
                    } else {
                        let _e271 = h;
                        let _e273 = k2_;
                        if (_e271.x > _e273.rank) {
                            {
                                let _e276 = k2_;
                                k3_ = _e276;
                                let _e277 = k_2;
                                k2_ = _e277;
                            }
                        } else {
                            {
                                let _e278 = k_2;
                                k3_ = _e278;
                            }
                        }
                    }
                }
                continuing {
                    let _e93 = i;
                    i = (_e93 + 1i);
                }
            }
        }
        continuing {
            let _e83 = j;
            j = (_e83 + 1i);
        }
    }
    let _e279 = x_4;
    let _e280 = d0_;
    let _e281 = glt_hold(_e279, _e280);
    g_1 = _e281;
    let _e283 = uv_2;
    let _e284 = glt_getToColor(_e283);
    let _e285 = glt_pm(_e284);
    let _e286 = uv_2;
    let _e287 = glt_getFromColor(_e286);
    let _e288 = glt_pm(_e287);
    let _e292 = x_4;
    let _e293 = d1_;
    let _e294 = glt_field(_e292, _e293);
    let _e295 = x_4;
    let _e296 = d0_;
    let _e297 = glt_field(_e295, _e296);
    col_2 = mix(_e285, _e288, vec4(smoothstep(-0.15f, 0.15f, dot(_e294, _e297))));
    let _e303 = col_2;
    let _e305 = col_2;
    let _e309 = g_1;
    let _e312 = (_e305.xyz * (1f - (0.65f * _e309)));
    col_2.x = _e312.x;
    col_2.y = _e312.y;
    col_2.z = _e312.z;
    let _e320 = k2_;
    let _e323 = g_1;
    k2_.lit = (_e320.lit - ((0.35f * _e323) * glt_relief));
    let _e328 = k3_;
    let _e331 = g_1;
    k3_.lit = (_e328.lit - ((0.5f * _e331) * glt_relief));
    let _e335 = col_2;
    let _e336 = k3_;
    let _e337 = s_2;
    let _e338 = glt_over(_e335, _e336, _e337);
    let _e339 = k2_;
    let _e340 = s_2;
    let _e341 = glt_over(_e338, _e339, _e340);
    let _e342 = k1_;
    let _e343 = s_2;
    let _e344 = glt_over(_e341, _e342, _e343);
    col_2 = _e344;
    let _e345 = col_2;
    if (_e345.w > 0f) {
        let _e349 = col_2;
        let _e351 = col_2;
        let _e354 = (_e349.xyz / vec3(_e351.w));
        let _e355 = col_2;
        local_1 = vec4<f32>(_e354.x, _e354.y, _e354.z, _e355.w);
    } else {
        local_1 = vec4(0f);
    }
    let _e364 = local_1;
    return _e364;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
