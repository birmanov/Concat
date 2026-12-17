// SPDX-License-Identifier: MIT
// Bite from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_bites: i32 = 6i;

const glt_jolt: f32 = 0.6f;

const glt_shading: f32 = 0.6f;

const glt_START: f32 = 0.04f;

const glt_LAST: f32 = 0.74f;

const glt_SNAP: f32 = 0.06f;

const glt_CRUMB_LIFE: f32 = 0.26f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(n: f32) -> f32 {
    var n_1: f32;

    n_1 = n;
    let _e12 = n_1;
    n_1 = fract((_e12 * 0.1031f));
    let _e16 = n_1;
    let _e17 = n_1;
    n_1 = (_e16 * (_e17 + 33.33f));
    let _e21 = n_1;
    let _e22 = n_1;
    let _e23 = n_1;
    n_1 = (_e21 * (_e22 + _e23));
    let _e26 = n_1;
    return fract(_e26);
}

fn glt_hash2_(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e12 = p_5;
    p3_ = fract((vec3<f32>(_e12.xyx) * 0.1031f));
    let _e19 = p3_;
    let _e20 = p3_;
    let _e21 = p3_;
    p3_ = (_e19 + vec3(dot(_e20, (_e21.yzx + vec3(33.33f)))));
    let _e29 = p3_;
    let _e31 = p3_;
    let _e34 = p3_;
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
    let _e30 = glt_hash2_(_e29);
    let _e31 = i;
    let _e36 = glt_hash2_((_e31 + vec2<f32>(1f, 0f)));
    let _e37 = f;
    let _e40 = i;
    let _e45 = glt_hash2_((_e40 + vec2<f32>(0f, 1f)));
    let _e46 = i;
    let _e51 = glt_hash2_((_e46 + vec2<f32>(1f, 1f)));
    let _e52 = f;
    let _e55 = f;
    return mix(mix(_e30, _e36, _e37.x), mix(_e45, _e51, _e52.x), _e55.y);
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e14 = v_1;
    let _e16 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e14 - (floor((_e14 / _e16)) * _e16)))));
}

fn glt_scale() -> f32 {
    let _e10 = glt_ratio;
    return min(_e10, 1f);
}

fn glt_biteCount() -> f32 {
    return 6f;
}

fn glt_biteStart(k: f32) -> f32 {
    var k_1: f32;

    k_1 = k;
    let _e12 = k_1;
    let _e17 = glt_biteCount();
    return (glt_START + ((_e12 * 0.7f) / _e17));
}

fn glt_biteRadius(k_2: f32) -> f32 {
    var k_3: f32;

    k_3 = k_2;
    let _e14 = k_3;
    let _e16 = glt_biteCount();
    let _e19 = glt_scale();
    return ((0.28f + ((0.22f * _e14) / _e16)) * _e19);
}

fn glt_biteDir(k_4: f32) -> vec2<f32> {
    var k_5: f32;
    var a: f32;

    k_5 = k_4;
    let _e13 = k_5;
    a = ((2.39996f * _e13) + 0.6f);
    let _e18 = a;
    let _e20 = a;
    return vec2<f32>(cos(_e18), sin(_e20));
}

fn glt_biteCenter(k_6: f32) -> vec2<f32> {
    var k_7: f32;
    var d: vec2<f32>;
    var h: vec2<f32>;
    var e: f32;
    var r: f32;

    k_7 = k_6;
    let _e12 = k_7;
    let _e13 = glt_biteDir(_e12);
    d = _e13;
    let _e16 = glt_ratio;
    h = vec2<f32>((0.5f * _e16), 0.5f);
    let _e21 = h;
    let _e23 = d;
    let _e29 = h;
    let _e31 = d;
    e = min((_e21.x / max(abs(_e23.x), 0.0001f)), (_e29.y / max(abs(_e31.y), 0.0001f)));
    let _e39 = k_7;
    let _e40 = glt_biteRadius(_e39);
    r = _e40;
    let _e42 = h;
    let _e43 = d;
    let _e44 = e;
    let _e45 = r;
    let _e47 = r;
    let _e50 = k_7;
    let _e52 = glt_biteCount();
    return (_e42 + (_e43 * ((_e44 + _e45) - (_e47 * (0.55f + ((0.6f * _e50) / _e52))))));
}

fn glt_teeth(d_1: vec2<f32>, r_1: f32, seed: f32) -> f32 {
    var d_2: vec2<f32>;
    var r_2: f32;
    var seed_1: f32;
    var n_2: vec2<f32>;
    var local: f32;
    var lobes: f32;

    d_2 = d_1;
    r_2 = r_1;
    seed_1 = seed;
    let _e16 = d_2;
    let _e17 = d_2;
    n_2 = (_e16 / vec2(max(length(_e17), 0.00001f)));
    let _e24 = d_2;
    let _e26 = d_2;
    if (abs(_e26.x) < 0.000001f) {
        local = 0.000001f;
    } else {
        let _e32 = d_2;
        local = _e32.x;
    }
    let _e35 = local;
    let _e39 = seed_1;
    lobes = abs(sin(((atan2(_e24.y, _e35) * 12f) + _e39)));
    let _e44 = d_2;
    let _e46 = r_2;
    let _e49 = lobes;
    let _e53 = n_2;
    let _e56 = seed_1;
    let _e61 = glt_noise(((_e53 * 9f) + vec2((_e56 * 3.7f))));
    return (length(_e44) - (_e46 * ((1f + (0.04f * _e49)) + (0.03f * _e61))));
}

fn glt_growth(t0_: f32) -> f32 {
    var t0_1: f32;
    var t: f32;

    t0_1 = t0_;
    let _e13 = glt_progress;
    let _e14 = t0_1;
    t = (1f - clamp(((_e13 - _e14) / glt_SNAP), 0f, 1f));
    let _e24 = t;
    let _e25 = t;
    let _e27 = t;
    let _e32 = glt_progress;
    let _e33 = t0_1;
    let _e35 = t0_1;
    return ((0.92f * (1f - ((_e24 * _e25) * _e27))) + (0.08f * clamp(((_e32 - _e33) / (glt_LAST - _e35)), 0f, 1f)));
}

fn glt_kick(tau: f32, toward: vec2<f32>) -> vec2<f32> {
    var tau_1: f32;
    var toward_1: vec2<f32>;

    tau_1 = tau;
    toward_1 = toward;
    let _e15 = tau_1;
    let _e17 = tau_1;
    let _e25 = tau_1;
    let _e30 = toward_1;
    return (((step(0f, _e15) * exp((-(max(_e17, 0f)) * 28f))) * sin((_e25 * 85f))) * _e30);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var s: f32;
    var P: vec2<f32>;
    var hc: vec2<f32>;
    var off: vec2<f32>;
    var cl: vec2<f32>;
    var rl: f32;
    var tl: f32;
    var lastGrowth: f32;
    var shake: vec2<f32>;
    var k_8: i32 = 0i;
    var fk: f32;
    var Q: vec2<f32>;
    var dm: f32;
    var sh: f32;
    var crumbUV: vec2<f32> = vec2(0f);
    var crumbShade: f32 = 1f;
    var ca: f32 = 0f;
    var k_9: i32 = 0i;
    var fk_1: f32;
    var t0_2: f32;
    var g: f32;
    var c: vec2<f32>;
    var r_3: f32;
    var tau_2: f32;
    var inward: vec2<f32>;
    var base: f32;
    var j: i32;
    var fj: f32;
    var h1_: f32;
    var h2_: f32;
    var h3_: f32;
    var a_1: f32;
    var o: vec2<f32>;
    var pos: vec2<f32>;
    var sz: f32;
    var rot: f32;
    var q: vec2<f32>;
    var cd: f32;
    var m: f32;
    var a_2: vec4<f32>;
    var rimW: f32;
    var rim: f32;
    var b: vec4<f32>;
    var caster: f32;
    var cover: f32;
    var col: vec4<f32>;
    var cr: vec4<f32>;
    var local_1: vec4<f32>;

    uv_1 = uv;
    let _e12 = glt_scale();
    s = _e12;
    let _e14 = uv_1;
    let _e16 = glt_ratio;
    let _e18 = uv_1;
    P = vec2<f32>((_e14.x * _e16), _e18.y);
    let _e23 = glt_ratio;
    hc = vec2<f32>((0.5f * _e23), 0.5f);
    let _e32 = s;
    off = (vec2<f32>(0.012f, -0.02f) * _e32);
    let _e37 = s;
    cl = vec2<f32>((-0.12f * _e37), 0.9f);
    let _e42 = glt_ratio;
    let _e45 = cl;
    rl = (length((vec2<f32>(_e42, 0f) - _e45)) + 0.1f);
    let _e52 = glt_progress;
    tl = (1f - clamp(((_e52 - glt_LAST) / 0.26f), 0f, 1f));
    let _e64 = tl;
    let _e65 = tl;
    lastGrowth = (1f - (_e64 * _e65));
    let _e69 = glt_progress;
    let _e71 = cl;
    let _e72 = hc;
    let _e75 = glt_kick((_e69 - glt_LAST), normalize((_e71 - _e72)));
    shake = _e75;
    loop {
        let _e79 = k_8;
        if !((_e79 < 9i)) {
            break;
        }
        {
            let _e86 = k_8;
            fk = f32(_e86);
            let _e89 = fk;
            let _e90 = glt_biteCount();
            if (_e89 >= _e90) {
                break;
            }
            let _e92 = shake;
            let _e93 = glt_progress;
            let _e94 = fk;
            let _e95 = glt_biteStart(_e94);
            let _e97 = fk;
            let _e98 = glt_biteDir(_e97);
            let _e99 = glt_kick((_e93 - _e95), _e98);
            shake = (_e92 + _e99);
        }
        continuing {
            let _e83 = k_8;
            k_8 = (_e83 + 1i);
        }
    }
    let _e101 = P;
    let _e102 = shake;
    let _e106 = s;
    Q = (_e101 - (((_e102 * 0.018f) * glt_jolt) * _e106));
    let _e110 = Q;
    let _e111 = cl;
    let _e113 = rl;
    let _e114 = lastGrowth;
    let _e117 = glt_teeth((_e110 - _e111), (_e113 * _e114), 3f);
    let _e120 = lastGrowth;
    dm = (_e117 + (0.05f * (1f - _e120)));
    let _e125 = Q;
    let _e126 = off;
    let _e128 = cl;
    let _e130 = rl;
    let _e131 = lastGrowth;
    let _e134 = glt_teeth(((_e125 - _e126) - _e128), (_e130 * _e131), 3f);
    let _e137 = lastGrowth;
    sh = (_e134 + (0.05f * (1f - _e137)));
    loop {
        let _e151 = k_9;
        if !((_e151 < 9i)) {
            break;
        }
        {
            let _e158 = k_9;
            fk_1 = f32(_e158);
            let _e161 = fk_1;
            let _e162 = glt_biteCount();
            if (_e161 >= _e162) {
                break;
            }
            let _e164 = fk_1;
            let _e165 = glt_biteStart(_e164);
            t0_2 = _e165;
            let _e167 = glt_progress;
            let _e168 = t0_2;
            if (_e167 < _e168) {
                break;
            }
            let _e170 = t0_2;
            let _e171 = glt_growth(_e170);
            g = _e171;
            let _e173 = fk_1;
            let _e174 = glt_biteCenter(_e173);
            c = _e174;
            let _e176 = fk_1;
            let _e177 = glt_biteRadius(_e176);
            r_3 = _e177;
            let _e179 = dm;
            let _e180 = Q;
            let _e181 = c;
            let _e183 = r_3;
            let _e184 = g;
            let _e186 = fk_1;
            let _e187 = glt_teeth((_e180 - _e181), (_e183 * _e184), _e186);
            let _e190 = g;
            dm = min(_e179, (_e187 + (0.05f * (1f - _e190))));
            let _e195 = sh;
            let _e196 = Q;
            let _e197 = off;
            let _e199 = c;
            let _e201 = r_3;
            let _e202 = g;
            let _e204 = fk_1;
            let _e205 = glt_teeth(((_e196 - _e197) - _e199), (_e201 * _e202), _e204);
            let _e208 = g;
            sh = min(_e195, (_e205 + (0.05f * (1f - _e208))));
            let _e213 = glt_progress;
            let _e214 = t0_2;
            tau_2 = (_e213 - _e214);
            let _e217 = tau_2;
            let _e220 = tau_2;
            if ((_e217 > 0f) && (_e220 < glt_CRUMB_LIFE)) {
                {
                    let _e223 = hc;
                    let _e224 = c;
                    inward = (_e223 - _e224);
                    let _e227 = inward;
                    let _e229 = inward;
                    base = atan2(_e227.y, _e229.x);
                    j = 0i;
                    loop {
                        let _e235 = j;
                        if !((_e235 < 5i)) {
                            break;
                        }
                        {
                            let _e242 = j;
                            fj = f32(_e242);
                            let _e245 = fk_1;
                            let _e248 = fj;
                            let _e252 = glt_hash(((_e245 * 7.13f) + (_e248 * 1.37f)));
                            h1_ = _e252;
                            let _e254 = fk_1;
                            let _e257 = fj;
                            let _e263 = glt_hash((((_e254 * 3.71f) + (_e257 * 5.19f)) + 11f));
                            h2_ = _e263;
                            let _e265 = fk_1;
                            let _e268 = fj;
                            let _e274 = glt_hash((((_e265 * 9.17f) + (_e268 * 2.31f)) + 23f));
                            h3_ = _e274;
                            let _e276 = base;
                            let _e277 = h1_;
                            a_1 = (_e276 + ((_e277 - 0.5f) * 1.6f));
                            let _e284 = c;
                            let _e285 = a_1;
                            let _e287 = a_1;
                            let _e290 = r_3;
                            let _e292 = g;
                            o = (_e284 + (((vec2<f32>(cos(_e285), sin(_e287)) * _e290) * _e292) * 0.98f));
                            let _e298 = o;
                            let _e299 = h2_;
                            let _e305 = h3_;
                            let _e308 = tau_2;
                            let _e310 = s;
                            let _e315 = tau_2;
                            let _e317 = tau_2;
                            pos = ((_e298 + ((vec2<f32>(((_e299 - 0.5f) * 0.5f), (0.25f * _e305)) * _e308) * _e310)) - vec2<f32>(0f, ((3.2f * _e315) * _e317)));
                            let _e324 = h3_;
                            let _e327 = s;
                            sz = ((0.007f + (0.01f * _e324)) * _e327);
                            let _e330 = h2_;
                            let _e333 = tau_2;
                            let _e334 = h1_;
                            rot = ((_e330 * 6.283f) + ((_e333 * (_e334 - 0.5f)) * 30f));
                            let _e342 = rot;
                            let _e344 = rot;
                            let _e346 = rot;
                            let _e349 = rot;
                            let _e354 = Q;
                            let _e355 = pos;
                            q = (mat2x2<f32>(vec2<f32>(cos(_e342), sin(_e344)), vec2<f32>(-(sin(_e346)), cos(_e349))) * (_e354 - _e355));
                            let _e359 = q;
                            let _e361 = q;
                            let _e364 = q;
                            let _e372 = sz;
                            cd = (mix(length(_e359), max(abs(_e361.x), abs((_e364.y * 1.3f))), 0.6f) - _e372);
                            let _e379 = cd;
                            let _e383 = tau_2;
                            let _e390 = tau_2;
                            m = (((1f - smoothstep(-0.0015f, 0.0015f, _e379)) * smoothstep(0f, glt_SNAP, _e383)) * (1f - smoothstep(0.156f, glt_CRUMB_LIFE, _e390)));
                            let _e395 = m;
                            let _e396 = ca;
                            if (_e395 > _e396) {
                                {
                                    let _e398 = m;
                                    ca = _e398;
                                    let _e399 = o;
                                    let _e400 = glt_ratio;
                                    crumbUV = (_e399 / vec2<f32>(_e400, 1f));
                                    let _e408 = q;
                                    let _e411 = sz;
                                    crumbShade = (0.62f + (0.3f * clamp((0.5f + ((0.5f * _e408.y) / _e411)), 0f, 1f)));
                                }
                            }
                        }
                        continuing {
                            let _e239 = j;
                            j = (_e239 + 1i);
                        }
                    }
                }
            }
        }
        continuing {
            let _e155 = k_9;
            k_9 = (_e155 + 1i);
        }
    }
    let _e419 = Q;
    let _e420 = glt_ratio;
    let _e424 = glt_mirror((_e419 / vec2<f32>(_e420, 1f)));
    let _e425 = glt_getFromColor(_e424);
    a_2 = _e425;
    let _e428 = s;
    rimW = (0.016f * _e428);
    let _e433 = rimW;
    let _e434 = dm;
    rim = (1f - smoothstep(0f, _e433, _e434));
    let _e438 = a_2;
    let _e440 = a_2;
    let _e446 = rim;
    let _e448 = rim;
    let _e452 = Q;
    let _e455 = glt_noise((_e452 * 60f));
    let _e460 = (_e440.xyz * (1f - (((0.33f * _e446) * _e448) * (0.7f + (0.3f * _e455)))));
    a_2.x = _e460.x;
    a_2.y = _e460.y;
    a_2.z = _e460.z;
    let _e467 = uv_1;
    let _e468 = glt_getToColor(_e467);
    b = _e468;
    let _e470 = Q;
    let _e471 = off;
    let _e473 = glt_ratio;
    let _e477 = glt_mirror(((_e470 - _e471) / vec2<f32>(_e473, 1f)));
    let _e478 = glt_getFromColor(_e477);
    caster = _e478.w;
    let _e481 = b;
    let _e483 = b;
    let _e489 = caster;
    let _e494 = sh;
    let _e498 = (_e483.xyz * (1f - ((0.3f * _e489) * smoothstep(-0.035f, 0.01f, _e494))));
    b.x = _e498.x;
    b.y = _e498.y;
    b.z = _e498.z;
    let _e505 = dm;
    cover = clamp(((_e505 * 400f) + 0.5f), 0f, 1f);
    let _e514 = b;
    let _e516 = b;
    let _e518 = (_e514.xyz * _e516.w);
    let _e519 = b;
    let _e525 = a_2;
    let _e527 = a_2;
    let _e529 = (_e525.xyz * _e527.w);
    let _e530 = a_2;
    let _e536 = cover;
    col = mix(vec4<f32>(_e518.x, _e518.y, _e518.z, _e519.w), vec4<f32>(_e529.x, _e529.y, _e529.z, _e530.w), vec4(_e536));
    let _e540 = crumbUV;
    let _e541 = glt_mirror(_e540);
    let _e542 = glt_getFromColor(_e541);
    cr = _e542;
    let _e545 = cr;
    let _e547 = ca;
    cr.w = (_e545.w * _e547);
    let _e549 = cr;
    let _e551 = crumbShade;
    let _e553 = cr;
    let _e555 = ((_e549.xyz * _e551) * _e553.w);
    let _e556 = cr;
    let _e562 = col;
    let _e564 = cr;
    col = (vec4<f32>(_e555.x, _e555.y, _e555.z, _e556.w) + (_e562 * (1f - _e564.w)));
    let _e569 = col;
    if (_e569.w > 0f) {
        let _e573 = col;
        let _e575 = col;
        let _e578 = (_e573.xyz / vec3(_e575.w));
        let _e579 = col;
        local_1 = vec4<f32>(_e578.x, _e578.y, _e578.z, _e579.w);
    } else {
        local_1 = vec4(0f);
    }
    let _e588 = local_1;
    return _e588;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
