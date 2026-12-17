// SPDX-License-Identifier: MIT
// FiveTriangles from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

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
    let _e7 = a_1;
    let _e9 = b_1;
    let _e12 = a_1;
    let _e14 = b_1;
    return ((_e7.x * _e9.y) - (_e12.y * _e14.x));
}

fn glt_tri(p_4: vec2<f32>, r: vec2<f32>, l: vec2<f32>, s: vec2<f32>, k: f32) -> f32 {
    var p_5: vec2<f32>;
    var r_1: vec2<f32>;
    var l_1: vec2<f32>;
    var s_1: vec2<f32>;
    var k_1: f32;
    var d: vec3<f32>;

    p_5 = p_4;
    r_1 = r;
    l_1 = l;
    s_1 = s;
    k_1 = k;
    let _e13 = l_1;
    let _e14 = r_1;
    let _e16 = p_5;
    let _e17 = r_1;
    let _e19 = glt_cross2_((_e13 - _e14), (_e16 - _e17));
    let _e22 = s_1;
    let _e23 = l_1;
    let _e25 = p_5;
    let _e26 = l_1;
    let _e28 = glt_cross2_((_e22 - _e23), (_e25 - _e26));
    let _e31 = r_1;
    let _e32 = s_1;
    let _e34 = p_5;
    let _e35 = s_1;
    let _e37 = glt_cross2_((_e31 - _e32), (_e34 - _e35));
    let _e39 = k_1;
    d = (vec3<f32>((_e19 * 0.5f), (_e28 * 0.4472136f), _e37) / vec3(_e39));
    let _e43 = d;
    let _e44 = l_1;
    let _e45 = r_1;
    let _e47 = s_1;
    let _e48 = r_1;
    let _e50 = glt_cross2_((_e44 - _e45), (_e47 - _e48));
    d = (_e43 * -(sign(_e50)));
    let _e54 = d;
    let _e56 = d;
    let _e58 = d;
    return max(_e54.x, max(_e56.y, _e58.z));
}

fn glt_inside(p_6: vec2<f32>, r_2: vec2<f32>, l_2: vec2<f32>, s_2: vec2<f32>) -> bool {
    var p_7: vec2<f32>;
    var r_3: vec2<f32>;
    var l_3: vec2<f32>;
    var s_3: vec2<f32>;
    var d_1: vec3<f32>;

    p_7 = p_6;
    r_3 = r_2;
    l_3 = l_2;
    s_3 = s_2;
    let _e11 = l_3;
    let _e12 = r_3;
    let _e14 = p_7;
    let _e15 = r_3;
    let _e17 = glt_cross2_((_e11 - _e12), (_e14 - _e15));
    let _e18 = s_3;
    let _e19 = l_3;
    let _e21 = p_7;
    let _e22 = l_3;
    let _e24 = glt_cross2_((_e18 - _e19), (_e21 - _e22));
    let _e25 = r_3;
    let _e26 = s_3;
    let _e28 = p_7;
    let _e29 = s_3;
    let _e31 = glt_cross2_((_e25 - _e26), (_e28 - _e29));
    let _e33 = l_3;
    let _e34 = r_3;
    let _e36 = s_3;
    let _e37 = r_3;
    let _e39 = glt_cross2_((_e33 - _e34), (_e36 - _e37));
    d_1 = (vec3<f32>(_e17, _e24, _e31) * _e39);
    let _e42 = d_1;
    let _e44 = d_1;
    let _e46 = d_1;
    return (min(_e42.x, min(_e44.y, _e46.z)) >= 0f);
}

fn glt_hash(p_8: vec2<f32>) -> f32 {
    var p_9: vec2<f32>;
    var q: vec3<f32>;

    p_9 = p_8;
    let _e5 = p_9;
    q = fract((_e5.xyx * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e14 = q;
    let _e15 = q;
    let _e16 = q;
    q = (_e14 + vec3(dot(_e15, (_e16.yzx + vec3(33.33f)))));
    let _e24 = q;
    let _e26 = q;
    let _e29 = q;
    return fract(((_e24.x + _e26.y) * _e29.z));
}

fn glt_fold(p_10: vec2<f32>) -> vec2<f32> {
    var p_11: vec2<f32>;

    p_11 = p_10;
    let _e7 = p_11;
    let _e9 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e7 - (floor((_e7 / _e9)) * _e9)))));
}

fn glt_tile(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var asp: vec2<f32>;
    var big: f32;
    var p_12: vec2<f32>;
    var ang: f32 = 0.5f;
    var r_4: vec2<f32> = vec2<f32>(-0.9f, -0.75f);
    var l_4: vec2<f32>;
    var s_4: vec2<f32>;
    var size: f32 = 2f;
    var q_1: vec2<f32> = vec2(0f);
    var id: f32 = 0f;
    var late: bool = false;
    var i: i32 = 0i;
    var f: f32;
    var h: f32;
    var H: vec2<f32>;
    var a_2: vec2<f32>;
    var b_2: vec2<f32>;
    var c: vec2<f32>;
    var off: f32;
    var lev: f32;
    var m: f32;
    var R: vec2<f32>;
    var L: vec2<f32>;
    var S: vec2<f32>;
    var child: f32;
    var m_1: f32;
    var k_2: vec2<f32>;
    var local: vec4<f32>;
    var c_1: vec4<f32>;

    uv_1 = uv;
    let _e5 = glt_ratio;
    asp = vec2<f32>(_e5, 1f);
    let _e9 = glt_ratio;
    big = max(_e9, 1f);
    let _e13 = uv_1;
    let _e17 = asp;
    let _e19 = big;
    p_12 = (((_e13 - vec2(0.5f)) * _e17) / vec2(_e19));
    let _e25 = ang;
    let _e27 = ang;
    let _e29 = ang;
    let _e32 = ang;
    let _e37 = p_12;
    p_12 = (mat2x2<f32>(vec2<f32>(cos(_e25), sin(_e27)), vec2<f32>(-(sin(_e29)), cos(_e32))) * _e37);
    let _e45 = r_4;
    l_4 = (_e45 + vec2<f32>(4f, 0f));
    let _e51 = r_4;
    s_4 = (_e51 + vec2<f32>(0f, 2f));
    loop {
        let _e68 = i;
        if !((_e68 < 8i)) {
            break;
        }
        {
            let _e75 = i;
            f = f32(_e75);
            let _e79 = r_4;
            let _e82 = l_4;
            let _e86 = s_4;
            q_1 = (((0.375f * _e79) + (0.375f * _e82)) + (0.25f * _e86));
            let _e89 = id;
            let _e90 = f;
            let _e92 = glt_hash(vec2<f32>(_e89, _e90));
            h = _e92;
            let _e94 = s_4;
            let _e95 = l_4;
            H = mix(_e94, _e95, vec2(0.2f));
            let _e101 = H;
            let _e102 = l_4;
            a_2 = (0.5f * (_e101 + _e102));
            let _e107 = H;
            let _e108 = r_4;
            b_2 = (0.5f * (_e107 + _e108));
            let _e113 = l_4;
            let _e114 = r_4;
            c = (0.5f * (_e113 + _e114));
            let _e118 = p_12;
            let _e119 = c;
            let _e120 = b_2;
            let _e121 = a_2;
            let _e122 = size;
            let _e125 = glt_tri(_e118, _e119, _e120, _e121, (_e122 * 0.4472136f));
            off = _e125;
            let _e127 = i;
            if (_e127 == 2i) {
                {
                    let _e130 = off;
                    let _e131 = size;
                    let _e135 = glt_progress;
                    let _e139 = h;
                    late = (_e130 < (_e131 * ((1.3f * smoothstep(0f, 0.16f, ((_e135 - 0.38f) - (0.12f * _e139)))) - 0.2f)));
                }
            }
            let _e149 = f;
            lev = (7f - _e149);
            let _e152 = late;
            let _e154 = i;
            if (!(_e152) && (_e154 > 1i)) {
                {
                    let _e160 = glt_progress;
                    let _e164 = lev;
                    let _e168 = h;
                    m = smoothstep(0f, 1f, ((((_e160 - 0.02f) - (0.062f * _e164)) - (0.05f * _e168)) / 0.07f));
                    let _e175 = off;
                    let _e176 = size;
                    let _e178 = m;
                    if (_e175 < (_e176 * ((1.3f * _e178) - 0.2f))) {
                        break;
                    }
                }
            }
            let _e184 = c;
            R = _e184;
            let _e186 = b_2;
            L = _e186;
            let _e188 = a_2;
            S = _e188;
            child = 4f;
            let _e192 = p_12;
            let _e193 = H;
            let _e194 = r_4;
            let _e195 = s_4;
            let _e196 = glt_inside(_e192, _e193, _e194, _e195);
            if _e196 {
                {
                    let _e197 = H;
                    R = _e197;
                    let _e198 = r_4;
                    L = _e198;
                    let _e199 = s_4;
                    S = _e199;
                    child = 0f;
                }
            } else {
                let _e201 = p_12;
                let _e202 = H;
                let _e203 = a_2;
                let _e204 = b_2;
                let _e205 = glt_inside(_e201, _e202, _e203, _e204);
                if _e205 {
                    {
                        let _e206 = H;
                        R = _e206;
                        let _e207 = a_2;
                        L = _e207;
                        let _e208 = b_2;
                        S = _e208;
                        child = 1f;
                    }
                } else {
                    let _e210 = p_12;
                    let _e211 = a_2;
                    let _e212 = l_4;
                    let _e213 = c;
                    let _e214 = glt_inside(_e210, _e211, _e212, _e213);
                    if _e214 {
                        {
                            let _e215 = a_2;
                            R = _e215;
                            let _e216 = l_4;
                            L = _e216;
                            let _e217 = c;
                            S = _e217;
                            child = 2f;
                        }
                    } else {
                        let _e219 = p_12;
                        let _e220 = b_2;
                        let _e221 = c;
                        let _e222 = r_4;
                        let _e223 = glt_inside(_e219, _e220, _e221, _e222);
                        if _e223 {
                            {
                                let _e224 = b_2;
                                R = _e224;
                                let _e225 = c;
                                L = _e225;
                                let _e226 = r_4;
                                S = _e226;
                                child = 3f;
                            }
                        }
                    }
                }
            }
            let _e228 = R;
            r_4 = _e228;
            let _e229 = L;
            l_4 = _e229;
            let _e230 = S;
            s_4 = _e230;
            let _e231 = id;
            let _e234 = child;
            id = ((_e231 * 5f) + _e234);
            let _e236 = size;
            size = (_e236 * 0.4472136f);
            let _e239 = late;
            if _e239 {
                {
                    let _e242 = glt_progress;
                    let _e246 = lev;
                    let _e250 = h;
                    m_1 = smoothstep(0f, 1f, ((((_e242 - 0.92f) + (0.062f * _e246)) - (0.05f * _e250)) / 0.08f));
                    let _e257 = s_4;
                    let _e258 = l_4;
                    let _e260 = p_12;
                    let _e261 = l_4;
                    let _e263 = glt_cross2_((_e257 - _e258), (_e260 - _e261));
                    let _e268 = size;
                    let _e270 = size;
                    let _e272 = m_1;
                    if ((abs(_e263) * 0.4472136f) > (((0.9f * _e268) * _e270) * _e272)) {
                        break;
                    }
                }
            }
        }
        continuing {
            let _e72 = i;
            i = (_e72 + 1i);
        }
    }
    let _e275 = ang;
    let _e277 = ang;
    let _e280 = ang;
    let _e282 = ang;
    let _e287 = q_1;
    q_1 = (mat2x2<f32>(vec2<f32>(cos(_e275), -(sin(_e277))), vec2<f32>(sin(_e280), cos(_e282))) * _e287);
    let _e289 = q_1;
    let _e290 = big;
    let _e292 = asp;
    let _e297 = glt_fold((((_e289 * _e290) / _e292) + vec2(0.5f)));
    k_2 = _e297;
    let _e299 = late;
    if _e299 {
        let _e300 = k_2;
        let _e301 = glt_getToColor(_e300);
        local = _e301;
    } else {
        let _e302 = k_2;
        let _e303 = glt_getFromColor(_e302);
        local = _e303;
    }
    let _e305 = local;
    c_1 = _e305;
    let _e307 = c_1;
    let _e309 = c_1;
    let _e311 = (_e307.xyz * _e309.w);
    let _e312 = c_1;
    return vec4<f32>(_e311.x, _e311.y, _e311.z, _e312.w);
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var e: vec2<f32>;
    var c_2: vec4<f32>;
    var u: f32;
    var local_1: vec4<f32>;

    uv_3 = uv_2;
    let _e7 = glt_ratio;
    e = (0.0004f * vec2<f32>((1f / _e7), 1f));
    let _e13 = uv_3;
    let _e14 = e;
    let _e20 = glt_tile((_e13 + (_e14 * vec2<f32>(0.5f, 1f))));
    let _e21 = uv_3;
    let _e22 = e;
    let _e28 = glt_tile((_e21 - (_e22 * vec2<f32>(0.5f, 1f))));
    c_2 = (_e20 + _e28);
    let _e31 = c_2;
    let _e33 = c_2;
    let _e38 = (_e31.xyz / vec3(max(_e33.w, 0.00001f)));
    let _e40 = c_2;
    c_2 = vec4<f32>(_e38.x, _e38.y, _e38.z, (0.5f * _e40.w));
    let _e49 = glt_progress;
    u = (1f - abs(((2f * _e49) - 1f)));
    let _e56 = glt_progress;
    if (_e56 < 0.5f) {
        let _e59 = uv_3;
        let _e60 = glt_getFromColor(_e59);
        local_1 = _e60;
    } else {
        let _e61 = uv_3;
        let _e62 = glt_getToColor(_e61);
        local_1 = _e62;
    }
    let _e64 = local_1;
    let _e65 = c_2;
    let _e68 = u;
    return mix(_e64, _e65, vec4(smoothstep(0f, 0.1f, _e68)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
