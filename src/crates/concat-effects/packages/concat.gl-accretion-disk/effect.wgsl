// SPDX-License-Identifier: MIT
// AccretionDisk from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_tilt: f32 = 1.36f;

const glt_holeSize: f32 = 0.085f;

const glt_glow: f32 = 0.8f;

const glt_hole: vec4<f32> = vec4<f32>(0f, 0f, 0f, 1f);

const glt_STEPS: i32 = 40i;

const glt_H: f32 = 0.17f;

const glt_DIST: f32 = 1.6f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_heating() -> f32 {
    let _e12 = glt_progress;
    return smoothstep(0.06f, 0.4f, _e12);
}

fn glt_mirrored(u: vec2<f32>) -> vec2<f32> {
    var u_1: vec2<f32>;

    u_1 = u;
    let _e14 = u_1;
    let _e16 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e14 - (floor((_e14 / _e16)) * _e16)))));
}

fn glt_hash(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var q: vec3<f32>;

    p_5 = p_4;
    let _e12 = p_5;
    q = fract((vec3<f32>(_e12.xyx) * 0.1031f));
    let _e19 = q;
    let _e20 = q;
    let _e21 = q;
    q = (_e19 + vec3(dot(_e20, (_e21.yzx + vec3(33.33f)))));
    let _e29 = q;
    let _e31 = q;
    let _e34 = q;
    return fract(((_e29.x + _e31.y) * _e34.z));
}

fn glt_noise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e12 = p_7;
    i = floor(_e12);
    let _e15 = p_7;
    let _e16 = i;
    f = (_e15 - _e16);
    let _e19 = f;
    let _e20 = f;
    let _e24 = f;
    f = ((_e19 * _e20) * (vec2(3f) - (2f * _e24)));
    let _e29 = i;
    let _e30 = glt_hash(_e29);
    let _e31 = i;
    let _e36 = glt_hash((_e31 + vec2<f32>(1f, 0f)));
    let _e37 = f;
    let _e40 = i;
    let _e45 = glt_hash((_e40 + vec2<f32>(0f, 1f)));
    let _e46 = i;
    let _e50 = glt_hash((_e46 + vec2(1f)));
    let _e51 = f;
    let _e54 = f;
    return mix(mix(_e30, _e36, _e37.x), mix(_e45, _e50, _e51.x), _e54.y);
}

fn glt_turn(v: vec2<f32>, a: f32) -> vec2<f32> {
    var v_1: vec2<f32>;
    var a_1: f32;

    v_1 = v;
    a_1 = a;
    let _e14 = v_1;
    let _e16 = a_1;
    let _e19 = v_1;
    let _e21 = a_1;
    let _e25 = v_1;
    let _e27 = a_1;
    let _e30 = v_1;
    let _e32 = a_1;
    return vec2<f32>(((_e14.x * cos(_e16)) - (_e19.y * sin(_e21))), ((_e25.x * sin(_e27)) + (_e30.y * cos(_e32))));
}

fn glt_pm(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e12 = c_1;
    let _e14 = c_1;
    let _e16 = (_e12.xyz * _e14.w);
    let _e17 = c_1;
    return vec4<f32>(_e16.x, _e16.y, _e16.z, _e17.w);
}

fn glt_material(d: vec2<f32>, r: f32, asp: vec2<f32>) -> vec4<f32> {
    var d_1: vec2<f32>;
    var r_1: f32;
    var asp_1: vec2<f32>;
    var hot: f32;
    var w: vec2<f32>;
    var b: vec2<f32>;

    d_1 = d;
    r_1 = r;
    asp_1 = asp;
    let _e16 = glt_heating();
    hot = _e16;
    let _e18 = d_1;
    let _e21 = hot;
    let _e23 = glt_progress;
    let _e25 = r_1;
    let _e32 = glt_turn(_e18, (((-2.2f * _e21) * _e23) * pow(max(_e25, 0.06f), -1.1f)));
    w = _e32;
    let _e35 = w;
    let _e37 = asp_1;
    b = ((2f * _e35) / _e37);
    let _e40 = b;
    let _e41 = b;
    b = (_e40 * _e41);
    let _e43 = w;
    let _e45 = hot;
    let _e46 = b;
    let _e47 = b;
    w = (_e43 / vec2(pow((1f + (_e45 * dot(_e46, _e47))), 0.25f)));
    let _e55 = w;
    let _e56 = asp_1;
    let _e61 = glt_mirrored(((_e55 / _e56) + vec2(0.5f)));
    let _e62 = glt_getFromColor(_e61);
    let _e63 = glt_pm(_e62);
    return _e63;
}

fn glt_diskCover(r_2: f32, rs: f32, rOut: f32) -> f32 {
    var r_3: f32;
    var rs_1: f32;
    var rOut_1: f32;

    r_3 = r_2;
    rs_1 = rs;
    rOut_1 = rOut;
    let _e17 = rs_1;
    let _e22 = rs_1;
    let _e26 = r_3;
    let _e27 = rs_1;
    let _e34 = rOut_1;
    let _e36 = rOut_1;
    let _e37 = r_3;
    let _e43 = rOut_1;
    return ((smoothstep(((2.4f * _e17) - 0.0001f), ((3.1f * _e22) + 0.0001f), (_e26 + step(_e27, 0f))) * (1f - smoothstep((0.82f * _e34), _e36, _e37))) * smoothstep(0.001f, 0.02f, _e43));
}

fn glt_disk(d_2: vec2<f32>, rs_2: f32, rOut_2: f32, st: f32, asp_2: vec2<f32>) -> vec4<f32> {
    var d_3: vec2<f32>;
    var rs_3: f32;
    var rOut_3: f32;
    var st_1: f32;
    var asp_3: vec2<f32>;
    var hot_1: f32;
    var r_4: f32;
    var inner: f32;
    var e: vec2<f32>;
    var c_2: vec4<f32>;
    var s: vec2<f32>;
    var lanes: f32;
    var beam: f32;
    var heat: f32;

    d_3 = d_2;
    rs_3 = rs_2;
    rOut_3 = rOut_2;
    st_1 = st;
    asp_3 = asp_2;
    let _e20 = glt_heating();
    hot_1 = _e20;
    let _e22 = d_3;
    r_4 = length(_e22);
    let _e26 = rs_3;
    inner = (2.6f * _e26);
    let _e30 = hot_1;
    let _e32 = d_3;
    let _e34 = r_4;
    e = (((0.0035f * _e30) * _e32) / vec2(max(_e34, 0.0001f)));
    let _e41 = d_3;
    let _e43 = e;
    let _e46 = r_4;
    let _e48 = e;
    let _e52 = asp_3;
    let _e53 = glt_material((_e41 - (1.5f * _e43)), (_e46 - (1.5f * length(_e48))), _e52);
    let _e54 = d_3;
    let _e56 = e;
    let _e59 = r_4;
    let _e61 = e;
    let _e65 = asp_3;
    let _e66 = glt_material((_e54 - (0.5f * _e56)), (_e59 - (0.5f * length(_e61))), _e65);
    let _e68 = d_3;
    let _e70 = e;
    let _e73 = r_4;
    let _e75 = e;
    let _e79 = asp_3;
    let _e80 = glt_material((_e68 + (0.5f * _e70)), (_e73 + (0.5f * length(_e75))), _e79);
    let _e82 = d_3;
    let _e84 = e;
    let _e87 = r_4;
    let _e89 = e;
    let _e93 = asp_3;
    let _e94 = glt_material((_e82 + (1.5f * _e84)), (_e87 + (1.5f * length(_e89))), _e93);
    c_2 = (0.25f * (((_e53 + _e66) + _e80) + _e94));
    let _e98 = d_3;
    let _e99 = r_4;
    let _e106 = glt_progress;
    let _e108 = r_4;
    let _e115 = glt_turn((_e98 / vec2(max(_e99, 0.0001f))), ((-2f * _e106) * pow(max(_e108, 0.06f), -1.1f)));
    s = _e115;
    let _e117 = r_4;
    let _e122 = glt_noise(vec2<f32>((_e117 * 46f), 7f));
    let _e126 = r_4;
    let _e131 = glt_noise(vec2<f32>((_e126 * 95f), 3f));
    lanes = ((_e122 * 0.6f) + (0.4f * _e131));
    let _e135 = lanes;
    let _e138 = s;
    let _e144 = r_4;
    let _e149 = glt_noise((((_e138 * 4f) + vec2(8f)) + vec2((_e144 * 9f))));
    lanes = (_e135 * (0.75f + (0.5f * _e149)));
    let _e153 = c_2;
    let _e155 = c_2;
    let _e160 = lanes;
    let _e163 = hot_1;
    let _e167 = (_e155.xyz * mix(1f, (0.45f + (1.3f * _e160)), (_e163 * 0.6f)));
    c_2.x = _e167.x;
    c_2.y = _e167.y;
    c_2.z = _e167.z;
    let _e176 = st_1;
    let _e178 = hot_1;
    let _e180 = d_3;
    let _e183 = r_4;
    beam = (1f + ((((0.55f * _e176) * _e178) * _e180.x) / max(_e183, 0.05f)));
    let _e189 = hot_1;
    let _e191 = r_4;
    let _e192 = inner;
    heat = ((_e189 * glt_glow) * exp((-(max((_e191 - _e192), 0f)) * 5.5f)));
    let _e202 = c_2;
    let _e204 = c_2;
    let _e206 = beam;
    let _e208 = heat;
    let _e209 = c_2;
    let _e212 = c_2;
    let _e223 = beam;
    let _e226 = lanes;
    let _e229 = ((_e204.xyz * _e206) + ((((_e208 * (_e209.xyz + vec3((0.25f * _e212.w)))) * vec3<f32>(1.9f, 1.1f, 0.5f)) * _e223) * (0.4f + _e226)));
    c_2.x = _e229.x;
    c_2.y = _e229.y;
    c_2.z = _e229.z;
    let _e236 = c_2;
    return _e236;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_8: f32;
    var asp_4: vec2<f32>;
    var lean: f32;
    var rs_4: f32;
    var hot_2: f32;
    var rOut_4: f32;
    var ct: f32;
    var st_2: f32;
    var roll: f32;
    var s_1: vec2<f32>;
    var ex: vec3<f32> = vec3<f32>(1f, 0f, 0f);
    var ey: vec3<f32>;
    var ez: vec3<f32>;
    var sl: f32;
    var et: vec3<f32>;
    var u_2: f32 = 0.625f;
    var v_2: f32;
    var invB2_: f32;
    var cr: vec2<f32>;
    var escaped: f32 = 0f;
    var hitA: vec3<f32> = vec3(0f);
    var hitB: vec3<f32> = vec3(0f);
    var dir: vec3<f32>;
    var cH: f32 = 0.9855848f;
    var sH: f32 = 0.16918235f;
    var i_1: i32 = 0i;
    var f_1: vec2<f32>;
    var un: f32;
    var vn: f32;
    var g: vec2<f32>;
    var uc: f32;
    var at: vec2<f32>;
    var hit: vec3<f32>;
    var e_1: vec2<f32>;
    var cd: vec3<f32>;
    var far: f32;
    var z1_: f32;
    var q_1: f32;
    var local: f32;
    var rho: f32;
    var sk: vec2<f32>;
    var sky: vec4<f32>;
    var shade: f32;
    var blur: vec4<f32>;
    var b_1: f32;
    var bc: f32;
    var ring: f32;
    var clear: f32;
    var acc: vec4<f32>;
    var kA: f32;
    var kB: f32;
    var local_1: vec4<f32>;

    uv_1 = uv;
    let _e12 = glt_progress;
    p_8 = _e12;
    let _e14 = glt_ratio;
    asp_4 = vec2<f32>(_e14, 1f);
    let _e20 = p_8;
    lean = (glt_tilt * smoothstep(0.04f, 0.55f, _e20));
    let _e27 = glt_ratio;
    let _e34 = p_8;
    let _e40 = p_8;
    rs_4 = (((glt_holeSize * min(1f, (0.35f + (0.65f * _e27)))) * smoothstep(0.02f, 0.4f, _e34)) * (1f - smoothstep(0.62f, 1f, _e40)));
    let _e45 = glt_heating();
    hot_2 = _e45;
    let _e52 = p_8;
    let _e61 = p_8;
    let _e69 = p_8;
    rOut_4 = max(0.001f, (((2.3f * pow((1f - smoothstep(0.12f, 0.92f, _e52)), 1.1f)) - (0.12f * smoothstep(0.6f, 0.95f, _e61))) + (6f * (1f - smoothstep(0f, 0.16f, _e69)))));
    let _e76 = lean;
    ct = cos(_e76);
    let _e79 = lean;
    st_2 = sin(_e79);
    let _e85 = p_8;
    let _e91 = p_8;
    roll = ((0.22f * smoothstep(0.1f, 0.5f, _e85)) * (1f - smoothstep(0.65f, 1f, _e91)));
    let _e96 = uv_1;
    let _e100 = asp_4;
    let _e102 = roll;
    let _e103 = glt_turn(((_e96 - vec2(0.5f)) * _e100), _e102);
    s_1 = _e103;
    let _e111 = ct;
    let _e112 = st_2;
    ey = vec3<f32>(0f, _e111, _e112);
    let _e116 = st_2;
    let _e118 = ct;
    ez = vec3<f32>(0f, -(_e116), _e118);
    let _e121 = s_1;
    sl = max(length(_e121), 0.0001f);
    let _e126 = ex;
    let _e127 = s_1;
    let _e130 = ey;
    let _e131 = s_1;
    let _e135 = sl;
    et = (((_e126 * _e127.x) + (_e130 * _e131.y)) / vec3(_e135));
    let _e143 = u_2;
    let _e145 = sl;
    v_2 = ((_e143 * glt_DIST) / _e145);
    let _e148 = u_2;
    let _e149 = u_2;
    let _e152 = rs_4;
    let _e153 = u_2;
    let _e157 = v_2;
    let _e158 = v_2;
    invB2_ = (((_e148 * _e149) * (1f - (_e152 * _e153))) + (_e157 * _e158));
    let _e162 = et;
    let _e165 = ez;
    cr = normalize(vec2<f32>(-(_e162.z), _e165.z));
    let _e178 = ez;
    dir = -(_e178);
    loop {
        let _e189 = i_1;
        if !((_e189 < glt_STEPS)) {
            break;
        }
        {
            let _e195 = i_1;
            let _e199 = i_1;
            f_1 = vec2<f32>(cos((f32(_e195) * glt_H)), sin((f32(_e199) * glt_H)));
            let _e205 = v_2;
            let _e209 = rs_4;
            let _e211 = u_2;
            let _e213 = u_2;
            v_2 = (_e205 + (((0.1275f * _e209) * _e211) * _e213));
            let _e216 = u_2;
            let _e217 = cH;
            let _e219 = v_2;
            let _e220 = sH;
            un = ((_e216 * _e217) + (_e219 * _e220));
            let _e224 = v_2;
            let _e225 = cH;
            let _e227 = u_2;
            let _e228 = sH;
            vn = ((_e224 * _e225) - (_e227 * _e228));
            let _e232 = f_1;
            let _e234 = cr;
            let _e237 = f_1;
            let _e239 = cr;
            let _e243 = f_1;
            let _e245 = cr;
            let _e248 = f_1;
            let _e250 = cr;
            g = vec2<f32>(((_e232.x * _e234.x) + (_e237.y * _e239.y)), ((_e243.x * _e245.y) - (_e248.y * _e250.x)));
            let _e256 = g;
            if (_e256.x < 0f) {
                let _e260 = g;
                g = -(_e260);
            }
            let _e262 = u_2;
            let _e263 = g;
            let _e266 = v_2;
            let _e267 = g;
            uc = ((_e262 * _e263.x) + (_e266 * _e267.y));
            let _e272 = g;
            let _e276 = g;
            let _e278 = sH;
            let _e281 = uc;
            if (((_e272.y > 0f) && (_e276.y <= _e278)) && (_e281 > 0f)) {
                {
                    let _e285 = f_1;
                    let _e287 = g;
                    let _e290 = f_1;
                    let _e292 = g;
                    let _e296 = f_1;
                    let _e298 = g;
                    let _e301 = f_1;
                    let _e303 = g;
                    let _e308 = uc;
                    at = (vec2<f32>(((_e285.x * _e287.x) - (_e290.y * _e292.y)), ((_e296.y * _e298.x) + (_e301.x * _e303.y))) / vec2(_e308));
                    let _e312 = ez;
                    let _e314 = at;
                    let _e317 = et;
                    let _e319 = at;
                    let _e323 = ez;
                    let _e325 = at;
                    let _e328 = et;
                    let _e330 = at;
                    hit = vec3<f32>(((_e312.x * _e314.x) + (_e317.x * _e319.y)), ((_e323.y * _e325.x) + (_e328.y * _e330.y)), 1f);
                    let _e337 = hitA;
                    if (_e337.z < 0.5f) {
                        let _e341 = hit;
                        hitA = _e341;
                    } else {
                        let _e342 = hitB;
                        if (_e342.z < 0.5f) {
                            let _e346 = hit;
                            hitB = _e346;
                        }
                    }
                }
            }
            let _e347 = un;
            if (_e347 <= 0f) {
                {
                    let _e350 = v_2;
                    let _e352 = u_2;
                    e_1 = normalize(vec2<f32>(-(_e350), _e352));
                    let _e356 = ez;
                    let _e357 = f_1;
                    let _e359 = e_1;
                    let _e362 = f_1;
                    let _e364 = e_1;
                    let _e369 = et;
                    let _e370 = f_1;
                    let _e372 = e_1;
                    let _e375 = f_1;
                    let _e377 = e_1;
                    dir = ((_e356 * ((_e357.x * _e359.x) - (_e362.y * _e364.y))) + (_e369 * ((_e370.y * _e372.x) + (_e375.x * _e377.y))));
                    escaped = 1f;
                    break;
                }
            }
            let _e384 = un;
            u_2 = _e384;
            let _e385 = vn;
            let _e389 = rs_4;
            let _e391 = u_2;
            let _e393 = u_2;
            v_2 = (_e385 + (((0.1275f * _e389) * _e391) * _e393));
            let _e396 = u_2;
            let _e397 = rs_4;
            if ((_e396 * _e397) > 1f) {
                break;
            }
        }
        continuing {
            let _e192 = i_1;
            i_1 = (_e192 + 1i);
        }
    }
    let _e401 = dir;
    let _e402 = ex;
    let _e404 = dir;
    let _e405 = ey;
    let _e407 = dir;
    let _e408 = ez;
    cd = vec3<f32>(dot(_e401, _e402), dot(_e404, _e405), -(dot(_e407, _e408)));
    let _e414 = asp_4;
    far = ((0.55f * length(_e414)) / glt_DIST);
    let _e421 = far;
    let _e422 = far;
    z1_ = (1f / sqrt((1f + (_e421 * _e422))));
    let _e429 = cd;
    let _e431 = z1_;
    q_1 = max((1f - (_e429.z / _e431)), 0f);
    let _e437 = cd;
    let _e439 = z1_;
    if (_e437.z > _e439) {
        let _e441 = cd;
        let _e444 = cd;
        local = (length(_e441.xy) / _e444.z);
    } else {
        let _e447 = far;
        let _e450 = z1_;
        let _e451 = z1_;
        let _e456 = q_1;
        let _e460 = q_1;
        local = (_e447 + (((1f / sqrt((1f - (_e450 * _e451)))) * _e456) / (1f + (12f * _e460))));
    }
    let _e466 = local;
    rho = _e466;
    let _e468 = cd;
    let _e474 = rho;
    let _e477 = roll;
    let _e479 = glt_turn(((normalize((_e468.xy + vec2(0.000001f))) * _e474) * glt_DIST), -(_e477));
    sk = _e479;
    let _e481 = sk;
    let _e482 = asp_4;
    let _e487 = glt_mirrored(((_e481 / _e482) + vec2(0.5f)));
    let _e488 = glt_getToColor(_e487);
    let _e489 = glt_pm(_e488);
    sky = _e489;
    let _e493 = p_8;
    let _e498 = p_8;
    shade = (smoothstep(0.1f, 0.4f, _e493) * (1f - smoothstep(0.6f, 0.95f, _e498)));
    let _e503 = sky;
    let _e505 = sky;
    let _e509 = shade;
    let _e512 = (_e505.xyz * (1f - (0.28f * _e509)));
    sky.x = _e512.x;
    sky.y = _e512.y;
    sky.z = _e512.z;
    let _e523 = glt_getToColor(vec2<f32>(0.3f, 0.6f));
    let _e527 = glt_getToColor(vec2<f32>(0.7f, 0.4f));
    let _e530 = glt_pm((0.5f * (_e523 + _e527)));
    blur = _e530;
    let _e533 = blur;
    let _e535 = (0.35f * _e533.xyz);
    let _e536 = blur;
    let _e542 = sky;
    let _e546 = cd;
    sky = mix(vec4<f32>(_e535.x, _e535.y, _e535.z, _e536.w), _e542, vec4(smoothstep(-0.4f, 0.5f, _e546.z)));
    let _e552 = invB2_;
    b_1 = (1f / sqrt(max(_e552, 0.000001f)));
    let _e559 = rs_4;
    bc = (2.598f * _e559);
    let _e562 = hot_2;
    let _e564 = b_1;
    let _e565 = bc;
    let _e572 = rs_4;
    let _e580 = rs_4;
    ring = (((glt_glow * _e562) * exp((-(max((_e564 - _e565), 0f)) / (0.004f + (0.25f * _e572))))) * smoothstep(0f, 0.02f, _e580));
    let _e584 = sky;
    let _e586 = sky;
    let _e588 = ring;
    let _e594 = sky;
    let _e597 = (_e586.xyz + ((_e588 * vec3<f32>(0.75f, 0.5f, 0.28f)) * _e594.w));
    sky.x = _e597.x;
    sky.y = _e597.y;
    sky.z = _e597.z;
    let _e604 = escaped;
    let _e605 = bc;
    let _e608 = bc;
    let _e611 = b_1;
    let _e612 = rs_4;
    clear = (_e604 * smoothstep((_e605 - 0.0015f), (_e608 + 0.0015f), (_e611 + step(_e612, 0f))));
    let _e619 = glt_pm(glt_hole);
    let _e620 = sky;
    let _e621 = clear;
    acc = mix(_e619, _e620, vec4(_e621));
    let _e625 = hitA;
    let _e627 = hitA;
    let _e630 = rs_4;
    let _e631 = rOut_4;
    let _e632 = glt_diskCover(length(_e627.xy), _e630, _e631);
    kA = (_e625.z * _e632);
    let _e635 = hitB;
    let _e637 = hitB;
    let _e640 = rs_4;
    let _e641 = rOut_4;
    let _e642 = glt_diskCover(length(_e637.xy), _e640, _e641);
    kB = (_e635.z * _e642);
    let _e645 = kB;
    if (_e645 > 0f) {
        let _e648 = acc;
        let _e649 = hitB;
        let _e651 = rs_4;
        let _e652 = rOut_4;
        let _e653 = st_2;
        let _e654 = asp_4;
        let _e655 = glt_disk(_e649.xy, _e651, _e652, _e653, _e654);
        let _e656 = kB;
        acc = mix(_e648, _e655, vec4(_e656));
    }
    let _e659 = kA;
    if (_e659 > 0f) {
        let _e662 = acc;
        let _e663 = hitA;
        let _e665 = rs_4;
        let _e666 = rOut_4;
        let _e667 = st_2;
        let _e668 = asp_4;
        let _e669 = glt_disk(_e663.xy, _e665, _e666, _e667, _e668);
        let _e670 = kA;
        acc = mix(_e662, _e669, vec4(_e670));
    }
    let _e673 = acc;
    if (_e673.w > 0f) {
        let _e677 = acc;
        let _e679 = acc;
        let _e685 = min((_e677.xyz / vec3(_e679.w)), vec3(1f));
        let _e686 = acc;
        local_1 = vec4<f32>(_e685.x, _e685.y, _e685.z, _e686.w);
    } else {
        local_1 = vec4(0f);
    }
    let _e695 = local_1;
    return _e695;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
