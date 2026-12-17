// SPDX-License-Identifier: MIT
// Wormhole from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_swirl: f32 = 0.5f;

const glt_ring: f32 = 0.6f;

const glt_PI: f32 = 3.1415927f;

const glt_STEPS: i32 = 16i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_mirrored(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e11 = v_1;
    let _e13 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e11 - (floor((_e11 / _e13)) * _e13)))));
}

fn glt_skyRadius(th: f32) -> f32 {
    var th_1: f32;
    var k: f32;
    var local: f32;

    th_1 = th;
    let _e10 = th_1;
    k = (1.2f * max((_e10 - 1.4f), 0f));
    let _e17 = th_1;
    if (_e17 < 1.4f) {
        let _e21 = th_1;
        local = tan((0.5f * _e21));
    } else {
        let _e27 = k;
        let _e30 = k;
        local = (0.8422884f + ((0.7f * _e27) / (1f + _e30)));
    }
    let _e35 = local;
    return _e35;
}

fn glt_trace(rs: f32, dir: vec2<f32>, A: f32, field: f32) -> vec4<f32> {
    var rs_1: f32;
    var dir_1: vec2<f32>;
    var A_1: f32;
    var field_1: f32;
    var asp: vec2<f32>;
    var b: f32;
    var l0_: f32;
    var al: f32;
    var L: f32;
    var m2_: f32;
    var through: bool;
    var crit: bool;
    var x0_: f32 = 0f;
    var x1_: f32 = 1f;
    var psi: f32;
    var local_1: f32;
    var local_2: f32;
    var w: f32;
    var phi: f32 = 0f;
    var i: i32 = 0i;
    var x: f32;
    var s: f32;
    var h: f32;
    var l: f32;
    var local_3: f32;
    var local_4: f32;
    var other: bool;
    var local_5: f32;
    var th_2: f32;
    var bend: f32;
    var a: f32;
    var e: vec2<f32>;
    var q: vec2<f32>;
    var k_1: vec2<f32>;
    var st: vec2<f32>;
    var local_6: vec4<f32>;
    var c: vec4<f32>;
    var off: f32;
    var edge: f32;
    var local_7: f32;

    rs_1 = rs;
    dir_1 = dir;
    A_1 = A;
    field_1 = field;
    let _e15 = glt_ratio;
    asp = vec2<f32>(_e15, 1f);
    let _e19 = A_1;
    b = max(sin(_e19), 0f);
    let _e24 = A_1;
    l0_ = cos(_e24);
    let _e28 = rs_1;
    let _e30 = field_1;
    al = (2f * atan((_e28 / (2f * _e30))));
    let _e36 = al;
    L = sin(_e36);
    let _e39 = L;
    let _e40 = b;
    let _e42 = L;
    let _e43 = b;
    m2_ = ((_e39 - _e40) * (_e42 + _e43));
    let _e47 = m2_;
    through = (_e47 < 0f);
    let _e51 = l0_;
    let _e54 = m2_;
    let _e57 = b;
    let _e59 = b;
    crit = ((_e51 < 0f) && (abs(_e54) < ((0.3f * _e57) * _e59)));
    let _e68 = crit;
    if !(_e68) {
        {
            let _e70 = through;
            if _e70 {
                {
                    x0_ = -1.5707964f;
                    let _e75 = l0_;
                    let _e76 = m2_;
                    x1_ = atan2(_e75, sqrt(-(_e76)));
                }
            } else {
                {
                    let _e80 = m2_;
                    let _e82 = l0_;
                    psi = asin(clamp((sqrt(_e80) / max(abs(_e82), 0.0001f)), 0f, 1f));
                    let _e92 = l0_;
                    if (_e92 > 0f) {
                        let _e95 = psi;
                        local_1 = _e95;
                    } else {
                        local_1 = 0f;
                    }
                    let _e98 = local_1;
                    x0_ = _e98;
                    let _e99 = l0_;
                    if (_e99 > 0f) {
                        local_2 = glt_PI;
                    } else {
                        let _e102 = psi;
                        local_2 = _e102;
                    }
                    let _e104 = local_2;
                    x1_ = _e104;
                }
            }
        }
    }
    let _e105 = x1_;
    let _e106 = x0_;
    w = ((_e105 - _e106) / 16f);
    loop {
        let _e116 = i;
        if !((_e116 < glt_STEPS)) {
            break;
        }
        {
            let _e122 = x0_;
            let _e123 = i;
            let _e127 = w;
            x = (_e122 + ((f32(_e123) + 0.5f) * _e127));
            let _e131 = x;
            s = sin(_e131);
            let _e135 = x;
            h = (1f - _e135);
            let _e138 = x;
            let _e139 = l0_;
            let _e140 = h;
            l = (_e138 - (_e139 * _e140));
            let _e144 = phi;
            let _e145 = crit;
            if _e145 {
                let _e146 = L;
                let _e147 = l;
                let _e148 = l;
                let _e150 = b;
                let _e151 = b;
                let _e153 = h;
                let _e155 = h;
                let _e158 = l;
                let _e159 = l;
                let _e161 = m2_;
                let _e162 = h;
                let _e164 = h;
                local_4 = (_e146 / sqrt(max((((_e147 * _e148) + (((_e150 * _e151) * _e153) * _e155)) * ((_e158 * _e159) - ((_e161 * _e162) * _e164))), 0.000000001f)));
            } else {
                let _e172 = L;
                let _e173 = through;
                if _e173 {
                    let _e174 = b;
                    let _e175 = b;
                    let _e177 = L;
                    let _e178 = L;
                    let _e180 = s;
                    let _e182 = s;
                    local_3 = ((_e174 * _e175) - (((_e177 * _e178) * _e180) * _e182));
                } else {
                    let _e185 = m2_;
                    let _e186 = b;
                    let _e187 = b;
                    let _e189 = s;
                    let _e191 = s;
                    local_3 = (_e185 + (((_e186 * _e187) * _e189) * _e191));
                }
                let _e195 = local_3;
                let _e197 = b;
                let _e199 = b;
                local_4 = (_e172 / sqrt(max(_e195, (((0.02f * _e197) * _e199) + 0.000000001f))));
            }
            let _e207 = local_4;
            phi = (_e144 + _e207);
        }
        continuing {
            let _e119 = i;
            i = (_e119 + 1i);
        }
    }
    let _e209 = phi;
    let _e210 = w;
    phi = (_e209 * _e210);
    let _e212 = through;
    let _e213 = l0_;
    other = (_e212 || (_e213 < 0f));
    let _e218 = other;
    if _e218 {
        let _e219 = phi;
        local_5 = _e219;
    } else {
        let _e220 = phi;
        local_5 = (glt_PI - _e220);
    }
    let _e223 = local_5;
    th_2 = _e223;
    let _e225 = th_2;
    let _e226 = al;
    bend = (_e225 - _e226);
    let _e232 = bend;
    let _e235 = bend;
    a = ((1f * _e232) / (1f + abs(_e235)));
    let _e240 = a;
    let _e242 = a;
    let _e244 = a;
    let _e247 = a;
    let _e252 = dir_1;
    e = (mat2x2<f32>(vec2<f32>(cos(_e240), sin(_e242)), vec2<f32>(-(sin(_e244)), cos(_e247))) * _e252);
    let _e255 = e;
    let _e256 = th_2;
    let _e259 = th_2;
    let _e261 = glt_skyRadius(abs(_e259));
    let _e265 = field_1;
    q = ((((_e255 * sign(_e256)) * _e261) * 2f) * _e265);
    let _e268 = other;
    if _e268 {
        {
            let _e270 = asp;
            let _e276 = A_1;
            k_1 = ((vec2(1.8f) / _e270) * (1f - smoothstep(0.7f, 2.7f, _e276)));
            let _e281 = q;
            let _e283 = q;
            let _e284 = q;
            let _e286 = k_1;
            let _e288 = k_1;
            q = (_e281 / sqrt((vec2(1f) + (((_e283 * _e284) * _e286) * _e288))));
        }
    }
    let _e295 = q;
    let _e296 = asp;
    let _e300 = glt_mirrored((vec2(0.5f) + (_e295 / _e296)));
    st = _e300;
    let _e302 = other;
    if _e302 {
        let _e303 = st;
        let _e304 = glt_getToColor(_e303);
        local_6 = _e304;
    } else {
        let _e305 = st;
        let _e306 = glt_getFromColor(_e305);
        local_6 = _e306;
    }
    let _e308 = local_6;
    c = _e308;
    let _e310 = L;
    let _e311 = b;
    let _e315 = b;
    off = ((_e310 - _e311) / (0.03f + (0.1f * _e315)));
    let _e322 = b;
    let _e326 = l0_;
    edge = (smoothstep(0f, 0.12f, _e322) * smoothstep(0f, 0.3f, _e326));
    let _e330 = c;
    let _e332 = c;
    let _e336 = edge;
    let _e338 = off;
    let _e345 = through;
    if _e345 {
        local_7 = 1f;
    } else {
        local_7 = 0.6f;
    }
    let _e349 = local_7;
    let _e352 = (_e332.xyz * (1f - (((0.35f * _e336) * exp((-(abs(_e338)) * 0.6f))) * _e349)));
    c.x = _e352.x;
    c.y = _e352.y;
    c.z = _e352.z;
    let _e359 = c;
    let _e361 = c;
    let _e363 = edge;
    let _e367 = c;
    let _e373 = off;
    let _e375 = off;
    let _e384 = min((_e361.xyz + (((glt_ring * _e363) * (vec3(0.25f) + (0.75f * _e367.xyz))) * exp(((-(_e373) * _e375) * 5f)))), vec3(1f));
    c.x = _e384.x;
    c.y = _e384.y;
    c.z = _e384.z;
    let _e391 = c;
    let _e393 = c;
    let _e395 = (_e391.xyz * _e393.w);
    let _e396 = c;
    return vec4<f32>(_e395.x, _e395.y, _e395.z, _e396.w);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var A_2: f32;
    var asp_1: vec2<f32>;
    var field_2: f32;
    var d: vec2<f32>;
    var rs_2: f32;
    var local_8: vec2<f32>;
    var dir_2: vec2<f32>;
    var rim: f32;
    var dr: f32;
    var c_1: vec4<f32>;
    var local_9: vec2<f32>;
    var local_10: vec4<f32>;

    uv_1 = uv;
    let _e9 = glt_progress;
    p_4 = _e9;
    let _e11 = p_4;
    let _e13 = p_4;
    let _e16 = p_4;
    A_2 = (((glt_PI * _e11) * _e13) * (2f - _e16));
    let _e20 = glt_ratio;
    asp_1 = vec2<f32>(_e20, 1f);
    let _e25 = asp_1;
    field_2 = (0.3f * length(_e25));
    let _e29 = uv_1;
    let _e33 = asp_1;
    d = ((_e29 - vec2(0.5f)) * _e33);
    let _e36 = d;
    rs_2 = max(length(_e36), 0.0001f);
    let _e41 = d;
    if (length(_e41) > 0.00001f) {
        let _e45 = d;
        local_8 = normalize(_e45);
    } else {
        local_8 = vec2<f32>(1f, 0f);
    }
    let _e51 = local_8;
    dir_2 = _e51;
    let _e54 = field_2;
    let _e57 = A_2;
    rim = ((2f * _e54) * tan((0.5f * min(_e57, 1.6f))));
    let _e65 = rs_2;
    let _e66 = rim;
    let _e72 = rim;
    let _e80 = A_2;
    let _e86 = A_2;
    dr = (((0.0014f * exp((-(abs((_e65 - _e66))) / (0.02f + (0.06f * _e72))))) * smoothstep(0f, 0.15f, _e80)) * (1f - smoothstep(1.4f, 1.6f, _e86)));
    let _e91 = rs_2;
    let _e92 = dir_2;
    let _e93 = A_2;
    let _e94 = field_2;
    let _e95 = glt_trace(_e91, _e92, _e93, _e94);
    c_1 = _e95;
    let _e97 = dr;
    if (_e97 > 0.0001f) {
        {
            let _e100 = c_1;
            let _e101 = rs_2;
            let _e102 = dr;
            let _e107 = rs_2;
            let _e108 = dr;
            if (_e107 < _e108) {
                let _e110 = dir_2;
                local_9 = -(_e110);
            } else {
                let _e112 = dir_2;
                local_9 = _e112;
            }
            let _e114 = local_9;
            let _e115 = A_2;
            let _e116 = field_2;
            let _e117 = glt_trace(max(abs((_e101 - _e102)), 0.0001f), _e114, _e115, _e116);
            let _e118 = rs_2;
            let _e119 = dr;
            let _e121 = dir_2;
            let _e122 = A_2;
            let _e123 = field_2;
            let _e124 = glt_trace((_e118 + _e119), _e121, _e122, _e123);
            c_1 = (_e100 + (_e117 + _e124));
            let _e127 = c_1;
            c_1 = (_e127 / vec4(3f));
        }
    }
    let _e131 = c_1;
    if (_e131.w > 0f) {
        let _e135 = c_1;
        let _e137 = c_1;
        let _e140 = (_e135.xyz / vec3(_e137.w));
        let _e141 = c_1;
        local_10 = vec4<f32>(_e140.x, _e140.y, _e140.z, _e141.w);
    } else {
        local_10 = vec4(0f);
    }
    let _e150 = local_10;
    return _e150;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
