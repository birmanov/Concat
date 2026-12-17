// SPDX-License-Identifier: MIT
// Supergraphic from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_stripe: f32 = 1f;

const glt_vivid: f32 = 1.5f;

const glt_N: i32 = 9i;

const glt_TAPS: i32 = 14i;

const glt_FREED: f32 = 0.26f;

const glt_CAUGHT: f32 = 0.74f;

const glt_GAP: f32 = 0.62f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_luma(c: vec3<f32>) -> f32 {
    var c_1: vec3<f32>;

    c_1 = c;
    let _e12 = c_1;
    return dot(_e12, vec3<f32>(0.299f, 0.587f, 0.114f));
}

fn glt_fold(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e14 = p_5;
    let _e16 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e14 - (floor((_e14 / _e16)) * _e16)))));
}

fn glt_spot(i: i32) -> vec2<f32> {
    var i_1: i32;

    i_1 = i;
    let _e15 = i_1;
    return fract(((vec2<f32>(0.754878f, 0.56984f) * f32(_e15)) + vec2(0.4f)));
}

fn glt_ease(a: f32, b: f32, x: f32) -> f32 {
    var a_1: f32;
    var b_1: f32;
    var x_1: f32;

    a_1 = a;
    b_1 = b;
    x_1 = x;
    let _e16 = x_1;
    let _e17 = a_1;
    let _e19 = b_1;
    let _e20 = a_1;
    x_1 = clamp(((_e16 - _e17) / (_e19 - _e20)), 0f, 1f);
    let _e26 = x_1;
    let _e27 = x_1;
    let _e29 = x_1;
    let _e31 = x_1;
    let _e32 = x_1;
    return (((_e26 * _e27) * _e29) * ((_e31 * ((_e32 * 6f) - 15f)) + 10f));
}

fn glt_paint(sum: vec4<f32>, stats: vec2<f32>, z: f32) -> vec3<f32> {
    var sum_1: vec4<f32>;
    var stats_1: vec2<f32>;
    var z_1: f32;
    var c_2: vec3<f32>;

    sum_1 = sum;
    stats_1 = stats;
    z_1 = z;
    let _e16 = sum_1;
    let _e18 = sum_1;
    c_2 = (_e16.xyz / vec3(_e18.w));
    let _e23 = stats_1;
    let _e26 = z_1;
    let _e28 = stats_1;
    let _e32 = c_2;
    let _e33 = c_2;
    let _e34 = glt_luma(_e33);
    return clamp((vec3((_e23.x + ((1.2f * _e26) * _e28.y))) + ((_e32 - vec3(_e34)) * glt_vivid)), vec3(0f), vec3(1f));
}

fn glt_reach() -> f32 {
    let _e11 = glt_ratio;
    return ((0.75f * _e11) + 0.8f);
}

fn glt_headOf(k: f32, u: f32, along: f32, width: f32) -> f32 {
    var k_1: f32;
    var u_1: f32;
    var along_1: f32;
    var width_1: f32;
    var v: f32;
    var local: f32;
    var local_1: f32;
    var start: f32;
    var run: f32;

    k_1 = k;
    u_1 = u;
    along_1 = along;
    width_1 = width;
    let _e18 = u_1;
    let _e19 = k_1;
    v = ((_e18 - _e19) + 2f);
    let _e24 = k_1;
    if (_e24 < 0.5f) {
        let _e27 = v;
        local_1 = max(_e27, 0f);
    } else {
        let _e30 = k_1;
        if (_e30 > 3.5f) {
            let _e33 = v;
            local = min(_e33, 0f);
        } else {
            let _e36 = v;
            local = _e36;
        }
        let _e38 = local;
        local_1 = _e38;
    }
    let _e40 = local_1;
    v = _e40;
    let _e44 = k_1;
    let _e45 = (2f * _e44);
    start = (0.26f + (0.04f * (_e45 - (floor((_e45 / 5f)) * 5f))));
    let _e55 = start;
    let _e56 = start;
    let _e59 = glt_progress;
    let _e60 = glt_ease(_e55, (_e56 + 0.32f), _e59);
    let _e64 = glt_reach();
    run = (((2f * _e60) - 1f) * _e64);
    let _e70 = run;
    let _e71 = along_1;
    let _e74 = v;
    let _e75 = v;
    let _e81 = width_1;
    return smoothstep(-0.002f, 0.002f, ((_e70 - _e71) + (sqrt(max((0.25f - (_e74 * _e75)), 0f)) * _e81)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a_2: vec4<f32>;
    var b_2: vec4<f32>;
    var late: bool;
    var local_2: f32;
    var bend: f32;
    var asp: vec2<f32>;
    var own: vec3<f32>;
    var sum_2: vec2<f32> = vec2(0.0001f);
    var ma: vec2<f32>;
    var mb: vec2<f32>;
    var broad: vec4<f32> = vec4(0.000001f);
    var i_2: i32 = 0i;
    var local_3: vec4<f32>;
    var ca: vec4<f32>;
    var local_4: vec4<f32>;
    var cb: vec4<f32>;
    var l: vec2<f32>;
    var q: vec2<f32>;
    var local_5: vec4<f32>;
    var here: vec4<f32>;
    var acc: vec2<f32>;
    var local_6: f32;
    var soft: f32;
    var i_3: i32 = 0i;
    var g: f32;
    var q_1: vec2<f32>;
    var local_7: vec4<f32>;
    var c_3: vec4<f32>;
    var local_8: vec2<f32>;
    var melted: vec2<f32>;
    var y: f32;
    var local_9: f32;
    var local_10: f32;
    var p_6: vec2<f32>;
    var t: f32;
    var g_1: vec2<f32>;
    var local_11: f32;
    var side: f32;
    var radius: f32;
    var o: vec2<f32>;
    var width_2: f32 = 0.15f;
    var u_2: f32;
    var far: f32;
    var along_2: f32;
    var field: f32;
    var k_2: f32;
    var z_2: vec2<f32>;
    var head: vec2<f32>;
    var aa: f32;
    var top: f32;
    var share: vec2<f32>;
    var showA: f32;
    var showB: f32;
    var a0_: vec4<f32>;
    var a1_: vec4<f32>;
    var b0_: vec4<f32>;
    var b1_: vec4<f32>;
    var i_4: i32 = 0i;
    var c_4: vec4<f32>;
    var d: vec2<f32>;
    var w: vec2<f32>;
    var c_5: vec4<f32>;
    var d_1: vec2<f32>;
    var w_1: vec2<f32>;
    var c0_: vec3<f32>;
    var c1_: vec3<f32>;
    var col: vec3<f32>;
    var flatness: f32;

    uv_1 = uv;
    let _e12 = uv_1;
    let _e13 = glt_getFromColor(_e12);
    a_2 = _e13;
    let _e15 = uv_1;
    let _e16 = glt_getToColor(_e15);
    b_2 = _e16;
    let _e18 = glt_progress;
    late = (_e18 > 0.5f);
    let _e24 = late;
    if _e24 {
        let _e26 = glt_progress;
        local_2 = (0.98f - _e26);
    } else {
        let _e28 = glt_progress;
        local_2 = (_e28 - 0.02f);
    }
    let _e32 = local_2;
    bend = smoothstep(0f, 1f, (_e32 / 0.36f));
    let _e37 = bend;
    let _e38 = bend;
    bend = (_e37 * _e38);
    let _e40 = glt_ratio;
    asp = vec2<f32>(_e40, 1f);
    let _e44 = a_2;
    let _e46 = a_2;
    let _e49 = b_2;
    let _e51 = b_2;
    let _e55 = a_2;
    let _e57 = b_2;
    own = (((_e44.xyz * _e46.w) + (_e49.xyz * _e51.w)) / vec3(max((_e55.w + _e57.w), 0.0001f)));
    let _e69 = own;
    let _e70 = glt_luma(_e69);
    let _e71 = own;
    let _e72 = glt_luma(_e71);
    let _e73 = own;
    let _e74 = glt_luma(_e73);
    ma = (0.0001f * vec2<f32>(_e70, (_e72 * _e74)));
    let _e79 = ma;
    mb = _e79;
    loop {
        let _e86 = i_2;
        if !((_e86 < glt_N)) {
            break;
        }
        {
            let _e92 = glt_progress;
            if (_e92 < glt_CAUGHT) {
                let _e94 = i_2;
                let _e95 = glt_spot(_e94);
                let _e96 = glt_getFromColor(_e95);
                local_3 = _e96;
            } else {
                local_3 = vec4(0f);
            }
            let _e100 = local_3;
            ca = _e100;
            let _e102 = glt_progress;
            if (_e102 > glt_FREED) {
                let _e104 = i_2;
                let _e105 = glt_spot(_e104);
                let _e106 = glt_getToColor(_e105);
                local_4 = _e106;
            } else {
                local_4 = vec4(0f);
            }
            let _e110 = local_4;
            cb = _e110;
            let _e112 = ca;
            let _e114 = glt_luma(_e112.xyz);
            let _e115 = cb;
            let _e117 = glt_luma(_e115.xyz);
            l = vec2<f32>(_e114, _e117);
            let _e120 = sum_2;
            let _e121 = ca;
            let _e123 = cb;
            sum_2 = (_e120 + vec2<f32>(_e121.w, _e123.w));
            let _e127 = ma;
            let _e128 = l;
            let _e130 = l;
            let _e132 = l;
            let _e136 = ca;
            ma = (_e127 + (vec2<f32>(_e128.x, (_e130.x * _e132.x)) * _e136.w));
            let _e140 = mb;
            let _e141 = l;
            let _e143 = l;
            let _e145 = l;
            let _e149 = cb;
            mb = (_e140 + (vec2<f32>(_e141.y, (_e143.y * _e145.y)) * _e149.w));
            let _e153 = uv_1;
            let _e154 = i_2;
            let _e155 = glt_spot(_e154);
            let _e157 = asp;
            q = ((_e153 - _e155) * _e157);
            let _e160 = broad;
            let _e161 = l;
            let _e165 = ca;
            let _e167 = (vec2<f32>(_e161.x, 1f) * _e165.w);
            let _e168 = l;
            let _e172 = cb;
            let _e174 = (vec2<f32>(_e168.y, 1f) * _e172.w);
            let _e182 = q;
            let _e183 = q;
            broad = (_e160 + (vec4<f32>(_e167.x, _e167.y, _e174.x, _e174.y) * exp((-26f * dot(_e182, _e183)))));
        }
        continuing {
            let _e89 = i_2;
            i_2 = (_e89 + 1i);
        }
    }
    let _e189 = ma;
    let _e190 = sum_2;
    ma = (_e189 / vec2(_e190.x));
    let _e194 = mb;
    let _e195 = sum_2;
    mb = (_e194 / vec2(_e195.y));
    let _e200 = ma;
    let _e202 = ma;
    let _e204 = ma;
    ma.y = (sqrt(max((_e200.y - (_e202.x * _e204.x)), 0f)) + 0.03f);
    let _e214 = mb;
    let _e216 = mb;
    let _e218 = mb;
    mb.y = (sqrt(max((_e214.y - (_e216.x * _e218.x)), 0f)) + 0.03f);
    let _e227 = late;
    if _e227 {
        let _e228 = b_2;
        local_5 = _e228;
    } else {
        let _e229 = a_2;
        local_5 = _e229;
    }
    let _e231 = local_5;
    here = _e231;
    let _e233 = here;
    let _e235 = glt_luma(_e233.xyz);
    let _e238 = here;
    acc = (vec2<f32>(_e235, 1f) * _e238.w);
    let _e242 = glt_progress;
    let _e244 = glt_progress;
    if ((_e242 < glt_FREED) || (_e244 > glt_CAUGHT)) {
        {
            let _e250 = late;
            if _e250 {
                let _e252 = glt_progress;
                local_6 = (1f - _e252);
            } else {
                let _e254 = glt_progress;
                local_6 = _e254;
            }
            let _e256 = local_6;
            soft = (0.045f * smoothstep(0f, 0.2f, _e256));
            loop {
                let _e262 = i_3;
                if !((_e262 < glt_TAPS)) {
                    break;
                }
                {
                    let _e269 = i_3;
                    g = (2.39996f * f32(_e269));
                    let _e273 = uv_1;
                    let _e274 = soft;
                    let _e275 = i_3;
                    let _e284 = g;
                    let _e286 = g;
                    let _e290 = asp;
                    let _e293 = glt_fold((_e273 + (((_e274 * sqrt(((f32(_e275) + 0.5f) / 14f))) * vec2<f32>(cos(_e284), sin(_e286))) / _e290)));
                    q_1 = _e293;
                    let _e295 = late;
                    if _e295 {
                        let _e296 = q_1;
                        let _e297 = glt_getToColor(_e296);
                        local_7 = _e297;
                    } else {
                        let _e298 = q_1;
                        let _e299 = glt_getFromColor(_e298);
                        local_7 = _e299;
                    }
                    let _e301 = local_7;
                    c_3 = _e301;
                    let _e303 = acc;
                    let _e304 = c_3;
                    let _e306 = glt_luma(_e304.xyz);
                    let _e309 = c_3;
                    acc = (_e303 + (vec2<f32>(_e306, 1f) * _e309.w));
                }
                continuing {
                    let _e265 = i_3;
                    i_3 = (_e265 + 1i);
                }
            }
        }
    }
    let _e313 = late;
    if _e313 {
        let _e314 = broad;
        local_8 = _e314.zw;
    } else {
        let _e316 = broad;
        local_8 = _e316.xy;
    }
    let _e319 = local_8;
    melted = _e319;
    let _e321 = acc;
    let _e323 = acc;
    let _e328 = melted;
    let _e330 = melted;
    let _e335 = bend;
    y = mix((_e321.x / max(_e323.y, 0.0001f)), (_e328.x / _e330.y), smoothstep(0f, 0.54f, _e335));
    let _e339 = y;
    let _e340 = late;
    if _e340 {
        let _e341 = mb;
        local_9 = _e341.x;
    } else {
        let _e343 = ma;
        local_9 = _e343.x;
    }
    let _e346 = local_9;
    let _e348 = late;
    if _e348 {
        let _e349 = mb;
        local_10 = _e349.y;
    } else {
        let _e351 = ma;
        local_10 = _e351.y;
    }
    let _e354 = local_10;
    y = ((_e339 - _e346) / _e354);
    let _e356 = uv_1;
    let _e360 = asp;
    p_6 = ((_e356 - vec2(0.5f)) * _e360);
    let _e366 = glt_progress;
    t = mix(-0.35f, 0.3f, _e366);
    let _e369 = t;
    let _e371 = p_6;
    let _e374 = t;
    let _e376 = p_6;
    let _e380 = t;
    let _e382 = p_6;
    let _e385 = t;
    let _e387 = p_6;
    g_1 = vec2<f32>(((cos(_e369) * _e371.x) + (sin(_e374) * _e376.y)), ((cos(_e380) * _e382.y) - (sin(_e385) * _e387.x)));
    let _e393 = g_1;
    if (_e393.x < 0f) {
        local_11 = 1f;
    } else {
        local_11 = -1f;
    }
    let _e401 = local_11;
    side = _e401;
    let _e406 = glt_progress;
    radius = (0.58f + (0.1f * sin((6.2832f * _e406))));
    let _e412 = g_1;
    let _e418 = side;
    let _e419 = g_1;
    let _e422 = radius;
    o = vec2<f32>((-(abs(_e412.x)) - 0.00001f), ((_e418 * _e419.y) + _e422));
    let _e430 = side;
    let _e431 = o;
    let _e433 = radius;
    let _e436 = width_2;
    u_2 = ((_e430 * (length(_e431) - _e433)) / _e436);
    let _e439 = glt_reach();
    far = (_e439 - 0.13f);
    let _e443 = side;
    let _e444 = o;
    let _e446 = o;
    let _e450 = radius;
    let _e452 = far;
    let _e454 = far;
    along_2 = clamp(((_e443 * atan2(_e444.x, _e446.y)) * _e450), -(_e452), _e454);
    let _e457 = y;
    let _e458 = u_2;
    let _e460 = bend;
    field = mix(_e457, (glt_GAP * _e458), _e460);
    let _e463 = field;
    k_2 = clamp(floor(((_e463 / glt_GAP) + 2f)), 0f, 3f);
    let _e472 = k_2;
    let _e473 = k_2;
    z_2 = ((vec2<f32>(_e472, (_e473 + 1f)) - vec2(2f)) * glt_GAP);
    let _e482 = k_2;
    let _e483 = u_2;
    let _e484 = along_2;
    let _e485 = width_2;
    let _e486 = glt_headOf(_e482, _e483, _e484, _e485);
    let _e487 = k_2;
    let _e490 = u_2;
    let _e491 = along_2;
    let _e492 = width_2;
    let _e493 = glt_headOf((_e487 + 1f), _e490, _e491, _e492);
    head = vec2<f32>(_e486, _e493);
    let _e500 = bend;
    aa = mix(0.03f, 0.0016f, smoothstep(0f, 0.5f, _e500));
    let _e504 = aa;
    let _e506 = aa;
    let _e508 = width_2;
    let _e510 = bend;
    let _e512 = field;
    let _e514 = z_2;
    let _e516 = z_2;
    top = smoothstep(-(_e504), _e506, (mix(0.22f, (_e508 / glt_GAP), _e510) * (_e512 - (0.5f * (_e514.x + _e516.y)))));
    let _e525 = top;
    let _e527 = top;
    share = vec2<f32>((1f - _e525), _e527);
    let _e530 = share;
    let _e532 = head;
    showA = dot(_e530, (vec2(1f) - _e532));
    let _e537 = share;
    let _e538 = head;
    showB = dot(_e537, _e538);
    let _e542 = own;
    a0_ = (0.000001f * vec4<f32>(_e542.x, _e542.y, _e542.z, 1f));
    let _e550 = a0_;
    a1_ = _e550;
    let _e552 = a0_;
    b0_ = _e552;
    let _e554 = a0_;
    b1_ = _e554;
    loop {
        let _e558 = i_4;
        if !((_e558 < glt_N)) {
            break;
        }
        {
            let _e564 = showA;
            if (_e564 > 0f) {
                {
                    let _e567 = i_4;
                    let _e568 = glt_spot(_e567);
                    let _e569 = glt_getFromColor(_e568);
                    c_4 = _e569;
                    let _e571 = c_4;
                    let _e573 = glt_luma(_e571.xyz);
                    let _e574 = ma;
                    let _e577 = ma;
                    let _e580 = z_2;
                    d = (vec2(((_e573 - _e574.x) / _e577.y)) - _e580);
                    let _e584 = c_4;
                    let _e588 = d;
                    let _e590 = d;
                    w = (_e584.w * (exp(((-6f * _e588) * _e590)) + vec2(0.001f)));
                    let _e598 = a0_;
                    let _e599 = c_4;
                    let _e600 = _e599.xyz;
                    let _e606 = w;
                    a0_ = (_e598 + (vec4<f32>(_e600.x, _e600.y, _e600.z, 1f) * _e606.x));
                    let _e610 = a1_;
                    let _e611 = c_4;
                    let _e612 = _e611.xyz;
                    let _e618 = w;
                    a1_ = (_e610 + (vec4<f32>(_e612.x, _e612.y, _e612.z, 1f) * _e618.y));
                }
            }
            let _e622 = showB;
            if (_e622 > 0f) {
                {
                    let _e625 = i_4;
                    let _e626 = glt_spot(_e625);
                    let _e627 = glt_getToColor(_e626);
                    c_5 = _e627;
                    let _e629 = c_5;
                    let _e631 = glt_luma(_e629.xyz);
                    let _e632 = mb;
                    let _e635 = mb;
                    let _e638 = z_2;
                    d_1 = (vec2(((_e631 - _e632.x) / _e635.y)) - _e638);
                    let _e642 = c_5;
                    let _e646 = d_1;
                    let _e648 = d_1;
                    w_1 = (_e642.w * (exp(((-6f * _e646) * _e648)) + vec2(0.001f)));
                    let _e656 = b0_;
                    let _e657 = c_5;
                    let _e658 = _e657.xyz;
                    let _e664 = w_1;
                    b0_ = (_e656 + (vec4<f32>(_e658.x, _e658.y, _e658.z, 1f) * _e664.x));
                    let _e668 = b1_;
                    let _e669 = c_5;
                    let _e670 = _e669.xyz;
                    let _e676 = w_1;
                    b1_ = (_e668 + (vec4<f32>(_e670.x, _e670.y, _e670.z, 1f) * _e676.y));
                }
            }
        }
        continuing {
            let _e561 = i_4;
            i_4 = (_e561 + 1i);
        }
    }
    let _e680 = a0_;
    let _e681 = ma;
    let _e682 = z_2;
    let _e684 = glt_paint(_e680, _e681, _e682.x);
    let _e685 = b0_;
    let _e686 = mb;
    let _e687 = z_2;
    let _e689 = glt_paint(_e685, _e686, _e687.x);
    let _e690 = head;
    c0_ = mix(_e684, _e689, vec3(_e690.x));
    let _e695 = a1_;
    let _e696 = ma;
    let _e697 = z_2;
    let _e699 = glt_paint(_e695, _e696, _e697.y);
    let _e700 = b1_;
    let _e701 = mb;
    let _e702 = z_2;
    let _e704 = glt_paint(_e700, _e701, _e702.y);
    let _e705 = head;
    c1_ = mix(_e699, _e704, vec3(_e705.y));
    let _e710 = c0_;
    let _e711 = c1_;
    let _e712 = top;
    col = mix(_e710, _e711, vec3(_e712));
    let _e718 = glt_progress;
    let _e723 = glt_progress;
    flatness = (smoothstep(0.02f, 0.2f, _e718) * (1f - smoothstep(0.8f, 0.98f, _e723)));
    let _e728 = here;
    let _e730 = col;
    let _e731 = flatness;
    let _e733 = mix(_e728.xyz, _e730, vec3(_e731));
    let _e734 = a_2;
    let _e736 = b_2;
    let _e740 = glt_progress;
    return vec4<f32>(_e733.x, _e733.y, _e733.z, mix(_e734.w, _e736.w, smoothstep(0.35f, 0.65f, _e740)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
