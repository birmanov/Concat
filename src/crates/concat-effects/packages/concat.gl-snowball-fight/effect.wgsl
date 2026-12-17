// SPDX-License-Identifier: MIT
// SnowballFight from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_rows: f32 = 3.5f;

const glt_wetness: f32 = 0.5f;

const glt_snowColor: vec4<f32> = vec4<f32>(0.96f, 0.97f, 1f, 1f);

const glt_FLIGHT: f32 = 0.07f;

const glt_STICK: f32 = 0.07f;

const glt_FALL: f32 = 0.08f;

const glt_DRY: f32 = 0.07f;

const glt_ROW: f32 = 0.866f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_sfHash4_(p_4: vec2<f32>) -> vec4<f32> {
    var p_5: vec2<f32>;
    var q: vec4<f32>;

    p_5 = p_4;
    let _e13 = p_5;
    q = fract((_e13.xyxy * vec4<f32>(0.1031f, 0.103f, 0.0973f, 0.1099f)));
    let _e23 = q;
    let _e24 = q;
    let _e25 = q;
    q = (_e23 + vec4(dot(_e24, (_e25.wzxy + vec4(3.33f)))));
    let _e33 = q;
    let _e35 = q;
    let _e38 = q;
    return fract(((_e33.xxyz + _e35.yzzw) * _e38.zywx));
}

fn glt_sfHash(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var p3_: vec3<f32>;

    p_7 = p_6;
    let _e13 = p_7;
    p3_ = fract((vec3<f32>(_e13.xyx) * 0.1031f));
    let _e20 = p3_;
    let _e21 = p3_;
    let _e22 = p3_;
    p3_ = (_e20 + vec3(dot(_e21, (_e22.yzx + vec3(3.33f)))));
    let _e30 = p3_;
    let _e32 = p3_;
    let _e35 = p3_;
    return fract(((_e30.x + _e32.y) * _e35.z));
}

fn glt_sfNoise(p_8: vec2<f32>) -> f32 {
    var p_9: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_9 = p_8;
    let _e13 = p_9;
    i = floor(_e13);
    let _e16 = p_9;
    let _e17 = i;
    f = (_e16 - _e17);
    let _e20 = f;
    let _e21 = f;
    let _e25 = f;
    f = ((_e20 * _e21) * (vec2(3f) - (2f * _e25)));
    let _e30 = i;
    let _e31 = glt_sfHash(_e30);
    let _e32 = i;
    let _e37 = glt_sfHash((_e32 + vec2<f32>(1f, 0f)));
    let _e38 = f;
    let _e41 = i;
    let _e46 = glt_sfHash((_e41 + vec2<f32>(0f, 1f)));
    let _e47 = i;
    let _e52 = glt_sfHash((_e47 + vec2<f32>(1f, 1f)));
    let _e53 = f;
    let _e56 = f;
    return mix(mix(_e31, _e37, _e38.x), mix(_e46, _e52, _e53.x), _e56.y);
}

fn glt_sfRing(t: f32, n: f32, seed: f32) -> f32 {
    var t_1: f32;
    var n_1: f32;
    var seed_1: f32;
    var x: f32;
    var i_1: f32;
    var f_1: f32;

    t_1 = t;
    n_1 = n;
    seed_1 = seed;
    let _e17 = t_1;
    let _e18 = n_1;
    x = (_e17 * _e18);
    let _e21 = x;
    i_1 = floor(_e21);
    let _e24 = x;
    let _e25 = i_1;
    f_1 = (_e24 - _e25);
    let _e28 = f_1;
    let _e29 = f_1;
    let _e33 = f_1;
    f_1 = ((_e28 * _e29) * (3f - (2f * _e33)));
    let _e37 = i_1;
    let _e38 = n_1;
    let _e43 = seed_1;
    let _e45 = glt_sfHash(vec2<f32>((_e37 - (floor((_e37 / _e38)) * _e38)), _e43));
    let _e46 = i_1;
    let _e48 = (_e46 + 1f);
    let _e49 = n_1;
    let _e54 = seed_1;
    let _e56 = glt_sfHash(vec2<f32>((_e48 - (floor((_e48 / _e49)) * _e49)), _e54));
    let _e57 = f_1;
    return mix(_e45, _e56, _e57);
}

fn glt_sfRadius(d: vec2<f32>, seed_2: vec2<f32>) -> f32 {
    var d_1: vec2<f32>;
    var seed_3: vec2<f32>;
    var t_2: f32;
    var spike: f32;

    d_1 = d;
    seed_3 = seed_2;
    let _e15 = d_1;
    let _e17 = d_1;
    t_2 = ((atan2(_e15.y, (_e17.x + 0.00001f)) / 6.2831855f) + 0.5f);
    let _e27 = t_2;
    let _e29 = seed_3;
    let _e31 = glt_sfRing(_e27, 19f, _e29.y);
    spike = _e31;
    let _e35 = t_2;
    let _e37 = seed_3;
    let _e39 = glt_sfRing(_e35, 5f, _e37.x);
    let _e43 = spike;
    let _e45 = spike;
    let _e47 = spike;
    return ((0.72f + (0.1f * _e39)) + (((0.32f * _e43) * _e45) * _e47));
}

fn glt_sfOver(under: vec4<f32>, rgb: vec3<f32>, a: f32) -> vec4<f32> {
    var under_1: vec4<f32>;
    var rgb_1: vec3<f32>;
    var a_1: f32;
    var alpha: f32;

    under_1 = under;
    rgb_1 = rgb;
    a_1 = a;
    let _e17 = a_1;
    let _e18 = under_1;
    let _e21 = a_1;
    alpha = (_e17 + (_e18.w * (1f - _e21)));
    let _e26 = rgb_1;
    let _e27 = a_1;
    let _e29 = under_1;
    let _e31 = under_1;
    let _e35 = a_1;
    let _e39 = alpha;
    let _e43 = (((_e26 * _e27) + ((_e29.xyz * _e31.w) * (1f - _e35))) / vec3(max(_e39, 0.0001f)));
    let _e44 = alpha;
    return vec4<f32>(_e43.x, _e43.y, _e43.z, _e44);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var scale: f32 = 4.0415707f;
    var px: f32;
    var q_1: vec2<f32>;
    var row: f32;
    var reveal: f32 = 0f;
    var wet: f32 = 0f;
    var snow: f32 = 0f;
    var shade: f32 = 1f;
    var shadow: f32 = 0f;
    var puff: f32 = 0f;
    var j: i32 = -1i;
    var r: f32;
    var off: f32;
    var col: f32;
    var i_2: i32;
    var c: vec2<f32>;
    var h: vec4<f32>;
    var s: f32;
    var center: vec2<f32>;
    var d_2: vec2<f32>;
    var seed_4: vec2<f32>;
    var f_2: f32;
    var e: f32;
    var br: f32;
    var bd: vec2<f32>;
    var bl: f32;
    var ball: f32;
    var n_2: vec3<f32>;
    var fs: f32;
    var creep: f32;
    var drop: f32;
    var l: f32;
    var local: f32;
    var grow: f32;
    var rad: f32;
    var ring: f32;
    var halo: f32;
    var cloud: f32;
    var pd: vec2<f32>;
    var pack: f32;
    var grain: f32;
    var a_2: f32;
    var dir: vec2<f32>;
    var rim: f32;
    var base: vec4<f32>;
    var w: f32;

    uv_1 = uv;
    let _e17 = scale;
    px = ((_e17 / 1080f) * 1.5f);
    let _e23 = uv_1;
    let _e25 = glt_ratio;
    let _e27 = uv_1;
    let _e30 = scale;
    let _e32 = glt_ratio;
    q_1 = ((vec2<f32>((_e23.x * _e25), _e27.y) * _e30) / vec2(min(_e32, 1f)));
    let _e38 = q_1;
    row = floor((_e38.y / glt_ROW));
    loop {
        let _e58 = j;
        if !((_e58 <= 2i)) {
            break;
        }
        {
            let _e65 = row;
            let _e66 = j;
            r = (_e65 + f32(_e66));
            let _e71 = r;
            off = (0.5f * (_e71 - (floor((_e71 / 2f)) * 2f)));
            let _e79 = q_1;
            let _e81 = off;
            col = floor((_e79.x - _e81));
            i_2 = -1i;
            loop {
                let _e88 = i_2;
                if !((_e88 <= 1i)) {
                    break;
                }
                {
                    let _e95 = col;
                    let _e96 = i_2;
                    let _e99 = r;
                    c = vec2<f32>((_e95 + f32(_e96)), _e99);
                    let _e102 = c;
                    let _e106 = glt_sfHash4_((_e102 + vec2(17f)));
                    h = _e106;
                    let _e108 = glt_progress;
                    let _e111 = h;
                    s = (_e108 - (0.075f + (0.7f * _e111.x)));
                    let _e117 = s;
                    let _e121 = reveal;
                    let _e124 = s;
                    if ((_e117 < -0.07f) || ((_e121 >= 1f) && (_e124 > 0.22f))) {
                        continue;
                    }
                    let _e133 = c;
                    let _e135 = off;
                    let _e139 = r;
                    let _e144 = h;
                    center = (vec2<f32>(((_e133.x + _e135) + 0.5f), ((_e139 + 0.5f) * glt_ROW)) + ((_e144.yz - vec2(0.5f)) * vec2<f32>(0.16f, 0.12f)));
                    let _e155 = q_1;
                    let _e156 = center;
                    d_2 = (_e155 - _e156);
                    let _e159 = c;
                    let _e164 = c;
                    let _e169 = vec2<f32>(dot(_e159, vec2<f32>(7f, 23f)), dot(_e164, vec2<f32>(19f, 5f)));
                    let _e171 = vec2(97f);
                    seed_4 = (_e169 - (floor((_e169 / _e171)) * _e171));
                    let _e177 = s;
                    if (_e177 < 0f) {
                        {
                            let _e181 = s;
                            f_2 = (1f - (_e181 / -0.07f));
                            let _e189 = f_2;
                            let _e192 = f_2;
                            e = (1f - ((1f - _e189) * (1f - _e192)));
                            let _e201 = e;
                            br = (0.3f * (1f + (0.9f * (1f - _e201))));
                            let _e207 = d_2;
                            let _e208 = h;
                            let _e218 = e;
                            let _e222 = br;
                            bd = ((_e207 - (vec2<f32>(((_e208.w - 0.5f) * 0.8f), -1.1f) * (1f - _e218))) / vec2(_e222));
                            let _e226 = bd;
                            bl = length(_e226);
                            let _e231 = f_2;
                            let _e236 = px;
                            let _e237 = br;
                            let _e239 = e;
                            let _e243 = bl;
                            ball = (smoothstep(0f, 0.15f, _e231) * (1f - smoothstep((1f - mix(0.6f, (_e236 / _e237), _e239)), 1f, _e243)));
                            let _e248 = shadow;
                            let _e249 = e;
                            let _e250 = e;
                            let _e255 = d_2;
                            let _e262 = br;
                            let _e266 = e;
                            shadow = max(_e248, ((_e249 * _e250) * (1f - smoothstep(0.3f, 1f, (length((_e255 - vec2<f32>(0.08f, -0.1f))) / (_e262 * (1f + (0.6f * (1f - _e266)))))))));
                            let _e276 = ball;
                            let _e277 = snow;
                            if (_e276 > _e277) {
                                {
                                    let _e279 = ball;
                                    snow = _e279;
                                    let _e280 = bd;
                                    let _e282 = bl;
                                    let _e283 = bl;
                                    n_2 = vec3<f32>(_e280.x, _e280.y, sqrt(max((1f - (_e282 * _e283)), 0f)));
                                    let _e295 = n_2;
                                    let _e307 = bd;
                                    let _e310 = seed_4;
                                    let _e312 = glt_sfNoise(((_e307 * 4f) + _e310));
                                    shade = ((0.72f + (0.28f * max(dot(_e295, vec3<f32>(-0.45f, 0.55f, 0.7f)), 0f))) + (0.06f * _e312));
                                }
                            }
                            continue;
                        }
                    }
                    let _e315 = s;
                    fs = max((_e315 - glt_STICK), 0f);
                    let _e322 = s;
                    creep = (0.12f * smoothstep(0f, glt_STICK, _e322));
                    let _e326 = creep;
                    let _e328 = fs;
                    let _e330 = fs;
                    drop = (_e326 + ((60f * _e328) * _e330));
                    let _e334 = d_2;
                    l = length(_e334);
                    let _e337 = l;
                    let _e339 = s;
                    if (_e339 < 0.15f) {
                        let _e345 = drop;
                        local = (0.12f + _e345);
                    } else {
                        local = 0f;
                    }
                    let _e349 = local;
                    if (_e337 > (1.15f + _e349)) {
                        continue;
                    }
                    let _e354 = s;
                    grow = mix(0.4f, 1f, sqrt(min((_e354 / 0.025f), 1f)));
                    let _e362 = d_2;
                    let _e363 = seed_4;
                    let _e364 = glt_sfRadius(_e362, _e363);
                    let _e365 = grow;
                    rad = (_e364 * _e365);
                    let _e368 = reveal;
                    let _e372 = px;
                    let _e375 = l;
                    let _e376 = rad;
                    reveal = max(_e368, (1f - smoothstep((-2f * _e372), 0f, (_e375 - _e376))));
                    let _e381 = wet;
                    let _e386 = l;
                    let _e387 = rad;
                    let _e402 = s;
                    wet = max(_e381, ((1f - smoothstep(-0.04f, 0.03f, (_e386 - _e387))) * (1f - smoothstep(0.11f, 0.22f, _e402))));
                    let _e407 = s;
                    if (_e407 < 0.12f) {
                        {
                            let _e410 = s;
                            ring = (_e410 / 0.12f);
                            let _e414 = l;
                            let _e417 = ring;
                            let _e422 = rad;
                            halo = ((_e414 / (1f + (0.35f * sqrt(_e417)))) - _e422);
                            let _e426 = ring;
                            let _e432 = halo;
                            let _e439 = l;
                            cloud = (((1f - _e426) * (1f - smoothstep(-0.3f, 0.05f, _e432))) * (1f - smoothstep(1f, 1.22f, _e439)));
                            let _e444 = cloud;
                            let _e445 = puff;
                            if (_e444 > _e445) {
                                let _e447 = puff;
                                let _e448 = cloud;
                                let _e451 = q_1;
                                let _e454 = seed_4;
                                let _e456 = glt_sfNoise(((_e451 * 16f) + _e454));
                                puff = max(_e447, (_e448 * smoothstep(0.3f, 0.85f, _e456)));
                            }
                        }
                    }
                    let _e460 = s;
                    if (_e460 > 0.15f) {
                        continue;
                    }
                    let _e465 = d_2;
                    let _e467 = drop;
                    pd = (_e465 + vec2<f32>(0f, _e467));
                    let _e471 = pd;
                    let _e473 = pd;
                    let _e474 = seed_4;
                    let _e475 = glt_sfRadius(_e473, _e474);
                    let _e476 = grow;
                    pack = (length(_e471) - (_e475 * _e476));
                    let _e480 = pack;
                    if (_e480 < 0.11f) {
                        {
                            let _e484 = pd;
                            let _e487 = seed_4;
                            let _e489 = glt_sfNoise(((_e484 * 5f) + _e487));
                            let _e492 = pd;
                            let _e495 = seed_4;
                            let _e498 = glt_sfNoise(((_e492 * 14f) + _e495.yx));
                            grain = ((0.7f * _e489) + (0.3f * _e498));
                            let _e502 = pack;
                            let _e506 = s;
                            let _e511 = grain;
                            pack = (_e502 + ((0.26f * smoothstep(0.015f, 0.06f, _e506)) * (0.3f + (1.4f * _e511))));
                            let _e516 = shadow;
                            let _e518 = fs;
                            let _e525 = pack;
                            shadow = max(_e516, ((1f - (_e518 / glt_FALL)) * (1f - smoothstep(-0.04f, 0.08f, (_e525 - 0.03f)))));
                            let _e533 = px;
                            let _e535 = px;
                            let _e536 = pack;
                            let _e539 = fs;
                            let _e545 = fs;
                            let _e549 = grain;
                            a_2 = ((1f - smoothstep(-(_e533), _e535, _e536)) * smoothstep((((_e539 / glt_FALL) * 1.1f) - 0.03f), ((_e545 / glt_FALL) * 1.1f), _e549));
                            let _e553 = a_2;
                            let _e554 = snow;
                            if (_e553 > _e554) {
                                {
                                    let _e556 = a_2;
                                    snow = _e556;
                                    let _e557 = pd;
                                    let _e558 = pd;
                                    dir = (_e557 / vec2(max(length(_e558), 0.0001f)));
                                    let _e568 = pack;
                                    rim = (1f - smoothstep(0f, 0.25f, -(_e568)));
                                    let _e575 = grain;
                                    let _e578 = rim;
                                    let _e581 = dir;
                                    shade = ((0.94f + (0.06f * _e575)) - (_e578 * (0.1f + (0.1f * dot(_e581, vec2<f32>(0.7f, -0.7f))))));
                                }
                            }
                        }
                    }
                }
                continuing {
                    let _e92 = i_2;
                    i_2 = (_e92 + 1i);
                }
            }
        }
        continuing {
            let _e62 = j;
            j = (_e62 + 1i);
        }
    }
    let _e591 = uv_1;
    let _e592 = glt_getFromColor(_e591);
    let _e593 = uv_1;
    let _e594 = glt_getToColor(_e593);
    let _e595 = reveal;
    base = mix(_e592, _e594, vec4(_e595));
    let _e599 = wet;
    let _e601 = reveal;
    w = ((glt_wetness * _e599) * _e601);
    let _e604 = base;
    let _e606 = base;
    let _e608 = base;
    let _e610 = base;
    let _e616 = w;
    let _e622 = w;
    let _e625 = (mix(_e606.xyz, ((_e608.xyz * _e610.xyz) * 1.1f), vec3((0.3f * _e616))) * (1f - (0.16f * _e622)));
    base.x = _e625.x;
    base.y = _e625.y;
    base.z = _e625.z;
    let _e632 = base;
    let _e634 = base;
    let _e638 = shadow;
    let _e641 = snow;
    let _e645 = (_e634.xyz * (1f - ((0.3f * _e638) * (1f - _e641))));
    base.x = _e645.x;
    base.y = _e645.y;
    base.z = _e645.z;
    let _e652 = base;
    let _e660 = puff;
    let _e663 = snow;
    let _e672 = glt_sfOver(_e652, vec3<f32>(0.96f, 0.97f, 1f), (((0.5f * _e660) * (1f - _e663)) * 1f));
    base = _e672;
    let _e673 = base;
    let _e680 = shade;
    let _e682 = snow;
    let _e689 = glt_sfOver(_e673, (vec3<f32>(0.96f, 0.97f, 1f) * _e680), (_e682 * 1f));
    return _e689;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
