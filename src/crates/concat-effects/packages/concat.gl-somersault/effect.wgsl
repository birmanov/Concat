// SPDX-License-Identifier: MIT
// Somersault from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_lines: f32 = 0.85f;

const glt_lineColor: vec4<f32> = vec4<f32>(1f, 1f, 1f, 1f);

const glt_glow: f32 = 0.25f;

const glt_AA: f32 = 0.02f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_box(p_4: vec2<f32>, r: vec4<f32>) -> f32 {
    var p_5: vec2<f32>;
    var r_1: vec4<f32>;
    var a: vec2<f32>;

    p_5 = p_4;
    r_1 = r;
    let _e11 = p_5;
    let _e12 = r_1;
    let _e15 = r_1;
    let _e17 = p_5;
    a = min((_e11 - _e12.xz), (_e15.yw - _e17));
    let _e21 = a;
    let _e23 = a;
    return min(_e21.x, _e23.y);
}

fn glt_ease(t: f32) -> f32 {
    var t_1: f32;

    t_1 = t;
    let _e9 = t_1;
    t_1 = clamp(_e9, 0f, 1f);
    let _e13 = t_1;
    let _e14 = t_1;
    let _e18 = t_1;
    return ((_e13 * _e14) * (3f - (2f * _e18)));
}

fn glt_corner(k: i32) -> vec2<f32> {
    var k_1: i32;
    var local: vec2<f32>;
    var local_1: vec2<f32>;
    var local_2: vec2<f32>;
    var local_3: vec2<f32>;
    var local_4: vec2<f32>;

    k_1 = k;
    let _e9 = k_1;
    if (_e9 == 1i) {
        local_4 = vec2<f32>(1f, 0f);
    } else {
        let _e15 = k_1;
        if (_e15 == 2i) {
            local_3 = vec2<f32>(2f, 1f);
        } else {
            let _e21 = k_1;
            if (_e21 == 3i) {
                local_2 = vec2<f32>(0f, 3f);
            } else {
                let _e27 = k_1;
                if (_e27 == 4i) {
                    local_1 = vec2<f32>(-3f, 0f);
                } else {
                    let _e34 = k_1;
                    if (_e34 == 5i) {
                        local = vec2<f32>(2f, -5f);
                    } else {
                        local = vec2<f32>(10f, 3f);
                    }
                    let _e45 = local;
                    local_1 = _e45;
                }
                let _e47 = local_1;
                local_2 = _e47;
            }
            let _e49 = local_2;
            local_3 = _e49;
        }
        let _e51 = local_3;
        local_4 = _e51;
    }
    let _e53 = local_4;
    return _e53;
}

fn glt_quadrant(k_2: i32) -> vec2<f32> {
    var k_3: i32;
    var local_5: vec2<f32>;
    var local_6: vec2<f32>;
    var local_7: vec2<f32>;
    var local_8: vec2<f32>;
    var local_9: vec2<f32>;

    k_3 = k_2;
    let _e9 = k_3;
    if (_e9 == 1i) {
        local_9 = vec2<f32>(-1f, 1f);
    } else {
        let _e16 = k_3;
        if (_e16 == 2i) {
            local_8 = vec2<f32>(-1f, -1f);
        } else {
            let _e24 = k_3;
            if (_e24 == 3i) {
                local_7 = vec2<f32>(1f, -1f);
            } else {
                let _e31 = k_3;
                if (_e31 == 4i) {
                    local_6 = vec2<f32>(1f, 1f);
                } else {
                    let _e37 = k_3;
                    if (_e37 == 5i) {
                        local_5 = vec2<f32>(-1f, 1f);
                    } else {
                        local_5 = vec2<f32>(-1f, -1f);
                    }
                    let _e50 = local_5;
                    local_6 = _e50;
                }
                let _e52 = local_6;
                local_7 = _e52;
            }
            let _e54 = local_7;
            local_8 = _e54;
        }
        let _e56 = local_8;
        local_9 = _e56;
    }
    let _e58 = local_9;
    return _e58;
}

fn glt_tiled(k_4: i32) -> vec4<f32> {
    var k_5: i32;
    var local_10: vec4<f32>;
    var local_11: vec4<f32>;
    var local_12: vec4<f32>;
    var local_13: vec4<f32>;
    var local_14: vec4<f32>;

    k_5 = k_4;
    let _e9 = k_5;
    if (_e9 == 1i) {
        local_14 = vec4<f32>(0f, 1f, 0f, 1f);
    } else {
        let _e17 = k_5;
        if (_e17 == 2i) {
            local_13 = vec4<f32>(0f, 2f, 0f, 1f);
        } else {
            let _e25 = k_5;
            if (_e25 == 3i) {
                local_12 = vec4<f32>(0f, 2f, 0f, 3f);
            } else {
                let _e33 = k_5;
                if (_e33 == 4i) {
                    local_11 = vec4<f32>(-3f, 2f, 0f, 3f);
                } else {
                    let _e42 = k_5;
                    if (_e42 == 5i) {
                        local_10 = vec4<f32>(-3f, 2f, -5f, 3f);
                    } else {
                        local_10 = vec4<f32>(-3f, 10f, -5f, 3f);
                    }
                    let _e60 = local_10;
                    local_11 = _e60;
                }
                let _e62 = local_11;
                local_12 = _e62;
            }
            let _e64 = local_12;
            local_13 = _e64;
        }
        let _e66 = local_13;
        local_14 = _e66;
    }
    let _e68 = local_14;
    return _e68;
}

fn glt_fib(k_6: i32) -> f32 {
    var k_7: i32;
    var local_15: f32;
    var local_16: f32;
    var local_17: f32;
    var local_18: f32;
    var local_19: f32;

    k_7 = k_6;
    let _e9 = k_7;
    if (_e9 < 2i) {
        local_19 = 1f;
    } else {
        let _e13 = k_7;
        if (_e13 == 2i) {
            local_18 = 2f;
        } else {
            let _e17 = k_7;
            if (_e17 == 3i) {
                local_17 = 3f;
            } else {
                let _e21 = k_7;
                if (_e21 == 4i) {
                    local_16 = 5f;
                } else {
                    let _e25 = k_7;
                    if (_e25 == 5i) {
                        local_15 = 8f;
                    } else {
                        local_15 = 13f;
                    }
                    let _e31 = local_15;
                    local_16 = _e31;
                }
                let _e33 = local_16;
                local_17 = _e33;
            }
            let _e35 = local_17;
            local_18 = _e35;
        }
        let _e37 = local_18;
        local_19 = _e37;
    }
    let _e39 = local_19;
    return _e39;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var wide: bool;
    var local_20: f32;
    var aspect: f32;
    var local_21: vec2<f32>;
    var f: vec2<f32>;
    var span: f32;
    var L: vec2<f32>;
    var T: f32;
    var t0_: f32;
    var s0_: f32;
    var d0_: f32;
    var inside: f32;
    var edge: f32;
    var moving: f32;
    var start: f32 = 0.4f;
    var k_8: i32 = 1i;
    var dur: f32;
    var t_2: f32;
    var dl: f32;
    var e: f32;
    var a_1: f32;
    var d: vec2<f32>;
    var s: f32;
    var dm: f32;
    var a_2: vec4<f32>;
    var b: vec4<f32>;
    var c: vec4<f32>;
    var fade: f32;

    uv_1 = uv;
    let _e9 = glt_ratio;
    wide = (_e9 >= 1f);
    let _e13 = wide;
    if _e13 {
        let _e14 = glt_ratio;
        local_20 = _e14;
    } else {
        let _e16 = glt_ratio;
        local_20 = (1f / _e16);
    }
    let _e19 = local_20;
    aspect = _e19;
    let _e21 = wide;
    if _e21 {
        let _e22 = uv_1;
        local_21 = _e22.yx;
    } else {
        let _e24 = uv_1;
        local_21 = _e24;
    }
    let _e26 = local_21;
    f = _e26;
    let _e30 = aspect;
    span = min(21f, (13f * _e30));
    let _e37 = f;
    let _e41 = span;
    let _e42 = aspect;
    let _e44 = span;
    L = (vec2<f32>(3.5f, 5.5f) + ((_e37 - vec2(0.5f)) * vec2<f32>((_e41 / _e42), _e44)));
    let _e49 = glt_progress;
    T = (_e49 * 5.84f);
    let _e53 = T;
    t0_ = clamp((_e53 / 0.4f), 0f, 1f);
    let _e60 = t0_;
    let _e61 = glt_ease(_e60);
    s0_ = ((_e61 * 0.52f) - glt_AA);
    let _e68 = L;
    let _e70 = s0_;
    let _e73 = s0_;
    let _e76 = s0_;
    let _e79 = s0_;
    let _e82 = glt_box(_e68, vec4<f32>((0.5f - _e70), (0.5f + _e73), (0.5f - _e76), (0.5f + _e79)));
    d0_ = _e82;
    let _e86 = d0_;
    inside = smoothstep(-0.02f, glt_AA, _e86);
    let _e89 = s0_;
    let _e100 = d0_;
    edge = (clamp((_e89 * 4f), 0f, 1f) * (1f - smoothstep(0f, 0.03f, abs(_e100))));
    let _e107 = t0_;
    let _e110 = d0_;
    moving = ((1f - _e107) * step(0f, _e110));
    loop {
        let _e118 = k_8;
        if !((_e118 < 7i)) {
            break;
        }
        {
            let _e127 = k_8;
            let _e128 = k_8;
            dur = (0.3f + (0.04f * f32((_e127 * _e128))));
            let _e134 = T;
            let _e135 = start;
            let _e137 = dur;
            t_2 = ((_e134 - _e135) / _e137);
            let _e140 = start;
            let _e141 = dur;
            start = (_e140 + _e141);
            let _e143 = t_2;
            if (_e143 > 0f) {
                {
                    let _e146 = L;
                    let _e147 = k_8;
                    let _e148 = glt_tiled(_e147);
                    let _e149 = glt_box(_e146, _e148);
                    dl = _e149;
                    let _e151 = inside;
                    let _e157 = dl;
                    inside = max(_e151, smoothstep(-0.04f, 0f, _e157));
                    let _e160 = edge;
                    let _e166 = dl;
                    edge = max(_e160, (1f - smoothstep(0f, 0.03f, abs(_e166))));
                    let _e171 = t_2;
                    let _e172 = glt_ease(_e171);
                    e = _e172;
                    let _e176 = e;
                    a_1 = (-1.5707963f * _e176);
                    let _e179 = L;
                    let _e180 = k_8;
                    let _e181 = glt_corner(_e180);
                    d = (_e179 - _e181);
                    let _e184 = a_1;
                    let _e186 = d;
                    let _e189 = a_1;
                    let _e191 = d;
                    let _e195 = a_1;
                    let _e198 = d;
                    let _e201 = a_1;
                    let _e203 = d;
                    let _e208 = k_8;
                    let _e209 = glt_quadrant(_e208);
                    d = (vec2<f32>(((cos(_e184) * _e186.x) + (sin(_e189) * _e191.y)), ((-(sin(_e195)) * _e198.x) + (cos(_e201) * _e203.y))) * _e209);
                    let _e211 = k_8;
                    let _e214 = glt_fib((_e211 - 1i));
                    let _e215 = k_8;
                    let _e216 = glt_fib(_e215);
                    let _e217 = e;
                    s = mix(_e214, _e216, _e217);
                    let _e220 = d;
                    let _e222 = s;
                    let _e224 = s;
                    let _e226 = glt_box(_e220, vec4<f32>(0f, _e222, 0f, _e224));
                    dm = _e226;
                    let _e228 = inside;
                    let _e234 = dm;
                    inside = max(_e228, smoothstep(-0.04f, 0f, _e234));
                    let _e237 = edge;
                    let _e243 = dm;
                    edge = max(_e237, (1f - smoothstep(0f, 0.03f, abs(_e243))));
                    let _e248 = moving;
                    let _e250 = t_2;
                    let _e253 = t_2;
                    let _e257 = dm;
                    moving = max(_e248, (((4f * _e250) * (1f - _e253)) * step(0f, _e257)));
                }
            }
        }
        continuing {
            let _e122 = k_8;
            k_8 = (_e122 + 1i);
        }
    }
    let _e261 = uv_1;
    let _e262 = glt_getFromColor(_e261);
    a_2 = _e262;
    let _e264 = uv_1;
    let _e265 = glt_getToColor(_e264);
    b = _e265;
    let _e267 = b;
    let _e269 = b;
    let _e273 = moving;
    let _e278 = mix(_e269.xyz, vec3(1f), vec3(((glt_glow * _e273) * 0.6f)));
    b.x = _e278.x;
    b.y = _e278.y;
    b.z = _e278.z;
    let _e285 = a_2;
    let _e286 = b;
    let _e287 = inside;
    c = mix(_e285, _e286, vec4(_e287));
    let _e293 = glt_progress;
    fade = min(1f, ((1f - _e293) * 5f));
    let _e299 = c;
    let _e300 = edge;
    let _e302 = fade;
    return mix(_e299, glt_lineColor, vec4(((glt_lines * _e300) * _e302)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
