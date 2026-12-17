// SPDX-License-Identifier: MIT
// GlitterDissolve from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_tiles: f32 = 20f;

const glt_hexagons: bool = false;

const glt_sparkle: f32 = 1f;

const glt_glint: vec3<f32> = vec3<f32>(1f, 0.97f, 0.9f);

const glt_seed: f32 = 0f;

const glt_backColor: vec4<f32> = vec4<f32>(0.04f, 0.04f, 0.05f, 1f);

const glt_FLIP: f32 = 0.28f;

const glt_LIFT: f32 = 0.3f;

const glt_EDGE: f32 = 0.04f;

const glt_SHIFT: vec2<f32> = vec2<f32>(0.37f, 0.21f);

const glt_PI: f32 = 3.1415927f;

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
    let _e16 = p_5;
    p3_ = fract((vec3<f32>(_e16.xyx) * 0.1031f));
    let _e23 = p3_;
    let _e24 = p3_;
    let _e25 = p3_;
    p3_ = (_e23 + vec3(dot(_e24, (_e25.yzx + vec3(33.33f)))));
    let _e33 = p3_;
    let _e35 = p3_;
    let _e38 = p3_;
    return fract(((_e33.x + _e35.y) * _e38.z));
}

fn glt_mirrored(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;
    var m: vec2<f32>;

    v_1 = v;
    let _e16 = v_1;
    let _e18 = vec2(2f);
    m = (_e16 - (floor((_e16 / _e18)) * _e18));
    let _e24 = m;
    let _e26 = m;
    let _e30 = m;
    return mix(_e24, (vec2(2f) - _e26), step(vec2(1f), _e30));
}

fn glt_flipOf(id: vec2<f32>) -> f32 {
    var id_1: vec2<f32>;
    var t: f32;

    id_1 = id;
    let _e16 = glt_progress;
    let _e17 = id_1;
    let _e18 = glt_hash12_(_e17);
    t = clamp(((_e16 - (_e18 * 0.72f)) / glt_FLIP), 0f, 1f);
    let _e29 = t;
    let _e30 = t;
    let _e34 = t;
    return ((_e29 * _e30) * (3f - (2f * _e34)));
}

fn glt_axisOf(id_2: vec2<f32>) -> vec2<f32> {
    var id_3: vec2<f32>;
    var a: f32;

    id_3 = id_2;
    let _e19 = id_3;
    let _e23 = glt_hash12_((_e19 + vec2(41.7f)));
    a = (6.2831855f * _e23);
    let _e26 = a;
    let _e28 = a;
    return vec2<f32>(cos(_e26), sin(_e28));
}

fn glt_unproject(s: vec2<f32>, n: vec2<f32>, f: f32) -> vec2<f32> {
    var s_1: vec2<f32>;
    var n_1: vec2<f32>;
    var f_1: f32;
    var c: f32;
    var along: f32;

    s_1 = s;
    n_1 = n;
    f_1 = f;
    let _e20 = f_1;
    c = abs(cos((glt_PI * _e20)));
    let _e25 = s_1;
    let _e26 = n_1;
    along = dot(_e25, _e26);
    let _e29 = s_1;
    let _e30 = n_1;
    let _e31 = along;
    let _e32 = c;
    let _e36 = along;
    let _e41 = f_1;
    return ((_e29 + (_e30 * ((_e31 / max(_e32, 0.0001f)) - _e36))) / vec2((1f + (glt_LIFT * sin((glt_PI * _e41))))));
}

fn glt_shape(v_2: vec2<f32>) -> f32 {
    var v_3: vec2<f32>;
    var local: f32;

    v_3 = v_2;
    let _e16 = v_3;
    v_3 = abs(_e16);
    if glt_hexagons {
        let _e18 = v_3;
        let _e20 = v_3;
        local = max(_e18.y, dot(_e20, vec2<f32>(0.8660254f, 0.5f)));
    } else {
        let _e26 = v_3;
        let _e28 = v_3;
        local = (_e26.x + _e28.y);
    }
    let _e32 = local;
    return _e32;
}

fn glt_idOf(center: vec2<f32>) -> vec2<f32> {
    var center_1: vec2<f32>;
    var local_1: vec2<f32>;
    var grid: vec2<f32>;

    center_1 = center;
    if glt_hexagons {
        local_1 = vec2<f32>(1.1547005f, 2f);
    } else {
        local_1 = vec2(2f);
    }
    let _e22 = local_1;
    grid = _e22;
    let _e24 = center_1;
    let _e25 = grid;
    return ((floor(((_e24 * _e25) + vec2(0.5f))) + vec2<f32>(0f, 0f)) + vec2(3f));
}

fn glt_coverOf(p_6: vec2<f32>, center_2: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var center_3: vec2<f32>;
    var id_4: vec2<f32>;
    var f_2: f32;
    var z: f32;
    var onScreen: f32;
    var edge: f32;

    p_7 = p_6;
    center_3 = center_2;
    let _e18 = center_3;
    let _e19 = glt_idOf(_e18);
    id_4 = _e19;
    let _e21 = id_4;
    let _e22 = glt_flipOf(_e21);
    f_2 = _e22;
    let _e24 = f_2;
    let _e27 = f_2;
    if ((_e24 <= 0f) || (_e27 >= 1f)) {
        return 0f;
    }
    let _e32 = f_2;
    z = sin((glt_PI * _e32));
    let _e37 = z;
    let _e40 = f_2;
    onScreen = ((1f + (glt_LIFT * _e37)) * max(abs(cos((glt_PI * _e40))), 0.15f));
    let _e50 = z;
    edge = ((glt_EDGE * min(1f, (4f * _e50))) + 0.0001f);
    let _e58 = p_7;
    let _e59 = center_3;
    let _e61 = id_4;
    let _e62 = glt_axisOf(_e61);
    let _e63 = f_2;
    let _e64 = glt_unproject((_e58 - _e59), _e62, _e63);
    let _e65 = glt_shape(_e64);
    let _e67 = onScreen;
    let _e69 = edge;
    return clamp((((0.5f - _e65) * _e67) / _e69), 0f, 1f);
}

fn glt_tileColor(p_8: vec2<f32>, center_4: vec2<f32>) -> vec4<f32> {
    var p_9: vec2<f32>;
    var center_5: vec2<f32>;
    var id_5: vec2<f32>;
    var f_3: f32;
    var n_2: vec2<f32>;
    var c_1: f32;
    var z_1: f32;
    var s0_: vec2<f32>;
    var suv: vec2<f32>;
    var local_2: vec4<f32>;
    var col: vec4<f32>;
    var local_3: f32;
    var nrm: vec3<f32>;
    var L: vec3<f32> = vec3<f32>(-0.26832816f, 0.3577709f, 0.8944272f);
    var shade: f32;
    var H: vec3<f32> = vec3<f32>(-0.3668126f, 0.44832653f, 0.8151391f);
    var spec: f32;
    var light: vec3<f32>;
    var base: vec3<f32>;

    p_9 = p_8;
    center_5 = center_4;
    let _e18 = center_5;
    let _e19 = glt_idOf(_e18);
    id_5 = _e19;
    let _e21 = id_5;
    let _e22 = glt_flipOf(_e21);
    f_3 = _e22;
    let _e24 = id_5;
    let _e25 = glt_axisOf(_e24);
    n_2 = _e25;
    let _e27 = f_3;
    c_1 = cos((glt_PI * _e27));
    let _e31 = f_3;
    z_1 = sin((glt_PI * _e31));
    let _e35 = p_9;
    let _e36 = center_5;
    let _e38 = n_2;
    let _e39 = f_3;
    let _e40 = glt_unproject((_e35 - _e36), _e38, _e39);
    s0_ = _e40;
    let _e42 = center_5;
    let _e43 = s0_;
    let _e49 = glt_ratio;
    let _e56 = glt_mirrored((((((_e42 + _e43) - glt_SHIFT) / vec2(20f)) / vec2<f32>(_e49, 1f)) + vec2(0.5f)));
    suv = _e56;
    let _e58 = c_1;
    if (_e58 > 0f) {
        let _e61 = suv;
        let _e62 = glt_getFromColor(_e61);
        local_2 = _e62;
    } else {
        let _e63 = suv;
        let _e64 = glt_getToColor(_e63);
        local_2 = _e64;
    }
    let _e66 = local_2;
    col = _e66;
    let _e68 = n_2;
    let _e69 = z_1;
    let _e71 = c_1;
    if (_e71 < 0f) {
        local_3 = -1f;
    } else {
        local_3 = 1f;
    }
    let _e78 = local_3;
    let _e81 = s0_;
    let _e83 = (((_e68 * _e69) * _e78) + (0.5f * _e81));
    let _e84 = c_1;
    nrm = normalize(vec3<f32>(_e83.x, _e83.y, abs(_e84)));
    let _e104 = nrm;
    let _e105 = L;
    let _e107 = L;
    shade = (0.45f + (0.55f * clamp((dot(_e104, _e105) / _e107.z), 0f, 1.6f)));
    let _e129 = nrm;
    let _e130 = H;
    let _e136 = c_1;
    spec = ((smoothstep(0.94f, 0.995f, dot(_e129, _e130)) * 2f) + (pow((1f - abs(_e136)), 6f) * 0.6f));
    let _e155 = spec;
    let _e157 = z_1;
    light = clamp(((vec3<f32>(1f, 0.97f, 0.9f) * _e155) * _e157), vec3(0f), vec3(1f));
    let _e165 = col;
    let _e168 = shade;
    let _e169 = z_1;
    base = clamp((_e165.xyz * mix(1f, _e168, _e169)), vec3(0f), vec3(1f));
    let _e178 = base;
    let _e179 = light;
    let _e181 = base;
    let _e182 = light;
    let _e184 = ((_e178 + _e179) - (_e181 * _e182));
    let _e185 = col;
    return vec4<f32>(_e184.x, _e184.y, _e184.z, _e185.w);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_10: vec2<f32>;
    var home: vec2<f32>;
    var s_2: vec2<f32> = vec2<f32>(1.7320508f, 1f);
    var a_1: vec2<f32>;
    var b: vec2<f32>;
    var local_4: vec2<f32>;
    var q: vec2<f32>;
    var fHome: f32;
    var local_5: vec4<f32>;
    var local_6: vec4<f32>;
    var under: vec4<f32>;
    var z1_: f32 = -1f;
    var z2_: f32 = -1f;
    var cover1_: f32 = 0f;
    var cover2_: f32 = 0f;
    var center1_: vec2<f32>;
    var center2_: vec2<f32>;
    var k: i32 = 0i;
    var fk: f32;
    var off: vec2<f32>;
    var local_7: f32;
    var local_8: vec2<f32>;
    var local_9: vec2<f32>;
    var o: vec2<f32>;
    var center_6: vec2<f32>;
    var cover: f32;
    var z_2: f32;
    var c_2: vec4<f32>;

    uv_1 = uv;
    let _e16 = uv_1;
    let _e20 = glt_ratio;
    p_10 = ((((_e16 - vec2(0.5f)) * vec2<f32>(_e20, 1f)) * glt_tiles) + glt_SHIFT);
    if glt_hexagons {
        {
            let _e32 = p_10;
            let _e33 = s_2;
            let _e39 = s_2;
            a_1 = ((_e32 - (floor((_e32 / _e33)) * _e33)) - (0.5f * _e39));
            let _e43 = p_10;
            let _e45 = s_2;
            let _e47 = (_e43 - (0.5f * _e45));
            let _e48 = s_2;
            let _e54 = s_2;
            b = ((_e47 - (floor((_e47 / _e48)) * _e48)) - (0.5f * _e54));
            let _e58 = a_1;
            let _e59 = a_1;
            let _e61 = b;
            let _e62 = b;
            if (dot(_e58, _e59) < dot(_e61, _e62)) {
                let _e65 = p_10;
                let _e66 = a_1;
                local_4 = (_e65 - _e66);
            } else {
                let _e68 = p_10;
                let _e69 = b;
                local_4 = (_e68 - _e69);
            }
            let _e72 = local_4;
            home = _e72;
        }
    } else {
        {
            let _e73 = p_10;
            let _e75 = p_10;
            let _e78 = p_10;
            let _e80 = p_10;
            q = (floor(vec2<f32>((_e73.x + _e75.y), (_e78.y - _e80.x))) + vec2(0.5f));
            let _e89 = q;
            let _e91 = q;
            let _e94 = q;
            let _e96 = q;
            home = (vec2<f32>((_e89.x - _e91.y), (_e94.x + _e96.y)) * 0.5f);
        }
    }
    let _e102 = home;
    let _e103 = glt_idOf(_e102);
    let _e104 = glt_flipOf(_e103);
    fHome = _e104;
    let _e106 = fHome;
    if (_e106 <= 0f) {
        let _e109 = uv_1;
        let _e110 = glt_getFromColor(_e109);
        local_6 = _e110;
    } else {
        let _e111 = fHome;
        if (_e111 >= 1f) {
            let _e114 = uv_1;
            let _e115 = glt_getToColor(_e114);
            local_5 = _e115;
        } else {
            local_5 = glt_backColor;
        }
        let _e117 = local_5;
        local_6 = _e117;
    }
    let _e119 = local_6;
    under = _e119;
    let _e131 = home;
    center1_ = _e131;
    let _e133 = home;
    center2_ = _e133;
    loop {
        let _e137 = k;
        if !((_e137 < 9i)) {
            break;
        }
        {
            let _e144 = k;
            fk = f32(_e144);
            if glt_hexagons {
                {
                    let _e148 = k;
                    if (_e148 > 6i) {
                        break;
                    }
                    let _e151 = k;
                    if (_e151 == 0i) {
                        local_9 = vec2(0f);
                    } else {
                        let _e156 = k;
                        if (_e156 < 3i) {
                            let _e160 = fk;
                            local_8 = vec2<f32>(0f, ((_e160 * 2f) - 3f));
                        } else {
                            let _e166 = fk;
                            let _e176 = fk;
                            if (_e176 < 5f) {
                                local_7 = -0.5f;
                            } else {
                                local_7 = 0.5f;
                            }
                            let _e183 = local_7;
                            local_8 = vec2<f32>((((_e166 - (floor((_e166 / 2f)) * 2f)) * 1.7320508f) - 0.8660254f), _e183);
                        }
                        let _e186 = local_8;
                        local_9 = _e186;
                    }
                    let _e188 = local_9;
                    off = _e188;
                }
            } else {
                {
                    let _e189 = fk;
                    let _e197 = fk;
                    o = vec2<f32>(((_e189 - (floor((_e189 / 3f)) * 3f)) - 1f), (floor((_e197 / 3f)) - 1f));
                    let _e205 = o;
                    let _e207 = o;
                    let _e210 = o;
                    let _e212 = o;
                    off = (vec2<f32>((_e205.x - _e207.y), (_e210.x + _e212.y)) * 0.5f);
                }
            }
            let _e218 = home;
            let _e219 = off;
            center_6 = (_e218 + _e219);
            let _e222 = p_10;
            let _e223 = center_6;
            let _e224 = glt_coverOf(_e222, _e223);
            cover = _e224;
            let _e226 = cover;
            if (_e226 <= 0f) {
                continue;
            }
            let _e229 = center_6;
            let _e230 = glt_idOf(_e229);
            let _e231 = glt_flipOf(_e230);
            z_2 = sin((glt_PI * _e231));
            let _e235 = z_2;
            let _e236 = z1_;
            if (_e235 > _e236) {
                {
                    let _e238 = z1_;
                    z2_ = _e238;
                    let _e239 = cover1_;
                    cover2_ = _e239;
                    let _e240 = center1_;
                    center2_ = _e240;
                    let _e241 = z_2;
                    z1_ = _e241;
                    let _e242 = cover;
                    cover1_ = _e242;
                    let _e243 = center_6;
                    center1_ = _e243;
                }
            } else {
                let _e244 = z_2;
                let _e245 = z2_;
                if (_e244 > _e245) {
                    {
                        let _e247 = z_2;
                        z2_ = _e247;
                        let _e248 = cover;
                        cover2_ = _e248;
                        let _e249 = center_6;
                        center2_ = _e249;
                    }
                }
            }
        }
        continuing {
            let _e141 = k;
            k = (_e141 + 1i);
        }
    }
    let _e250 = z1_;
    if (_e250 < 0f) {
        let _e253 = under;
        return _e253;
    }
    let _e254 = under;
    c_2 = _e254;
    let _e256 = z2_;
    let _e259 = cover1_;
    if ((_e256 >= 0f) && (_e259 < 1f)) {
        let _e263 = c_2;
        let _e264 = p_10;
        let _e265 = center2_;
        let _e266 = glt_tileColor(_e264, _e265);
        let _e267 = cover2_;
        c_2 = mix(_e263, _e266, vec4(_e267));
    }
    let _e270 = c_2;
    let _e271 = p_10;
    let _e272 = center1_;
    let _e273 = glt_tileColor(_e271, _e272);
    let _e274 = cover1_;
    return mix(_e270, _e273, vec4(_e274));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
