// SPDX-License-Identifier: MIT
// OutlineCrumble from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_cells: f32 = 4f;

const glt_follow: f32 = 4f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash22_(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e7 = p_5;
    p3_ = fract((_e7.xyx * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e16 = p3_;
    let _e17 = p3_;
    let _e18 = p3_;
    p3_ = (_e16 + vec3(dot(_e17, (_e18.yzx + vec3(33.33f)))));
    let _e26 = p3_;
    let _e28 = p3_;
    let _e31 = p3_;
    return fract(((_e26.xx + _e28.yz) * _e31.zy));
}

fn glt_toUV(q: vec2<f32>) -> vec2<f32> {
    var q_1: vec2<f32>;

    q_1 = q;
    let _e7 = q_1;
    let _e9 = glt_ratio;
    let _e11 = q_1;
    return (vec2<f32>((_e7.x / _e9), _e11.y) / vec2(4f));
}

fn glt_seedOf(c: vec2<f32>) -> vec2<f32> {
    var c_1: vec2<f32>;

    c_1 = c;
    let _e7 = c_1;
    let _e12 = c_1;
    let _e13 = glt_hash22_(_e12);
    return ((_e7 + vec2(0.5f)) + (0.6f * (_e13 - vec2(0.5f))));
}

fn glt_soft(q_2: vec2<f32>, r: f32) -> vec3<f32> {
    var q_3: vec2<f32>;
    var r_1: f32;
    var u: vec2<f32>;
    var ex: vec2<f32>;
    var ey: vec2<f32>;

    q_3 = q_2;
    r_1 = r;
    let _e9 = q_3;
    let _e10 = glt_toUV(_e9);
    u = clamp(_e10, vec2(0f), vec2(1f));
    let _e17 = r_1;
    let _e18 = glt_ratio;
    ex = vec2<f32>((_e17 / (glt_cells * _e18)), 0f);
    let _e25 = r_1;
    ey = vec2<f32>(0f, (_e25 / glt_cells));
    let _e29 = u;
    let _e30 = ex;
    let _e32 = glt_getFromColor((_e29 + _e30));
    let _e34 = u;
    let _e35 = ex;
    let _e37 = glt_getFromColor((_e34 - _e35));
    let _e40 = u;
    let _e41 = ey;
    let _e43 = glt_getFromColor((_e40 + _e41));
    let _e46 = u;
    let _e47 = ey;
    let _e49 = glt_getFromColor((_e46 - _e47));
    return ((((_e32.xyz + _e37.xyz) + _e43.xyz) + _e49.xyz) * 0.25f);
}

fn glt_owner(q_4: vec2<f32>) -> vec3<f32> {
    var q_5: vec2<f32>;
    var col: vec3<f32>;
    var base: vec2<f32>;
    var best: vec2<f32>;
    var s1_: vec2<f32>;
    var s2_: vec2<f32>;
    var d1_: f32 = 1000000000f;
    var d2_: f32 = 1000000000f;
    var j: i32 = -1i;
    var i: i32;
    var c_2: vec2<f32>;
    var s: vec2<f32>;
    var dq: vec2<f32>;
    var dc: vec3<f32>;
    var d: f32;

    q_5 = q_4;
    let _e7 = q_5;
    let _e9 = glt_soft(_e7, 0.25f);
    col = _e9;
    let _e11 = q_5;
    base = floor(_e11);
    let _e14 = base;
    best = _e14;
    let _e16 = q_5;
    s1_ = _e16;
    let _e18 = q_5;
    s2_ = _e18;
    loop {
        let _e27 = j;
        if !((_e27 <= 1i)) {
            break;
        }
        i = -1i;
        loop {
            let _e37 = i;
            if !((_e37 <= 1i)) {
                break;
            }
            {
                let _e44 = base;
                let _e45 = i;
                let _e47 = j;
                c_2 = (_e44 + vec2<f32>(f32(_e45), f32(_e47)));
                let _e52 = c_2;
                let _e53 = glt_seedOf(_e52);
                s = _e53;
                let _e55 = q_5;
                let _e56 = s;
                dq = (_e55 - _e56);
                let _e59 = col;
                let _e60 = s;
                let _e61 = glt_toUV(_e60);
                let _e67 = glt_getFromColor(clamp(_e61, vec2(0f), vec2(1f)));
                dc = (_e59 - _e67.xyz);
                let _e71 = dq;
                let _e72 = dq;
                let _e74 = dc;
                let _e75 = dc;
                d = (dot(_e71, _e72) + (glt_follow * min(dot(_e74, _e75), 0.04f)));
                let _e82 = d;
                let _e83 = d1_;
                if (_e82 < _e83) {
                    {
                        let _e85 = d1_;
                        d2_ = _e85;
                        let _e86 = s1_;
                        s2_ = _e86;
                        let _e87 = d;
                        d1_ = _e87;
                        let _e88 = s;
                        s1_ = _e88;
                        let _e89 = c_2;
                        best = _e89;
                    }
                } else {
                    let _e90 = d;
                    let _e91 = d2_;
                    if (_e90 < _e91) {
                        {
                            let _e93 = d;
                            d2_ = _e93;
                            let _e94 = s;
                            s2_ = _e94;
                        }
                    }
                }
            }
            continuing {
                let _e41 = i;
                i = (_e41 + 1i);
            }
        }
        continuing {
            let _e31 = j;
            j = (_e31 + 1i);
        }
    }
    let _e95 = best;
    let _e96 = d2_;
    let _e97 = d1_;
    let _e100 = s2_;
    let _e101 = s1_;
    return vec3<f32>(_e95.x, _e95.y, ((_e96 - _e97) / ((2f * length((_e100 - _e101))) + 0.001f)));
}

fn glt_mayOwn(q_6: vec2<f32>, c_3: vec2<f32>) -> bool {
    var q_7: vec2<f32>;
    var c_4: vec2<f32>;
    var base_1: vec2<f32>;
    var dmin: f32 = 1000000000f;
    var j_1: i32 = -1i;
    var i_1: i32;
    var dq_1: vec2<f32>;
    var dc_1: vec2<f32>;

    q_7 = q_6;
    c_4 = c_3;
    let _e9 = q_7;
    base_1 = floor(_e9);
    let _e12 = c_4;
    let _e14 = base_1;
    let _e20 = c_4;
    let _e22 = base_1;
    if ((abs((_e12.x - _e14.x)) > 1f) || (abs((_e20.y - _e22.y)) > 1f)) {
        return false;
    }
    loop {
        let _e35 = j_1;
        if !((_e35 <= 1i)) {
            break;
        }
        i_1 = -1i;
        loop {
            let _e45 = i_1;
            if !((_e45 <= 1i)) {
                break;
            }
            {
                let _e52 = q_7;
                let _e53 = base_1;
                let _e54 = i_1;
                let _e56 = j_1;
                let _e60 = glt_seedOf((_e53 + vec2<f32>(f32(_e54), f32(_e56))));
                dq_1 = (_e52 - _e60);
                let _e63 = dmin;
                let _e64 = dq_1;
                let _e65 = dq_1;
                dmin = min(_e63, dot(_e64, _e65));
            }
            continuing {
                let _e49 = i_1;
                i_1 = (_e49 + 1i);
            }
        }
        continuing {
            let _e39 = j_1;
            j_1 = (_e39 + 1i);
        }
    }
    let _e68 = q_7;
    let _e69 = c_4;
    let _e70 = glt_seedOf(_e69);
    dc_1 = (_e68 - _e70);
    let _e73 = dc_1;
    let _e74 = dc_1;
    let _e76 = dmin;
    return (dot(_e73, _e74) <= (_e76 + 0.16f));
}

fn glt_localTime(c_5: vec2<f32>, s_1: vec2<f32>) -> f32 {
    var c_6: vec2<f32>;
    var s_2: vec2<f32>;
    var y: f32;
    var d_1: f32;

    c_6 = c_5;
    s_2 = s_1;
    let _e9 = s_2;
    y = clamp((_e9.y / glt_cells), 0f, 1f);
    let _e18 = y;
    let _e22 = c_6;
    let _e26 = glt_hash22_((_e22 + vec2(7f)));
    d_1 = ((0.75f * (1f - _e18)) + (0.25f * _e26.x));
    let _e31 = glt_progress;
    let _e35 = d_1;
    return (((_e31 - 0.2f) - (0.46f * _e35)) / 0.32f);
}

fn glt_rot(a: f32) -> mat2x2<f32> {
    var a_1: f32;

    a_1 = a;
    let _e7 = a_1;
    let _e9 = a_1;
    let _e12 = a_1;
    let _e14 = a_1;
    return mat2x2<f32>(vec2<f32>(cos(_e7), -(sin(_e9))), vec2<f32>(sin(_e12), cos(_e14)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var P: vec2<f32>;
    var own: vec3<f32>;
    var px: f32 = 0.02f;
    var crack: f32;
    var core: f32;
    var rim: f32;
    var from_: vec4<f32>;
    var col_1: vec4<f32>;
    var to: vec4<f32>;
    var top: f32 = 2f;
    var j_2: i32 = -1i;
    var i_2: i32;
    var c_7: vec2<f32>;
    var s_3: vec2<f32>;
    var t: f32;
    var loose: f32;
    var f: f32;
    var g: f32;
    var spin: f32;
    var a_2: f32;
    var scale: f32;
    var d_2: vec2<f32>;
    var q_8: vec2<f32>;
    var qu: vec2<f32>;
    var o: vec3<f32>;
    var bev: f32;
    var n: vec2<f32>;
    var fc: vec4<f32>;
    var pc: vec3<f32>;
    var edge: f32;

    uv_1 = uv;
    let _e7 = uv_1;
    let _e9 = glt_ratio;
    let _e11 = uv_1;
    P = (vec2<f32>((_e7.x * _e9), _e11.y) * glt_cells);
    let _e16 = P;
    let _e17 = glt_owner(_e16);
    own = _e17;
    let _e25 = glt_progress;
    let _e28 = uv_1;
    crack = smoothstep(0f, 0.1f, (_e25 - (0.1f * (1f - _e28.y))));
    let _e37 = px;
    let _e40 = px;
    let _e42 = own;
    core = (1f - smoothstep((0.6f * _e37), (1.6f * _e40), _e42.z));
    let _e49 = px;
    let _e52 = px;
    let _e54 = own;
    let _e58 = core;
    rim = ((1f - smoothstep((1.6f * _e49), (3.2f * _e52), _e54.z)) - _e58);
    let _e61 = uv_1;
    let _e62 = glt_getFromColor(_e61);
    from_ = _e62;
    let _e64 = from_;
    let _e68 = core;
    let _e70 = crack;
    let _e76 = rim;
    let _e78 = crack;
    let _e81 = ((_e64.xyz * (1f - ((0.85f * _e68) * _e70))) * (1f + ((0.2f * _e76) * _e78)));
    let _e82 = from_;
    col_1 = vec4<f32>(_e81.x, _e81.y, _e81.z, _e82.w);
    let _e89 = own;
    let _e91 = own;
    let _e93 = glt_seedOf(_e91.xy);
    let _e94 = glt_localTime(_e89.xy, _e93);
    if (_e94 > 0f) {
        {
            let _e97 = uv_1;
            let _e98 = glt_getToColor(_e97);
            to = _e98;
            let _e100 = to;
            let _e107 = glt_progress;
            let _e112 = (_e100.xyz * (1f - (0.5f * (1f - smoothstep(0.45f, 1f, _e107)))));
            let _e113 = to;
            col_1 = vec4<f32>(_e112.x, _e112.y, _e112.z, _e113.w);
        }
    }
    loop {
        let _e124 = j_2;
        if !((_e124 <= 3i)) {
            break;
        }
        i_2 = -1i;
        loop {
            let _e134 = i_2;
            if !((_e134 <= 1i)) {
                break;
            }
            {
                let _e141 = P;
                let _e143 = i_2;
                let _e145 = j_2;
                c_7 = (floor(_e141) + vec2<f32>(f32(_e143), f32(_e145)));
                let _e150 = c_7;
                let _e151 = glt_seedOf(_e150);
                s_3 = _e151;
                let _e153 = c_7;
                let _e154 = s_3;
                let _e155 = glt_localTime(_e153, _e154);
                t = _e155;
                let _e157 = t;
                let _e160 = t;
                let _e164 = t;
                let _e165 = top;
                if (((_e157 <= 0f) || (_e160 >= 1f)) || (_e164 >= _e165)) {
                    continue;
                }
                let _e170 = t;
                loose = smoothstep(0f, 0.18f, _e170);
                let _e173 = t;
                f = (max((_e173 - 0.15f), 0f) / 0.85f);
                let _e181 = f;
                let _e182 = f;
                g = (_e181 * _e182);
                let _e185 = c_7;
                let _e189 = glt_hash22_((_e185 + vec2(3f)));
                spin = (_e189.x - 0.5f);
                let _e194 = spin;
                let _e196 = loose;
                let _e199 = g;
                a_2 = (_e194 * ((0.12f * _e196) + (1.6f * _e199)));
                let _e206 = g;
                scale = (1f - (0.6f * _e206));
                let _e210 = a_2;
                let _e211 = glt_rot(_e210);
                let _e212 = P;
                let _e213 = s_3;
                let _e218 = loose;
                let _e221 = g;
                let _e227 = scale;
                d_2 = ((_e211 * ((_e212 - _e213) - vec2<f32>(0f, ((-0.06f * _e218) - (1.7f * _e221))))) / vec2(_e227));
                let _e231 = s_3;
                let _e232 = d_2;
                q_8 = (_e231 + _e232);
                let _e235 = q_8;
                let _e236 = glt_toUV(_e235);
                qu = _e236;
                let _e238 = qu;
                let _e242 = qu;
                let _e247 = qu;
                let _e252 = qu;
                let _e257 = q_8;
                let _e258 = c_7;
                let _e259 = glt_mayOwn(_e257, _e258);
                if (((((_e238.x < 0f) || (_e242.x > 1f)) || (_e247.y < 0f)) || (_e252.y > 1f)) || !(_e259)) {
                    continue;
                }
                let _e262 = q_8;
                let _e263 = glt_owner(_e262);
                o = _e263;
                let _e265 = o;
                let _e267 = c_7;
                if any((_e265.xy != _e267)) {
                    continue;
                }
                let _e273 = o;
                bev = (1f - smoothstep(0f, 0.1f, _e273.z));
                let _e278 = a_2;
                let _e280 = glt_rot(-(_e278));
                let _e281 = q_8;
                let _e282 = s_3;
                n = (_e280 * normalize(((_e281 - _e282) + vec2(0.0001f))));
                let _e290 = qu;
                let _e291 = glt_getFromColor(_e290);
                fc = _e291;
                let _e293 = fc;
                let _e296 = bev;
                let _e299 = n;
                let _e306 = g;
                pc = ((_e293.xyz * (1f + ((_e296 * 0.35f) * _e299.y))) * (1f - (0.5f * _e306)));
                let _e313 = px;
                let _e315 = scale;
                let _e317 = o;
                edge = smoothstep(0f, ((1.5f * _e313) / _e315), _e317.z);
                let _e321 = col_1;
                let _e322 = pc;
                let _e323 = fc;
                let _e332 = t;
                let _e335 = edge;
                col_1 = mix(_e321, vec4<f32>(_e322.x, _e322.y, _e322.z, _e323.w), vec4(((1f - smoothstep(0.8f, 1f, _e332)) * _e335)));
                let _e339 = edge;
                if (_e339 > 0.5f) {
                    let _e342 = t;
                    top = _e342;
                }
            }
            continuing {
                let _e138 = i_2;
                i_2 = (_e138 + 1i);
            }
        }
        continuing {
            let _e128 = j_2;
            j_2 = (_e128 + 1i);
        }
    }
    let _e343 = col_1;
    return _e343;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
