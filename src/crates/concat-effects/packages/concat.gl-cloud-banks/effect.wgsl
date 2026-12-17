// SPDX-License-Identifier: MIT
// CloudBanks from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_drift: f32 = 1f;

const glt_vivid: f32 = 1.5f;

const glt_N: i32 = 9i;

const glt_TAPS: i32 = 10i;

const glt_FREED: f32 = 0.24f;

const glt_CAUGHT: f32 = 0.76f;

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

fn glt_hash(p_6: vec2<f32>) -> vec2<f32> {
    var p_7: vec2<f32>;
    var q: vec3<f32>;

    p_7 = p_6;
    let _e12 = p_7;
    q = fract((_e12.xyx * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e21 = q;
    let _e22 = q;
    let _e23 = q;
    q = (_e21 + vec3(dot(_e22, (_e23.yzx + vec3(33.33f)))));
    let _e31 = q;
    let _e33 = q;
    let _e36 = q;
    return fract(((_e31.xx + _e33.yz) * _e36.zy));
}

fn glt_bank(n: f32, p_8: vec2<f32>) -> vec2<f32> {
    var n_1: f32;
    var p_9: vec2<f32>;
    var SPACING: f32 = 0.26f;
    var base: f32;
    var way: f32;
    var x_2: f32;
    var cell: f32;
    var d: vec2<f32>;
    var i_2: i32 = -2i;
    var id: f32;
    var h: vec2<f32>;
    var big: f32;
    var c_3: vec2<f32>;
    var l: f32;
    var start: f32;

    n_1 = n;
    p_9 = p_8;
    let _e18 = n_1;
    base = (0.12f - (0.17f * _e18));
    let _e23 = n_1;
    way = ((2f * (_e23 - (floor((_e23 / 2f)) * 2f))) - 1f);
    let _e33 = p_9;
    let _e35 = way;
    let _e37 = glt_progress;
    let _e43 = n_1;
    x_2 = ((_e33.x + (((_e35 * glt_drift) * (_e37 - 0.5f)) * (0.5f + (0.2f * _e43)))) + 7f);
    let _e51 = x_2;
    let _e52 = SPACING;
    cell = floor((_e51 / _e52));
    let _e56 = p_9;
    let _e58 = base;
    d = vec2<f32>((_e56.y - _e58), 1f);
    loop {
        let _e66 = i_2;
        if !((_e66 < 3i)) {
            break;
        }
        {
            let _e73 = cell;
            let _e74 = i_2;
            id = (_e73 + f32(_e74));
            let _e78 = id;
            let _e81 = n_1;
            let _e85 = glt_hash(vec2<f32>(_e78, (3f + (7f * _e81))));
            h = _e85;
            let _e91 = id;
            let _e94 = n_1;
            big = smoothstep(0.1f, 0.9f, (0.5f + (0.5f * sin(((_e91 * 1.15f) + (_e94 * 2f))))));
            let _e103 = id;
            let _e107 = h;
            let _e111 = SPACING;
            let _e113 = base;
            let _e115 = big;
            c_3 = vec2<f32>((((_e103 + 0.25f) + (0.5f * _e107.x)) * _e111), (_e113 + (0.1f * _e115)));
            let _e120 = x_2;
            let _e121 = p_9;
            let _e124 = c_3;
            l = length((vec2<f32>(_e120, _e121.y) - _e124));
            let _e130 = n_1;
            let _e134 = h;
            start = ((0.26f + (0.05f * _e130)) + (0.1f * _e134.x));
            let _e139 = d;
            let _e140 = l;
            let _e144 = big;
            let _e148 = h;
            let _e152 = l;
            let _e154 = start;
            let _e155 = start;
            let _e158 = glt_progress;
            let _e159 = glt_ease(_e154, (_e155 + 0.3f), _e158);
            d = min(_e139, vec2<f32>((((_e140 - 0.1f) - (0.13f * _e144)) - (0.04f * _e148.y)), (_e152 - (0.75f * _e159))));
        }
        continuing {
            let _e70 = i_2;
            i_2 = (_e70 + 1i);
        }
    }
    let _e165 = d;
    let _e171 = glt_progress;
    let _e172 = glt_ease(0.58f, 0.76f, _e171);
    d.y = (_e165.y + (0.004f - (1.6f * _e172)));
    let _e176 = d;
    let _e182 = d;
    return vec2<f32>(_e176.x, (1f - smoothstep(-0.0015f, 0.0015f, _e182.y)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a_2: vec4<f32>;
    var b_2: vec4<f32>;
    var late: bool;
    var local: f32;
    var bend: f32;
    var asp: vec2<f32>;
    var own: vec3<f32>;
    var sum_2: vec2<f32> = vec2(0.0001f);
    var ma: vec2<f32>;
    var mb: vec2<f32>;
    var broad: vec4<f32> = vec4(0.000001f);
    var i_3: i32 = 0i;
    var local_1: vec4<f32>;
    var ca: vec4<f32>;
    var local_2: vec4<f32>;
    var cb: vec4<f32>;
    var l_1: vec2<f32>;
    var q_1: vec2<f32>;
    var local_3: vec4<f32>;
    var here: vec4<f32>;
    var acc: vec2<f32>;
    var local_4: f32;
    var soft: f32;
    var i_4: i32 = 0i;
    var g: f32;
    var q_2: vec2<f32>;
    var local_5: vec4<f32>;
    var c_4: vec4<f32>;
    var local_6: vec2<f32>;
    var melted: vec2<f32>;
    var y: f32;
    var local_7: f32;
    var local_8: f32;
    var p_10: vec2<f32>;
    var aa: f32;
    var inks: vec2<f32> = vec2(4f);
    var head: vec2<f32>;
    var top: f32 = 1f;
    var j: i32 = 0i;
    var n_2: f32;
    var d_1: vec2<f32>;
    var cut: f32;
    var m: f32;
    var local_9: f32;
    var local_10: f32;
    var z_2: vec2<f32>;
    var share: vec2<f32>;
    var showA: f32;
    var showB: f32;
    var a0_: vec4<f32>;
    var a1_: vec4<f32>;
    var b0_: vec4<f32>;
    var b1_: vec4<f32>;
    var i_5: i32 = 0i;
    var c_5: vec4<f32>;
    var d_2: vec2<f32>;
    var w: vec2<f32>;
    var c_6: vec4<f32>;
    var d_3: vec2<f32>;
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
        local = (0.97f - _e26);
    } else {
        let _e28 = glt_progress;
        local = (_e28 - 0.03f);
    }
    let _e32 = local;
    bend = smoothstep(0f, 1f, (_e32 / 0.31f));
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
        let _e86 = i_3;
        if !((_e86 < glt_N)) {
            break;
        }
        {
            let _e92 = glt_progress;
            if (_e92 < glt_CAUGHT) {
                let _e94 = i_3;
                let _e95 = glt_spot(_e94);
                let _e96 = glt_getFromColor(_e95);
                local_1 = _e96;
            } else {
                local_1 = vec4(0f);
            }
            let _e100 = local_1;
            ca = _e100;
            let _e102 = glt_progress;
            if (_e102 > glt_FREED) {
                let _e104 = i_3;
                let _e105 = glt_spot(_e104);
                let _e106 = glt_getToColor(_e105);
                local_2 = _e106;
            } else {
                local_2 = vec4(0f);
            }
            let _e110 = local_2;
            cb = _e110;
            let _e112 = ca;
            let _e114 = glt_luma(_e112.xyz);
            let _e115 = cb;
            let _e117 = glt_luma(_e115.xyz);
            l_1 = vec2<f32>(_e114, _e117);
            let _e120 = sum_2;
            let _e121 = ca;
            let _e123 = cb;
            sum_2 = (_e120 + vec2<f32>(_e121.w, _e123.w));
            let _e127 = ma;
            let _e128 = l_1;
            let _e130 = l_1;
            let _e132 = l_1;
            let _e136 = ca;
            ma = (_e127 + (vec2<f32>(_e128.x, (_e130.x * _e132.x)) * _e136.w));
            let _e140 = mb;
            let _e141 = l_1;
            let _e143 = l_1;
            let _e145 = l_1;
            let _e149 = cb;
            mb = (_e140 + (vec2<f32>(_e141.y, (_e143.y * _e145.y)) * _e149.w));
            let _e153 = uv_1;
            let _e154 = i_3;
            let _e155 = glt_spot(_e154);
            let _e157 = asp;
            q_1 = ((_e153 - _e155) * _e157);
            let _e160 = broad;
            let _e161 = l_1;
            let _e165 = ca;
            let _e167 = (vec2<f32>(_e161.x, 1f) * _e165.w);
            let _e168 = l_1;
            let _e172 = cb;
            let _e174 = (vec2<f32>(_e168.y, 1f) * _e172.w);
            let _e182 = q_1;
            let _e183 = q_1;
            broad = (_e160 + (vec4<f32>(_e167.x, _e167.y, _e174.x, _e174.y) * exp((-26f * dot(_e182, _e183)))));
        }
        continuing {
            let _e89 = i_3;
            i_3 = (_e89 + 1i);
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
        local_3 = _e228;
    } else {
        let _e229 = a_2;
        local_3 = _e229;
    }
    let _e231 = local_3;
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
                local_4 = (1f - _e252);
            } else {
                let _e254 = glt_progress;
                local_4 = _e254;
            }
            let _e256 = local_4;
            soft = (0.045f * smoothstep(0f, 0.2f, _e256));
            loop {
                let _e262 = i_4;
                if !((_e262 < glt_TAPS)) {
                    break;
                }
                {
                    let _e269 = i_4;
                    g = (2.39996f * f32(_e269));
                    let _e273 = uv_1;
                    let _e274 = soft;
                    let _e275 = i_4;
                    let _e284 = g;
                    let _e286 = g;
                    let _e290 = asp;
                    let _e293 = glt_fold((_e273 + (((_e274 * sqrt(((f32(_e275) + 0.5f) / 10f))) * vec2<f32>(cos(_e284), sin(_e286))) / _e290)));
                    q_2 = _e293;
                    let _e295 = late;
                    if _e295 {
                        let _e296 = q_2;
                        let _e297 = glt_getToColor(_e296);
                        local_5 = _e297;
                    } else {
                        let _e298 = q_2;
                        let _e299 = glt_getFromColor(_e298);
                        local_5 = _e299;
                    }
                    let _e301 = local_5;
                    c_4 = _e301;
                    let _e303 = acc;
                    let _e304 = c_4;
                    let _e306 = glt_luma(_e304.xyz);
                    let _e309 = c_4;
                    acc = (_e303 + (vec2<f32>(_e306, 1f) * _e309.w));
                }
                continuing {
                    let _e265 = i_4;
                    i_4 = (_e265 + 1i);
                }
            }
        }
    }
    let _e313 = late;
    if _e313 {
        let _e314 = broad;
        local_6 = _e314.zw;
    } else {
        let _e316 = broad;
        local_6 = _e316.xy;
    }
    let _e319 = local_6;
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
        local_7 = _e341.x;
    } else {
        let _e343 = ma;
        local_7 = _e343.x;
    }
    let _e346 = local_7;
    let _e348 = late;
    if _e348 {
        let _e349 = mb;
        local_8 = _e349.y;
    } else {
        let _e351 = ma;
        local_8 = _e351.y;
    }
    let _e354 = local_8;
    y = ((_e339 - _e346) / _e354);
    let _e356 = uv_1;
    let _e360 = asp;
    let _e362 = glt_ratio;
    p_10 = (((_e356 - vec2(0.5f)) * _e360) / vec2(clamp((_e362 / 1.4f), 0.6f, 1f)));
    let _e375 = bend;
    aa = mix(0.03f, 0.0016f, smoothstep(0f, 0.5f, _e375));
    let _e384 = glt_progress;
    head = vec2(smoothstep(0.38f, 0.62f, _e384));
    loop {
        let _e392 = j;
        if !((_e392 < 4i)) {
            break;
        }
        {
            let _e399 = j;
            n_2 = f32(_e399);
            let _e402 = n_2;
            let _e403 = p_10;
            let _e404 = glt_bank(_e402, _e403);
            d_1 = _e404;
            let _e407 = n_2;
            cut = ((1.5f - _e407) * glt_GAP);
            let _e411 = aa;
            let _e413 = aa;
            let _e415 = cut;
            let _e416 = y;
            let _e419 = d_1;
            let _e422 = bend;
            m = smoothstep(-(_e411), _e413, mix((0.22f * (_e415 - _e416)), -(_e419.x), _e422));
            let _e426 = m;
            if (_e426 > 0f) {
                {
                    let _e429 = top;
                    if (_e429 > 0.5f) {
                        let _e432 = inks;
                        local_9 = _e432.y;
                    } else {
                        let _e434 = inks;
                        local_9 = _e434.x;
                    }
                    let _e437 = local_9;
                    let _e439 = n_2;
                    inks = vec2<f32>(_e437, (3f - _e439));
                    let _e442 = top;
                    if (_e442 > 0.5f) {
                        let _e445 = head;
                        local_10 = _e445.y;
                    } else {
                        let _e447 = head;
                        local_10 = _e447.x;
                    }
                    let _e450 = local_10;
                    let _e451 = d_1;
                    head = vec2<f32>(_e450, _e451.y);
                    let _e454 = m;
                    top = _e454;
                }
            }
        }
        continuing {
            let _e396 = j;
            j = (_e396 + 1i);
        }
    }
    let _e455 = inks;
    z_2 = ((_e455 - vec2(2f)) * glt_GAP);
    let _e462 = top;
    let _e464 = top;
    share = vec2<f32>((1f - _e462), _e464);
    let _e467 = share;
    let _e469 = head;
    showA = dot(_e467, (vec2(1f) - _e469));
    let _e474 = share;
    let _e475 = head;
    showB = dot(_e474, _e475);
    let _e479 = own;
    a0_ = (0.000001f * vec4<f32>(_e479.x, _e479.y, _e479.z, 1f));
    let _e487 = a0_;
    a1_ = _e487;
    let _e489 = a0_;
    b0_ = _e489;
    let _e491 = a0_;
    b1_ = _e491;
    loop {
        let _e495 = i_5;
        if !((_e495 < glt_N)) {
            break;
        }
        {
            let _e501 = showA;
            if (_e501 > 0f) {
                {
                    let _e504 = i_5;
                    let _e505 = glt_spot(_e504);
                    let _e506 = glt_getFromColor(_e505);
                    c_5 = _e506;
                    let _e508 = c_5;
                    let _e510 = glt_luma(_e508.xyz);
                    let _e511 = ma;
                    let _e514 = ma;
                    let _e517 = z_2;
                    d_2 = (vec2(((_e510 - _e511.x) / _e514.y)) - _e517);
                    let _e521 = c_5;
                    let _e525 = d_2;
                    let _e527 = d_2;
                    w = (_e521.w * (exp(((-6f * _e525) * _e527)) + vec2(0.001f)));
                    let _e535 = a0_;
                    let _e536 = c_5;
                    let _e537 = _e536.xyz;
                    let _e543 = w;
                    a0_ = (_e535 + (vec4<f32>(_e537.x, _e537.y, _e537.z, 1f) * _e543.x));
                    let _e547 = a1_;
                    let _e548 = c_5;
                    let _e549 = _e548.xyz;
                    let _e555 = w;
                    a1_ = (_e547 + (vec4<f32>(_e549.x, _e549.y, _e549.z, 1f) * _e555.y));
                }
            }
            let _e559 = showB;
            if (_e559 > 0f) {
                {
                    let _e562 = i_5;
                    let _e563 = glt_spot(_e562);
                    let _e564 = glt_getToColor(_e563);
                    c_6 = _e564;
                    let _e566 = c_6;
                    let _e568 = glt_luma(_e566.xyz);
                    let _e569 = mb;
                    let _e572 = mb;
                    let _e575 = z_2;
                    d_3 = (vec2(((_e568 - _e569.x) / _e572.y)) - _e575);
                    let _e579 = c_6;
                    let _e583 = d_3;
                    let _e585 = d_3;
                    w_1 = (_e579.w * (exp(((-6f * _e583) * _e585)) + vec2(0.001f)));
                    let _e593 = b0_;
                    let _e594 = c_6;
                    let _e595 = _e594.xyz;
                    let _e601 = w_1;
                    b0_ = (_e593 + (vec4<f32>(_e595.x, _e595.y, _e595.z, 1f) * _e601.x));
                    let _e605 = b1_;
                    let _e606 = c_6;
                    let _e607 = _e606.xyz;
                    let _e613 = w_1;
                    b1_ = (_e605 + (vec4<f32>(_e607.x, _e607.y, _e607.z, 1f) * _e613.y));
                }
            }
        }
        continuing {
            let _e498 = i_5;
            i_5 = (_e498 + 1i);
        }
    }
    let _e617 = a0_;
    let _e618 = ma;
    let _e619 = z_2;
    let _e621 = glt_paint(_e617, _e618, _e619.x);
    let _e622 = b0_;
    let _e623 = mb;
    let _e624 = z_2;
    let _e626 = glt_paint(_e622, _e623, _e624.x);
    let _e627 = head;
    c0_ = mix(_e621, _e626, vec3(_e627.x));
    let _e632 = a1_;
    let _e633 = ma;
    let _e634 = z_2;
    let _e636 = glt_paint(_e632, _e633, _e634.y);
    let _e637 = b1_;
    let _e638 = mb;
    let _e639 = z_2;
    let _e641 = glt_paint(_e637, _e638, _e639.y);
    let _e642 = head;
    c1_ = mix(_e636, _e641, vec3(_e642.y));
    let _e647 = c0_;
    let _e648 = c1_;
    let _e649 = top;
    col = mix(_e647, _e648, vec3(_e649));
    let _e655 = glt_progress;
    let _e660 = glt_progress;
    flatness = (smoothstep(0.02f, 0.2f, _e655) * (1f - smoothstep(0.8f, 0.98f, _e660)));
    let _e665 = here;
    let _e667 = col;
    let _e668 = flatness;
    let _e670 = mix(_e665.xyz, _e667, vec3(_e668));
    let _e671 = a_2;
    let _e673 = b_2;
    let _e677 = glt_progress;
    return vec4<f32>(_e670.x, _e670.y, _e670.z, mix(_e671.w, _e673.w, smoothstep(0.35f, 0.65f, _e677)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
