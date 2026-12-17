// SPDX-License-Identifier: MIT
// LichtenbergBurn from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_origin: vec2<f32> = vec2<f32>(0.5f, 0f);

const glt_branches: i32 = 7i;

const glt_TAU: f32 = 6.2831855f;

const glt_PI: f32 = 3.1415927f;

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
    let _e9 = n_1;
    n_1 = fract(((_e9 - (floor((_e9 / 251f)) * 251f)) * 0.1031f));
    let _e18 = n_1;
    let _e19 = n_1;
    n_1 = (_e18 * (_e19 + 33.33f));
    let _e23 = n_1;
    let _e24 = n_1;
    let _e25 = n_1;
    n_1 = (_e23 * (_e24 + _e25));
    let _e28 = n_1;
    return fract(_e28);
}

fn glt_h21_(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var q: vec3<f32>;

    p_5 = p_4;
    let _e9 = p_5;
    q = fract((vec3<f32>(_e9.xyx) * 0.1031f));
    let _e16 = q;
    let _e17 = q;
    let _e18 = q;
    q = (_e16 + vec3(dot(_e17, (_e18.yzx + vec3(33.33f)))));
    let _e26 = q;
    let _e28 = q;
    let _e31 = q;
    return fract(((_e26.x + _e28.y) * _e31.z));
}

fn glt_zz(x: f32) -> f32 {
    var x_1: f32;
    var i: f32;

    x_1 = x;
    let _e9 = x_1;
    i = floor(_e9);
    let _e12 = i;
    let _e13 = glt_h11_(_e12);
    let _e14 = i;
    let _e17 = glt_h11_((_e14 + 1f));
    let _e18 = x_1;
    let _e19 = i;
    return (mix(_e13, _e17, (_e18 - _e19)) - 0.5f);
}

fn glt_vn(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i_1: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e9 = p_7;
    i_1 = floor(_e9);
    let _e12 = p_7;
    let _e13 = i_1;
    f = (_e12 - _e13);
    let _e16 = f;
    let _e17 = f;
    let _e20 = f;
    f = (_e16 * (_e17 * (vec2(3f) - (2f * _e20))));
    let _e26 = i_1;
    let _e27 = glt_h21_(_e26);
    let _e28 = i_1;
    let _e33 = glt_h21_((_e28 + vec2<f32>(1f, 0f)));
    let _e34 = f;
    let _e37 = i_1;
    let _e42 = glt_h21_((_e37 + vec2<f32>(0f, 1f)));
    let _e43 = i_1;
    let _e47 = glt_h21_((_e43 + vec2(1f)));
    let _e48 = f;
    let _e51 = f;
    return mix(mix(_e27, _e33, _e34.x), mix(_e42, _e47, _e48.x), _e51.y);
}

fn glt_target_(n_2: f32, j: f32, k: f32) -> f32 {
    var n_3: f32;
    var j_1: f32;
    var k_1: f32;

    n_3 = n_2;
    j_1 = j;
    k_1 = k;
    let _e13 = j_1;
    let _e17 = j_1;
    let _e20 = k_1;
    let _e26 = glt_h11_((((_e17 * 7f) + (_e20 * 31f)) + 3f));
    let _e31 = n_3;
    return ((((_e13 + 0.5f) + (0.7f * (_e26 - 0.5f))) / _e31) * glt_TAU);
}

fn glt_wobble(r: f32, sc: f32, j_2: f32, k_2: f32) -> f32 {
    var r_1: f32;
    var sc_1: f32;
    var j_3: f32;
    var k_3: f32;
    var x_2: f32;

    r_1 = r;
    sc_1 = sc;
    j_3 = j_2;
    k_3 = k_2;
    let _e15 = r_1;
    let _e16 = sc_1;
    let _e20 = k_3;
    let _e24 = j_3;
    let _e28 = k_3;
    x_2 = ((((_e15 / _e16) * (14f + (8f * _e20))) + (_e24 * 13f)) + (_e28 * 50f));
    let _e33 = sc_1;
    let _e36 = k_3;
    let _e40 = x_2;
    let _e41 = glt_zz(_e40);
    let _e43 = x_2;
    let _e46 = glt_zz((_e43 * 3.1f));
    return ((_e33 * (0.03f - (0.004f * _e36))) * (_e41 + (0.4f * _e46)));
}

fn glt_tree(a: f32, r_2: f32, sc_2: f32) -> f32 {
    var a_1: f32;
    var r_3: f32;
    var sc_3: f32;
    var best: f32 = 9f;
    var n_4: f32 = 7f;
    var rk: f32 = 0f;
    var k_4: i32 = 0i;
    var fk: f32;
    var ci: f32;
    var o: i32;
    var j_4: f32;
    var tA: f32;
    var local: f32;
    var pA: f32;
    var local_1: f32;
    var fork: f32;
    var sa: f32;
    var da: f32;
    var lat: f32;

    a_1 = a;
    r_3 = r_2;
    sc_3 = sc_2;
    loop {
        let _e22 = k_4;
        if !((_e22 < 5i)) {
            break;
        }
        {
            let _e29 = k_4;
            fk = f32(_e29);
            let _e32 = r_3;
            let _e33 = rk;
            if (_e32 > _e33) {
                {
                    let _e35 = a_1;
                    let _e37 = n_4;
                    ci = floor(((_e35 / glt_TAU) * _e37));
                    o = -1i;
                    loop {
                        let _e44 = o;
                        if !((_e44 <= 1i)) {
                            break;
                        }
                        {
                            let _e51 = ci;
                            let _e52 = o;
                            let _e54 = (_e51 + f32(_e52));
                            let _e55 = n_4;
                            j_4 = (_e54 - (floor((_e54 / _e55)) * _e55));
                            let _e61 = n_4;
                            let _e62 = j_4;
                            let _e63 = fk;
                            let _e64 = glt_target_(_e61, _e62, _e63);
                            tA = _e64;
                            let _e66 = k_4;
                            if (_e66 == 0i) {
                                let _e69 = tA;
                                local = _e69;
                            } else {
                                let _e70 = n_4;
                                let _e73 = j_4;
                                let _e77 = fk;
                                let _e80 = glt_target_((_e70 * 0.5f), floor((_e73 * 0.5f)), (_e77 - 1f));
                                local = _e80;
                            }
                            let _e82 = local;
                            pA = _e82;
                            let _e84 = pA;
                            let _e85 = tA;
                            let _e86 = pA;
                            let _e88 = ((_e85 - _e86) + glt_PI);
                            tA = ((_e84 + (_e88 - (floor((_e88 / glt_TAU)) * glt_TAU))) - glt_PI);
                            let _e95 = k_4;
                            if (_e95 == 0i) {
                                local_1 = 1f;
                            } else {
                                let _e99 = rk;
                                let _e100 = rk;
                                let _e102 = sc_3;
                                let _e105 = r_3;
                                local_1 = smoothstep(_e99, (_e100 + (0.08f * _e102)), _e105);
                            }
                            let _e108 = local_1;
                            fork = _e108;
                            let _e110 = pA;
                            let _e111 = tA;
                            let _e112 = fork;
                            sa = mix(_e110, _e111, _e112);
                            let _e115 = a_1;
                            let _e116 = sa;
                            let _e118 = ((_e115 - _e116) + glt_PI);
                            da = ((_e118 - (floor((_e118 / glt_TAU)) * glt_TAU)) - glt_PI);
                            let _e125 = r_3;
                            let _e126 = sc_3;
                            let _e127 = j_4;
                            let _e128 = fk;
                            let _e129 = glt_wobble(_e125, _e126, _e127, _e128);
                            lat = _e129;
                            let _e131 = k_4;
                            if (_e131 > 0i) {
                                let _e134 = r_3;
                                let _e135 = sc_3;
                                let _e136 = j_4;
                                let _e140 = fk;
                                let _e143 = glt_wobble(_e134, _e135, floor((_e136 * 0.5f)), (_e140 - 1f));
                                let _e144 = lat;
                                let _e145 = fork;
                                lat = mix(_e143, _e144, _e145);
                            }
                            let _e147 = best;
                            let _e148 = da;
                            let _e149 = r_3;
                            let _e151 = lat;
                            let _e156 = fk;
                            best = min(_e147, (abs(((_e148 * _e149) - _e151)) * (1f + (0.5f * _e156))));
                        }
                        continuing {
                            let _e48 = o;
                            o = (_e48 + 1i);
                        }
                    }
                }
            }
            let _e161 = n_4;
            n_4 = (_e161 * 2f);
            let _e164 = rk;
            let _e165 = sc_3;
            let _e168 = fk;
            rk = (_e164 + (_e165 * (0.08f + (0.05f * _e168))));
        }
        continuing {
            let _e26 = k_4;
            k_4 = (_e26 + 1i);
        }
    }
    let _e173 = best;
    return _e173;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_8: f32;
    var R: f32;
    var c: vec2<f32>;
    var P: vec2<f32>;
    var r_4: f32;
    var a_2: f32;
    var reach: f32;
    var A: vec4<f32>;
    var B: vec4<f32>;
    var d: f32;
    var luma: f32;
    var T: f32;
    var e: f32;
    var on: f32;
    var lag: f32 = 0.13f;
    var hole: f32;
    var singe: f32;
    var charred: f32;
    var col: vec3<f32>;
    var front: f32;
    var tip: f32;
    var edge: f32;
    var b: vec3<f32>;

    uv_1 = uv;
    let _e9 = glt_progress;
    p_8 = _e9;
    let _e11 = glt_ratio;
    R = _e11;
    let _e16 = R;
    c = vec2<f32>((0.5f * _e16), 0f);
    let _e23 = uv_1;
    let _e25 = R;
    let _e27 = uv_1;
    let _e30 = c;
    P = (vec2<f32>((_e23.x * _e25), _e27.y) - _e30);
    let _e33 = P;
    r_4 = length(_e33);
    let _e36 = P;
    let _e38 = P;
    a_2 = (atan2(_e36.y, (_e38.x + 0.000001f)) + glt_PI);
    let _e45 = c;
    let _e46 = R;
    let _e49 = c;
    reach = length(max(_e45, (vec2<f32>(_e46, 1f) - _e49)));
    let _e54 = uv_1;
    let _e55 = glt_getFromColor(_e54);
    A = _e55;
    let _e57 = uv_1;
    let _e58 = glt_getToColor(_e57);
    B = _e58;
    let _e60 = a_2;
    let _e61 = r_4;
    let _e62 = reach;
    let _e63 = glt_tree(_e60, _e61, _e62);
    d = _e63;
    let _e65 = A;
    luma = dot(_e65.xyz, vec3<f32>(0.299f, 0.587f, 0.114f));
    let _e74 = r_4;
    let _e76 = reach;
    let _e79 = d;
    let _e81 = reach;
    let _e95 = luma;
    let _e99 = P;
    let _e102 = glt_vn((_e99 * 30f));
    T = (((((0.5f * _e74) / _e76) + (0.6f * (sqrt((clamp((_e79 / (0.12f * _e81)), 0f, 0.36f) + 0.03f)) - 0.1732f))) + (0.05f * _e95)) + (0.03f * _e102));
    let _e106 = T;
    let _e107 = p_8;
    let _e113 = p_8;
    e = (_e106 - (((_e107 * 1.04f) - 0.02f) + (0.05f * sin((glt_PI * _e113)))));
    let _e122 = p_8;
    let _e127 = p_8;
    on = (smoothstep(0f, 0.05f, _e122) * (1f - smoothstep(0.85f, 1f, _e127)));
    let _e135 = lag;
    let _e139 = lag;
    let _e143 = e;
    hole = (1f - smoothstep((-(_e135) - 0.004f), (-(_e139) + 0.004f), _e143));
    let _e150 = e;
    let _e153 = on;
    singe = ((1f - smoothstep(0f, 0.07f, _e150)) * _e153);
    let _e160 = e;
    charred = (1f - smoothstep(-0.01f, 0.004f, _e160));
    let _e164 = A;
    let _e166 = A;
    let _e173 = singe;
    col = mix(_e164.xyz, (_e166.xyz * vec3<f32>(0.7f, 0.5f, 0.32f)), vec3((_e173 * 0.6f)));
    let _e179 = col;
    let _e180 = A;
    let _e189 = charred;
    col = mix(_e179, ((_e180.xyz * 0.12f) + vec3<f32>(0.06f, 0.03f, 0.015f)), vec3((_e189 * 0.92f)));
    let _e194 = e;
    let _e200 = on;
    front = (exp((-(abs(_e194)) * 90f)) * _e200);
    let _e203 = d;
    let _e205 = reach;
    tip = exp(((-(_e203) / _e205) * 45f));
    let _e211 = e;
    let _e212 = lag;
    let _e219 = on;
    edge = (exp((-(abs((_e211 + _e212))) * 90f)) * _e219);
    let _e222 = col;
    let _e224 = front;
    let _e234 = tip;
    col = (_e222 + ((1.4f * _e224) * mix(vec3<f32>(1f, 0.4f, 0.06f), vec3<f32>(1f, 0.85f, 0.55f), vec3(_e234))));
    let _e239 = col;
    let _e240 = edge;
    let _e248 = P;
    let _e251 = p_8;
    let _e256 = glt_vn(((_e248 * 90f) + vec2((_e251 * 20f))));
    col = (_e239 + ((_e240 * vec3<f32>(0.9f, 0.3f, 0.04f)) * (0.6f + (0.4f * _e256))));
    let _e261 = B;
    let _e265 = e;
    let _e266 = lag;
    let _e272 = on;
    let _e277 = edge;
    b = ((_e261.xyz * (1f - ((0.5f * exp(((_e265 + _e266) * 60f))) * _e272))) + ((0.5f * _e277) * vec3<f32>(0.9f, 0.3f, 0.04f)));
    let _e286 = col;
    let _e287 = b;
    let _e288 = hole;
    let _e295 = clamp(mix(_e286, _e287, vec3(_e288)), vec3(0f), vec3(1f));
    let _e296 = A;
    let _e298 = B;
    let _e300 = hole;
    return vec4<f32>(_e295.x, _e295.y, _e295.z, mix(_e296.w, _e298.w, _e300));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
