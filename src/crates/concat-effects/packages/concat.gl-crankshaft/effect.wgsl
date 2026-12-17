// SPDX-License-Identifier: MIT
// Crankshaft from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_slats: f32 = 6f;

const glt_depth: f32 = 0.5f;

const glt_PI: f32 = 3.1415927f;

const glt_MARGIN: f32 = 0.01f;

const glt_THROW: f32 = 0.51f;

const glt_OVER: f32 = 0.12f;

const glt_PERSP: f32 = 0.6f;

const glt_AA: f32 = 0.003f;

const glt_TIE: f32 = 0.01f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_slatCount() -> f32 {
    let _e12 = glt_ratio;
    return clamp(floor(((glt_slats * sqrt((_e12 * 0.5625f))) + 0.5f)), 2f, 16f);
}

fn glt_crankAngle(i: f32, n: f32) -> f32 {
    var i_1: f32;
    var n_1: f32;
    var c: f32;

    i_1 = i;
    n_1 = n;
    let _e16 = glt_progress;
    let _e20 = i_1;
    let _e22 = n_1;
    c = clamp(((_e16 * 1.6f) - ((0.6f * _e20) / (_e22 - 1f))), 0f, 1f);
    let _e31 = c;
    let _e33 = c;
    let _e37 = c;
    return (((glt_PI * _e31) * _e33) * (3f - (2f * _e37)));
}

fn glt_depthOf(a: f32) -> f32 {
    var a_1: f32;

    a_1 = a;
    let _e18 = a_1;
    return (0.5f * (1f - cos(_e18)));
}

fn glt_slatAt(P: vec2<f32>, fi: f32, k: f32, n_2: f32, w: f32) -> vec4<f32> {
    var P_1: vec2<f32>;
    var fi_1: f32;
    var k_1: f32;
    var n_3: f32;
    var w_1: f32;
    var a_2: f32;
    var z: f32;
    var s: f32;
    var Q: vec2<f32>;
    var d: vec2<f32>;

    P_1 = P;
    fi_1 = fi;
    k_1 = k;
    n_3 = n_2;
    w_1 = w;
    let _e22 = fi_1;
    let _e23 = n_3;
    let _e24 = glt_crankAngle(_e22, _e23);
    let _e25 = k_1;
    a_2 = (_e24 + (glt_PI * _e25));
    let _e29 = a_2;
    let _e30 = glt_depthOf(_e29);
    z = _e30;
    let _e34 = z;
    s = (1f / (1f + (glt_PERSP * _e34)));
    let _e39 = P_1;
    let _e40 = s;
    let _e44 = a_2;
    Q = ((_e39 / vec2(_e40)) - vec2<f32>(0f, (glt_THROW * sin(_e44))));
    let _e50 = Q;
    let _e51 = fi_1;
    let _e54 = w_1;
    let _e57 = glt_ratio;
    let _e67 = w_1;
    d = (abs((_e50 - vec2<f32>((((_e51 + 0.5f) * _e54) - (0.5f * _e57)), 0f))) - vec2<f32>((0.62f * _e67), 0.51f));
    let _e75 = d;
    let _e77 = d;
    let _e80 = s;
    let _e82 = z;
    let _e83 = Q;
    return vec4<f32>((max(_e75.x, _e77.y) * _e80), _e82, _e83.x, _e83.y);
}

fn glt_shadowAt(P_2: vec2<f32>, zr: f32, n_4: f32, w_2: f32) -> f32 {
    var P_3: vec2<f32>;
    var zr_1: f32;
    var n_5: f32;
    var w_3: f32;
    var sh: f32 = 0f;
    var i_2: i32 = 0i;
    var fi_2: f32;
    var k_2: i32;
    var gap: f32;
    var c_1: vec4<f32>;

    P_3 = P_2;
    zr_1 = zr;
    n_5 = n_4;
    w_3 = w_2;
    loop {
        let _e24 = i_2;
        if !((_e24 < 16i)) {
            break;
        }
        {
            let _e31 = i_2;
            fi_2 = f32(_e31);
            let _e34 = fi_2;
            let _e35 = n_5;
            if (_e34 >= _e35) {
                break;
            }
            k_2 = 0i;
            loop {
                let _e39 = k_2;
                if !((_e39 < 2i)) {
                    break;
                }
                {
                    let _e46 = zr_1;
                    let _e47 = fi_2;
                    let _e48 = n_5;
                    let _e49 = glt_crankAngle(_e47, _e48);
                    let _e50 = k_2;
                    let _e54 = glt_depthOf((_e49 + (glt_PI * f32(_e50))));
                    gap = (_e46 - _e54);
                    let _e57 = gap;
                    if (_e57 < 0.001f) {
                        continue;
                    }
                    let _e60 = P_3;
                    let _e65 = gap;
                    let _e68 = fi_2;
                    let _e69 = k_2;
                    let _e71 = n_5;
                    let _e72 = w_3;
                    let _e73 = glt_slatAt((_e60 - (vec2<f32>(0.04f, -0.07f) * _e65)), _e68, f32(_e69), _e71, _e72);
                    c_1 = _e73;
                    let _e75 = sh;
                    let _e81 = gap;
                    let _e84 = c_1;
                    let _e88 = gap;
                    sh = max(_e75, ((1f - smoothstep(-0.01f, (0.02f + (0.08f * _e81)), _e84.x)) * min((_e88 / 0.5f), 1f)));
                }
                continuing {
                    let _e43 = k_2;
                    k_2 = (_e43 + 1i);
                }
            }
        }
        continuing {
            let _e28 = i_2;
            i_2 = (_e28 + 1i);
        }
    }
    let _e97 = sh;
    return _e97;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var P_4: vec2<f32>;
    var n_6: f32;
    var w_4: f32;
    var c1_: vec4<f32> = vec4(0f);
    var c2_: vec4<f32> = vec4(0f);
    var z1_: f32 = 1000f;
    var z2_: f32 = 1000f;
    var a1_: f32 = 0f;
    var a2_: f32 = 0f;
    var i_3: i32 = 0i;
    var fi_3: f32;
    var k_3: i32;
    var sl: vec4<f32>;
    var cov: f32;
    var z_1: f32;
    var q: vec2<f32>;
    var local: vec4<f32>;
    var col: vec4<f32>;
    var dz: f32;
    var m: f32;
    var local_1: vec4<f32>;
    var front: vec4<f32>;
    var bg: vec4<f32>;

    uv_1 = uv;
    let _e14 = uv_1;
    let _e18 = glt_ratio;
    P_4 = ((_e14 - vec2(0.5f)) * vec2<f32>(_e18, 1f));
    let _e23 = glt_slatCount();
    n_6 = _e23;
    let _e25 = glt_ratio;
    let _e26 = n_6;
    w_4 = (_e25 / _e26);
    loop {
        let _e45 = i_3;
        if !((_e45 < 16i)) {
            break;
        }
        {
            let _e52 = i_3;
            fi_3 = f32(_e52);
            let _e55 = fi_3;
            let _e56 = n_6;
            if (_e55 >= _e56) {
                break;
            }
            k_3 = 0i;
            loop {
                let _e60 = k_3;
                if !((_e60 < 2i)) {
                    break;
                }
                {
                    let _e67 = P_4;
                    let _e68 = fi_3;
                    let _e69 = k_3;
                    let _e71 = n_6;
                    let _e72 = w_4;
                    let _e73 = glt_slatAt(_e67, _e68, f32(_e69), _e71, _e72);
                    sl = _e73;
                    let _e76 = sl;
                    cov = clamp((0.5f - (_e76.x / glt_AA)), 0f, 1f);
                    let _e84 = cov;
                    if (_e84 <= 0f) {
                        continue;
                    }
                    let _e87 = sl;
                    z_1 = _e87.y;
                    let _e92 = sl;
                    let _e94 = glt_ratio;
                    q = (vec2(1f) - abs((vec2(1f) - abs(((_e92.zw / vec2<f32>(_e94, 1f)) + vec2(0.5f))))));
                    let _e108 = k_3;
                    if (_e108 == 0i) {
                        let _e111 = q;
                        let _e112 = glt_getFromColor(_e111);
                        local = _e112;
                    } else {
                        let _e113 = q;
                        let _e114 = glt_getToColor(_e113);
                        local = _e114;
                    }
                    let _e116 = local;
                    col = _e116;
                    let _e118 = col;
                    let _e120 = col;
                    let _e124 = z_1;
                    let _e137 = sl;
                    let _e143 = fi_3;
                    let _e144 = n_6;
                    let _e145 = glt_crankAngle(_e143, _e144);
                    let _e149 = (_e120.xyz * ((1f - ((0.45f * _e124) / 1f)) - ((0.25f * (1f - smoothstep(0f, 0.01f, -(_e137.x)))) * sin(_e145))));
                    col.x = _e149.x;
                    col.y = _e149.y;
                    col.z = _e149.z;
                    let _e156 = z_1;
                    let _e157 = z1_;
                    dz = (_e156 - _e157);
                    let _e160 = dz;
                    if (abs(_e160) < glt_TIE) {
                        {
                            let _e163 = dz;
                            m = (abs(_e163) / glt_TIE);
                            let _e167 = dz;
                            if (_e167 < 0f) {
                                let _e170 = c1_;
                                let _e171 = col;
                                let _e172 = cov;
                                local_1 = mix(_e170, _e171, vec4(_e172));
                            } else {
                                let _e175 = col;
                                let _e176 = c1_;
                                let _e177 = a1_;
                                local_1 = mix(_e175, _e176, vec4(_e177));
                            }
                            let _e181 = local_1;
                            front = _e181;
                            let _e183 = c1_;
                            let _e184 = col;
                            let _e185 = cov;
                            let _e186 = a1_;
                            let _e187 = cov;
                            let _e194 = front;
                            let _e195 = m;
                            c1_ = mix(mix(_e183, _e184, vec4((_e185 / max((_e186 + _e187), 0.0001f)))), _e194, vec4(_e195));
                            let _e198 = a1_;
                            let _e199 = cov;
                            let _e203 = a1_;
                            let _e204 = cov;
                            let _e206 = a1_;
                            let _e207 = cov;
                            let _e210 = m;
                            a1_ = mix(min((_e198 + _e199), 1f), ((_e203 + _e204) - (_e206 * _e207)), _e210);
                            let _e212 = z1_;
                            let _e213 = z_1;
                            z1_ = min(_e212, _e213);
                        }
                    } else {
                        let _e215 = z_1;
                        let _e216 = z1_;
                        if (_e215 < _e216) {
                            {
                                let _e218 = z1_;
                                z2_ = _e218;
                                let _e219 = c1_;
                                c2_ = _e219;
                                let _e220 = a1_;
                                a2_ = _e220;
                                let _e221 = z_1;
                                z1_ = _e221;
                                let _e222 = col;
                                c1_ = _e222;
                                let _e223 = cov;
                                a1_ = _e223;
                            }
                        } else {
                            let _e224 = z_1;
                            let _e225 = z2_;
                            if (abs((_e224 - _e225)) < 0.0001f) {
                                {
                                    let _e230 = c2_;
                                    let _e231 = col;
                                    let _e232 = cov;
                                    let _e233 = a2_;
                                    let _e234 = cov;
                                    c2_ = mix(_e230, _e231, vec4((_e232 / max((_e233 + _e234), 0.0001f))));
                                    let _e241 = a2_;
                                    let _e242 = cov;
                                    a2_ = min((_e241 + _e242), 1f);
                                }
                            } else {
                                let _e246 = z_1;
                                let _e247 = z2_;
                                if (_e246 < _e247) {
                                    {
                                        let _e249 = z_1;
                                        z2_ = _e249;
                                        let _e250 = col;
                                        c2_ = _e250;
                                        let _e251 = cov;
                                        a2_ = _e251;
                                    }
                                }
                            }
                        }
                    }
                }
                continuing {
                    let _e64 = k_3;
                    k_3 = (_e64 + 1i);
                }
            }
        }
        continuing {
            let _e49 = i_3;
            i_3 = (_e49 + 1i);
        }
    }
    let _e252 = uv_1;
    let _e253 = glt_getToColor(_e252);
    bg = _e253;
    let _e255 = bg;
    let _e257 = bg;
    let _e260 = (_e257.xyz * 0.3f);
    bg.x = _e260.x;
    bg.y = _e260.y;
    bg.z = _e260.z;
    let _e267 = a2_;
    let _e270 = a1_;
    if ((_e267 > 0f) && (_e270 < 1f)) {
        let _e274 = c2_;
        let _e276 = c2_;
        let _e280 = P_4;
        let _e281 = z2_;
        let _e282 = n_6;
        let _e283 = w_4;
        let _e284 = glt_shadowAt(_e280, _e281, _e282, _e283);
        let _e287 = (_e276.xyz * (1f - (0.6f * _e284)));
        c2_.x = _e287.x;
        c2_.y = _e287.y;
        c2_.z = _e287.z;
    }
    let _e294 = a1_;
    if (_e294 > 0f) {
        let _e297 = c1_;
        let _e299 = c1_;
        let _e303 = P_4;
        let _e304 = z1_;
        let _e305 = n_6;
        let _e306 = w_4;
        let _e307 = glt_shadowAt(_e303, _e304, _e305, _e306);
        let _e310 = (_e299.xyz * (1f - (0.6f * _e307)));
        c1_.x = _e310.x;
        c1_.y = _e310.y;
        c1_.z = _e310.z;
    }
    let _e317 = bg;
    let _e318 = c2_;
    let _e319 = a2_;
    let _e322 = c1_;
    let _e323 = a1_;
    return mix(mix(_e317, _e318, vec4(_e319)), _e322, vec4(_e323));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
