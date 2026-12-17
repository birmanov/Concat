// SPDX-License-Identifier: MIT
// LightningFlash from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_bolts: i32 = 2i;

const glt_strike: f32 = 0.55f;

const glt_seed: f32 = 0f;

const glt_color: vec3<f32> = vec3<f32>(0.75f, 0.85f, 1f);

const glt_glow: f32 = 0.5f;

const glt_flashes: i32 = 3i;

const glt_LEADER: f32 = 0.3f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(p_4: vec2<f32>) -> f32 {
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

fn glt_jag(s: f32, k: f32) -> f32 {
    var s_1: f32;
    var k_1: f32;
    var i: f32;

    s_1 = s;
    k_1 = k;
    let _e14 = s_1;
    i = floor(_e14);
    let _e17 = i;
    let _e18 = k_1;
    let _e20 = glt_hash(vec2<f32>(_e17, _e18));
    let _e21 = i;
    let _e24 = k_1;
    let _e26 = glt_hash(vec2<f32>((_e21 + 1f), _e24));
    let _e27 = s_1;
    return (mix(_e20, _e26, fract(_e27)) - 0.5f);
}

fn glt_zigzag(y: f32, k_2: f32) -> f32 {
    var y_1: f32;
    var k_3: f32;

    y_1 = y;
    k_3 = k_2;
    let _e14 = glt_ratio;
    let _e18 = y_1;
    let _e21 = k_3;
    let _e22 = glt_jag((_e18 * 5f), _e21);
    let _e25 = y_1;
    let _e28 = k_3;
    let _e31 = glt_jag((_e25 * 13f), (_e28 + 1f));
    let _e35 = y_1;
    let _e38 = k_3;
    let _e41 = glt_jag((_e35 * 31f), (_e38 + 2f));
    let _e45 = y_1;
    let _e48 = k_3;
    let _e51 = glt_jag((_e45 * 67f), (_e48 + 3f));
    return (min(_e14, 1f) * ((((0.15f * _e22) + (0.06f * _e31)) + (0.03f * _e41)) + (0.012f * _e51)));
}

fn glt_boltX(y_2: f32, x0_: f32, x1_: f32, y1_: f32, z0_: f32, z1_: f32, k_4: f32) -> f32 {
    var y_3: f32;
    var x0_1: f32;
    var x1_1: f32;
    var y1_1: f32;
    var z0_1: f32;
    var z1_1: f32;
    var k_5: f32;
    var t: f32;

    y_3 = y_2;
    x0_1 = x0_;
    x1_1 = x1_;
    y1_1 = y1_;
    z0_1 = z0_;
    z1_1 = z1_;
    k_5 = k_4;
    let _e25 = y_3;
    let _e28 = y1_1;
    t = ((1f - _e25) / (1f - _e28));
    let _e32 = x0_1;
    let _e33 = z0_1;
    let _e35 = x1_1;
    let _e36 = z1_1;
    let _e38 = t;
    let _e40 = y_3;
    let _e41 = k_5;
    let _e42 = glt_zigzag(_e40, _e41);
    return (mix((_e32 - _e33), (_e35 - _e36), _e38) + _e42);
}

fn glt_branchX(y_4: f32, xb: f32, yb: f32, zb: f32, dir: f32, k_6: f32) -> f32 {
    var y_5: f32;
    var xb_1: f32;
    var yb_1: f32;
    var zb_1: f32;
    var dir_1: f32;
    var k_7: f32;

    y_5 = y_4;
    xb_1 = xb;
    yb_1 = yb;
    zb_1 = zb;
    dir_1 = dir;
    k_7 = k_6;
    let _e22 = xb_1;
    let _e23 = dir_1;
    let _e24 = yb_1;
    let _e25 = y_5;
    let _e30 = y_5;
    let _e31 = k_7;
    let _e32 = glt_zigzag(_e30, _e31);
    let _e33 = zb_1;
    return ((_e22 + (_e23 * (_e24 - _e25))) + (0.6f * (_e32 - _e33)));
}

fn glt_curveDist(q: vec2<f32>, x: f32, slope: f32, outside: f32) -> f32 {
    var q_1: vec2<f32>;
    var x_1: f32;
    var slope_1: f32;
    var outside_1: f32;
    var dx: f32;
    var d: f32;

    q_1 = q;
    x_1 = x;
    slope_1 = slope;
    outside_1 = outside;
    let _e18 = q_1;
    let _e20 = x_1;
    dx = abs((_e18.x - _e20));
    let _e24 = dx;
    let _e26 = slope_1;
    let _e27 = slope_1;
    let _e34 = dx;
    d = (_e24 * mix(inverseSqrt((1f + (_e26 * _e27))), 1f, smoothstep(0f, 0.08f, _e34)));
    let _e39 = d;
    let _e40 = outside_1;
    return length(vec2<f32>(_e39, max(_e40, 0f)));
}

fn glt_pulse(p_6: f32, t0_: f32, hold: f32, decay: f32) -> f32 {
    var p_7: f32;
    var t0_1: f32;
    var hold_1: f32;
    var decay_1: f32;
    var x_2: f32;

    p_7 = p_6;
    t0_1 = t0_;
    hold_1 = hold;
    decay_1 = decay;
    let _e18 = p_7;
    let _e19 = t0_1;
    x_2 = (_e18 - _e19);
    let _e22 = x_2;
    if (_e22 < 0f) {
        let _e28 = x_2;
        return smoothstep(-0.012f, 0f, _e28);
    }
    let _e30 = x_2;
    let _e31 = hold_1;
    let _e36 = decay_1;
    return exp((-(max((_e30 - _e31), 0f)) / _e36));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_8: f32;
    var q_2: vec2<f32>;
    var k0_: f32 = 0f;
    var local: i32;
    var local_1: i32;
    var nb: i32;
    var local_2: i32;
    var local_3: i32;
    var nf: i32;
    var local_4: i32;
    var cut: i32;
    var flash: f32 = 0f;
    var lit: f32 = 0f;
    var tCut: f32 = glt_LEADER;
    var tLast: f32 = glt_LEADER;
    var t_1: f32 = glt_LEADER;
    var i_1: i32 = 0i;
    var isCut: bool;
    var local_5: f32;
    var local_6: f32;
    var amp: f32;
    var local_7: f32;
    var local_8: f32;
    var s_2: f32;
    var local_9: f32;
    var stutter: f32;
    var whiteout: f32;
    var local_10: f32;
    var tail: f32;
    var grow: f32;
    var faint: f32;
    var local_11: f32;
    var boltLight: f32;
    var core: f32 = 0f;
    var halo: f32 = 0f;
    var near: f32 = 10f;
    var lightsOn: bool;
    var b: i32 = 0i;
    var fb: f32;
    var kb: f32;
    var x1_2: f32;
    var y1_2: f32;
    var bright: f32;
    var local_12: f32;
    var roomy: f32;
    var cramped: bool;
    var local_13: f32;
    var side: f32;
    var local_14: f32;
    var dist: f32;
    var x0_2: f32;
    var tip: f32;
    var e: f32;
    var z0_2: f32;
    var z1_2: f32;
    var x_3: f32;
    var slope_2: f32;
    var d_1: f32;
    var w: f32;
    var j: i32;
    var fj: f32;
    var kj: f32;
    var tb: f32;
    var yb_2: f32;
    var len: f32;
    var local_15: f32;
    var dir_2: f32;
    var xb_2: f32;
    var zb_2: f32;
    var bx: f32;
    var bs: f32;
    var bd: f32;
    var along: f32;
    var fade: f32;
    var bw: f32;
    var m: f32;
    var c: vec4<f32> = vec4(0f);
    var a: vec4<f32>;
    var a_1: vec4<f32>;
    var col: vec3<f32>;
    var live: f32;
    var dim: f32;
    var f: f32;
    var g: f32 = 1f;
    var light: vec3<f32>;

    uv_1 = uv;
    let _e12 = glt_progress;
    p_8 = _e12;
    let _e14 = uv_1;
    let _e16 = glt_ratio;
    let _e18 = uv_1;
    q_2 = vec2<f32>((_e14.x * _e16), _e18.y);
    if false {
        local_1 = 1i;
    } else {
        if false {
            local = 3i;
        } else {
            local = glt_bolts;
        }
        let _e36 = local;
        local_1 = _e36;
    }
    let _e38 = local_1;
    nb = _e38;
    if false {
        local_3 = 1i;
    } else {
        if false {
            local_2 = 4i;
        } else {
            local_2 = glt_flashes;
        }
        let _e49 = local_2;
        local_3 = _e49;
    }
    let _e51 = local_3;
    nf = _e51;
    let _e53 = nf;
    if (_e53 > 1i) {
        local_4 = 1i;
    } else {
        local_4 = 0i;
    }
    let _e59 = local_4;
    cut = _e59;
    loop {
        let _e70 = i_1;
        if !((_e70 < 4i)) {
            break;
        }
        {
            let _e77 = i_1;
            let _e78 = nf;
            if (_e77 < _e78) {
                {
                    let _e80 = i_1;
                    let _e81 = cut;
                    isCut = (_e80 == _e81);
                    let _e84 = isCut;
                    if _e84 {
                        local_6 = 1f;
                    } else {
                        let _e86 = i_1;
                        let _e87 = cut;
                        if (_e86 < _e87) {
                            local_5 = 0.55f;
                        } else {
                            let _e92 = i_1;
                            let _e93 = cut;
                            local_5 = (0.7f * pow(0.75f, f32(((_e92 - _e93) - 1i))));
                        }
                        let _e101 = local_5;
                        local_6 = _e101;
                    }
                    let _e103 = local_6;
                    amp = _e103;
                    let _e105 = amp;
                    let _e106 = p_8;
                    let _e107 = t_1;
                    let _e108 = isCut;
                    if _e108 {
                        local_7 = 0.025f;
                    } else {
                        local_7 = 0.004f;
                    }
                    let _e112 = local_7;
                    let _e113 = isCut;
                    if _e113 {
                        local_8 = 0.03f;
                    } else {
                        local_8 = 0.022f;
                    }
                    let _e117 = local_8;
                    let _e118 = glt_pulse(_e106, _e107, _e112, _e117);
                    s_2 = (_e105 * _e118);
                    let _e121 = flash;
                    let _e122 = s_2;
                    flash = max(_e121, _e122);
                    let _e124 = lit;
                    let _e125 = p_8;
                    let _e126 = t_1;
                    let _e129 = glt_pulse(_e125, _e126, 0.01f, 0.045f);
                    lit = max(_e124, _e129);
                    let _e131 = isCut;
                    if _e131 {
                        let _e132 = t_1;
                        tCut = _e132;
                    }
                    let _e133 = t_1;
                    tLast = _e133;
                    let _e134 = t_1;
                    let _e135 = isCut;
                    if _e135 {
                        local_9 = 0.12f;
                    } else {
                        local_9 = 0.08f;
                    }
                    let _e139 = local_9;
                    let _e141 = i_1;
                    let _e143 = k0_;
                    let _e147 = glt_hash(vec2<f32>(f32(_e141), (_e143 + 5f)));
                    t_1 = (_e134 + (_e139 + (0.04f * _e147)));
                }
            }
        }
        continuing {
            let _e74 = i_1;
            i_1 = (_e74 + 1i);
        }
    }
    let _e153 = p_8;
    let _e157 = k0_;
    let _e161 = glt_hash(vec2<f32>(floor((_e153 * 70f)), (_e157 + 9f)));
    stutter = mix(0.7f, 1f, _e161);
    let _e164 = flash;
    let _e165 = stutter;
    flash = (_e164 * _e165);
    let _e167 = p_8;
    let _e168 = tCut;
    let _e171 = glt_pulse(_e167, _e168, 0.025f, 0.02f);
    whiteout = _e171;
    let _e173 = p_8;
    let _e174 = tLast;
    if (_e173 > _e174) {
        let _e176 = p_8;
        let _e177 = tLast;
        let _e185 = p_8;
        let _e186 = tLast;
        local_10 = (exp((-((_e176 - _e177)) / 0.1f)) * smoothstep(0.03f, 0.06f, (_e185 - _e186)));
    } else {
        local_10 = 0f;
    }
    let _e192 = local_10;
    tail = _e192;
    let _e194 = flash;
    let _e196 = tail;
    let _e199 = p_8;
    let _e203 = k0_;
    let _e207 = glt_hash(vec2<f32>(floor((_e199 * 40f)), (_e203 + 13f)));
    flash = max(_e194, ((0.35f * _e196) * step(0.45f, _e207)));
    let _e211 = p_8;
    grow = clamp((_e211 / glt_LEADER), 0f, 1f);
    let _e217 = grow;
    let _e223 = grow;
    grow = ((floor((_e217 * 7f)) + smoothstep(0f, 1f, fract((_e223 * 7f)))) / 7f);
    let _e234 = p_8;
    let _e238 = k0_;
    let _e242 = glt_hash(vec2<f32>(floor((_e234 * 50f)), (_e238 + 11f)));
    faint = (0.5f * mix(0.6f, 1f, _e242));
    let _e246 = p_8;
    if (_e246 < glt_LEADER) {
        let _e248 = faint;
        let _e251 = p_8;
        local_11 = (_e248 * smoothstep(0f, 0.06f, _e251));
    } else {
        let _e254 = lit;
        let _e255 = stutter;
        let _e257 = faint;
        let _e258 = p_8;
        local_11 = max((_e254 * _e255), (_e257 * exp((-((_e258 - glt_LEADER)) / 0.12f))));
    }
    let _e267 = local_11;
    boltLight = _e267;
    let _e269 = boltLight;
    let _e271 = flash;
    let _e273 = tail;
    boltLight = max(_e269, ((0.6f * _e271) * _e273));
    let _e276 = boltLight;
    let _e278 = tLast;
    let _e281 = tLast;
    let _e284 = p_8;
    boltLight = (_e276 * (1f - smoothstep((_e278 + 0.1f), (_e281 + 0.3f), _e284)));
    let _e294 = boltLight;
    let _e297 = flash;
    lightsOn = ((_e294 > 0f) || (_e297 > 0f));
    loop {
        let _e304 = b;
        if !((_e304 < 3i)) {
            break;
        }
        {
            let _e311 = b;
            let _e312 = nb;
            let _e314 = lightsOn;
            if ((_e311 < _e312) && _e314) {
                {
                    let _e316 = b;
                    fb = f32(_e316);
                    let _e319 = k0_;
                    let _e320 = fb;
                    kb = (_e319 + (_e320 * 17f));
                    let _e325 = glt_ratio;
                    x1_2 = (glt_strike * _e325);
                    y1_2 = -0.05f;
                    bright = 1f;
                    let _e333 = b;
                    if (_e333 > 0i) {
                        {
                            if false {
                                local_12 = 1f;
                            } else {
                                local_12 = -1f;
                            }
                            let _e343 = local_12;
                            roomy = _e343;
                            cramped = false;
                            let _e353 = b;
                            let _e356 = cramped;
                            if ((_e353 == 1i) || _e356) {
                                let _e358 = roomy;
                                local_13 = _e358;
                            } else {
                                let _e359 = roomy;
                                local_13 = -(_e359);
                            }
                            let _e362 = local_13;
                            side = _e362;
                            let _e364 = b;
                            let _e367 = cramped;
                            if ((_e364 == 2i) && _e367) {
                                local_14 = 0.5f;
                            } else {
                                local_14 = 0.22f;
                            }
                            let _e372 = local_14;
                            dist = _e372;
                            let _e374 = x1_2;
                            let _e375 = side;
                            let _e376 = glt_ratio;
                            let _e378 = dist;
                            let _e380 = fb;
                            let _e381 = kb;
                            let _e383 = glt_hash(vec2<f32>(_e380, _e381));
                            let _e389 = glt_ratio;
                            let _e392 = glt_ratio;
                            x1_2 = clamp((_e374 + ((_e375 * _e376) * (_e378 + (0.12f * _e383)))), (0.08f * _e389), (0.92f * _e392));
                            let _e397 = fb;
                            let _e398 = kb;
                            let _e402 = glt_hash(vec2<f32>(_e397, (_e398 + 1f)));
                            y1_2 = (0.25f + (0.25f * _e402));
                            bright = 0.7f;
                        }
                    }
                    let _e406 = x1_2;
                    let _e407 = fb;
                    let _e408 = kb;
                    let _e412 = glt_hash(vec2<f32>(_e407, (_e408 + 2f)));
                    let _e417 = glt_ratio;
                    let _e423 = glt_ratio;
                    let _e426 = glt_ratio;
                    x0_2 = clamp((_e406 + (((_e412 - 0.5f) * 0.5f) * min(_e417, 1f))), (0.1f * _e423), (0.9f * _e426));
                    let _e431 = y1_2;
                    let _e432 = grow;
                    tip = mix(1.02f, _e431, _e432);
                    e = 0.01f;
                    let _e438 = kb;
                    let _e439 = glt_zigzag(1f, _e438);
                    z0_2 = _e439;
                    let _e441 = y1_2;
                    let _e442 = kb;
                    let _e443 = glt_zigzag(_e441, _e442);
                    z1_2 = _e443;
                    let _e445 = q_2;
                    let _e447 = x0_2;
                    let _e448 = x1_2;
                    let _e449 = y1_2;
                    let _e450 = z0_2;
                    let _e451 = z1_2;
                    let _e452 = kb;
                    let _e453 = glt_boltX(_e445.y, _e447, _e448, _e449, _e450, _e451, _e452);
                    x_3 = _e453;
                    let _e455 = q_2;
                    let _e457 = e;
                    let _e459 = x0_2;
                    let _e460 = x1_2;
                    let _e461 = y1_2;
                    let _e462 = z0_2;
                    let _e463 = z1_2;
                    let _e464 = kb;
                    let _e465 = glt_boltX((_e455.y + _e457), _e459, _e460, _e461, _e462, _e463, _e464);
                    let _e466 = q_2;
                    let _e468 = e;
                    let _e470 = x0_2;
                    let _e471 = x1_2;
                    let _e472 = y1_2;
                    let _e473 = z0_2;
                    let _e474 = z1_2;
                    let _e475 = kb;
                    let _e476 = glt_boltX((_e466.y - _e468), _e470, _e471, _e472, _e473, _e474, _e475);
                    let _e479 = e;
                    slope_2 = ((_e465 - _e476) / (2f * _e479));
                    let _e483 = q_2;
                    let _e484 = x_3;
                    let _e485 = slope_2;
                    let _e486 = y1_2;
                    let _e487 = tip;
                    let _e489 = q_2;
                    let _e492 = q_2;
                    let _e497 = glt_curveDist(_e483, _e484, _e485, max((max(_e486, _e487) - _e489.y), (_e492.y - 1.05f)));
                    d_1 = _e497;
                    let _e499 = near;
                    let _e500 = d_1;
                    near = min(_e499, _e500);
                    let _e505 = fb;
                    w = (0.003f * mix(1f, 0.7f, (_e505 / 2f)));
                    let _e511 = core;
                    let _e512 = bright;
                    let _e513 = d_1;
                    let _e515 = d_1;
                    let _e517 = w;
                    let _e518 = w;
                    core = (_e511 + (_e512 * exp(((-(_e513) * _e515) / (_e517 * _e518)))));
                    let _e524 = halo;
                    let _e525 = bright;
                    let _e527 = d_1;
                    let _e534 = d_1;
                    halo = (_e524 + (_e525 * ((0.7f * exp((-(_e527) * 24f))) + (0.25f * exp((-(_e534) * 6f))))));
                    j = 0i;
                    loop {
                        let _e545 = j;
                        if !((_e545 < 3i)) {
                            break;
                        }
                        {
                            let _e552 = j;
                            fj = f32(_e552);
                            let _e555 = kb;
                            let _e558 = fj;
                            kj = ((_e555 + 3f) + (_e558 * 5f));
                            let _e565 = fj;
                            let _e569 = fj;
                            let _e570 = kj;
                            let _e572 = glt_hash(vec2<f32>(_e569, _e570));
                            tb = ((0.12f + (0.2f * _e565)) + (0.15f * _e572));
                            let _e577 = y1_2;
                            let _e578 = tb;
                            yb_2 = mix(1f, _e577, _e578);
                            let _e583 = fj;
                            let _e584 = kj;
                            let _e588 = glt_hash(vec2<f32>(_e583, (_e584 + 1f)));
                            let _e592 = tb;
                            let _e596 = y1_2;
                            len = (((0.3f + (0.25f * _e588)) * (1f - _e592)) * (1f - _e596));
                            let _e600 = j;
                            if (_e600 == 1i) {
                                local_15 = -1f;
                            } else {
                                local_15 = 1f;
                            }
                            let _e607 = local_15;
                            let _e610 = fj;
                            let _e611 = kj;
                            let _e615 = glt_hash(vec2<f32>(_e610, (_e611 + 2f)));
                            let _e619 = glt_ratio;
                            dir_2 = ((_e607 * (0.2f + (0.45f * _e615))) * min(_e619, 1f));
                            let _e624 = yb_2;
                            let _e625 = x0_2;
                            let _e626 = x1_2;
                            let _e627 = y1_2;
                            let _e628 = z0_2;
                            let _e629 = z1_2;
                            let _e630 = kb;
                            let _e631 = glt_boltX(_e624, _e625, _e626, _e627, _e628, _e629, _e630);
                            xb_2 = _e631;
                            let _e633 = yb_2;
                            let _e634 = kj;
                            let _e635 = glt_zigzag(_e633, _e634);
                            zb_2 = _e635;
                            let _e637 = q_2;
                            let _e639 = xb_2;
                            let _e640 = yb_2;
                            let _e641 = zb_2;
                            let _e642 = dir_2;
                            let _e643 = kj;
                            let _e644 = glt_branchX(_e637.y, _e639, _e640, _e641, _e642, _e643);
                            bx = _e644;
                            let _e646 = q_2;
                            let _e648 = e;
                            let _e650 = xb_2;
                            let _e651 = yb_2;
                            let _e652 = zb_2;
                            let _e653 = dir_2;
                            let _e654 = kj;
                            let _e655 = glt_branchX((_e646.y + _e648), _e650, _e651, _e652, _e653, _e654);
                            let _e656 = q_2;
                            let _e658 = e;
                            let _e660 = xb_2;
                            let _e661 = yb_2;
                            let _e662 = zb_2;
                            let _e663 = dir_2;
                            let _e664 = kj;
                            let _e665 = glt_branchX((_e656.y - _e658), _e660, _e661, _e662, _e663, _e664);
                            let _e668 = e;
                            bs = ((_e655 - _e665) / (2f * _e668));
                            let _e672 = q_2;
                            let _e673 = bx;
                            let _e674 = bs;
                            let _e675 = yb_2;
                            let _e676 = len;
                            let _e678 = tip;
                            let _e680 = q_2;
                            let _e683 = q_2;
                            let _e685 = yb_2;
                            let _e688 = glt_curveDist(_e672, _e673, _e674, max((max((_e675 - _e676), _e678) - _e680.y), (_e683.y - _e685)));
                            bd = _e688;
                            let _e690 = near;
                            let _e691 = bd;
                            near = min(_e690, _e691);
                            let _e693 = yb_2;
                            let _e694 = q_2;
                            let _e697 = len;
                            along = clamp(((_e693 - _e694.y) / _e697), 0f, 1f);
                            let _e703 = bright;
                            let _e706 = along;
                            fade = (_e703 * (1f - (0.8f * _e706)));
                            let _e711 = w;
                            let _e714 = along;
                            bw = (_e711 * mix(0.8f, 0.4f, _e714));
                            let _e718 = core;
                            let _e719 = fade;
                            let _e720 = bd;
                            let _e722 = bd;
                            let _e724 = bw;
                            let _e725 = bw;
                            core = (_e718 + (_e719 * exp(((-(_e720) * _e722) / (_e724 * _e725)))));
                            let _e731 = halo;
                            let _e732 = fade;
                            let _e736 = bd;
                            let _e743 = bd;
                            halo = (_e731 + ((_e732 * 0.6f) * ((0.7f * exp((-(_e736) * 24f))) + (0.25f * exp((-(_e743) * 6f))))));
                        }
                        continuing {
                            let _e549 = j;
                            j = (_e549 + 1i);
                        }
                    }
                }
            }
        }
        continuing {
            let _e308 = b;
            b = (_e308 + 1i);
        }
    }
    let _e752 = tCut;
    let _e753 = tCut;
    let _e756 = p_8;
    m = smoothstep(_e752, (_e753 + 0.025f), _e756);
    let _e762 = m;
    if (_e762 < 1f) {
        {
            let _e765 = uv_1;
            let _e766 = glt_getFromColor(_e765);
            a = _e766;
            let _e768 = c;
            let _e770 = m;
            let _e772 = a;
            let _e774 = a;
            let _e776 = (_e772.xyz * _e774.w);
            let _e777 = a;
            c = (_e768 + ((1f - _e770) * vec4<f32>(_e776.x, _e776.y, _e776.z, _e777.w)));
        }
    }
    let _e785 = m;
    if (_e785 > 0f) {
        {
            let _e788 = uv_1;
            let _e789 = glt_getToColor(_e788);
            a_1 = _e789;
            let _e791 = c;
            let _e792 = m;
            let _e793 = a_1;
            let _e795 = a_1;
            let _e797 = (_e793.xyz * _e795.w);
            let _e798 = a_1;
            c = (_e791 + (_e792 * vec4<f32>(_e797.x, _e797.y, _e797.z, _e798.w)));
        }
    }
    let _e806 = c;
    if (_e806.w <= 0f) {
        return vec4(0f);
    }
    let _e812 = c;
    let _e814 = c;
    col = (_e812.xyz / vec3(_e814.w));
    let _e821 = p_8;
    let _e826 = p_8;
    live = (smoothstep(0f, 0.03f, _e821) * (1f - smoothstep(0.85f, 1f, _e826)));
    let _e833 = p_8;
    let _e837 = tCut;
    let _e838 = tLast;
    let _e841 = p_8;
    dim = ((0.4f * smoothstep(0f, glt_LEADER, _e833)) * (1f - smoothstep(_e837, (_e838 + 0.15f), _e841)));
    let _e846 = flash;
    let _e849 = near;
    let _e859 = flash;
    f = (_e846 * mix((0.6f + (0.4f * exp((-(_e849) * 4f)))), 1f, smoothstep(0.6f, 1f, _e859)));
    let _e864 = col;
    let _e866 = dim;
    let _e867 = live;
    col = (_e864 * (1f - (_e866 * _e867)));
    let _e871 = col;
    let _e874 = f;
    let _e876 = live;
    let _e881 = f;
    let _e883 = live;
    col = ((_e871 * (1f + ((2.5f * _e874) * _e876))) + (glt_color * ((1.1f * _e881) * _e883)));
    let _e902 = core;
    let _e908 = g;
    let _e910 = halo;
    light = (((mix(glt_color, vec3(1f), vec3(0.75f)) * min(_e902, 1.5f)) * 1.6f) + ((glt_color * _e908) * _e910));
    let _e914 = col;
    let _e915 = light;
    let _e916 = boltLight;
    let _e918 = live;
    col = (_e914 + ((_e915 * _e916) * _e918));
    let _e921 = col;
    let _e925 = whiteout;
    let _e927 = live;
    col = mix(_e921, vec3(1f), vec3(((0.92f * _e925) * _e927)));
    let _e931 = col;
    let _e936 = clamp(_e931, vec3(0f), vec3(1f));
    let _e937 = c;
    return vec4<f32>(_e936.x, _e936.y, _e936.z, _e937.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
