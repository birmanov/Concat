// SPDX-License-Identifier: MIT
// Primitives from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_lag: f32 = 0.07f;

const glt_color1_: vec4<f32> = vec4<f32>(0.91f, 0.27f, 0.2f, 1f);

const glt_color2_: vec4<f32> = vec4<f32>(0.98f, 0.76f, 0.18f, 1f);

const glt_color3_: vec4<f32> = vec4<f32>(0.13f, 0.27f, 0.66f, 1f);

const glt_AA: f32 = 0.003f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_pop(t: f32, last: bool) -> f32 {
    var t_1: f32;
    var last_1: bool;
    var u: f32;
    var local: f32;

    t_1 = t;
    last_1 = last;
    let _e12 = t_1;
    t_1 = clamp(_e12, 0f, 1f);
    let _e16 = t_1;
    u = (_e16 - 1f);
    let _e20 = last_1;
    if _e20 {
        let _e21 = t_1;
        let _e22 = t_1;
        let _e26 = t_1;
        local = ((_e21 * _e22) * (3f - (2f * _e26)));
    } else {
        let _e31 = u;
        let _e32 = u;
        let _e35 = u;
        local = (1f + ((_e31 * _e32) * ((2.7f * _e35) + 1.7f)));
    }
    let _e42 = local;
    return _e42;
}

fn glt_shape(p_4: vec2<f32>, kind: f32, r: f32, a: f32) -> f32 {
    var p_5: vec2<f32>;
    var kind_1: f32;
    var r_1: f32;
    var a_1: f32;
    var c: f32;
    var s: f32;
    var d: vec2<f32>;

    p_5 = p_4;
    kind_1 = kind;
    r_1 = r;
    a_1 = a;
    let _e16 = a_1;
    c = cos(_e16);
    let _e19 = a_1;
    s = sin(_e19);
    let _e22 = c;
    let _e23 = p_5;
    let _e26 = s;
    let _e27 = p_5;
    let _e31 = c;
    let _e32 = p_5;
    let _e35 = s;
    let _e36 = p_5;
    p_5 = vec2<f32>(((_e22 * _e23.x) + (_e26 * _e27.y)), ((_e31 * _e32.y) - (_e35 * _e36.x)));
    let _e41 = kind_1;
    if (_e41 < 0.5f) {
        let _e44 = p_5;
        let _e46 = r_1;
        return (length(_e44) - _e46);
    }
    let _e48 = kind_1;
    if (_e48 < 1.5f) {
        {
            let _e51 = p_5;
            let _e53 = r_1;
            d = (abs(_e51) - vec2((_e53 * 0.86f)));
            let _e59 = d;
            let _e64 = d;
            let _e66 = d;
            return (length(max(_e59, vec2(0f))) + min(max(_e64.x, _e66.y), 0f));
        }
    }
    let _e73 = p_5;
    let _e75 = r_1;
    p_5.y = (_e73.y + (_e75 * 0.25f));
    let _e80 = p_5;
    p_5.x = abs(_e80.x);
    let _e83 = p_5;
    let _e87 = p_5;
    let _e92 = p_5;
    let _e96 = r_1;
    return (max(((_e83.x * 0.866f) + (_e87.y * 0.5f)), -(_e92.y)) - (_e96 * 0.6f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var asp: vec2<f32>;
    var p_6: vec2<f32>;
    var c_1: vec4<f32>;
    var b: vec4<f32>;
    var big: f32;
    var shortSide: f32;
    var longSide: f32;
    var i: i32 = 0i;
    var f: f32;
    var local_1: vec3<f32>;
    var local_2: vec3<f32>;
    var local_3: vec3<f32>;
    var local_4: vec3<f32>;
    var local_5: vec3<f32>;
    var local_6: vec3<f32>;
    var s_1: vec3<f32>;
    var o: vec2<f32>;
    var local_7: vec2<f32>;
    var local_8: f32;
    var size: f32;
    var kind_2: f32;
    var last_2: bool;
    var local_9: f32;
    var start: f32;
    var local_10: f32;
    var l: f32;
    var local_11: f32;
    var dur: f32;
    var spin: f32;
    var local_12: vec4<f32>;
    var local_13: vec4<f32>;
    var col: vec4<f32>;
    var e: f32;
    var d_1: f32;

    uv_1 = uv;
    let _e10 = glt_ratio;
    asp = vec2<f32>(_e10, 1f);
    let _e14 = uv_1;
    let _e18 = asp;
    p_6 = ((_e14 - vec2(0.5f)) * _e18);
    let _e21 = uv_1;
    let _e22 = glt_getFromColor(_e21);
    c_1 = _e22;
    let _e24 = uv_1;
    let _e25 = glt_getToColor(_e24);
    b = _e25;
    let _e28 = asp;
    big = ((0.5f * length(_e28)) + 0.06f);
    let _e34 = glt_ratio;
    shortSide = min(_e34, 1f);
    let _e38 = glt_ratio;
    let _e40 = glt_ratio;
    longSide = max(_e38, (1f / _e40));
    loop {
        let _e46 = i;
        if !((_e46 < 7i)) {
            break;
        }
        {
            let _e53 = i;
            f = f32(_e53);
            let _e56 = i;
            if (_e56 == 0i) {
                local_6 = vec3<f32>(-0.42f, 0.14f, 0.24f);
            } else {
                let _e64 = i;
                if (_e64 == 1i) {
                    local_5 = vec3<f32>(0.36f, -0.18f, 0.22f);
                } else {
                    let _e72 = i;
                    if (_e72 == 2i) {
                        local_4 = vec3<f32>(0.04f, 0.24f, 0.28f);
                    } else {
                        let _e79 = i;
                        if (_e79 == 3i) {
                            local_3 = vec3<f32>(0.62f, 0.28f, 0.2f);
                        } else {
                            let _e86 = i;
                            if (_e86 == 4i) {
                                local_2 = vec3<f32>(-0.56f, -0.3f, 0.24f);
                            } else {
                                let _e95 = i;
                                if (_e95 == 5i) {
                                    local_1 = vec3<f32>(0.16f, -0.3f, 0.3f);
                                } else {
                                    let _e105 = big;
                                    local_1 = vec3<f32>(0f, 0f, _e105);
                                }
                                let _e108 = local_1;
                                local_2 = _e108;
                            }
                            let _e110 = local_2;
                            local_3 = _e110;
                        }
                        let _e112 = local_3;
                        local_4 = _e112;
                    }
                    let _e114 = local_4;
                    local_5 = _e114;
                }
                let _e116 = local_5;
                local_6 = _e116;
            }
            let _e118 = local_6;
            s_1 = _e118;
            let _e120 = s_1;
            let _e122 = longSide;
            let _e128 = shortSide;
            o = ((_e120.xy * vec2<f32>((_e122 / 1.78f), 1f)) * _e128);
            let _e131 = glt_ratio;
            if (_e131 < 1f) {
                let _e134 = o;
                local_7 = _e134.yx;
            } else {
                let _e136 = o;
                local_7 = _e136;
            }
            let _e138 = local_7;
            o = _e138;
            let _e139 = i;
            if (_e139 == 6i) {
                let _e142 = big;
                local_8 = _e142;
            } else {
                let _e143 = s_1;
                let _e145 = shortSide;
                local_8 = (_e143.z * _e145);
            }
            let _e148 = local_8;
            size = _e148;
            let _e150 = f;
            kind_2 = (_e150 - (floor((_e150 / 3f)) * 3f));
            let _e157 = i;
            last_2 = (_e157 == 6i);
            let _e161 = last_2;
            if _e161 {
                local_9 = 0.6f;
            } else {
                let _e164 = f;
                local_9 = (0.1f * _e164);
            }
            let _e167 = local_9;
            start = _e167;
            let _e169 = last_2;
            if _e169 {
                local_10 = 0.035f;
            } else {
                local_10 = glt_lag;
            }
            let _e174 = local_10;
            l = _e174;
            let _e176 = last_2;
            if _e176 {
                let _e178 = l;
                local_11 = (0.4f - _e178);
            } else {
                local_11 = 0.26f;
            }
            let _e182 = local_11;
            dur = _e182;
            let _e184 = f;
            spin = ((((_e184 - (floor((_e184 / 2f)) * 2f)) * 2f) - 1f) * 1.2f);
            let _e197 = i;
            let _e200 = i;
            let _e204 = i;
            if (((_e197 == 0i) || (_e200 == 3i)) || (_e204 == 6i)) {
                local_13 = glt_color1_;
            } else {
                let _e208 = i;
                let _e211 = i;
                if ((_e208 == 1i) || (_e211 == 4i)) {
                    local_12 = glt_color2_;
                } else {
                    local_12 = glt_color3_;
                }
                let _e216 = local_12;
                local_13 = _e216;
            }
            let _e218 = local_13;
            col = _e218;
            let _e220 = glt_progress;
            let _e221 = start;
            let _e223 = dur;
            let _e225 = last_2;
            let _e226 = glt_pop(((_e220 - _e221) / _e223), _e225);
            e = _e226;
            let _e228 = p_6;
            let _e229 = o;
            let _e231 = kind_2;
            let _e236 = size;
            let _e237 = e;
            let _e239 = spin;
            let _e241 = e;
            let _e244 = glt_shape((_e228 - _e229), _e231, mix(-0.006f, _e236, _e237), (_e239 * (1f - _e241)));
            d_1 = _e244;
            let _e246 = c_1;
            let _e247 = col;
            let _e251 = d_1;
            c_1 = mix(_e246, _e247, vec4((1f - smoothstep(-0.003f, glt_AA, _e251))));
            let _e256 = glt_progress;
            let _e257 = start;
            let _e259 = l;
            let _e261 = dur;
            let _e263 = last_2;
            let _e264 = glt_pop((((_e256 - _e257) - _e259) / _e261), _e263);
            e = _e264;
            let _e265 = p_6;
            let _e266 = o;
            let _e268 = kind_2;
            let _e273 = size;
            let _e274 = e;
            let _e276 = spin;
            let _e278 = e;
            let _e281 = glt_shape((_e265 - _e266), _e268, mix(-0.006f, _e273, _e274), (_e276 * (1f - _e278)));
            d_1 = _e281;
            let _e282 = c_1;
            let _e283 = b;
            let _e287 = d_1;
            c_1 = mix(_e282, _e283, vec4((1f - smoothstep(-0.003f, glt_AA, _e287))));
        }
        continuing {
            let _e50 = i;
            i = (_e50 + 1i);
        }
    }
    let _e292 = c_1;
    return _e292;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
