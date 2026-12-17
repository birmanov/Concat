// SPDX-License-Identifier: MIT
// LightningRift from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_strikes: i32 = 3i;

const glt_jag: f32 = 0.6f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_h11_(n: f32) -> f32 {
    var n_1: f32;

    n_1 = n;
    let _e7 = n_1;
    n_1 = fract((_e7 * 0.1031f));
    let _e11 = n_1;
    let _e12 = n_1;
    n_1 = (_e11 * (_e12 + 33.33f));
    let _e16 = n_1;
    let _e17 = n_1;
    let _e18 = n_1;
    n_1 = (_e16 * (_e17 + _e18));
    let _e21 = n_1;
    return fract(_e21);
}

fn glt_zz(x: f32) -> f32 {
    var x_1: f32;
    var i: f32;

    x_1 = x;
    let _e7 = x_1;
    i = floor(_e7);
    let _e10 = i;
    let _e11 = glt_h11_(_e10);
    let _e12 = i;
    let _e15 = glt_h11_((_e12 + 1f));
    let _e16 = x_1;
    let _e17 = i;
    return (mix(_e11, _e15, (_e16 - _e17)) - 0.5f);
}

fn glt_vn(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var i_1: vec2<f32>;
    var f: vec2<f32>;
    var a: f32;
    var b: f32;
    var c: f32;
    var d: f32;

    p_5 = p_4;
    let _e7 = p_5;
    i_1 = floor(_e7);
    let _e10 = p_5;
    let _e11 = i_1;
    f = (_e10 - _e11);
    let _e14 = f;
    let _e15 = f;
    let _e18 = f;
    f = (_e14 * (_e15 * (vec2(3f) - (2f * _e18))));
    let _e24 = i_1;
    let _e26 = i_1;
    let _e31 = glt_h11_((_e24.x + (_e26.y * 57f)));
    a = _e31;
    let _e33 = i_1;
    let _e37 = i_1;
    let _e42 = glt_h11_(((_e33.x + 1f) + (_e37.y * 57f)));
    b = _e42;
    let _e44 = i_1;
    let _e46 = i_1;
    let _e53 = glt_h11_((_e44.x + ((_e46.y + 1f) * 57f)));
    c = _e53;
    let _e55 = i_1;
    let _e59 = i_1;
    let _e66 = glt_h11_(((_e55.x + 1f) + ((_e59.y + 1f) * 57f)));
    d = _e66;
    let _e68 = a;
    let _e69 = b;
    let _e70 = f;
    let _e73 = c;
    let _e74 = d;
    let _e75 = f;
    let _e78 = f;
    return mix(mix(_e68, _e69, _e70.x), mix(_e73, _e74, _e75.x), _e78.y);
}

fn glt_boltX(y: f32, s: f32, x0_: f32, fine: f32) -> f32 {
    var y_1: f32;
    var s_1: f32;
    var x0_1: f32;
    var fine_1: f32;
    var a_1: f32 = 1f;

    y_1 = y;
    s_1 = s;
    x0_1 = x0_;
    fine_1 = fine;
    let _e17 = x0_1;
    let _e18 = s_1;
    let _e21 = glt_h11_((_e18 * 3.7f));
    let _e27 = y_1;
    let _e31 = a_1;
    let _e33 = y_1;
    let _e36 = s_1;
    let _e40 = glt_zz(((_e33 * 5f) + (_e36 * 11f)));
    let _e42 = fine_1;
    let _e44 = y_1;
    let _e47 = s_1;
    let _e51 = glt_zz(((_e44 * 16f) + (_e47 * 7f)));
    let _e54 = y_1;
    let _e57 = s_1;
    let _e61 = glt_zz(((_e54 * 47f) + (_e57 * 5f)));
    return ((_e17 + (((_e21 - 0.5f) * 0.35f) * (1f - _e27))) + (_e31 * ((0.07f * _e40) + (_e42 * ((0.03f * _e51) + (0.01f * _e61))))));
}

fn glt_bolt(P: vec2<f32>, s_2: f32, x0_2: f32, age: f32, far: f32) -> f32 {
    var P_1: vec2<f32>;
    var s_3: f32;
    var x0_3: f32;
    var age_1: f32;
    var far_1: f32;
    var yf: f32;
    var fine_2: f32;
    var fy: f32;
    var h: f32;
    var sl: f32;
    var d_1: f32;
    var k: i32 = 0i;
    var fk: f32;
    var sk: f32;
    var yb: f32;
    var local: f32;
    var side: f32;
    var th: f32;
    var dir: vec2<f32>;
    var L: f32;
    var Lg: f32;
    var q: vec2<f32>;
    var u: f32;
    var v: f32;
    var db: f32;
    var local_1: f32;

    P_1 = P;
    s_3 = s_2;
    x0_3 = x0_2;
    age_1 = age;
    far_1 = far;
    let _e16 = age_1;
    yf = (1.02f - (_e16 * 22f));
    let _e22 = far_1;
    fine_2 = (1f - _e22);
    let _e25 = P_1;
    let _e27 = s_3;
    let _e28 = x0_3;
    let _e29 = fine_2;
    let _e30 = glt_boltX(_e25.y, _e27, _e28, _e29);
    fy = _e30;
    let _e34 = far_1;
    h = mix(0.004f, 0.1f, _e34);
    let _e37 = P_1;
    let _e39 = h;
    let _e41 = s_3;
    let _e42 = x0_3;
    let _e43 = fine_2;
    let _e44 = glt_boltX((_e37.y + _e39), _e41, _e42, _e43);
    let _e45 = P_1;
    let _e47 = h;
    let _e49 = s_3;
    let _e50 = x0_3;
    let _e51 = fine_2;
    let _e52 = glt_boltX((_e45.y - _e47), _e49, _e50, _e51);
    let _e55 = h;
    sl = ((_e44 - _e52) / (2f * _e55));
    let _e59 = P_1;
    let _e61 = fy;
    let _e65 = sl;
    let _e66 = sl;
    let _e71 = yf;
    let _e72 = P_1;
    d_1 = max((abs((_e59.x - _e61)) / sqrt((1f + (_e65 * _e66)))), (_e71 - _e72.y));
    loop {
        let _e79 = k;
        if !((_e79 < 3i)) {
            break;
        }
        {
            let _e86 = k;
            fk = f32(_e86);
            let _e89 = s_3;
            let _e92 = fk;
            sk = ((_e89 * 13f) + _e92);
            let _e97 = fk;
            let _e101 = sk;
            let _e102 = glt_h11_(_e101);
            yb = ((0.82f - (0.24f * _e97)) - (0.08f * _e102));
            let _e106 = sk;
            let _e109 = glt_h11_((_e106 * 1.7f));
            if (_e109 < 0.5f) {
                local = -1f;
            } else {
                local = 1f;
            }
            let _e116 = local;
            side = _e116;
            let _e118 = side;
            let _e121 = sk;
            let _e124 = glt_h11_((_e121 * 2.3f));
            th = (_e118 * (0.45f + (0.5f * _e124)));
            let _e129 = th;
            let _e131 = th;
            dir = vec2<f32>(sin(_e129), -(cos(_e131)));
            let _e138 = fk;
            let _e143 = sk;
            let _e146 = glt_h11_((_e143 * 3.1f));
            L = ((0.42f - (0.08f * _e138)) * (0.7f + (0.5f * _e146)));
            let _e151 = L;
            let _e152 = yb;
            let _e153 = yf;
            let _e155 = L;
            let _e156 = th;
            Lg = (_e151 * clamp(((_e152 - _e153) / (_e155 * cos(_e156))), 0f, 1f));
            let _e165 = P_1;
            let _e166 = yb;
            let _e167 = s_3;
            let _e168 = x0_3;
            let _e169 = fine_2;
            let _e170 = glt_boltX(_e166, _e167, _e168, _e169);
            let _e171 = yb;
            q = (_e165 - vec2<f32>(_e170, _e171));
            let _e175 = q;
            let _e176 = dir;
            u = dot(_e175, _e176);
            let _e179 = q;
            let _e180 = dir;
            let _e183 = dir;
            let _e191 = u;
            let _e194 = sk;
            let _e198 = glt_zz(((_e191 * 12f) + (_e194 * 5f)));
            let _e201 = u;
            let _e204 = sk;
            let _e206 = glt_zz(((_e201 * 40f) + _e204));
            let _e210 = u;
            v = (dot(_e179, vec2<f32>(-(_e180.y), _e183.x)) - ((1f * ((0.04f * _e198) + (0.012f * _e206))) * clamp((_e210 * 8f), 0f, 1f)));
            let _e219 = u;
            let _e223 = u;
            let _e224 = Lg;
            let _e229 = v;
            db = length(vec2<f32>((max(-(_e219), 0f) + max((_e223 - _e224), 0f)), _e229));
            let _e233 = d_1;
            let _e234 = yb;
            let _e235 = yf;
            if (_e234 < _e235) {
                local_1 = 9f;
            } else {
                let _e238 = db;
                local_1 = ((_e238 * 1.7f) + 0.004f);
            }
            let _e244 = local_1;
            d_1 = min(_e233, _e244);
        }
        continuing {
            let _e83 = k;
            k = (_e83 + 1i);
        }
    }
    let _e246 = d_1;
    return _e246;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_6: f32;
    var R: f32;
    var P_2: vec2<f32>;
    var n_2: f32 = 3f;
    var x_2: f32;
    var grow: f32;
    var far_2: f32;
    var rn: f32;
    var e: f32 = 9f;
    var heat: f32 = 0f;
    var i_2: i32 = 0i;
    var fi: f32;
    var t0_: f32;
    var age_2: f32;
    var local_2: f32;
    var slot: f32;
    var x0_4: f32;
    var d_2: f32;
    var w: f32;
    var hole: f32;
    var fade: f32;
    var rim: f32;
    var singe: f32;
    var A: vec4<f32>;
    var B: vec4<f32>;
    var a_2: vec3<f32>;
    var b_1: vec3<f32>;

    uv_1 = uv;
    let _e7 = glt_progress;
    p_6 = _e7;
    let _e9 = glt_ratio;
    R = _e9;
    let _e11 = uv_1;
    let _e13 = R;
    let _e15 = uv_1;
    P_2 = vec2<f32>((_e11.x * _e13), _e15.y);
    let _e25 = p_6;
    x_2 = clamp(((_e25 - 0.3f) / 0.7f), 0f, 1f);
    let _e34 = x_2;
    let _e35 = x_2;
    let _e38 = R;
    let _e40 = n_2;
    let _e43 = R;
    let _e52 = p_6;
    grow = (((_e34 * _e35) * ((((0.55f * _e38) / _e40) + (0.04f * _e43)) + 0.04f)) + (0.12f * smoothstep(0.85f, 1f, _e52)));
    let _e59 = grow;
    far_2 = smoothstep(0f, 0.08f, _e59);
    let _e62 = P_2;
    let _e65 = glt_vn((_e62 * 40f));
    let _e69 = P_2;
    let _e72 = glt_vn((_e69 * 110f));
    rn = ((_e65 - 0.5f) + (0.5f * (_e72 - 0.5f)));
    loop {
        let _e84 = i_2;
        if !((_e84 < 5i)) {
            break;
        }
        {
            let _e91 = i_2;
            fi = f32(_e91);
            let _e94 = fi;
            let _e95 = n_2;
            if (_e94 < _e95) {
                {
                    let _e99 = fi;
                    let _e101 = n_2;
                    t0_ = (0.05f + ((0.3f * _e99) / max((_e101 - 1f), 1f)));
                    let _e109 = p_6;
                    let _e110 = t0_;
                    age_2 = (_e109 - _e110);
                    let _e113 = age_2;
                    if (_e113 > 0f) {
                        {
                            let _e116 = n_2;
                            let _e122 = fi;
                            if ((_e122 - (floor((_e122 / 2f)) * 2f)) > 0.5f) {
                                let _e130 = fi;
                                local_2 = ((_e130 + 1f) * 0.5f);
                            } else {
                                let _e135 = fi;
                                local_2 = (-(_e135) * 0.5f);
                            }
                            let _e140 = local_2;
                            slot = (floor(((_e116 - 1f) * 0.5f)) + _e140);
                            let _e143 = R;
                            let _e144 = slot;
                            let _e148 = fi;
                            let _e153 = glt_h11_(((_e148 * 9.1f) + 2f));
                            let _e159 = n_2;
                            x0_4 = ((_e143 * ((_e144 + 0.5f) + (0.5f * (_e153 - 0.5f)))) / _e159);
                            let _e162 = P_2;
                            let _e163 = fi;
                            let _e166 = x0_4;
                            let _e167 = age_2;
                            let _e168 = far_2;
                            let _e169 = glt_bolt(_e162, (_e163 + 1f), _e166, _e167, _e168);
                            d_2 = _e169;
                            let _e173 = age_2;
                            w = (0.003f + (0.03f * sqrt(_e173)));
                            let _e178 = e;
                            let _e179 = d_2;
                            let _e180 = w;
                            let _e183 = rn;
                            e = min(_e178, (_e179 - (_e180 * (1f + (0.9f * _e183)))));
                            let _e189 = heat;
                            let _e192 = age_2;
                            let _e194 = age_2;
                            let _e202 = age_2;
                            let _e205 = fi;
                            let _e209 = glt_zz(((_e202 * 300f) + (_e205 * 7f)));
                            let _e213 = d_2;
                            let _e214 = w;
                            heat = (_e189 + (((smoothstep(0f, 0.008f, _e192) * exp((-(_e194) * 14f))) * (0.75f + (0.5f * _e209))) * exp((-(max((_e213 - _e214), 0f)) * 40f))));
                        }
                    }
                }
            }
        }
        continuing {
            let _e88 = i_2;
            i_2 = (_e88 + 1i);
        }
    }
    let _e224 = e;
    let _e225 = grow;
    let _e228 = rn;
    let _e232 = grow;
    e = ((_e224 - _e225) + ((0.012f * _e228) * smoothstep(0f, 0.05f, _e232)));
    let _e240 = e;
    hole = (1f - smoothstep(-0.0025f, 0.0025f, _e240));
    let _e247 = p_6;
    fade = (1f - smoothstep(0.7f, 1f, _e247));
    let _e251 = e;
    rim = exp((-(abs(_e251)) * 260f));
    let _e258 = e;
    let _e267 = e;
    let _e273 = fade;
    singe = ((exp((-(max(_e258, 0f)) * 70f)) * smoothstep(0f, 0.004f, (-(_e267) + 0.02f))) * _e273);
    let _e276 = uv_1;
    let _e277 = glt_getFromColor(_e276);
    A = _e277;
    let _e279 = uv_1;
    let _e280 = glt_getToColor(_e279);
    B = _e280;
    let _e282 = A;
    let _e286 = singe;
    let _e289 = rim;
    a_2 = (_e282.xyz * (1f - ((0.55f * _e286) * (1f - _e289))));
    let _e295 = a_2;
    let _e296 = heat;
    a_2 = (_e295 + (_e296 * vec3<f32>(0.55f, 0.62f, 0.75f)));
    let _e303 = a_2;
    let _e304 = rim;
    let _e305 = fade;
    let _e315 = heat;
    a_2 = (_e303 + ((_e304 * _e305) * mix(vec3<f32>(1f, 0.55f, 0.25f), vec3<f32>(0.85f, 0.92f, 1f), vec3(clamp((_e315 * 2f), 0f, 1f)))));
    let _e325 = B;
    let _e327 = heat;
    let _e331 = rim;
    let _e334 = fade;
    let _e341 = e;
    b_1 = (_e325.xyz + (((((_e327 * 0.8f) + (0.6f * _e331)) * _e334) * vec3<f32>(0.8f, 0.88f, 1f)) * exp((min(_e341, 0f) * 80f))));
    let _e350 = a_2;
    let _e351 = b_1;
    let _e352 = hole;
    let _e359 = clamp(mix(_e350, _e351, vec3(_e352)), vec3(0f), vec3(1f));
    let _e360 = A;
    let _e362 = B;
    let _e364 = hole;
    return vec4<f32>(_e359.x, _e359.y, _e359.z, mix(_e360.w, _e362.w, _e364));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
