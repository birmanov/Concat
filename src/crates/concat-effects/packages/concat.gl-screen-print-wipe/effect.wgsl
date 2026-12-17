// SPDX-License-Identifier: MIT
// ScreenPrintWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_dots: f32 = 70f;

const glt_misregistration: f32 = 0.01f;

const glt_grit: f32 = 0.5f;

const glt_PI: f32 = 3.1415927f;

const glt_PRINTED: f32 = 0.8f;

const glt_BLACK: f32 = 0.6f;

const glt_BEAD: f32 = 0.03f;

const glt_RUBBER: f32 = 0.009f;

const glt_HOLDER: f32 = 0.075f;

const glt_SHADOW: f32 = 0.018f;

const glt_SHADOW_SOFT: f32 = 0.02f;

const glt_AA: f32 = 0.0015f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_spHash(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e17 = p_5;
    p3_ = fract((vec3<f32>(_e17.xyx) * 0.1031f));
    let _e24 = p3_;
    let _e25 = p3_;
    let _e26 = p3_;
    p3_ = (_e24 + vec3(dot(_e25, (_e26.yzx + vec3(33.33f)))));
    let _e34 = p3_;
    let _e36 = p3_;
    let _e39 = p3_;
    return fract(((_e34.x + _e36.y) * _e39.z));
}

fn glt_spNoise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e17 = p_7;
    i = floor(_e17);
    let _e20 = p_7;
    f = fract(_e20);
    let _e23 = f;
    let _e24 = f;
    let _e28 = f;
    f = ((_e23 * _e24) * (vec2(3f) - (2f * _e28)));
    let _e33 = i;
    let _e34 = glt_spHash(_e33);
    let _e35 = i;
    let _e40 = glt_spHash((_e35 + vec2<f32>(1f, 0f)));
    let _e41 = f;
    let _e44 = i;
    let _e49 = glt_spHash((_e44 + vec2<f32>(0f, 1f)));
    let _e50 = i;
    let _e55 = glt_spHash((_e50 + vec2<f32>(1f, 1f)));
    let _e56 = f;
    let _e59 = f;
    return mix(mix(_e34, _e40, _e41.x), mix(_e49, _e55, _e56.x), _e59.y);
}

fn glt_spMirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e19 = v_1;
    let _e21 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e19 - (floor((_e19 / _e21)) * _e21)))));
}

fn glt_separation(c: vec3<f32>, i_1: f32) -> f32 {
    var c_1: vec3<f32>;
    var i_2: f32;
    var k: f32;
    var local: f32;
    var local_1: f32;
    var channel: f32;

    c_1 = c;
    i_2 = i_1;
    let _e20 = c_1;
    let _e22 = c_1;
    let _e25 = c_1;
    k = (glt_BLACK * (1f - max(max(_e20.x, _e22.y), _e25.z)));
    let _e31 = i_2;
    if (_e31 > 2.5f) {
        let _e34 = k;
        return _e34;
    }
    let _e35 = i_2;
    if (_e35 < 0.5f) {
        let _e38 = c_1;
        local_1 = _e38.z;
    } else {
        let _e40 = i_2;
        if (_e40 < 1.5f) {
            let _e43 = c_1;
            local = _e43.y;
        } else {
            let _e45 = c_1;
            local = _e45.x;
        }
        let _e48 = local;
        local_1 = _e48;
    }
    let _e50 = local_1;
    channel = _e50;
    let _e53 = channel;
    let _e55 = k;
    let _e58 = k;
    return clamp((((1f - _e53) - _e55) / (1f - _e58)), 0f, 1f);
}

fn glt_inkFilter(i_3: f32) -> vec3<f32> {
    var i_4: f32;

    i_4 = i_3;
    let _e17 = i_4;
    if (_e17 < 0.5f) {
        return vec3<f32>(1f, 1f, 0f);
    }
    let _e24 = i_4;
    if (_e24 < 1.5f) {
        return vec3<f32>(1f, 0f, 1f);
    }
    let _e31 = i_4;
    if (_e31 < 2.5f) {
        return vec3<f32>(0f, 1f, 1f);
    }
    return vec3(0f);
}

fn glt_inkColor(i_5: f32) -> vec3<f32> {
    var i_6: f32;

    i_6 = i_5;
    let _e17 = i_6;
    if (_e17 < 0.5f) {
        return vec3<f32>(1f, 0.84f, 0.05f);
    }
    let _e24 = i_6;
    if (_e24 < 1.5f) {
        return vec3<f32>(0.86f, 0.06f, 0.48f);
    }
    let _e31 = i_6;
    if (_e31 < 2.5f) {
        return vec3<f32>(0f, 0.58f, 0.86f);
    }
    return vec3<f32>(0.07f, 0.07f, 0.08f);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var aspect: vec2<f32>;
    var p_8: vec2<f32>;
    var settle: f32;
    var rough: f32;
    var cells: f32 = 70f;
    var from_: vec4<f32>;
    var to: vec4<f32>;
    var col: vec3<f32>;
    var alpha: f32;
    var shade: f32 = 1f;
    var tool: vec4<f32> = vec4(0f);
    var n: i32 = 0i;
    var i_7: f32;
    var t: f32;
    var local_2: f32;
    var dir: f32;
    var local_3: f32;
    var tilt: f32;
    var m: f32;
    var extent: f32;
    var e: f32;
    var front: f32;
    var u: f32;
    var v_2: f32;
    var cover: f32;
    var a: f32;
    var offset: vec2<f32>;
    var s: vec4<f32>;
    var amount: f32;
    var streak: f32;
    var speck: f32;
    var local_4: f32;
    var local_5: f32;
    var local_6: f32;
    var ga: f32;
    var g: vec2<f32>;
    var cell: vec2<f32>;
    var spot: f32;
    var d: f32;
    var level: f32;
    var w: f32;
    var dotted: f32;
    var c_2: f32;
    var ink: vec3<f32>;
    var wet: f32;
    var local_7: vec3<f32>;
    var printed: vec3<f32>;
    var us: f32;
    var bead: f32;
    var bx: f32;
    var bz: f32;
    var beadMask: f32;
    var bc: vec3<f32>;
    var rubber: f32;
    var holder: f32;
    var hx: f32;
    var metal: vec3<f32>;
    var rc: vec3<f32>;

    uv_1 = uv;
    let _e17 = glt_ratio;
    aspect = vec2<f32>(_e17, 1f);
    let _e21 = uv_1;
    let _e25 = aspect;
    p_8 = ((_e21 - vec2(0.5f)) * _e25);
    let _e29 = glt_progress;
    settle = smoothstep(glt_PRINTED, 1f, _e29);
    let _e37 = settle;
    rough = (0.5f * (1f - _e37));
    let _e45 = uv_1;
    let _e46 = glt_getFromColor(_e45);
    from_ = _e46;
    let _e48 = uv_1;
    let _e49 = glt_getToColor(_e48);
    to = _e49;
    let _e51 = from_;
    col = _e51.xyz;
    let _e54 = from_;
    alpha = _e54.w;
    loop {
        let _e64 = n;
        if !((_e64 < 4i)) {
            break;
        }
        {
            let _e71 = n;
            i_7 = f32(_e71);
            let _e74 = glt_progress;
            let _e75 = i_7;
            t = clamp(((_e74 - ((_e75 * glt_PRINTED) / 4f)) / 0.2f), 0f, 1f);
            let _e88 = t;
            if (_e88 <= 0f) {
                break;
            }
            let _e91 = i_7;
            if ((_e91 - (floor((_e91 / 2f)) * 2f)) < 0.5f) {
                local_2 = 1f;
            } else {
                local_2 = -1f;
            }
            let _e103 = local_2;
            dir = _e103;
            let _e105 = i_7;
            if ((_e105 - (floor((_e105 / 2f)) * 2f)) < 0.5f) {
                local_3 = 0.05f;
            } else {
                local_3 = 0.07f;
            }
            let _e116 = local_3;
            tilt = _e116;
            let _e118 = dir;
            let _e119 = p_8;
            let _e122 = tilt;
            let _e123 = p_8;
            m = ((_e118 * _e119.x) + (_e122 * _e123.y));
            let _e129 = glt_ratio;
            let _e132 = tilt;
            extent = ((0.5f * _e129) + (0.5f * abs(_e132)));
            let _e137 = t;
            let _e138 = t;
            let _e139 = t;
            let _e143 = t;
            e = mix(_e137, ((_e138 * _e139) * (3f - (2f * _e143))), 0.55f);
            let _e150 = extent;
            let _e158 = extent;
            let _e162 = e;
            front = mix((((-(_e150) - 0.0345f) - glt_SHADOW) - glt_SHADOW_SOFT), (((_e158 + glt_HOLDER) + glt_SHADOW) + glt_SHADOW_SOFT), _e162);
            let _e165 = front;
            let _e166 = m;
            u = (_e165 - _e166);
            let _e169 = dir;
            let _e170 = p_8;
            let _e173 = tilt;
            let _e174 = p_8;
            v_2 = ((_e169 * _e170.y) - (_e173 * _e174.x));
            let _e181 = u;
            cover = smoothstep(-0.0015f, glt_AA, _e181);
            let _e185 = i_7;
            a = ((2.4f * _e185) + 0.7f);
            let _e191 = settle;
            let _e194 = a;
            let _e196 = a;
            let _e202 = i_7;
            let _e204 = (_e202 * 3f);
            offset = (((glt_misregistration * (1f - _e191)) * vec2<f32>(cos(_e194), sin(_e196))) * (0.6f + ((0.4f * (_e204 - (floor((_e204 / 4f)) * 4f))) / 3f)));
            let _e216 = uv_1;
            let _e217 = offset;
            let _e218 = aspect;
            let _e221 = glt_spMirror((_e216 + (_e217 / _e218)));
            let _e222 = glt_getToColor(_e221);
            s = _e222;
            let _e224 = s;
            let _e226 = i_7;
            let _e227 = glt_separation(_e224.xyz, _e226);
            amount = _e227;
            let _e229 = v_2;
            let _e232 = m;
            let _e235 = i_7;
            let _e240 = glt_spNoise(vec2<f32>((_e229 * 90f), ((_e232 * 2f) + (_e235 * 13f))));
            streak = _e240;
            let _e244 = streak;
            streak = smoothstep(0.3f, 0.9f, _e244);
            let _e246 = p_8;
            let _e250 = i_7;
            let _e255 = glt_spHash((floor((_e246 * 260f)) + vec2((_e250 * 17.3f))));
            let _e257 = rough;
            speck = step(_e255, (0.07f * _e257));
            let _e261 = amount;
            let _e263 = rough;
            let _e265 = streak;
            let _e267 = speck;
            amount = (_e261 * (1f - (_e263 * ((0.3f * _e265) + _e267))));
            let _e272 = i_7;
            if (_e272 < 0.5f) {
                local_6 = 0f;
            } else {
                let _e276 = i_7;
                if (_e276 < 1.5f) {
                    local_5 = 75f;
                } else {
                    let _e280 = i_7;
                    if (_e280 < 2.5f) {
                        local_4 = 15f;
                    } else {
                        local_4 = 45f;
                    }
                    let _e286 = local_4;
                    local_5 = _e286;
                }
                let _e288 = local_5;
                local_6 = _e288;
            }
            let _e290 = local_6;
            ga = radians(_e290);
            let _e293 = ga;
            let _e295 = ga;
            let _e297 = ga;
            let _e300 = ga;
            let _e305 = p_8;
            let _e307 = cells;
            g = ((mat2x2<f32>(vec2<f32>(cos(_e293), sin(_e295)), vec2<f32>(-(sin(_e297)), cos(_e300))) * _e305) * _e307);
            let _e313 = g;
            cell = (6.2831855f * fract(_e313));
            let _e319 = cell;
            let _e322 = cell;
            spot = (0.5f - (0.25f * (cos(_e319.x) + cos(_e322.y))));
            let _e331 = amount;
            d = (1f - (2f * _e331));
            let _e337 = d;
            let _e340 = d;
            level = (0.5f - ((0.5f * sign(_e337)) * pow(abs(_e340), 1.5f)));
            w = 0.16f;
            let _e349 = w;
            let _e351 = w;
            let _e352 = level;
            let _e355 = w;
            let _e359 = w;
            let _e361 = spot;
            dotted = smoothstep(-(_e349), _e351, (((_e352 * (1f + (2f * _e355))) - _e359) - _e361));
            let _e365 = dotted;
            let _e366 = amount;
            let _e367 = settle;
            let _e369 = s;
            let _e372 = settle;
            c_2 = (mix(_e365, _e366, _e367) * mix(_e369.w, 1f, _e372));
            let _e377 = c_2;
            let _e379 = i_7;
            let _e380 = glt_inkFilter(_e379);
            ink = (vec3(1f) - (_e377 * (vec3(1f) - _e380)));
            let _e390 = t;
            let _e393 = u;
            let _e401 = cover;
            let _e403 = c_2;
            wet = ((((1f - smoothstep(0.75f, 1f, _e390)) * exp((-(max(_e393, 0f)) / 0.1f))) * _e401) * _e403);
            let _e406 = ink;
            let _e409 = wet;
            ink = (_e406 * (1f - (0.12f * _e409)));
            let _e413 = n;
            if (_e413 == 0i) {
                local_7 = vec3(1f);
            } else {
                let _e418 = col;
                local_7 = _e418;
            }
            let _e420 = local_7;
            let _e421 = ink;
            let _e424 = wet;
            let _e426 = streak;
            printed = ((_e420 * _e421) + vec3(((0.06f * _e424) * _e426)));
            let _e431 = col;
            let _e432 = printed;
            let _e433 = cover;
            col = mix(_e431, _e432, vec3(_e433));
            let _e436 = n;
            if (_e436 == 0i) {
                let _e439 = from_;
                let _e441 = to;
                let _e443 = cover;
                alpha = mix(_e439.w, _e441.w, _e443);
            }
            let _e445 = t;
            let _e448 = t;
            if ((_e445 > 0f) && (_e448 < 1f)) {
                {
                    let _e452 = u;
                    let _e453 = dir;
                    us = (_e452 + (_e453 * glt_SHADOW));
                    let _e457 = shade;
                    let _e468 = us;
                    let _e478 = us;
                    shade = (_e457 * (1f - ((0.35f * smoothstep(-0.049999997f, -0.01f, _e468)) * (1f - smoothstep(0.055000003f, 0.095f, _e478)))));
                    let _e486 = v_2;
                    let _e489 = i_7;
                    let _e493 = glt_spNoise(vec2<f32>((_e486 * 7f), (_e489 * 5f)));
                    bead = (glt_BEAD * (0.55f + (0.6f * _e493)));
                    let _e498 = u;
                    let _e500 = bead;
                    let _e504 = bead;
                    bx = clamp(((_e498 + (0.5f * _e500)) / (0.5f * _e504)), -1f, 1f);
                    let _e513 = bx;
                    let _e514 = bx;
                    bz = sqrt((1f - (_e513 * _e514)));
                    let _e519 = bead;
                    let _e522 = bead;
                    let _e525 = u;
                    let _e530 = u;
                    beadMask = (smoothstep((-(_e519) - glt_AA), (-(_e522) + glt_AA), _e525) * (1f - smoothstep(-0.0015f, glt_AA, _e530)));
                    let _e535 = i_7;
                    let _e536 = glt_inkColor(_e535);
                    let _e539 = bz;
                    let _e545 = v_2;
                    let _e548 = u;
                    let _e552 = glt_spNoise(vec2<f32>((_e545 * 30f), (_e548 * 120f)));
                    bc = ((_e536 * (0.45f + (0.55f * _e539))) * (0.92f + (0.16f * _e552)));
                    let _e557 = bc;
                    let _e561 = bz;
                    let _e568 = v_2;
                    let _e571 = i_7;
                    let _e573 = glt_spNoise(vec2<f32>((_e568 * 40f), _e571));
                    bc = (_e557 + vec3(((0.35f * pow(smoothstep(0.75f, 1f, _e561), 3f)) * (0.6f + (0.4f * _e573)))));
                    let _e581 = u;
                    let _e590 = u;
                    rubber = (smoothstep(-0.0015f, glt_AA, _e581) * (1f - smoothstep(0.0074999994f, 0.0105f, _e590)));
                    let _e601 = u;
                    let _e610 = u;
                    holder = (smoothstep(0.0074999994f, 0.0105f, _e601) * (1f - smoothstep(0.0735f, 0.076500006f, _e610)));
                    let _e615 = u;
                    hx = clamp(((((_e615 - glt_RUBBER) / 0.066f) * 2f) - 1f), -1f, 1f);
                    let _e637 = hx;
                    let _e638 = hx;
                    metal = (vec3<f32>(0.62f, 0.64f, 0.67f) * (0.55f + (0.45f * sqrt((1f - (_e637 * _e638))))));
                    let _e646 = metal;
                    let _e651 = hx;
                    let _e653 = dir;
                    metal = (_e646 + vec3((0.3f * (1f - smoothstep(0f, 0.15f, abs((_e651 + (0.35f * _e653))))))));
                    let _e662 = metal;
                    let _e667 = hx;
                    metal = (_e662 * (1f - (0.5f * smoothstep(0.8f, 1f, abs(_e667)))));
                    let _e681 = u;
                    rc = (vec3<f32>(0.1f, 0.11f, 0.12f) + vec3((0.12f * (1f - smoothstep(0f, 0.004f, abs((_e681 - 0.0025f)))))));
                    let _e691 = beadMask;
                    let _e692 = bc;
                    let _e694 = rubber;
                    let _e695 = rc;
                    let _e698 = holder;
                    let _e699 = metal;
                    let _e701 = (((_e691 * _e692) + (_e694 * _e695)) + (_e698 * _e699));
                    let _e702 = beadMask;
                    let _e703 = rubber;
                    let _e705 = holder;
                    tool = vec4<f32>(_e701.x, _e701.y, _e701.z, ((_e702 + _e703) + _e705));
                }
            }
        }
        continuing {
            let _e68 = n;
            n = (_e68 + 1i);
        }
    }
    let _e711 = col;
    let _e712 = shade;
    let _e715 = tool;
    let _e719 = tool;
    col = (((_e711 * _e712) * (1f - _e715.w)) + _e719.xyz);
    let _e722 = col;
    let _e723 = alpha;
    return vec4<f32>(_e722.x, _e722.y, _e722.z, _e723);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
