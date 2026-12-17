// SPDX-License-Identifier: MIT
// Swell from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_radius: f32 = 0.11f;

const glt_order: f32 = 0.6f;

const glt_AA: f32 = 0.0016f;

const glt_LAG: f32 = 0.24f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash3_(p_4: vec2<f32>) -> vec3<f32> {
    var p_5: vec2<f32>;
    var q: vec3<f32>;

    p_5 = p_4;
    let _e9 = p_5;
    q = fract((vec3<f32>(_e9.xyx) * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e19 = q;
    let _e20 = q;
    let _e21 = q;
    q = (_e19 + vec3(dot(_e20, (_e21.yzx + vec3(33.33f)))));
    let _e29 = q;
    let _e31 = q;
    let _e34 = q;
    return fract(((_e29.xxy + _e31.yzz) * _e34.zyx));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e11 = v_1;
    let _e13 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e11 - (floor((_e11 / _e13)) * _e13)))));
}

fn glt_bright(c: vec4<f32>) -> f32 {
    var c_1: vec4<f32>;
    var l: f32;

    c_1 = c;
    let _e10 = c_1;
    let _e19 = c_1;
    let _e21 = c_1;
    let _e23 = c_1;
    let _e30 = c_1;
    let _e32 = c_1;
    let _e34 = c_1;
    l = (((0.6f * dot(_e10.xyz, vec3<f32>(0.299f, 0.587f, 0.114f))) + (0.6f * max(_e19.x, max(_e21.y, _e23.z)))) - (0.2f * min(_e30.x, min(_e32.y, _e34.z))));
    let _e41 = l;
    let _e45 = c_1;
    return (clamp(_e41, 0f, 1f) * _e45.w);
}

fn glt_ease(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e9 = x_1;
    x_1 = clamp(_e9, 0f, 1f);
    let _e13 = x_1;
    let _e14 = x_1;
    let _e18 = x_1;
    return ((_e13 * _e14) * (3f - (2f * _e18)));
}

fn glt_pop(x_2: f32) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e9 = x_3;
    x_3 = clamp(_e9, 0f, 1f);
    let _e13 = x_3;
    let _e15 = x_3;
    let _e20 = x_3;
    return ((_e13 * (2f - _e15)) * mix(0.8f, 1f, _e20));
}

fn glt_disc(d: f32, r: f32) -> f32 {
    var d_1: f32;
    var r_1: f32;

    d_1 = d;
    r_1 = r;
    let _e12 = r_1;
    let _e14 = r_1;
    let _e16 = d_1;
    let _e20 = r_1;
    return ((1f - smoothstep((_e12 - glt_AA), (_e14 + glt_AA), _e16)) * smoothstep(0f, glt_AA, _e20));
}

fn glt_discs(p_6: vec2<f32>, below: vec4<f32>, inner: vec4<f32>, incoming: bool) -> vec4<f32> {
    var p_7: vec2<f32>;
    var below_1: vec4<f32>;
    var inner_1: vec4<f32>;
    var incoming_1: bool;
    var size: f32 = 0.088f;
    var k: vec2<f32>;
    var full: f32;
    var local: vec2<f32>;
    var shift: vec2<f32>;
    var g: vec2<f32>;
    var cell: vec2<f32>;
    var c1_: vec4<f32> = vec4(0f);
    var c2_: vec4<f32> = vec4(0f);
    var c3_: vec4<f32> = vec4(0f);
    var k1_: f32 = -1f;
    var k2_: f32 = -1f;
    var k3_: f32 = -1f;
    var m1_: f32 = 0f;
    var m2_: f32 = 0f;
    var m3_: f32 = 0f;
    var gaps: f32 = 1f;
    var j: i32 = -1i;
    var i: i32;
    var id: vec2<f32>;
    var local_1: f32;
    var h: vec3<f32>;
    var c_2: vec2<f32>;
    var d_2: f32;
    var local_2: f32;
    var top: f32;
    var st: vec2<f32>;
    var local_3: vec4<f32>;
    var col: vec4<f32>;
    var l_1: f32;
    var t: f32;
    var r_2: f32;
    var w: f32;
    var m: f32;
    var key: f32;
    var w2_: f32;
    var w3_: f32;
    var s: f32;

    p_7 = p_6;
    below_1 = below;
    inner_1 = inner;
    incoming_1 = incoming;
    let _e21 = glt_ratio;
    k = vec2<f32>(_e21, 1f);
    let _e25 = size;
    full = ((_e25 * 1.25f) - glt_AA);
    let _e30 = incoming_1;
    if _e30 {
        local = vec2<f32>(0.5f, 0.37f);
    } else {
        local = vec2(0f);
    }
    let _e37 = local;
    shift = _e37;
    let _e39 = p_7;
    let _e40 = size;
    let _e43 = shift;
    g = ((_e39 / vec2(_e40)) + _e43);
    let _e46 = g;
    cell = floor(_e46);
    loop {
        let _e78 = j;
        if !((_e78 <= 1i)) {
            break;
        }
        {
            i = -1i;
            loop {
                let _e88 = i;
                if !((_e88 <= 1i)) {
                    break;
                }
                {
                    let _e95 = cell;
                    let _e96 = i;
                    let _e98 = j;
                    id = (_e95 + vec2<f32>(f32(_e96), f32(_e98)));
                    let _e103 = id;
                    let _e104 = incoming_1;
                    if _e104 {
                        local_1 = 170f;
                    } else {
                        local_1 = 50f;
                    }
                    let _e108 = local_1;
                    let _e111 = glt_hash3_((_e103 + vec2(_e108)));
                    h = _e111;
                    let _e113 = id;
                    let _e118 = h;
                    c_2 = ((_e113 + vec2(0.25f)) + (0.5f * _e118.xy));
                    let _e123 = g;
                    let _e124 = c_2;
                    let _e127 = size;
                    d_2 = (length((_e123 - _e124)) * _e127);
                    let _e130 = full;
                    let _e131 = incoming_1;
                    if _e131 {
                        local_2 = 1f;
                    } else {
                        let _e135 = h;
                        local_2 = mix(0.55f, 1f, _e135.z);
                    }
                    let _e139 = local_2;
                    top = (_e130 * _e139);
                    let _e142 = d_2;
                    let _e143 = top;
                    if (_e142 >= (_e143 + glt_AA)) {
                        continue;
                    }
                    let _e146 = c_2;
                    let _e147 = shift;
                    let _e149 = size;
                    let _e151 = k;
                    let _e153 = glt_mirror((((_e146 - _e147) * _e149) / _e151));
                    st = _e153;
                    let _e155 = incoming_1;
                    if _e155 {
                        let _e156 = st;
                        let _e157 = glt_getToColor(_e156);
                        local_3 = _e157;
                    } else {
                        let _e158 = st;
                        let _e159 = glt_getFromColor(_e158);
                        local_3 = _e159;
                    }
                    let _e161 = local_3;
                    col = _e161;
                    let _e163 = col;
                    let _e164 = glt_bright(_e163);
                    l_1 = _e164;
                    let _e166 = glt_progress;
                    let _e167 = h;
                    let _e170 = l_1;
                    let _e172 = h;
                    t = (_e166 - (mix(_e167.z, mix((1f - _e170), _e172.z, 0.2f), glt_order) * glt_LAG));
                    let _e182 = incoming_1;
                    if _e182 {
                        {
                            let _e183 = top;
                            let _e184 = t;
                            let _e189 = glt_pop(((_e184 - 0.3f) / 0.34f));
                            r_2 = (_e183 * _e189);
                            let _e191 = full;
                            let _e193 = t;
                            let _e198 = glt_ease(((_e193 - 0.44f) / 0.32f));
                            w = (_e191 * ((1.5f * _e198) - 0.5f));
                        }
                    } else {
                        {
                            let _e203 = top;
                            let _e204 = t;
                            let _e207 = glt_pop((_e204 / 0.36f));
                            r_2 = (_e203 * _e207);
                            let _e209 = full;
                            w = -(_e209);
                        }
                    }
                    let _e211 = d_2;
                    let _e212 = r_2;
                    let _e213 = glt_disc(_e211, _e212);
                    m = _e213;
                    let _e215 = m;
                    if (_e215 > 0f) {
                        {
                            let _e218 = gaps;
                            let _e220 = m;
                            gaps = (_e218 * (1f - _e220));
                            let _e223 = col;
                            let _e225 = col;
                            let _e227 = (_e223.xyz * _e225.w);
                            let _e228 = col;
                            let _e234 = inner_1;
                            let _e236 = w;
                            let _e237 = w;
                            let _e239 = full;
                            let _e242 = d_2;
                            col = mix(vec4<f32>(_e227.x, _e227.y, _e227.z, _e228.w), _e234, vec4((1f - smoothstep(_e236, (_e237 + (0.5f * _e239)), _e242))));
                            let _e247 = l_1;
                            let _e249 = h;
                            key = (_e247 + (0.35f * _e249.z));
                            let _e254 = key;
                            let _e255 = k1_;
                            if (_e254 > _e255) {
                                {
                                    let _e257 = c2_;
                                    c3_ = _e257;
                                    let _e258 = k2_;
                                    k3_ = _e258;
                                    let _e259 = m2_;
                                    m3_ = _e259;
                                    let _e260 = c1_;
                                    c2_ = _e260;
                                    let _e261 = k1_;
                                    k2_ = _e261;
                                    let _e262 = m1_;
                                    m2_ = _e262;
                                    let _e263 = col;
                                    c1_ = _e263;
                                    let _e264 = key;
                                    k1_ = _e264;
                                    let _e265 = m;
                                    m1_ = _e265;
                                }
                            } else {
                                let _e266 = key;
                                let _e267 = k2_;
                                if (_e266 > _e267) {
                                    {
                                        let _e269 = c2_;
                                        c3_ = _e269;
                                        let _e270 = k2_;
                                        k3_ = _e270;
                                        let _e271 = m2_;
                                        m3_ = _e271;
                                        let _e272 = col;
                                        c2_ = _e272;
                                        let _e273 = key;
                                        k2_ = _e273;
                                        let _e274 = m;
                                        m2_ = _e274;
                                    }
                                } else {
                                    let _e275 = key;
                                    let _e276 = k3_;
                                    if (_e275 > _e276) {
                                        {
                                            let _e278 = col;
                                            c3_ = _e278;
                                            let _e279 = key;
                                            k3_ = _e279;
                                            let _e280 = m;
                                            m3_ = _e280;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                continuing {
                    let _e92 = i;
                    i = (_e92 + 1i);
                }
            }
        }
        continuing {
            let _e82 = j;
            j = (_e82 + 1i);
        }
    }
    let _e282 = m1_;
    let _e284 = m2_;
    w2_ = ((1f - _e282) * _e284);
    let _e288 = m1_;
    let _e291 = m2_;
    let _e294 = m3_;
    w3_ = (((1f - _e288) * (1f - _e291)) * _e294);
    let _e297 = m1_;
    let _e298 = w2_;
    let _e300 = w3_;
    s = ((_e297 + _e298) + _e300);
    let _e303 = s;
    if (_e303 <= 0f) {
        let _e306 = below_1;
        return _e306;
    }
    let _e307 = below_1;
    let _e308 = c1_;
    let _e309 = m1_;
    let _e311 = c2_;
    let _e312 = w2_;
    let _e315 = c3_;
    let _e316 = w3_;
    let _e319 = s;
    let _e323 = gaps;
    return mix(_e307, ((((_e308 * _e309) + (_e311 * _e312)) + (_e315 * _e316)) / vec4(_e319)), vec4((1f - _e323)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_8: vec2<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var col_1: vec4<f32>;
    var local_4: vec4<f32>;

    uv_1 = uv;
    let _e9 = uv_1;
    let _e10 = glt_ratio;
    p_8 = (_e9 * vec2<f32>(_e10, 1f));
    let _e15 = uv_1;
    let _e16 = glt_getFromColor(_e15);
    a = _e16;
    let _e18 = uv_1;
    let _e19 = glt_getToColor(_e18);
    b = _e19;
    let _e21 = a;
    let _e23 = a;
    let _e25 = a;
    let _e27 = (_e23.xyz * _e25.w);
    a.x = _e27.x;
    a.y = _e27.y;
    a.z = _e27.z;
    let _e34 = b;
    let _e36 = b;
    let _e38 = b;
    let _e40 = (_e36.xyz * _e38.w);
    b.x = _e40.x;
    b.y = _e40.y;
    b.z = _e40.z;
    let _e47 = p_8;
    let _e48 = p_8;
    let _e49 = a;
    let _e50 = a;
    let _e52 = glt_discs(_e48, _e49, _e50, false);
    let _e53 = b;
    let _e55 = glt_discs(_e47, _e52, _e53, true);
    col_1 = _e55;
    let _e57 = col_1;
    if (_e57.w > 0f) {
        let _e61 = col_1;
        let _e63 = col_1;
        let _e66 = (_e61.xyz / vec3(_e63.w));
        let _e67 = col_1;
        local_4 = vec4<f32>(_e66.x, _e66.y, _e66.z, _e67.w);
    } else {
        local_4 = vec4(0f);
    }
    let _e76 = local_4;
    return _e76;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
