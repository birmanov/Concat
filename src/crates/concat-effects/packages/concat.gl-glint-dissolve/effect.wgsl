// SPDX-License-Identifier: MIT
// GlintDissolve from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_size: f32 = 0.15f;

const glt_threshold: f32 = 0.6f;

const glt_intensity: f32 = 2f;

const glt_diagonals: bool = false;

const glt_rotation: f32 = 0f;

const glt_rainbow: f32 = 0.35f;

const glt_tint: vec3<f32> = vec3<f32>(1f, 0.95f, 0.85f);

const glt_REACH: f32 = 6f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash12_(v: vec2<f32>) -> f32 {
    var v_1: vec2<f32>;
    var v3_: vec3<f32>;

    v_1 = v;
    let _e13 = v_1;
    v3_ = fract((vec3<f32>(_e13.xyx) * 0.1031f));
    let _e20 = v3_;
    let _e21 = v3_;
    let _e22 = v3_;
    v3_ = (_e20 + vec3(dot(_e21, (_e22.yzx + vec3(33.33f)))));
    let _e30 = v3_;
    let _e32 = v3_;
    let _e35 = v3_;
    return fract(((_e30.x + _e32.y) * _e35.z));
}

fn glt_ray(d: vec2<f32>, len: f32, width: f32) -> f32 {
    var d_1: vec2<f32>;
    var len_1: f32;
    var width_1: f32;
    var a: f32;
    var fall: f32;
    var w: f32;

    d_1 = d;
    len_1 = len;
    width_1 = width;
    let _e17 = d_1;
    let _e20 = len_1;
    a = (abs(_e17.x) / _e20);
    let _e23 = a;
    if (_e23 >= 1f) {
        return 0f;
    }
    let _e28 = a;
    let _e31 = a;
    fall = ((1f - _e28) * (1f - _e31));
    let _e35 = width_1;
    let _e38 = a;
    w = (_e35 * (1f - (0.7f * _e38)));
    let _e43 = fall;
    let _e44 = d_1;
    let _e47 = d_1;
    let _e50 = w;
    let _e51 = w;
    return (_e43 * exp(((-(_e44.y) * _e47.y) / (_e50 * _e51))));
}

fn glt_spectrum(a_1: f32) -> vec3<f32> {
    var a_2: f32;

    a_2 = a_1;
    let _e16 = a_2;
    return (vec3(0.5f) + (0.5f * cos((6.2831855f * (vec3(_e16) + vec3<f32>(0f, 0.33f, 0.67f))))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var t: f32;
    var amount: f32;
    var m: f32;
    var local: vec4<f32>;
    var fromColor: vec4<f32>;
    var toColor: vec4<f32>;
    var c: vec4<f32>;
    var base: vec3<f32>;
    var cell: f32 = 0.025f;
    var ang: f32 = 0f;
    var cs: vec2<f32>;
    var aspect: vec2<f32>;
    var o: vec2<f32>;
    var q: vec2<f32>;
    var home: vec2<f32>;
    var width_2: f32;
    var light: vec3<f32> = vec3(0f);
    var k: i32 = 0i;
    var fk: f32;
    var off: vec2<f32>;
    var local_1: f32;
    var local_2: f32;
    var local_3: f32;
    var id: vec2<f32>;
    var h0_: f32;
    var h1_: f32;
    var h2_: f32;
    var h3_: f32;
    var center: vec2<f32>;
    var cw: vec2<f32>;
    var st: vec2<f32>;
    var turn: f32;
    var local_4: vec4<f32>;
    var src: vec4<f32>;
    var lum: f32;
    var knee: f32;
    var b: f32;
    var twinkle: f32;
    var len_2: f32;
    var d_2: vec2<f32>;
    var r: f32;
    var star: f32;
    var e: vec2<f32>;
    var cr: f32;
    var along: f32;
    var hue: vec3<f32>;
    var col: vec3<f32>;

    uv_1 = uv;
    let _e13 = glt_progress;
    p_4 = _e13;
    let _e17 = p_4;
    t = (1f - abs(((2f * _e17) - 1f)));
    let _e24 = t;
    let _e26 = t;
    amount = (_e24 * (2f - _e26));
    let _e32 = p_4;
    m = smoothstep(0.42f, 0.58f, _e32);
    let _e35 = amount;
    if (_e35 <= 0f) {
        let _e38 = m;
        if (_e38 < 0.5f) {
            let _e41 = uv_1;
            let _e42 = glt_getFromColor(_e41);
            local = _e42;
        } else {
            let _e43 = uv_1;
            let _e44 = glt_getToColor(_e43);
            local = _e44;
        }
        let _e46 = local;
        return _e46;
    }
    let _e47 = uv_1;
    let _e48 = glt_getFromColor(_e47);
    fromColor = _e48;
    let _e50 = uv_1;
    let _e51 = glt_getToColor(_e50);
    toColor = _e51;
    let _e53 = fromColor;
    let _e55 = fromColor;
    let _e57 = (_e53.xyz * _e55.w);
    let _e58 = fromColor;
    let _e64 = toColor;
    let _e66 = toColor;
    let _e68 = (_e64.xyz * _e66.w);
    let _e69 = toColor;
    let _e75 = m;
    c = mix(vec4<f32>(_e57.x, _e57.y, _e57.z, _e58.w), vec4<f32>(_e68.x, _e68.y, _e68.z, _e69.w), vec4(_e75));
    let _e79 = c;
    if (_e79.w <= 0f) {
        return vec4(0f);
    }
    let _e85 = c;
    let _e87 = c;
    base = (_e85.xyz / vec3(_e87.w));
    let _e99 = ang;
    let _e101 = ang;
    cs = vec2<f32>(cos(_e99), sin(_e101));
    let _e105 = glt_ratio;
    aspect = vec2<f32>(_e105, 1f);
    let _e109 = uv_1;
    let _e113 = aspect;
    o = ((_e109 - vec2(0.5f)) * _e113);
    let _e116 = o;
    let _e118 = cs;
    let _e121 = o;
    let _e123 = cs;
    let _e127 = o;
    let _e129 = cs;
    let _e132 = o;
    let _e134 = cs;
    let _e139 = cell;
    q = (vec2<f32>(((_e116.x * _e118.x) + (_e121.y * _e123.y)), ((_e127.y * _e129.x) - (_e132.x * _e134.y))) / vec2(_e139));
    let _e143 = q;
    home = floor(_e143);
    let _e147 = cell;
    width_2 = min((0.0022f / _e147), 0.07f);
    loop {
        let _e157 = k;
        if !((_e157 < 29i)) {
            break;
        }
        {
            let _e164 = k;
            fk = f32(_e164);
            off = vec2(0f);
            let _e170 = k;
            let _e173 = k;
            if ((_e170 >= 1i) && (_e173 <= 12i)) {
                let _e177 = fk;
                if (_e177 < 7f) {
                    let _e180 = fk;
                    local_1 = (_e180 - 7f);
                } else {
                    let _e183 = fk;
                    local_1 = (_e183 - 6f);
                }
                let _e187 = local_1;
                off = vec2<f32>(_e187, 0f);
            } else {
                let _e190 = k;
                let _e193 = k;
                if ((_e190 >= 13i) && (_e193 <= 24i)) {
                    let _e198 = fk;
                    if (_e198 < 19f) {
                        let _e201 = fk;
                        local_2 = (_e201 - 19f);
                    } else {
                        let _e204 = fk;
                        local_2 = (_e204 - 18f);
                    }
                    let _e208 = local_2;
                    off = vec2<f32>(0f, _e208);
                } else {
                    let _e210 = k;
                    if (_e210 >= 25i) {
                        let _e213 = fk;
                        let _e223 = fk;
                        if (_e223 < 27f) {
                            local_3 = -1f;
                        } else {
                            local_3 = 1f;
                        }
                        let _e230 = local_3;
                        off = vec2<f32>((((_e213 - (floor((_e213 / 2f)) * 2f)) * 2f) - 1f), _e230);
                    }
                }
            }
            let _e232 = off;
            let _e235 = off;
            let _e239 = amount;
            if (max(abs(_e232.x), abs(_e235.y)) > ((glt_REACH * _e239) + 1f)) {
                continue;
            }
            let _e244 = home;
            let _e245 = off;
            id = (_e244 + _e245);
            let _e248 = id;
            let _e252 = glt_hash12_((_e248 + vec2(89.5f)));
            if (_e252 > 0.55f) {
                continue;
            }
            let _e255 = id;
            let _e259 = glt_hash12_((_e255 + vec2(0.5f)));
            h0_ = _e259;
            let _e261 = id;
            let _e265 = glt_hash12_((_e261 + vec2(19.5f)));
            h1_ = _e265;
            let _e267 = id;
            let _e271 = glt_hash12_((_e267 + vec2(41.5f)));
            h2_ = _e271;
            let _e273 = id;
            let _e277 = glt_hash12_((_e273 + vec2(67.5f)));
            h3_ = _e277;
            let _e279 = id;
            let _e284 = h0_;
            let _e285 = h1_;
            center = ((_e279 + vec2(0.5f)) + (0.6f * (vec2<f32>(_e284, _e285) - vec2(0.5f))));
            let _e293 = center;
            let _e294 = cell;
            cw = (_e293 * _e294);
            let _e297 = cw;
            let _e299 = cs;
            let _e302 = cw;
            let _e304 = cs;
            let _e308 = cw;
            let _e310 = cs;
            let _e313 = cw;
            let _e315 = cs;
            let _e320 = aspect;
            st = ((vec2<f32>(((_e297.x * _e299.x) - (_e302.y * _e304.y)), ((_e308.x * _e310.y) + (_e313.y * _e315.x))) / _e320) + vec2(0.5f));
            let _e326 = st;
            let _e330 = st;
            let _e335 = st;
            let _e340 = st;
            if ((((_e326.x < 0f) || (_e330.x > 1f)) || (_e335.y < 0f)) || (_e340.y > 1f)) {
                continue;
            }
            let _e347 = h3_;
            turn = (0.15f + (0.7f * _e347));
            let _e351 = m;
            let _e352 = turn;
            if (_e351 < _e352) {
                let _e354 = st;
                let _e355 = glt_getFromColor(_e354);
                local_4 = _e355;
            } else {
                let _e356 = st;
                let _e357 = glt_getToColor(_e356);
                local_4 = _e357;
            }
            let _e359 = local_4;
            src = _e359;
            let _e361 = src;
            let _e368 = src;
            lum = (dot(_e361.xyz, vec3<f32>(0.2126f, 0.7152f, 0.0722f)) * _e368.w);
            let _e377 = h2_;
            knee = (glt_threshold + (0.32f * _e377));
            let _e381 = knee;
            let _e382 = knee;
            let _e391 = lum;
            b = smoothstep(_e381, ((_e382 + 0.08f) + 0.001f), _e391);
            let _e394 = b;
            if (_e394 <= 0f) {
                continue;
            }
            let _e400 = h2_;
            let _e402 = h0_;
            let _e404 = p_4;
            let _e413 = m;
            let _e414 = turn;
            twinkle = ((0.6f + (0.4f * sin((6.2831855f * (_e400 + ((1.5f + _e402) * _e404)))))) * smoothstep(0f, 0.12f, abs((_e413 - _e414))));
            let _e420 = amount;
            let _e424 = b;
            let _e430 = h1_;
            let _e432 = h1_;
            let _e438 = twinkle;
            len_2 = ((((glt_REACH * _e420) * (0.45f + (0.55f * _e424))) * (0.3f + ((0.7f * _e430) * _e432))) * (0.85f + (0.15f * _e438)));
            let _e443 = q;
            let _e444 = center;
            d_2 = (_e443 - _e444);
            let _e447 = d_2;
            r = length(_e447);
            let _e450 = d_2;
            let _e451 = len_2;
            let _e452 = width_2;
            let _e453 = glt_ray(_e450, _e451, _e452);
            let _e454 = d_2;
            let _e456 = len_2;
            let _e457 = width_2;
            let _e458 = glt_ray(_e454.yx, _e456, _e457);
            star = (_e453 + _e458);
            if glt_diagonals {
                {
                    let _e461 = d_2;
                    let _e463 = d_2;
                    let _e466 = d_2;
                    let _e468 = d_2;
                    e = (vec2<f32>((_e461.x + _e463.y), (_e466.x - _e468.y)) * 0.70710677f);
                    let _e475 = star;
                    let _e477 = e;
                    let _e479 = len_2;
                    let _e481 = width_2;
                    let _e482 = glt_ray(_e477, (0.25f * _e479), _e481);
                    let _e483 = e;
                    let _e486 = len_2;
                    let _e488 = width_2;
                    let _e489 = glt_ray(_e483.yx, (0.25f * _e486), _e488);
                    star = (_e475 + (0.5f * (_e482 + _e489)));
                }
            }
            let _e493 = r;
            let _e495 = len_2;
            cr = (_e493 / (0.08f * _e495));
            let _e499 = star;
            let _e500 = cr;
            let _e502 = cr;
            let _e506 = r;
            star = (_e499 + (exp((-(_e500) * _e502)) + (0.3f * exp((-(_e506) / 0.2f)))));
            let _e514 = r;
            let _e515 = len_2;
            along = (_e514 / _e515);
            let _e521 = along;
            let _e523 = h0_;
            let _e525 = glt_spectrum(((1.3f * _e521) + _e523));
            let _e528 = along;
            hue = mix(vec3(1f), _e525, vec3((glt_rainbow * smoothstep(0.05f, 0.4f, _e528))));
            let _e534 = src;
            let _e536 = src;
            let _e538 = src;
            let _e540 = src;
            col = mix((_e534.xyz / vec3(max(max(_e536.x, max(_e538.y, _e540.z)), 0.001f))), vec3(1f), vec3(0.6f));
            let _e554 = light;
            let _e555 = b;
            let _e556 = twinkle;
            let _e558 = star;
            let _e560 = hue;
            let _e562 = col;
            light = (_e554 + ((((_e555 * _e556) * _e558) * _e560) * _e562));
        }
        continuing {
            let _e161 = k;
            k = (_e161 + 1i);
        }
    }
    let _e565 = light;
    let _e576 = amount;
    let _e578 = amount;
    light = (_e565 * ((vec3<f32>(2f, 1.9f, 1.7f) * _e576) * _e578));
    let _e582 = light;
    light = (vec3(1f) - exp(-(_e582)));
    let _e587 = base;
    let _e588 = light;
    let _e590 = base;
    let _e591 = light;
    let _e598 = clamp(((_e587 + _e588) - (_e590 * _e591)), vec3(0f), vec3(1f));
    let _e599 = c;
    return vec4<f32>(_e598.x, _e598.y, _e598.z, _e599.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
