// SPDX-License-Identifier: MIT
// Shoal from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_rows: f32 = 8f;

const glt_shine: f32 = 0.7f;

const glt_startle: f32 = 0.6f;

const glt_PI: f32 = 3.1415927f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;
    var q: vec3<f32>;

    p_5 = p_4;
    let _e9 = p_5;
    q = fract((_e9.xyx * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e18 = q;
    let _e19 = q;
    let _e20 = q;
    q = (_e18 + vec3(dot(_e19, (_e20.yzx + vec3(33.33f)))));
    let _e28 = q;
    let _e30 = q;
    let _e33 = q;
    return fract(((_e28.xx + _e30.yz) * _e33.zy));
}

fn glt_pm(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e9 = c_1;
    let _e11 = c_1;
    let _e13 = (_e9.xyz * _e11.w);
    let _e14 = c_1;
    return vec4<f32>(_e13.x, _e13.y, _e13.z, _e14.w);
}

fn glt_startAt(s: vec2<f32>) -> f32 {
    var s_1: vec2<f32>;

    s_1 = s;
    let _e11 = s_1;
    return (0.3f + (0.22f * min(length(_e11), 1.2f)));
}

fn glt_skin(at: vec4<f32>, tone: f32, flash: f32, eye: vec2<f32>, asp: vec2<f32>) -> vec4<f32> {
    var at_1: vec4<f32>;
    var tone_1: f32;
    var flash_1: f32;
    var eye_1: vec2<f32>;
    var asp_1: vec2<f32>;
    var u: vec2<f32>;
    var f: vec4<f32>;

    at_1 = at;
    tone_1 = tone;
    flash_1 = flash;
    eye_1 = eye;
    asp_1 = asp;
    let _e17 = at_1;
    let _e19 = asp_1;
    u = ((_e17.xy / _e19) + vec2(0.5f));
    let _e27 = u;
    let _e29 = vec2(2f);
    u = (vec2(1f) - abs((vec2(1f) - (_e27 - (floor((_e27 / _e29)) * _e29)))));
    let _e40 = at_1;
    if (_e40.z > 0f) {
        let _e44 = u;
        let _e45 = glt_getFromColor(_e44);
        let _e46 = glt_pm(_e45);
        f = _e46;
    } else {
        let _e47 = u;
        let _e48 = glt_getToColor(_e47);
        let _e49 = glt_pm(_e48);
        f = _e49;
    }
    let _e50 = f;
    let _e52 = f;
    let _e54 = tone_1;
    let _e56 = flash_1;
    let _e57 = f;
    let _e65 = ((_e52.xyz * _e54) + ((_e56 * _e57.w) * vec3<f32>(0.9f, 0.97f, 1f)));
    f.x = _e65.x;
    f.y = _e65.y;
    f.z = _e65.z;
    let _e72 = f;
    let _e74 = f;
    let _e80 = f;
    let _e83 = eye_1;
    let _e86 = mix(_e74.xyz, (vec3<f32>(0.85f, 0.87f, 0.85f) * _e80.w), vec3(_e83.x));
    f.x = _e86.x;
    f.y = _e86.y;
    f.z = _e86.z;
    let _e93 = f;
    let _e95 = f;
    let _e99 = f;
    let _e102 = eye_1;
    let _e105 = mix(_e95.xyz, (vec3(0.04f) * _e99.w), vec3(_e102.y));
    f.x = _e105.x;
    f.y = _e105.y;
    f.z = _e105.z;
    let _e112 = f;
    return _e112;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_6: f32;
    var asp_2: vec2<f32>;
    var live: f32;
    var n: f32;
    var c0_: vec2<f32>;
    var P: vec2<f32>;
    var at1_: vec4<f32> = vec4(0f);
    var at2_: vec4<f32> = vec4(0f);
    var eye1_: vec2<f32> = vec2(0f);
    var eye2_: vec2<f32> = vec2(0f);
    var lit1_: vec2<f32> = vec2(0f);
    var lit2_: vec2<f32> = vec2(0f);
    var key1_: f32 = -100f;
    var key2_: f32 = -100f;
    var shadow: f32 = 0f;
    var row0_: f32;
    var j: i32 = -3i;
    var r: f32;
    var shift: f32;
    var col0_: f32;
    var i: i32;
    var id: vec2<f32>;
    var h: vec2<f32>;
    var home: vec2<f32>;
    var start: f32;
    var a: f32;
    var ca: f32;
    var local: f32;
    var face: f32;
    var dp: f32;
    var dart: f32;
    var off: vec2<f32>;
    var q_1: vec2<f32>;
    var x: f32;
    var y0_: f32;
    var body: f32;
    var tail: f32;
    var local_1: f32;
    var edge: f32;
    var fx: f32;
    var local_2: f32;
    var fin: f32;
    var m: f32;
    var y: f32;
    var tone_2: f32;
    var sc: vec2<f32>;
    var ring: f32;
    var gx: f32;
    var by: f32;
    var flash_2: f32;
    var ed: f32;
    var eye_2: vec2<f32>;
    var at_2: vec4<f32>;
    var key: f32;
    var turned: f32;
    var c_2: vec4<f32>;
    var g: f32;
    var local_3: vec4<f32>;

    uv_1 = uv;
    let _e9 = glt_progress;
    p_6 = _e9;
    let _e11 = glt_ratio;
    asp_2 = vec2<f32>(_e11, 1f);
    let _e17 = p_6;
    let _e22 = p_6;
    live = (smoothstep(0f, 0.2f, _e17) * (1f - smoothstep(0.78f, 1f, _e22)));
    let _e34 = glt_ratio;
    n = (4f * (1f + (1f / max(_e34, 1f))));
    let _e41 = uv_1;
    let _e45 = asp_2;
    c0_ = ((_e41 - vec2(0.5f)) * _e45);
    let _e48 = c0_;
    let _e49 = n;
    P = (_e48 * _e49);
    let _e78 = P;
    row0_ = floor((_e78.y / 0.64f));
    loop {
        let _e87 = j;
        if !((_e87 <= 3i)) {
            break;
        }
        {
            let _e94 = row0_;
            let _e95 = j;
            r = (_e94 - f32(_e95));
            let _e100 = r;
            shift = (0.95f * (_e100 - (floor((_e100 / 2f)) * 2f)));
            let _e108 = P;
            let _e110 = shift;
            col0_ = floor(((_e108.x - _e110) / 1.9f));
            i = -2i;
            loop {
                let _e119 = i;
                if !((_e119 <= 2i)) {
                    break;
                }
                {
                    let _e126 = col0_;
                    let _e127 = i;
                    let _e130 = r;
                    id = vec2<f32>((_e126 + f32(_e127)), _e130);
                    let _e133 = id;
                    let _e137 = glt_hash((_e133 + vec2(57f)));
                    h = _e137;
                    let _e139 = id;
                    let _e145 = shift;
                    let _e147 = r;
                    let _e153 = h;
                    home = (vec2<f32>((((_e139.x + 0.5f) * 1.9f) + _e145), ((_e147 + 0.5f) * 0.64f)) + ((_e153 - vec2(0.5f)) * vec2<f32>(0.5f, 0.2f)));
                    let _e163 = home;
                    let _e164 = n;
                    let _e172 = glt_startAt(((_e163 / vec2(_e164)) - vec2<f32>(0.06f, -0.06f)));
                    let _e174 = h;
                    start = (_e172 + (0.16f * (_e174.x - 0.5f)));
                    let _e181 = start;
                    let _e182 = start;
                    let _e185 = p_6;
                    a = smoothstep(_e181, (_e182 + 0.15f), _e185);
                    let _e188 = a;
                    ca = cos((glt_PI * _e188));
                    let _e192 = ca;
                    if (_e192 < 0f) {
                        local = -1f;
                    } else {
                        local = 1f;
                    }
                    let _e199 = local;
                    face = _e199;
                    let _e201 = p_6;
                    let _e202 = start;
                    dp = (((_e201 - _e202) - 0.06f) / 0.11f);
                    let _e209 = dp;
                    let _e211 = dp;
                    dart = (glt_startle * exp((-(_e209) * _e211)));
                    let _e216 = live;
                    let _e217 = ca;
                    let _e221 = dart;
                    let _e226 = p_6;
                    let _e229 = h;
                    let _e236 = h;
                    let _e242 = dart;
                    off = (_e216 * vec2<f32>((-(_e217) * (0.12f + (0.55f * _e221))), ((0.1f * sin(((_e226 * 16f) + (_e229.y * 6.28f)))) + (((_e236.y - 0.5f) * 0.7f) * _e242))));
                    let _e248 = P;
                    let _e249 = home;
                    let _e251 = off;
                    q_1 = ((_e248 - _e249) - _e251);
                    let _e255 = q_1;
                    let _e257 = ca;
                    q_1.x = (_e255.x / max(abs(_e257), 0.3f));
                    let _e262 = q_1;
                    let _e267 = q_1;
                    if ((abs(_e262.x) > 2.1f) || (abs(_e267.y) > 0.95f)) {
                        continue;
                    }
                    let _e273 = q_1;
                    let _e275 = face;
                    x = (_e273.x * _e275);
                    let _e278 = q_1;
                    let _e280 = live;
                    let _e283 = x;
                    let _e286 = p_6;
                    let _e290 = h;
                    let _e300 = x;
                    y0_ = (_e278.y - (((_e280 * 0.1f) * sin((((_e283 * 2.2f) - (_e286 * 45f)) - (_e290.x * 6.28f)))) * smoothstep(-1.2f, 1.2f, _e300)));
                    let _e307 = x;
                    let _e308 = x;
                    let _e320 = x;
                    body = ((0.52f * pow(max((1f - ((_e307 * _e308) / 1.69f)), 0f), 0.75f)) * (1f - (0.2f * _e320)));
                    let _e325 = x;
                    let _e330 = y0_;
                    let _e335 = y0_;
                    let _e339 = x;
                    tail = min((((_e325 - 0.8f) * 0.62f) - abs(_e330)), ((1.6f + (0.45f * abs(_e335))) - _e339));
                    let _e343 = body;
                    let _e344 = y0_;
                    let _e347 = x;
                    if (_e347 > 0.8f) {
                        let _e350 = tail;
                        local_1 = _e350;
                    } else {
                        local_1 = -1f;
                    }
                    let _e354 = local_1;
                    edge = max((_e343 - abs(_e344)), _e354);
                    let _e357 = x;
                    fx = ((_e357 - 0.02f) / 0.6f);
                    let _e363 = y0_;
                    if (_e363 > 0f) {
                        let _e366 = body;
                        let _e369 = fx;
                        let _e370 = fx;
                        let _e375 = y0_;
                        local_2 = ((_e366 + (0.11f * (1f - (_e369 * _e370)))) - _e375);
                    } else {
                        local_2 = -1f;
                    }
                    let _e380 = local_2;
                    fin = _e380;
                    let _e382 = edge;
                    let _e383 = fin;
                    edge = max(_e382, _e383);
                    let _e387 = edge;
                    m = smoothstep(0f, 0.05f, _e387);
                    let _e390 = m;
                    if (_e390 <= 0f) {
                        {
                            let _e393 = shadow;
                            let _e398 = edge;
                            let _e406 = x;
                            shadow = max(_e393, ((0.35f * (1f - smoothstep(0f, 0.22f, -(_e398)))) * (1f - smoothstep(0.7f, 1.25f, abs(_e406)))));
                            continue;
                        }
                    }
                    let _e412 = y0_;
                    let _e413 = body;
                    y = (_e412 / max(_e413, 0.12f));
                    let _e419 = live;
                    let _e421 = y;
                    let _e427 = edge;
                    let _e433 = h;
                    tone_2 = (1f + (_e419 * (((0.24f * _e421) - (0.42f * (1f - smoothstep(0f, 0.1f, _e427)))) + (0.16f * (_e433.x - 0.5f)))));
                    let _e442 = x;
                    let _e445 = y0_;
                    sc = vec2<f32>((_e442 * 6f), (_e445 * 7f));
                    let _e451 = sc;
                    let _e454 = sc;
                    let _e456 = floor(_e454.y);
                    sc.x = (_e451.x + (0.5f * (_e456 - (floor((_e456 / 2f)) * 2f))));
                    let _e464 = sc;
                    ring = abs((length((fract(_e464) - vec2<f32>(0.8f, 0.5f))) - 0.5f));
                    let _e475 = tone_2;
                    let _e476 = live;
                    let _e482 = ring;
                    let _e486 = y;
                    let _e491 = x;
                    tone_2 = (_e475 + ((((_e476 * 0.1f) * (0.5f - smoothstep(0.1f, 0.35f, _e482))) * step(abs(_e486), 0.9f)) * step(abs(_e491), 0.8f)));
                    let _e497 = x;
                    let _e501 = y;
                    let _e503 = y;
                    gx = ((_e497 + 0.62f) - ((0.25f * _e501) * _e503));
                    let _e507 = tone_2;
                    let _e510 = live;
                    let _e515 = gx;
                    let _e520 = y;
                    tone_2 = (_e507 * (1f - (((0.35f * _e510) * (1f - smoothstep(0f, 0.06f, abs(_e515)))) * step(abs(_e520), 0.75f))));
                    let _e527 = y;
                    let _e531 = ca;
                    by = (((_e527 - 0.15f) - (0.5f * _e531)) / 0.28f);
                    let _e537 = live;
                    let _e541 = dart;
                    let _e545 = by;
                    let _e547 = by;
                    let _e551 = x;
                    flash_2 = (((((glt_shine * _e537) * (0.12f + (0.8f * _e541))) * exp((-(_e545) * _e547))) * step(_e551, 0.85f)) * 0.55f);
                    let _e558 = x;
                    let _e561 = y0_;
                    ed = length(vec2<f32>((_e558 + 0.93f), (_e561 - 0.07f)));
                    let _e567 = live;
                    let _e572 = ed;
                    let _e579 = ed;
                    eye_2 = (_e567 * vec2<f32>((0.75f * (1f - smoothstep(0.07f, 0.1f, _e572))), (1f - smoothstep(0.045f, 0.07f, _e579))));
                    let _e585 = home;
                    let _e586 = q_1;
                    let _e588 = n;
                    let _e590 = ((_e585 + _e586) / vec2(_e588));
                    let _e591 = face;
                    let _e592 = m;
                    at_2 = vec4<f32>(_e590.x, _e590.y, _e591, _e592);
                    let _e598 = j;
                    let _e601 = x;
                    key = ((10f * f32(_e598)) - _e601);
                    let _e604 = key;
                    let _e605 = key1_;
                    if (_e604 > _e605) {
                        {
                            let _e607 = at1_;
                            at2_ = _e607;
                            let _e608 = lit1_;
                            let _e612 = live;
                            let _e616 = lit1_;
                            lit2_ = vec2<f32>((_e608.x * (1f - (0.35f * _e612))), _e616.y);
                            let _e619 = eye1_;
                            eye2_ = _e619;
                            let _e620 = key1_;
                            key2_ = _e620;
                            let _e621 = at_2;
                            at1_ = _e621;
                            let _e622 = tone_2;
                            let _e623 = flash_2;
                            lit1_ = vec2<f32>(_e622, _e623);
                            let _e625 = eye_2;
                            eye1_ = _e625;
                            let _e626 = key;
                            key1_ = _e626;
                            shadow = 0f;
                        }
                    } else {
                        let _e628 = key;
                        let _e629 = key2_;
                        if (_e628 > _e629) {
                            {
                                let _e631 = at_2;
                                at2_ = _e631;
                                let _e632 = tone_2;
                                let _e633 = flash_2;
                                lit2_ = vec2<f32>(_e632, _e633);
                                let _e635 = eye_2;
                                eye2_ = _e635;
                                let _e636 = key;
                                key2_ = _e636;
                            }
                        }
                    }
                }
                continuing {
                    let _e123 = i;
                    i = (_e123 + 1i);
                }
            }
        }
        continuing {
            let _e91 = j;
            j = (_e91 + 1i);
        }
    }
    let _e640 = p_6;
    let _e641 = c0_;
    let _e642 = glt_startAt(_e641);
    turned = smoothstep(-0.1f, 0.18f, (_e640 - _e642));
    let _e646 = uv_1;
    let _e647 = glt_getFromColor(_e646);
    let _e648 = glt_pm(_e647);
    let _e649 = uv_1;
    let _e650 = glt_getToColor(_e649);
    let _e651 = glt_pm(_e650);
    let _e652 = turned;
    c_2 = mix(_e648, _e651, vec4(_e652));
    let _e656 = c_2;
    g = dot(_e656.xyz, vec3<f32>(0.3f, 0.6f, 0.1f));
    let _e664 = c_2;
    let _e666 = c_2;
    let _e669 = c_2;
    let _e673 = g;
    let _e687 = c_2;
    let _e691 = live;
    let _e693 = mix(_e666.xyz, ((((0.6f * _e669.xyz) + ((0.5f * _e673) * vec3<f32>(0.35f, 0.7f, 0.8f))) * 0.72f) + (vec3<f32>(0f, 0.04f, 0.07f) * _e687.w)), vec3(_e691));
    c_2.x = _e693.x;
    c_2.y = _e693.y;
    c_2.z = _e693.z;
    let _e700 = at2_;
    if (_e700.w > 0f) {
        let _e704 = c_2;
        let _e705 = at2_;
        let _e706 = lit2_;
        let _e708 = lit2_;
        let _e710 = eye2_;
        let _e711 = asp_2;
        let _e712 = glt_skin(_e705, _e706.x, _e708.y, _e710, _e711);
        let _e713 = at2_;
        c_2 = mix(_e704, _e712, vec4(_e713.w));
    }
    let _e717 = at1_;
    if (_e717.w > 0f) {
        let _e721 = c_2;
        let _e722 = at1_;
        let _e723 = lit1_;
        let _e726 = shadow;
        let _e727 = live;
        let _e731 = lit1_;
        let _e733 = eye1_;
        let _e734 = asp_2;
        let _e735 = glt_skin(_e722, (_e723.x * (1f - (_e726 * _e727))), _e731.y, _e733, _e734);
        let _e736 = at1_;
        c_2 = mix(_e721, _e735, vec4(_e736.w));
    }
    let _e740 = c_2;
    if (_e740.w > 0f) {
        let _e744 = c_2;
        let _e746 = c_2;
        let _e752 = min((_e744.xyz / vec3(_e746.w)), vec3(1f));
        let _e753 = c_2;
        local_3 = vec4<f32>(_e752.x, _e752.y, _e752.z, _e753.w);
    } else {
        local_3 = vec4(0f);
    }
    let _e762 = local_3;
    return _e762;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
