// SPDX-License-Identifier: MIT
// Arcing from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_gap: f32 = 0.26f;

const glt_crackle: f32 = 0.6f;

const glt_glowColor: vec4<f32> = vec4<f32>(0.55f, 0.5f, 1f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_acHash(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e8 = p_5;
    p3_ = fract((vec3<f32>(_e8.xyx) * 0.1031f));
    let _e15 = p3_;
    let _e16 = p3_;
    let _e17 = p3_;
    p3_ = (_e15 + vec3(dot(_e16, (_e17.yzx + vec3(33.33f)))));
    let _e25 = p3_;
    let _e27 = p3_;
    let _e30 = p3_;
    return fract(((_e25.x + _e27.y) * _e30.z));
}

fn glt_acHash3_(p_6: vec2<f32>) -> vec3<f32> {
    var p_7: vec2<f32>;
    var p3_1: vec3<f32>;

    p_7 = p_6;
    let _e8 = p_7;
    p3_1 = fract((vec3<f32>(_e8.xyx) * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e18 = p3_1;
    let _e19 = p3_1;
    let _e20 = p3_1;
    p3_1 = (_e18 + vec3(dot(_e19, (_e20.yxz + vec3(33.33f)))));
    let _e28 = p3_1;
    let _e30 = p3_1;
    let _e33 = p3_1;
    return fract(((_e28.xxy + _e30.yzz) * _e33.zyx));
}

fn glt_acNoise(p_8: vec2<f32>) -> f32 {
    var p_9: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_9 = p_8;
    let _e8 = p_9;
    i = floor(_e8);
    let _e11 = p_9;
    let _e12 = i;
    f = (_e11 - _e12);
    let _e15 = f;
    let _e16 = f;
    let _e20 = f;
    f = ((_e15 * _e16) * (vec2(3f) - (2f * _e20)));
    let _e25 = i;
    let _e26 = glt_acHash(_e25);
    let _e27 = i;
    let _e32 = glt_acHash((_e27 + vec2<f32>(1f, 0f)));
    let _e33 = f;
    let _e36 = i;
    let _e41 = glt_acHash((_e36 + vec2<f32>(0f, 1f)));
    let _e42 = i;
    let _e47 = glt_acHash((_e42 + vec2<f32>(1f, 1f)));
    let _e48 = f;
    let _e51 = f;
    return ((mix(mix(_e26, _e32, _e33.x), mix(_e41, _e47, _e48.x), _e51.y) * 2f) - 1f);
}

fn glt_acZig(x: f32, y: f32) -> f32 {
    var x_1: f32;
    var y_1: f32;
    var i_1: f32;

    x_1 = x;
    y_1 = y;
    let _e10 = x_1;
    i_1 = floor(_e10);
    let _e13 = i_1;
    let _e14 = y_1;
    let _e16 = glt_acHash(vec2<f32>(_e13, _e14));
    let _e17 = i_1;
    let _e20 = y_1;
    let _e22 = glt_acHash(vec2<f32>((_e17 + 1f), _e20));
    let _e23 = x_1;
    let _e24 = i_1;
    return ((mix(_e16, _e22, (_e23 - _e24)) * 2f) - 1f);
}

fn glt_acNode(c: vec2<f32>) -> vec3<f32> {
    var c_1: vec2<f32>;
    var h: vec3<f32>;

    c_1 = c;
    let _e8 = c_1;
    let _e9 = glt_acHash3_(_e8);
    h = _e9;
    let _e11 = c_1;
    let _e16 = h;
    let _e20 = (((_e11 + vec2(0.3f)) + (0.4f * _e16.xy)) * glt_gap);
    let _e21 = h;
    return vec3<f32>(_e20.x, _e20.y, _e21.z);
}

fn glt_acStrike(id: f32) -> f32 {
    var id_1: f32;

    id_1 = id;
    let _e10 = id_1;
    return (0.02f + (0.78f * _e10));
}

fn glt_acSeg(q: vec2<f32>, a: vec3<f32>, b: vec3<f32>, rag: f32) -> vec2<f32> {
    var q_1: vec2<f32>;
    var a_1: vec3<f32>;
    var b_1: vec3<f32>;
    var rag_1: f32;
    var e: vec2<f32>;
    var rel: vec2<f32>;
    var dl: f32;
    var te: f32;
    var g: f32;
    var lit: f32;
    var late: f32;
    var rad: f32;
    var local: f32;
    var on: f32;

    q_1 = q;
    a_1 = a;
    b_1 = b;
    rag_1 = rag;
    let _e14 = b_1;
    let _e16 = a_1;
    e = (_e14.xy - _e16.xy);
    let _e20 = q_1;
    let _e21 = a_1;
    rel = (_e20 - _e21.xy);
    let _e25 = rel;
    let _e26 = e;
    let _e27 = rel;
    let _e28 = e;
    let _e30 = e;
    let _e31 = e;
    dl = length((_e25 - (_e26 * clamp((dot(_e27, _e28) / dot(_e30, _e31)), 0f, 1f))));
    let _e41 = dl;
    if (_e41 > 0.20279999f) {
        return vec2<f32>(1f, 1000f);
    }
    let _e49 = a_1;
    let _e51 = b_1;
    let _e57 = glt_acStrike(fract((_e49.z + (_e51.z * 1.618f))));
    te = _e57;
    let _e59 = glt_progress;
    let _e60 = te;
    let _e64 = te;
    g = clamp(((_e59 - _e60) / min(0.5f, (1f - _e64))), 0f, 1f);
    let _e72 = g;
    lit = min((_e72 * 20f), 1f);
    let _e80 = glt_progress;
    late = smoothstep(0.66f, 0.96f, _e80);
    let _e84 = g;
    let _e88 = g;
    let _e94 = late;
    let _e97 = lit;
    let _e105 = lit;
    rad = (((glt_gap * (((0.5f * _e84) * (0.4f + (0.6f * _e88))) + ((0.03f + (0.17f * _e94)) * _e97))) - 0.006f) - (0.05f * (1f - _e105)));
    let _e110 = glt_progress;
    let _e111 = te;
    if (abs(((_e110 - _e111) - 0.053f)) < 0.058f) {
        let _e118 = dl;
        local = _e118;
    } else {
        local = 1000f;
    }
    let _e121 = local;
    on = _e121;
    let _e123 = dl;
    let _e124 = rag_1;
    let _e125 = g;
    let _e133 = late;
    let _e138 = rad;
    let _e140 = on;
    return vec2<f32>(((_e123 + ((_e124 * min((_e125 * 4f), 1f)) * (1f - (0.5f * _e133)))) - _e138), _e140);
}

fn glt_acFlash(q_2: vec2<f32>, cell: vec2<f32>, key: f32, t: f32, f3_: f32) -> vec2<f32> {
    var q_3: vec2<f32>;
    var cell_1: vec2<f32>;
    var key_1: f32;
    var t_1: f32;
    var f3_1: f32;
    var n: f32;
    var keep: f32;
    var j: f32;
    var i_2: f32;
    var k: f32;
    var c_2: vec2<f32>;
    var a_2: vec3<f32>;
    var a1_: vec3<f32>;
    var b_2: vec3<f32>;
    var b1_: vec3<f32>;
    var local_1: vec3<f32>;
    var p0_: vec3<f32>;
    var local_2: vec3<f32>;
    var local_3: vec3<f32>;
    var local_4: vec3<f32>;
    var p1_: vec3<f32>;
    var id_2: f32;
    var te_1: f32;
    var flash: f32;
    var e_1: vec2<f32>;
    var rel_1: vec2<f32>;
    var ee: f32;
    var len: f32;
    var sc: f32;
    var perp: f32;
    var st: f32;
    var off: f32;
    var dl_1: f32;
    var local_5: f32;
    var d: f32;
    var buzz: f32;

    q_3 = q_2;
    cell_1 = cell;
    key_1 = key;
    t_1 = t;
    f3_1 = f3_;
    let _e16 = key_1;
    let _e18 = key_1;
    n = (_e16 - (32f * floor((_e18 / 32f))));
    let _e25 = f3_1;
    let _e29 = key_1;
    keep = clamp(((floor((_e25 / 32f)) - floor((_e29 / 32f))) / 64f), 0f, 1f);
    let _e40 = n;
    j = floor(((_e40 + 0.5f) / 9f));
    let _e47 = n;
    let _e49 = j;
    i_2 = floor((((_e47 - (9f * _e49)) + 0.5f) / 3f));
    let _e58 = n;
    let _e60 = j;
    let _e64 = i_2;
    k = ((_e58 - (9f * _e60)) - (3f * _e64));
    let _e68 = cell_1;
    let _e69 = i_2;
    let _e70 = j;
    c_2 = (_e68 + vec2<f32>(_e69, _e70));
    let _e74 = c_2;
    let _e75 = glt_acNode(_e74);
    a_2 = _e75;
    let _e77 = c_2;
    let _e82 = glt_acNode((_e77 + vec2<f32>(1f, 0f)));
    a1_ = _e82;
    let _e84 = c_2;
    let _e89 = glt_acNode((_e84 + vec2<f32>(0f, 1f)));
    b_2 = _e89;
    let _e91 = c_2;
    let _e96 = glt_acNode((_e91 + vec2<f32>(1f, 1f)));
    b1_ = _e96;
    let _e98 = k;
    let _e101 = a_2;
    if ((_e98 > 1.5f) && (_e101.z >= 0.5f)) {
        let _e106 = a1_;
        local_1 = _e106;
    } else {
        let _e107 = a_2;
        local_1 = _e107;
    }
    let _e109 = local_1;
    p0_ = _e109;
    let _e111 = k;
    if (_e111 < 0.5f) {
        let _e114 = a1_;
        local_4 = _e114;
    } else {
        let _e115 = k;
        if (_e115 < 1.5f) {
            let _e118 = b_2;
            local_3 = _e118;
        } else {
            let _e119 = a_2;
            if (_e119.z < 0.5f) {
                let _e123 = b1_;
                local_2 = _e123;
            } else {
                let _e124 = b_2;
                local_2 = _e124;
            }
            let _e126 = local_2;
            local_3 = _e126;
        }
        let _e128 = local_3;
        local_4 = _e128;
    }
    let _e130 = local_4;
    p1_ = _e130;
    let _e132 = p0_;
    let _e134 = p1_;
    id_2 = fract((_e132.z + (_e134.z * 1.618f)));
    let _e141 = id_2;
    let _e142 = glt_acStrike(_e141);
    te_1 = _e142;
    let _e144 = te_1;
    let _e147 = te_1;
    let _e150 = glt_progress;
    let _e153 = te_1;
    let _e156 = te_1;
    let _e159 = glt_progress;
    flash = (smoothstep((_e144 - 0.004f), (_e147 + 0.004f), _e150) * (1f - smoothstep((_e153 + 0.03f), (_e156 + 0.11f), _e159)));
    let _e164 = p1_;
    let _e166 = p0_;
    e_1 = (_e164.xy - _e166.xy);
    let _e170 = q_3;
    let _e171 = p0_;
    rel_1 = (_e170 - _e171.xy);
    let _e175 = e_1;
    let _e176 = e_1;
    ee = dot(_e175, _e176);
    let _e179 = ee;
    len = sqrt(_e179);
    let _e182 = rel_1;
    let _e183 = e_1;
    let _e185 = ee;
    sc = (dot(_e182, _e183) / _e185);
    let _e188 = e_1;
    let _e190 = rel_1;
    let _e193 = e_1;
    let _e195 = rel_1;
    let _e199 = len;
    perp = (((_e188.x * _e190.y) - (_e193.y * _e195.x)) / _e199);
    let _e202 = t_1;
    let _e206 = c_2;
    let _e211 = c_2;
    let _e216 = k;
    st = ((((floor(_e202) * 37f) + (_e206.x * 5f)) + (_e211.y * 11f)) + _e216);
    let _e219 = len;
    let _e224 = sc;
    let _e232 = sc;
    let _e235 = st;
    let _e236 = glt_acZig((_e232 * 6f), _e235);
    let _e239 = sc;
    let _e242 = st;
    let _e245 = glt_acZig((_e239 * 17f), (_e242 + 19f));
    off = ((((_e219 * 0.16f) * glt_crackle) * sin((3.14159f * clamp(_e224, 0f, 1f)))) * ((0.65f * _e236) + (0.35f * _e245)));
    let _e250 = rel_1;
    let _e251 = e_1;
    let _e252 = sc;
    dl_1 = length((_e250 - (_e251 * clamp(_e252, 0f, 1f))));
    let _e260 = sc;
    let _e263 = sc;
    if ((_e260 < 0f) || (_e263 > 1f)) {
        let _e267 = dl_1;
        local_5 = _e267;
    } else {
        let _e268 = perp;
        let _e269 = off;
        local_5 = abs((_e268 - _e269));
    }
    let _e273 = local_5;
    d = _e273;
    let _e275 = flash;
    let _e278 = st;
    let _e281 = glt_acHash(vec2<f32>(_e278, 7f));
    let _e292 = dl_1;
    buzz = ((_e275 * (0.55f + (0.45f * _e281))) * (1f - smoothstep(0.13f, 0.20279999f, _e292)));
    let _e297 = keep;
    let _e298 = buzz;
    let _e303 = d;
    let _e307 = d;
    let _e314 = d;
    return ((_e297 * _e298) * vec2<f32>(((1f - smoothstep(0f, 0.003f, _e303)) + (0.5f * exp((-(_e307) / 0.005f)))), exp((-(_e314) / 0.035f))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var q_4: vec2<f32>;
    var cell_2: vec2<f32>;
    var rag_2: f32;
    var burn: f32 = 1f;
    var f1_: f32 = 1000000f;
    var f2_: f32 = 1000000f;
    var f3_2: f32 = 1000000f;
    var j_1: i32 = 0i;
    var c_3: vec2<f32>;
    var a_3: vec3<f32>;
    var b_3: vec3<f32>;
    var i_3: i32;
    var a1_1: vec3<f32>;
    var b1_1: vec3<f32>;
    var local_6: vec3<f32>;
    var d0_: vec3<f32>;
    var local_7: vec3<f32>;
    var d1_: vec3<f32>;
    var k_1: i32;
    var local_8: vec3<f32>;
    var local_9: vec3<f32>;
    var local_10: vec3<f32>;
    var r: vec2<f32>;
    var local_11: f32;
    var key_2: f32;
    var t_2: f32;
    var arc: vec2<f32> = vec2(0f);
    var m: f32;
    var reveal: f32;
    var rim: f32;
    var col: vec4<f32>;
    var ga: f32 = 1f;
    var halo: f32;
    var light: vec3<f32>;

    uv_1 = uv;
    let _e8 = uv_1;
    let _e9 = glt_ratio;
    q_4 = (_e8 * vec2<f32>(_e9, 1f));
    let _e14 = q_4;
    cell_2 = (floor(((_e14 / vec2(0.26f)) - vec2(2.5f))) + vec2(1f));
    let _e27 = q_4;
    let _e30 = glt_acNoise((_e27 * 9f));
    let _e33 = q_4;
    let _e39 = glt_acNoise(((_e33 * 40f) + vec2(5f)));
    rag_2 = (glt_gap * ((0.1f * _e30) + (0.04f * _e39)));
    loop {
        let _e54 = j_1;
        if !((_e54 < 3i)) {
            break;
        }
        {
            let _e61 = cell_2;
            let _e63 = j_1;
            c_3 = (_e61 + vec2<f32>(0f, f32(_e63)));
            let _e68 = c_3;
            let _e69 = glt_acNode(_e68);
            a_3 = _e69;
            let _e71 = c_3;
            let _e76 = glt_acNode((_e71 + vec2<f32>(0f, 1f)));
            b_3 = _e76;
            i_3 = 0i;
            loop {
                let _e80 = i_3;
                if !((_e80 < 3i)) {
                    break;
                }
                {
                    let _e87 = c_3;
                    let _e92 = glt_acNode((_e87 + vec2<f32>(1f, 0f)));
                    a1_1 = _e92;
                    let _e94 = c_3;
                    let _e99 = glt_acNode((_e94 + vec2<f32>(1f, 1f)));
                    b1_1 = _e99;
                    let _e101 = a_3;
                    if (_e101.z < 0.5f) {
                        let _e105 = a_3;
                        local_6 = _e105;
                    } else {
                        let _e106 = a1_1;
                        local_6 = _e106;
                    }
                    let _e108 = local_6;
                    d0_ = _e108;
                    let _e110 = a_3;
                    if (_e110.z < 0.5f) {
                        let _e114 = b1_1;
                        local_7 = _e114;
                    } else {
                        let _e115 = b_3;
                        local_7 = _e115;
                    }
                    let _e117 = local_7;
                    d1_ = _e117;
                    k_1 = 0i;
                    loop {
                        let _e121 = k_1;
                        if !((_e121 < 3i)) {
                            break;
                        }
                        {
                            let _e128 = q_4;
                            let _e129 = k_1;
                            if (_e129 == 2i) {
                                let _e132 = d0_;
                                local_8 = _e132;
                            } else {
                                let _e133 = a_3;
                                local_8 = _e133;
                            }
                            let _e135 = local_8;
                            let _e136 = k_1;
                            if (_e136 == 0i) {
                                let _e139 = a1_1;
                                local_10 = _e139;
                            } else {
                                let _e140 = k_1;
                                if (_e140 == 1i) {
                                    let _e143 = b_3;
                                    local_9 = _e143;
                                } else {
                                    let _e144 = d1_;
                                    local_9 = _e144;
                                }
                                let _e146 = local_9;
                                local_10 = _e146;
                            }
                            let _e148 = local_10;
                            let _e149 = rag_2;
                            let _e150 = glt_acSeg(_e128, _e135, _e148, _e149);
                            r = _e150;
                            let _e152 = burn;
                            let _e153 = r;
                            burn = min(_e152, _e153.x);
                            let _e156 = r;
                            if (_e156.y < 100f) {
                                let _e160 = r;
                                let _e167 = j_1;
                                let _e170 = i_3;
                                let _e174 = k_1;
                                local_11 = ((floor((_e160.y * 4096f)) * 32f) + f32((((_e167 * 9i) + (_e170 * 3i)) + _e174)));
                            } else {
                                local_11 = 1000000f;
                            }
                            let _e180 = local_11;
                            key_2 = _e180;
                            let _e182 = f3_2;
                            let _e183 = f2_;
                            let _e184 = key_2;
                            f3_2 = min(_e182, max(_e183, _e184));
                            let _e187 = f2_;
                            let _e188 = f1_;
                            let _e189 = key_2;
                            f2_ = min(_e187, max(_e188, _e189));
                            let _e192 = f1_;
                            let _e193 = key_2;
                            f1_ = min(_e192, _e193);
                        }
                        continuing {
                            let _e125 = k_1;
                            k_1 = (_e125 + 1i);
                        }
                    }
                    let _e195 = a1_1;
                    a_3 = _e195;
                    let _e196 = b1_1;
                    b_3 = _e196;
                    let _e198 = c_3;
                    c_3.x = (_e198.x + 1f);
                }
                continuing {
                    let _e84 = i_3;
                    i_3 = (_e84 + 1i);
                }
            }
        }
        continuing {
            let _e58 = j_1;
            j_1 = (_e58 + 1i);
        }
    }
    let _e202 = glt_progress;
    t_2 = (_e202 * 47f);
    let _e209 = f1_;
    if (_e209 < 100000f) {
        let _e212 = arc;
        let _e213 = q_4;
        let _e214 = cell_2;
        let _e215 = f1_;
        let _e216 = t_2;
        let _e217 = f3_2;
        let _e218 = glt_acFlash(_e213, _e214, _e215, _e216, _e217);
        arc = (_e212 + _e218);
    }
    let _e220 = f2_;
    if (_e220 < 100000f) {
        let _e223 = arc;
        let _e224 = q_4;
        let _e225 = cell_2;
        let _e226 = f2_;
        let _e227 = t_2;
        let _e228 = f3_2;
        let _e229 = glt_acFlash(_e224, _e225, _e226, _e227, _e228);
        arc = (_e223 + _e229);
    }
    let _e231 = burn;
    m = _e231;
    let _e237 = m;
    reveal = (1f - smoothstep(-0.004f, 0.004f, _e237));
    let _e241 = m;
    let _e249 = glt_progress;
    let _e255 = glt_progress;
    rim = ((exp((-(abs(_e241)) / 0.007f)) * smoothstep(0f, 0.06f, _e249)) * (1f - smoothstep(0.7f, 1f, _e255)));
    let _e260 = uv_1;
    let _e261 = glt_getFromColor(_e260);
    let _e262 = uv_1;
    let _e263 = glt_getToColor(_e262);
    let _e264 = reveal;
    col = mix(_e261, _e263, vec4(_e264));
    let _e274 = arc;
    let _e278 = ga;
    halo = (min(_e274.y, 2f) * _e278);
    let _e281 = col;
    let _e283 = col;
    let _e287 = halo;
    let _e293 = min((_e283.xyz * (1f + (0.4f * _e287))), vec3(1f));
    col.x = _e293.x;
    col.y = _e293.y;
    col.z = _e293.z;
    let _e306 = rim;
    let _e309 = ga;
    let _e311 = halo;
    let _e327 = arc;
    let _e332 = ga;
    light = clamp(((vec3<f32>(0.55f, 0.5f, 1f) * (((_e306 * 1.2f) * _e309) + (_e311 * 0.4f))) + ((mix(vec3<f32>(0.55f, 0.5f, 1f), vec3(1f), vec3(0.85f)) * min(_e327.x, 1.5f)) * _e332)), vec3(0f), vec3(1f));
    let _e341 = col;
    let _e343 = col;
    let _e345 = light;
    let _e347 = col;
    let _e352 = (_e343.xyz + (_e345 * (vec3(1f) - _e347.xyz)));
    col.x = _e352.x;
    col.y = _e352.y;
    col.z = _e352.z;
    let _e359 = col;
    return _e359;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
