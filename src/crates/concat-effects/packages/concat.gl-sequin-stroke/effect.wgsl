// SPDX-License-Identifier: MIT
// SequinStroke from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_rows: f32 = 16f;

const glt_sparkle: f32 = 1f;

const glt_PI: f32 = 3.1415927f;

const glt_PASSES: f32 = 3f;

const glt_FLIP: f32 = 0.16f;

const glt_PITCH: f32 = 1.25f;

const glt_R: f32 = 0.75f;

const glt_L: vec3<f32> = vec3<f32>(-0.4504f, 0.6006f, 0.6606f);

const glt_HALF: vec3<f32> = vec3<f32>(-0.2472f, 0.3295f, 0.9112f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash12_(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e14 = p_5;
    p3_ = fract((vec3<f32>(_e14.xyx) * 0.1031f));
    let _e21 = p3_;
    let _e22 = p3_;
    let _e23 = p3_;
    p3_ = (_e21 + vec3(dot(_e22, (_e23.yzx + vec3(33.33f)))));
    let _e31 = p3_;
    let _e33 = p3_;
    let _e36 = p3_;
    return fract(((_e31.x + _e33.y) * _e36.z));
}

fn glt_ease(t: f32) -> f32 {
    var t_1: f32;

    t_1 = t;
    let _e14 = t_1;
    t_1 = clamp(_e14, 0f, 1f);
    let _e18 = t_1;
    let _e19 = t_1;
    let _e23 = t_1;
    return ((_e18 * _e19) * (3f - (2f * _e23)));
}

fn glt_laneDist(c: vec2<f32>, k: f32) -> f32 {
    var c_1: vec2<f32>;
    var k_1: f32;

    c_1 = c;
    k_1 = k;
    let _e16 = c_1;
    let _e20 = k_1;
    let _e27 = c_1;
    let _e31 = k_1;
    return (abs((((_e16.y - 1f) + ((_e20 + 0.5f) / glt_PASSES)) - (0.03f * sin(((6f * _e27.x) + (2f * _e31)))))) * glt_PASSES);
}

fn glt_turnAt(c_2: vec2<f32>, jitter: f32) -> f32 {
    var c_3: vec2<f32>;
    var jitter_1: f32;
    var own: f32 = 0f;
    var best: f32 = 1000f;
    var i: i32 = 0i;
    var m: f32;
    var a: f32 = 0f;
    var i_1: i32 = 0i;
    var k_2: f32;
    var local: f32;
    var d: f32;
    var local_1: f32;
    var along: f32;
    var m_1: f32;
    var t_2: f32;
    var f: f32;

    c_3 = c_2;
    jitter_1 = jitter;
    loop {
        let _e22 = i;
        if !((_e22 < 3i)) {
            break;
        }
        {
            let _e29 = c_3;
            let _e30 = i;
            let _e32 = glt_laneDist(_e29, f32(_e30));
            m = _e32;
            let _e34 = m;
            let _e35 = best;
            if (_e34 < _e35) {
                {
                    let _e37 = m;
                    best = _e37;
                    let _e38 = i;
                    own = f32(_e38);
                }
            }
        }
        continuing {
            let _e26 = i;
            i = (_e26 + 1i);
        }
    }
    loop {
        let _e44 = i_1;
        if !((_e44 < 3i)) {
            break;
        }
        {
            let _e51 = i_1;
            k_2 = f32(_e51);
            let _e54 = k_2;
            if ((_e54 - (floor((_e54 / 2f)) * 2f)) < 0.5f) {
                local = 1f;
            } else {
                local = -1f;
            }
            let _e66 = local;
            d = _e66;
            let _e68 = d;
            if (_e68 > 0f) {
                let _e71 = c_3;
                let _e73 = glt_ratio;
                local_1 = (_e71.x / _e73);
            } else {
                let _e76 = c_3;
                let _e78 = glt_ratio;
                local_1 = (1f - (_e76.x / _e78));
            }
            let _e82 = local_1;
            along = _e82;
            let _e84 = c_3;
            let _e85 = k_2;
            let _e86 = glt_laneDist(_e84, _e85);
            m_1 = _e86;
            let _e89 = k_2;
            let _e90 = along;
            let _e94 = m_1;
            let _e96 = m_1;
            let _e102 = jitter_1;
            t_2 = ((0.06f + ((((_e89 + _e90) / glt_PASSES) + ((0.05f * _e94) * _e96)) * 0.62f)) + _e102);
            let _e105 = glt_progress;
            let _e106 = t_2;
            f = ((_e105 - _e106) / glt_FLIP);
            let _e110 = k_2;
            let _e111 = own;
            if (_e110 == _e111) {
                let _e113 = a;
                let _e114 = d;
                let _e116 = f;
                let _e117 = glt_ease(_e116);
                a = (_e113 + ((_e114 * glt_PI) * _e117));
            } else {
                let _e120 = a;
                let _e121 = d;
                let _e126 = m_1;
                let _e135 = f;
                a = (_e120 + (((_e121 * 0.8f) * clamp((1f - (2.5f * (_e126 - 0.5f))), 0f, 1f)) * sin((glt_PI * clamp((_e135 * 0.8f), 0f, 1f)))));
            }
        }
        continuing {
            let _e48 = i_1;
            i_1 = (_e48 + 1i);
        }
    }
    let _e145 = a;
    return _e145;
}

fn glt_centerOf(id: vec2<f32>) -> vec2<f32> {
    var id_1: vec2<f32>;

    id_1 = id;
    let _e14 = id_1;
    let _e19 = id_1;
    let _e29 = id_1;
    return vec2<f32>((((_e14.x + 0.5f) + (0.5f * (_e19.y - (floor((_e19.y / 2f)) * 2f)))) * glt_PITCH), (_e29.y + 0.5f));
}

fn glt_angleOf(id_2: vec2<f32>) -> f32 {
    var id_3: vec2<f32>;

    id_3 = id_2;
    let _e14 = id_3;
    let _e15 = glt_centerOf(_e14);
    let _e20 = id_3;
    let _e21 = glt_hash12_(_e20);
    let _e23 = glt_turnAt((_e15 / vec2(16f)), (0.02f * _e21));
    return _e23;
}

fn glt_poseOf(p_6: vec2<f32>, id_4: vec2<f32>, a_1: f32) -> vec2<f32> {
    var p_7: vec2<f32>;
    var id_5: vec2<f32>;
    var a_2: f32;
    var sa: f32;
    var s: vec2<f32>;

    p_7 = p_6;
    id_5 = id_4;
    a_2 = a_1;
    let _e18 = a_2;
    sa = sin(_e18);
    let _e21 = p_7;
    let _e22 = id_5;
    let _e23 = glt_centerOf(_e22);
    let _e26 = sa;
    s = ((_e21 - _e23) - vec2<f32>((0.25f * _e26), 0f));
    let _e32 = s;
    let _e34 = a_2;
    let _e40 = s;
    let _e45 = sa;
    return (vec2<f32>((_e32.x / max(abs(cos(_e34)), 0.02f)), _e40.y) / vec2((1f + (0.25f * abs(_e45)))));
}

fn glt_depthOf(id_6: vec2<f32>, a_3: f32) -> f32 {
    var id_7: vec2<f32>;
    var a_4: f32;

    id_7 = id_6;
    a_4 = a_3;
    let _e17 = a_4;
    let _e22 = id_7;
    return ((2f * abs(sin(_e17))) + (0.01f * _e22.y));
}

fn glt_shadeSequin(uv: vec2<f32>, p_8: vec2<f32>, id_8: vec2<f32>, a_5: f32, e: f32) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_9: vec2<f32>;
    var id_9: vec2<f32>;
    var a_6: f32;
    var e_1: f32;
    var q: vec2<f32>;
    var ca: f32;
    var sa_1: f32;
    var back: bool;
    var src: vec2<f32>;
    var local_2: vec4<f32>;
    var col: vec4<f32>;
    var local_3: f32;
    var face: f32;
    var nrm: vec3<f32>;
    var dif: f32;
    var spec: f32;
    var c_4: vec3<f32>;

    uv_1 = uv;
    p_9 = p_8;
    id_9 = id_8;
    a_6 = a_5;
    e_1 = e;
    let _e22 = p_9;
    let _e23 = id_9;
    let _e24 = a_6;
    let _e25 = glt_poseOf(_e22, _e23, _e24);
    q = _e25;
    let _e27 = a_6;
    ca = cos(_e27);
    let _e30 = a_6;
    sa_1 = sin(_e30);
    let _e33 = ca;
    back = (_e33 < 0f);
    let _e37 = uv_1;
    let _e38 = e_1;
    let _e39 = q;
    let _e40 = p_9;
    let _e41 = id_9;
    let _e42 = glt_centerOf(_e41);
    let _e49 = glt_ratio;
    src = (_e37 + (((_e38 * (_e39 - (_e40 - _e42))) / vec2(16f)) / vec2<f32>(_e49, 1f)));
    let _e57 = src;
    src = (vec2(1f) - abs((vec2(1f) - abs(_e57))));
    let _e64 = back;
    if _e64 {
        let _e65 = src;
        let _e66 = glt_getToColor(_e65);
        local_2 = _e66;
    } else {
        let _e67 = src;
        let _e68 = glt_getFromColor(_e67);
        local_2 = _e68;
    }
    let _e70 = local_2;
    col = _e70;
    let _e72 = back;
    if _e72 {
        local_3 = -1f;
    } else {
        local_3 = 1f;
    }
    let _e77 = local_3;
    face = _e77;
    let _e79 = face;
    let _e80 = sa_1;
    let _e83 = q;
    let _e88 = q;
    let _e91 = ca;
    nrm = normalize(vec3<f32>(((_e79 * _e80) + (0.45f * _e83.x)), (0.45f * _e88.y), abs(_e91)));
    let _e98 = nrm;
    let _e105 = q;
    dif = ((0.85f + (0.3f * dot(_e98, glt_L))) - (0.25f * smoothstep(0.75f, 1f, (length(_e105) / glt_R))));
    let _e112 = nrm;
    let _e119 = sa_1;
    spec = (pow(max(dot(_e112, glt_HALF), 0f), 40f) + (0.6f * pow(abs(_e119), 6f)));
    let _e126 = col;
    let _e129 = dif;
    let _e130 = e_1;
    let _e133 = e_1;
    let _e135 = spec;
    c_4 = ((_e126.xyz * mix(1f, _e129, _e130)) + ((((glt_sparkle * _e133) * _e135) * vec3<f32>(1f, 0.96f, 0.88f)) * 0.7f));
    let _e146 = c_4;
    let _e147 = col;
    return vec4<f32>(_e146.x, _e146.y, _e146.z, _e147.w);
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var e_2: f32;
    var p_10: vec2<f32>;
    var aaw: f32 = 0.06153846f;
    var j0_: f32;
    var z1_: f32 = -1000f;
    var z2_: f32 = -1000f;
    var a1_: f32 = 0f;
    var a2_: f32 = 0f;
    var ang1_: f32 = 0f;
    var ang2_: f32 = 0f;
    var id1_: vec2<f32> = vec2(0f);
    var id2_: vec2<f32> = vec2(0f);
    var near: f32 = 1000f;
    var aHome: f32 = 0f;
    var dj: i32 = -1i;
    var j: f32;
    var i0_: f32;
    var di: i32;
    var id_10: vec2<f32>;
    var a_7: f32;
    var dc: f32;
    var q_1: vec2<f32>;
    var r: f32;
    var squash: f32;
    var cov: f32;
    var z: f32;
    var sh1_: f32 = 0f;
    var sh2_: f32 = 0f;
    var dj_1: i32 = -1i;
    var j_1: f32;
    var i0_1: f32;
    var di_1: i32;
    var id_11: vec2<f32>;
    var a_8: f32;
    var z_1: f32;
    var l: i32;
    var local_4: f32;
    var zl: f32;
    var gap: f32;
    var q_2: vec2<f32>;
    var s_1: f32;
    var local_5: vec4<f32>;
    var under: vec4<f32>;
    var c_5: vec4<f32>;
    var c2_: vec4<f32>;
    var c1_: vec4<f32>;

    uv_3 = uv_2;
    let _e14 = glt_progress;
    let _e17 = glt_ease((_e14 / 0.08f));
    let _e19 = glt_progress;
    let _e23 = glt_ease(((1f - _e19) / 0.08f));
    e_2 = (_e17 * _e23);
    let _e26 = uv_3;
    let _e27 = glt_ratio;
    p_10 = ((_e26 * vec2<f32>(_e27, 1f)) * glt_rows);
    let _e37 = p_10;
    j0_ = floor(_e37.y);
    loop {
        let _e68 = dj;
        if !((_e68 <= 1i)) {
            break;
        }
        {
            let _e75 = j0_;
            let _e76 = dj;
            j = (_e75 + f32(_e76));
            let _e80 = p_10;
            let _e84 = j;
            i0_ = floor(((_e80.x / glt_PITCH) - (0.5f * (_e84 - (floor((_e84 / 2f)) * 2f)))));
            di = -1i;
            loop {
                let _e97 = di;
                if !((_e97 <= 1i)) {
                    break;
                }
                {
                    let _e104 = i0_;
                    let _e105 = di;
                    let _e108 = j;
                    id_10 = vec2<f32>((_e104 + f32(_e105)), _e108);
                    let _e111 = id_10;
                    let _e112 = glt_angleOf(_e111);
                    a_7 = _e112;
                    let _e114 = p_10;
                    let _e115 = id_10;
                    let _e116 = glt_centerOf(_e115);
                    dc = length((_e114 - _e116));
                    let _e120 = dc;
                    let _e121 = near;
                    if (_e120 < _e121) {
                        {
                            let _e123 = dc;
                            near = _e123;
                            let _e124 = a_7;
                            aHome = _e124;
                        }
                    }
                    let _e125 = p_10;
                    let _e126 = id_10;
                    let _e127 = a_7;
                    let _e128 = glt_poseOf(_e125, _e126, _e127);
                    q_1 = _e128;
                    let _e130 = q_1;
                    r = length(_e130);
                    let _e134 = a_7;
                    let _e139 = q_1;
                    let _e141 = q_1;
                    let _e144 = r;
                    let _e145 = r;
                    squash = mix(1f, max(abs(cos(_e134)), 0.02f), ((_e139.x * _e141.x) / max((_e144 * _e145), 0.000001f)));
                    let _e152 = r;
                    let _e156 = a_7;
                    let _e162 = squash;
                    let _e164 = aaw;
                    cov = clamp((((((glt_R - _e152) * (1f + (0.25f * abs(sin(_e156))))) * _e162) / _e164) + 0.5f), 0f, 1f);
                    let _e172 = cov;
                    if (_e172 <= 0f) {
                        continue;
                    }
                    let _e175 = id_10;
                    let _e176 = a_7;
                    let _e177 = glt_depthOf(_e175, _e176);
                    z = _e177;
                    let _e179 = z;
                    let _e180 = z1_;
                    if (_e179 > _e180) {
                        {
                            let _e182 = z1_;
                            z2_ = _e182;
                            let _e183 = a1_;
                            a2_ = _e183;
                            let _e184 = id1_;
                            id2_ = _e184;
                            let _e185 = ang1_;
                            ang2_ = _e185;
                            let _e186 = z;
                            z1_ = _e186;
                            let _e187 = cov;
                            a1_ = _e187;
                            let _e188 = id_10;
                            id1_ = _e188;
                            let _e189 = a_7;
                            ang1_ = _e189;
                        }
                    } else {
                        let _e190 = z;
                        let _e191 = z2_;
                        if (_e190 > _e191) {
                            {
                                let _e193 = z;
                                z2_ = _e193;
                                let _e194 = cov;
                                a2_ = _e194;
                                let _e195 = id_10;
                                id2_ = _e195;
                                let _e196 = a_7;
                                ang2_ = _e196;
                            }
                        }
                    }
                }
                continuing {
                    let _e101 = di;
                    di = (_e101 + 1i);
                }
            }
        }
        continuing {
            let _e72 = dj;
            dj = (_e72 + 1i);
        }
    }
    loop {
        let _e204 = dj_1;
        if !((_e204 <= 1i)) {
            break;
        }
        {
            let _e211 = j0_;
            let _e212 = dj_1;
            j_1 = (_e211 + f32(_e212));
            let _e216 = p_10;
            let _e220 = j_1;
            i0_1 = floor(((_e216.x / glt_PITCH) - (0.5f * (_e220 - (floor((_e220 / 2f)) * 2f)))));
            di_1 = -1i;
            loop {
                let _e233 = di_1;
                if !((_e233 <= 1i)) {
                    break;
                }
                {
                    let _e240 = i0_1;
                    let _e241 = di_1;
                    let _e244 = j_1;
                    id_11 = vec2<f32>((_e240 + f32(_e241)), _e244);
                    let _e247 = id_11;
                    let _e248 = glt_angleOf(_e247);
                    a_8 = _e248;
                    let _e250 = id_11;
                    let _e251 = a_8;
                    let _e252 = glt_depthOf(_e250, _e251);
                    z_1 = _e252;
                    l = 0i;
                    loop {
                        let _e256 = l;
                        if !((_e256 < 2i)) {
                            break;
                        }
                        {
                            let _e263 = l;
                            if (_e263 == 0i) {
                                let _e266 = z1_;
                                local_4 = _e266;
                            } else {
                                let _e267 = z2_;
                                local_4 = _e267;
                            }
                            let _e269 = local_4;
                            zl = _e269;
                            let _e271 = z_1;
                            let _e272 = zl;
                            gap = (_e271 - _e272);
                            let _e275 = zl;
                            let _e279 = gap;
                            if ((_e275 < -100f) || (_e279 <= 0.0001f)) {
                                continue;
                            }
                            let _e283 = p_10;
                            let _e290 = gap;
                            let _e295 = id_11;
                            let _e296 = a_8;
                            let _e297 = glt_poseOf((_e283 - (vec2<f32>(0.08f, -0.1f) * (1f + (2.5f * _e290)))), _e295, _e296);
                            q_2 = _e297;
                            let _e307 = gap;
                            let _e310 = q_2;
                            s_1 = (1f - smoothstep(0.65f, (0.87f + (0.1f * _e307)), length(_e310)));
                            let _e315 = l;
                            if (_e315 == 0i) {
                                let _e318 = sh1_;
                                let _e319 = s_1;
                                sh1_ = max(_e318, _e319);
                            } else {
                                let _e321 = sh2_;
                                let _e322 = s_1;
                                sh2_ = max(_e321, _e322);
                            }
                        }
                        continuing {
                            let _e260 = l;
                            l = (_e260 + 1i);
                        }
                    }
                }
                continuing {
                    let _e237 = di_1;
                    di_1 = (_e237 + 1i);
                }
            }
        }
        continuing {
            let _e208 = dj_1;
            dj_1 = (_e208 + 1i);
        }
    }
    let _e324 = aHome;
    if (abs(_e324) > 1.5707964f) {
        let _e330 = uv_3;
        let _e331 = glt_getToColor(_e330);
        local_5 = _e331;
    } else {
        let _e332 = uv_3;
        let _e333 = glt_getFromColor(_e332);
        local_5 = _e333;
    }
    let _e335 = local_5;
    under = _e335;
    let _e337 = under;
    let _e339 = under;
    let _e343 = e_2;
    let _e346 = (_e339.xyz * (1f - (0.45f * _e343)));
    under.x = _e346.x;
    under.y = _e346.y;
    under.z = _e346.z;
    let _e353 = under;
    c_5 = _e353;
    let _e355 = a2_;
    if (_e355 > 0f) {
        {
            let _e358 = uv_3;
            let _e359 = p_10;
            let _e360 = id2_;
            let _e361 = ang2_;
            let _e362 = e_2;
            let _e363 = glt_shadeSequin(_e358, _e359, _e360, _e361, _e362);
            c2_ = _e363;
            let _e365 = c2_;
            let _e367 = c2_;
            let _e371 = e_2;
            let _e373 = sh2_;
            let _e376 = (_e367.xyz * (1f - ((0.4f * _e371) * _e373)));
            c2_.x = _e376.x;
            c2_.y = _e376.y;
            c2_.z = _e376.z;
            let _e383 = c_5;
            let _e384 = c2_;
            let _e385 = a2_;
            c_5 = mix(_e383, _e384, vec4(_e385));
        }
    }
    let _e388 = a1_;
    if (_e388 > 0f) {
        {
            let _e391 = uv_3;
            let _e392 = p_10;
            let _e393 = id1_;
            let _e394 = ang1_;
            let _e395 = e_2;
            let _e396 = glt_shadeSequin(_e391, _e392, _e393, _e394, _e395);
            c1_ = _e396;
            let _e398 = c1_;
            let _e400 = c1_;
            let _e404 = e_2;
            let _e406 = sh1_;
            let _e409 = (_e400.xyz * (1f - ((0.4f * _e404) * _e406)));
            c1_.x = _e409.x;
            c1_.y = _e409.y;
            c1_.z = _e409.z;
            let _e416 = c_5;
            let _e417 = c1_;
            let _e418 = a1_;
            c_5 = mix(_e416, _e417, vec4(_e418));
        }
    }
    let _e421 = c_5;
    return _e421;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
