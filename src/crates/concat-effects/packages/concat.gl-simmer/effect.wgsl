// SPDX-License-Identifier: MIT
// Simmer from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_density: f32 = 3.6f;

const glt_gloss: f32 = 0.7f;

const glt_ROUNDS: i32 = 3i;

const glt_SLOPE: f32 = 0.018f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash2_(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e7 = p_5;
    p3_ = fract((vec3<f32>(_e7.xyx) * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e17 = p3_;
    let _e18 = p3_;
    let _e19 = p3_;
    p3_ = (_e17 + vec3(dot(_e18, (_e19.yzx + vec3(33.33f)))));
    let _e27 = p3_;
    let _e29 = p3_;
    let _e32 = p3_;
    return fract(((_e27.xx + _e29.yz) * _e32.zy));
}

fn glt_noise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e7 = p_7;
    i = floor(_e7);
    let _e10 = p_7;
    let _e11 = i;
    f = (_e10 - _e11);
    let _e14 = f;
    let _e15 = f;
    let _e19 = f;
    f = ((_e14 * _e15) * (vec2(3f) - (2f * _e19)));
    let _e24 = i;
    let _e25 = glt_hash2_(_e24);
    let _e27 = i;
    let _e32 = glt_hash2_((_e27 + vec2<f32>(1f, 0f)));
    let _e34 = f;
    let _e37 = i;
    let _e42 = glt_hash2_((_e37 + vec2<f32>(0f, 1f)));
    let _e44 = i;
    let _e49 = glt_hash2_((_e44 + vec2<f32>(1f, 1f)));
    let _e51 = f;
    let _e54 = f;
    return mix(mix(_e25.x, _e32.x, _e34.x), mix(_e42.x, _e49.x, _e51.x), _e54.y);
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e9 = v_1;
    let _e11 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e9 - (floor((_e9 / _e11)) * _e11)))));
}

fn glt_simmer(w: vec2<f32>, reveal: f32, ramp: f32) -> vec4<f32> {
    var w_1: vec2<f32>;
    var reveal_1: f32;
    var ramp_1: f32;
    var h: f32 = 0f;
    var hs: vec4<f32> = vec4(0f);
    var cov: f32 = 0f;
    var k: i32 = 0i;
    var fk: f32;
    var v_2: vec2<f32>;
    var i_1: vec2<f32>;
    var ix: vec4<f32>;
    var iy: vec4<f32>;
    var first: vec2<f32>;
    var last: vec2<f32>;
    var y: i32;
    var x: i32;
    var o: vec2<f32>;
    var on: f32;
    var ons: vec4<f32>;
    var c: vec2<f32>;
    var born: f32;
    var grow: f32;
    var t: f32;
    var d: vec2<f32>;
    var l2_: f32;
    var l: f32;
    var s: f32;
    var local: f32;
    var R: f32;
    var l2s: vec4<f32>;
    var rad: f32;
    var ls: vec4<f32>;
    var z: f32;
    var zs: vec4<f32>;
    var x1_: f32;
    var x1s: vec4<f32>;
    var u: f32;
    var fade: f32;
    var ringR: f32;
    var ringW: f32;
    var x2_: f32;
    var x2s: vec4<f32>;
    var jet: f32;

    w_1 = w;
    reveal_1 = reveal;
    ramp_1 = ramp;
    loop {
        let _e22 = k;
        if !((_e22 < glt_ROUNDS)) {
            break;
        }
        {
            let _e28 = k;
            fk = f32(_e28);
            let _e32 = glt_progress;
            let _e36 = fk;
            if ((0.86f * _e32) <= (0.01f + (0.13f * _e36))) {
                {
                    let _e40 = h;
                    h = max(_e40, 0f);
                    let _e43 = hs;
                    hs = max(_e43, vec4(0f));
                    break;
                }
            }
            let _e47 = w_1;
            let _e48 = fk;
            v_2 = (_e47 + (_e48 * vec2<f32>(0.37f, 0.61f)));
            let _e55 = v_2;
            i_1 = floor(_e55);
            let _e58 = v_2;
            let _e76 = i_1;
            ix = (floor((vec4(_e58.x) + vec4<f32>(0.018f, -0.018f, 0f, 0f))) - vec4(_e76.x));
            let _e81 = v_2;
            let _e99 = i_1;
            iy = (floor((vec4(_e81.y) + vec4<f32>(0f, 0f, 0.018f, -0.018f))) - vec4(_e99.y));
            let _e104 = ix;
            let _e108 = iy;
            first = (vec2<f32>(min(_e104.y, 0f), min(_e108.w, 0f)) - vec2(1f));
            let _e117 = ix;
            let _e121 = iy;
            last = (vec2<f32>(max(_e117.x, 0f), max(_e121.z, 0f)) + vec2(1f));
            y = 0i;
            loop {
                let _e132 = y;
                if !((_e132 < 4i)) {
                    break;
                }
                {
                    x = 0i;
                    loop {
                        let _e141 = x;
                        if !((_e141 < 4i)) {
                            break;
                        }
                        {
                            let _e148 = first;
                            let _e149 = x;
                            let _e151 = y;
                            o = (_e148 + vec2<f32>(f32(_e149), f32(_e151)));
                            let _e156 = o;
                            let _e158 = last;
                            let _e161 = o;
                            let _e163 = last;
                            if ((_e156.x > _e158.x) || (_e161.y > _e163.y)) {
                                continue;
                            }
                            let _e167 = o;
                            let _e170 = o;
                            on = step(max(abs(_e167.x), abs(_e170.y)), 1f);
                            let _e177 = o;
                            let _e179 = ix;
                            let _e183 = o;
                            let _e185 = iy;
                            ons = step(max(abs((vec4(_e177.x) - _e179)), abs((vec4(_e183.y) - _e185))), vec4(1f));
                            let _e194 = i_1;
                            let _e195 = o;
                            c = (_e194 + _e195);
                            let _e200 = fk;
                            let _e204 = c;
                            let _e209 = fk;
                            let _e213 = glt_hash2_(((_e204 + vec2(3f)) + vec2((5f * _e209))));
                            born = ((0.01f + (0.13f * _e200)) + (0.26f * _e213.y));
                            let _e219 = glt_progress;
                            let _e221 = born;
                            grow = clamp((((0.86f * _e219) - _e221) / 0.16f), 0f, 1f);
                            let _e230 = glt_progress;
                            let _e232 = born;
                            t = (((0.86f * _e230) - _e232) - 0.16f);
                            let _e237 = t;
                            if (_e237 < 0f) {
                                {
                                    let _e240 = h;
                                    let _e241 = h;
                                    let _e244 = on;
                                    h = mix(_e240, max(_e241, 0f), _e244);
                                    let _e246 = hs;
                                    let _e247 = hs;
                                    let _e251 = ons;
                                    hs = mix(_e246, max(_e247, vec4(0f)), _e251);
                                }
                            }
                            let _e253 = grow;
                            if (_e253 <= 0f) {
                                continue;
                            }
                            let _e256 = t;
                            let _e259 = on;
                            let _e262 = cov;
                            let _e263 = reveal_1;
                            let _e265 = ramp_1;
                            if ((_e256 > 0.2f) && ((_e259 < 0.5f) || (((_e262 * _e263) + _e265) > 0.56f))) {
                                continue;
                            }
                            let _e271 = v_2;
                            let _e272 = c;
                            let _e278 = c;
                            let _e280 = fk;
                            let _e284 = glt_hash2_((_e278 + vec2((31f * _e280))));
                            d = (((_e271 - _e272) - vec2(0.2f)) - (0.6f * _e284));
                            let _e288 = d;
                            let _e289 = d;
                            l2_ = dot(_e288, _e289);
                            let _e292 = l2_;
                            l = sqrt(_e292);
                            let _e295 = t;
                            let _e298 = l;
                            if ((_e295 < 0f) && (_e298 > 0.94f)) {
                                continue;
                            }
                            let _e302 = c;
                            let _e307 = fk;
                            let _e311 = glt_hash2_(((_e302 + vec2(7f)) + vec2((13f * _e307))));
                            s = _e311.x;
                            let _e316 = s;
                            let _e318 = fk;
                            if (_e318 > 1.5f) {
                                local = 0.8f;
                            } else {
                                local = 1f;
                            }
                            let _e324 = local;
                            R = (mix(0.24f, 0.56f, _e316) * _e324);
                            let _e327 = l2_;
                            let _e331 = d;
                            let _e333 = d;
                            let _e336 = d;
                            let _e338 = d;
                            l2s = max(((vec4(_e327) + (0.036f * vec4<f32>(_e331.x, -(_e333.x), _e336.y, -(_e338.y)))) + vec4(0.00032399996f)), vec4(0f));
                            let _e354 = t;
                            if (_e354 < 0f) {
                                {
                                    let _e357 = R;
                                    let _e358 = grow;
                                    rad = (_e357 * sqrt(_e358));
                                    let _e362 = l;
                                    let _e363 = rad;
                                    if (_e362 > ((_e363 * 1.1f) + 0.32f)) {
                                        continue;
                                    }
                                    let _e369 = l2s;
                                    ls = sqrt(_e369);
                                    let _e373 = l2_;
                                    let _e374 = rad;
                                    let _e375 = rad;
                                    z = max((1f - (_e373 / max((_e374 * _e375), 0.0001f))), 0f);
                                    let _e385 = l2s;
                                    let _e386 = rad;
                                    let _e387 = rad;
                                    zs = max((vec4(1f) - (_e385 / vec4(max((_e386 * _e387), 0.0001f)))), vec4(0f));
                                    let _e399 = l;
                                    let _e400 = rad;
                                    x1_ = ((_e399 - (_e400 * 1.1f)) / 0.08f);
                                    let _e407 = ls;
                                    let _e408 = rad;
                                    x1s = ((_e407 - vec4((_e408 * 1.1f))) / vec4(0.08f));
                                    let _e417 = h;
                                    let _e418 = h;
                                    let _e419 = rad;
                                    let _e422 = z;
                                    let _e427 = z;
                                    let _e432 = rad;
                                    let _e434 = x1_;
                                    let _e436 = x1_;
                                    let _e441 = on;
                                    h = mix(_e417, (max(_e418, (((_e419 * 1.25f) * sqrt(_e422)) * smoothstep(0f, 0.3f, _e427))) + ((0.05f * _e432) * exp((-(_e434) * _e436)))), _e441);
                                    let _e443 = hs;
                                    let _e444 = hs;
                                    let _e445 = rad;
                                    let _e448 = zs;
                                    let _e453 = zs;
                                    let _e460 = rad;
                                    let _e462 = x1s;
                                    let _e464 = x1s;
                                    let _e469 = ons;
                                    hs = mix(_e443, (max(_e444, (((_e445 * 1.25f) * sqrt(_e448)) * smoothstep(vec4(0f), vec4(0.3f), _e453))) + ((0.05f * _e460) * exp((-(_e462) * _e464)))), _e469);
                                }
                            } else {
                                {
                                    let _e471 = cov;
                                    let _e472 = on;
                                    let _e473 = l2_;
                                    let _e475 = R;
                                    let _e476 = R;
                                    let _e480 = t;
                                    cov = (_e471 + (_e472 * exp((-(_e473) / ((_e475 * _e476) * (0.35f + (6.5f * _e480)))))));
                                    let _e488 = t;
                                    u = clamp((_e488 / 0.2f), 0f, 1f);
                                    let _e496 = u;
                                    let _e499 = u;
                                    fade = ((1f - _e496) * (1f - _e499));
                                    let _e503 = R;
                                    let _e506 = u;
                                    ringR = (_e503 * (0.95f + (1.1f * sqrt(_e506))));
                                    let _e514 = u;
                                    ringW = (0.1f + (0.1f * _e514));
                                    let _e518 = fade;
                                    let _e521 = l;
                                    let _e522 = ringR;
                                    let _e524 = ringW;
                                    let _e528 = R;
                                    if ((_e518 > 0f) && (_e521 < max((_e522 + (3.2f * _e524)), (2.2f * _e528)))) {
                                        {
                                            let _e533 = l;
                                            let _e534 = ringR;
                                            let _e536 = ringW;
                                            x2_ = ((_e533 - _e534) / _e536);
                                            let _e539 = l2s;
                                            let _e541 = ringR;
                                            let _e544 = ringW;
                                            x2s = ((sqrt(_e539) - vec4(_e541)) / vec4(_e544));
                                            let _e548 = h;
                                            let _e549 = on;
                                            let _e550 = R;
                                            let _e552 = fade;
                                            let _e555 = x2_;
                                            let _e557 = x2_;
                                            let _e562 = l2_;
                                            let _e564 = R;
                                            let _e565 = R;
                                            h = (_e548 + (((_e549 * _e550) * _e552) * ((0.6f * exp((-(_e555) * _e557))) - (0.55f * exp((-(_e562) / ((_e564 * _e565) * 0.45f)))))));
                                            let _e575 = hs;
                                            let _e576 = ons;
                                            let _e577 = R;
                                            let _e579 = fade;
                                            let _e582 = x2s;
                                            let _e584 = x2s;
                                            let _e589 = l2s;
                                            let _e591 = R;
                                            let _e592 = R;
                                            hs = (_e575 + (((_e576 * _e577) * _e579) * ((0.6f * exp((-(_e582) * _e584))) - (0.55f * exp((-(_e589) / vec4(((_e591 * _e592) * 0.45f))))))));
                                        }
                                    }
                                    let _e605 = u;
                                    let _e610 = u;
                                    jet = (smoothstep(0f, 0.25f, _e605) * (1f - smoothstep(0.3f, 0.6f, _e610)));
                                    let _e615 = jet;
                                    let _e618 = l;
                                    let _e619 = R;
                                    if ((_e615 > 0f) && (_e618 < _e619)) {
                                        {
                                            let _e622 = h;
                                            let _e623 = on;
                                            let _e624 = R;
                                            let _e628 = jet;
                                            let _e630 = l2_;
                                            let _e632 = R;
                                            let _e633 = R;
                                            h = (_e622 + ((((_e623 * _e624) * 1.1f) * _e628) * exp((-(_e630) / ((_e632 * _e633) * 0.06f)))));
                                            let _e641 = hs;
                                            let _e642 = ons;
                                            let _e643 = R;
                                            let _e647 = jet;
                                            let _e649 = l2s;
                                            let _e651 = R;
                                            let _e652 = R;
                                            hs = (_e641 + ((((_e642 * _e643) * 1.1f) * _e647) * exp((-(_e649) / vec4(((_e651 * _e652) * 0.06f))))));
                                        }
                                    }
                                }
                            }
                        }
                        continuing {
                            let _e145 = x;
                            x = (_e145 + 1i);
                        }
                    }
                }
                continuing {
                    let _e136 = y;
                    y = (_e136 + 1i);
                }
            }
        }
        continuing {
            let _e25 = k;
            k = (_e25 + 1i);
        }
    }
    let _e661 = h;
    let _e662 = cov;
    let _e663 = hs;
    let _e665 = hs;
    let _e672 = ((_e663.xz - _e665.yw) / vec2(0.036f));
    return vec4<f32>(_e661, _e662, _e672.x, _e672.y);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_8: f32;
    var asp: vec2<f32>;
    var q: vec2<f32>;
    var g: f32;
    var w_2: vec2<f32>;
    var reveal_2: f32;
    var ramp_2: f32;
    var s_1: vec4<f32>;
    var grad: vec2<f32>;
    var n: vec3<f32>;
    var m: f32;
    var bend: vec2<f32>;
    var st: vec2<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var col: vec4<f32>;
    var r: vec3<f32>;
    var win: f32;
    var rim: f32;
    var L: vec3<f32> = vec3<f32>(-0.4617571f, 0.5541085f, 0.69263566f);
    var dif: f32;
    var lit: vec3<f32>;
    var seam: f32;
    var local_1: vec4<f32>;

    uv_1 = uv;
    let _e9 = glt_progress;
    p_8 = _e9;
    let _e11 = glt_ratio;
    asp = vec2<f32>(_e11, 1f);
    let _e15 = uv_1;
    let _e19 = asp;
    q = ((_e15 - vec2(0.5f)) * _e19);
    let _e24 = p_8;
    let _e29 = p_8;
    g = (smoothstep(0f, 0.14f, _e24) * (1f - smoothstep(0.8f, 1f, _e29)));
    let _e34 = q;
    w_2 = (_e34 * glt_density);
    let _e37 = w_2;
    let _e39 = g;
    let _e41 = w_2;
    let _e44 = p_8;
    let _e49 = glt_noise(((_e41 * 1.7f) + vec2((_e44 * 5f))));
    let _e50 = w_2;
    let _e53 = p_8;
    let _e61 = glt_noise((((_e50 * 1.7f) - vec2((_e53 * 5f))) + vec2(9f)));
    w_2 = (_e37 + ((0.12f * _e39) * (vec2<f32>(_e49, _e61) - vec2(0.5f))));
    let _e70 = p_8;
    reveal_2 = smoothstep(0f, 0.1f, _e70);
    let _e75 = p_8;
    ramp_2 = (smoothstep(0.52f, 0.86f, _e75) * 1.1f);
    let _e80 = w_2;
    let _e81 = reveal_2;
    let _e82 = ramp_2;
    let _e83 = glt_simmer(_e80, _e81, _e82);
    s_1 = _e83;
    let _e85 = s_1;
    grad = _e85.zw;
    let _e88 = grad;
    let _e91 = grad;
    grad = (_e88 / vec2((1f + (0.25f * length(_e91)))));
    let _e97 = grad;
    let _e99 = g;
    let _e100 = (-(_e97) * _e99);
    n = normalize(vec3<f32>(_e100.x, _e100.y, 1f));
    let _e109 = s_1;
    let _e111 = reveal_2;
    let _e113 = ramp_2;
    m = smoothstep(0.44f, 0.56f, ((_e109.y * _e111) + _e113));
    let _e117 = n;
    let _e125 = g;
    bend = (((-(_e117.xy) * 0.22f) / vec2(3.6f)) * _e125);
    let _e128 = q;
    let _e129 = bend;
    let _e133 = asp;
    let _e138 = glt_mirror((((_e128 + (_e129 * 0.6f)) / _e133) + vec2(0.5f)));
    st = _e138;
    let _e140 = st;
    let _e141 = glt_getFromColor(_e140);
    a = _e141;
    let _e143 = st;
    let _e144 = glt_getToColor(_e143);
    b = _e144;
    let _e146 = a;
    let _e148 = a;
    let _e150 = (_e146.xyz * _e148.w);
    let _e151 = a;
    let _e157 = b;
    let _e159 = b;
    let _e161 = (_e157.xyz * _e159.w);
    let _e162 = b;
    let _e168 = m;
    col = mix(vec4<f32>(_e150.x, _e150.y, _e150.z, _e151.w), vec4<f32>(_e161.x, _e161.y, _e161.z, _e162.w), vec4(_e168));
    let _e177 = n;
    r = reflect(vec3<f32>(0f, 0f, -1f), _e177);
    let _e182 = r;
    let _e188 = r;
    let _e197 = r;
    let _e204 = r;
    win = (((smoothstep(0.35f, 0.55f, _e182.y) * (1f - smoothstep(0.8f, 0.98f, _e188.y))) * smoothstep(-0.95f, -0.8f, _e197.x)) * (1f - smoothstep(0f, 0.12f, _e204.x)));
    let _e212 = r;
    let _e215 = r;
    rim = smoothstep(0.55f, 0.95f, (_e212.x - (0.5f * _e215.y)));
    let _e234 = n;
    let _e235 = L;
    dif = (0.45f + (0.75f * max(dot(_e234, _e235), 0f)));
    let _e242 = col;
    let _e244 = dif;
    let _e246 = s_1;
    let _e253 = col;
    let _e257 = win;
    let _e260 = rim;
    lit = ((_e242.xyz * (_e244 + (0.25f * max(_e246.x, 0f)))) + ((glt_gloss * _e253.w) * (vec3((0.42f * _e257)) + ((0.18f * _e260) * vec3<f32>(0.8f, 0.9f, 1f)))));
    let _e272 = m;
    let _e274 = m;
    seam = ((_e272 * (1f - _e274)) * 4f);
    let _e280 = lit;
    let _e283 = seam;
    lit = (_e280 * (1f - (0.25f * _e283)));
    let _e287 = col;
    let _e289 = col;
    let _e291 = lit;
    let _e292 = g;
    let _e294 = mix(_e289.xyz, _e291, vec3(_e292));
    col.x = _e294.x;
    col.y = _e294.y;
    col.z = _e294.z;
    let _e301 = col;
    if (_e301.w > 0f) {
        let _e305 = col;
        let _e307 = col;
        let _e313 = min((_e305.xyz / vec3(_e307.w)), vec3(1f));
        let _e314 = col;
        local_1 = vec4<f32>(_e313.x, _e313.y, _e313.z, _e314.w);
    } else {
        local_1 = vec4(0f);
    }
    let _e323 = local_1;
    return _e323;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
