// SPDX-License-Identifier: MIT
// Slipstream from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_lanes: f32 = 1f;

const glt_radius: f32 = 0.19f;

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
    let _e13 = c_1;
    return dot(_e13, vec3<f32>(0.299f, 0.587f, 0.114f));
}

fn glt_fold(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e15 = p_5;
    let _e17 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e15 - (floor((_e15 / _e17)) * _e17)))));
}

fn glt_spot(i: i32) -> vec2<f32> {
    var i_1: i32;

    i_1 = i;
    let _e16 = i_1;
    return fract(((vec2<f32>(0.754878f, 0.56984f) * f32(_e16)) + vec2(0.4f)));
}

fn glt_ease(a: f32, b: f32, x: f32) -> f32 {
    var a_1: f32;
    var b_1: f32;
    var x_1: f32;

    a_1 = a;
    b_1 = b;
    x_1 = x;
    let _e17 = x_1;
    let _e18 = a_1;
    let _e20 = b_1;
    let _e21 = a_1;
    x_1 = clamp(((_e17 - _e18) / (_e20 - _e21)), 0f, 1f);
    let _e27 = x_1;
    let _e28 = x_1;
    let _e30 = x_1;
    let _e32 = x_1;
    let _e33 = x_1;
    return (((_e27 * _e28) * _e30) * ((_e32 * ((_e33 * 6f) - 15f)) + 10f));
}

fn glt_paint(sum: vec4<f32>, stats: vec2<f32>, z: f32) -> vec3<f32> {
    var sum_1: vec4<f32>;
    var stats_1: vec2<f32>;
    var z_1: f32;
    var c_2: vec3<f32>;

    sum_1 = sum;
    stats_1 = stats;
    z_1 = z;
    let _e17 = sum_1;
    let _e19 = sum_1;
    c_2 = (_e17.xyz / vec3(_e19.w));
    let _e24 = stats_1;
    let _e27 = z_1;
    let _e29 = stats_1;
    let _e33 = c_2;
    let _e34 = c_2;
    let _e35 = glt_luma(_e34);
    return clamp((vec3((_e24.x + ((1.2f * _e27) * _e29.y))) + ((_e33 - vec3(_e35)) * glt_vivid)), vec3(0f), vec3(1f));
}

fn glt_wakeOf(k: f32, u: f32, x_2: f32, px: f32, width: f32) -> f32 {
    var k_1: f32;
    var u_1: f32;
    var x_3: f32;
    var px_1: f32;
    var width_1: f32;
    var v: f32;
    var local: f32;
    var local_1: f32;
    var cap: f32;
    var local_2: f32;
    var way: f32;

    k_1 = k;
    u_1 = u;
    x_3 = x_2;
    px_1 = px;
    width_1 = width;
    let _e21 = u_1;
    let _e22 = k_1;
    v = ((_e21 - _e22) + 2f);
    let _e27 = k_1;
    if (_e27 < 0.5f) {
        let _e30 = v;
        local_1 = max(_e30, 0f);
    } else {
        let _e33 = k_1;
        if (_e33 > 3.5f) {
            let _e36 = v;
            local = min(_e36, 0f);
        } else {
            let _e39 = v;
            local = _e39;
        }
        let _e41 = local;
        local_1 = _e41;
    }
    let _e43 = local_1;
    v = _e43;
    let _e44 = width_1;
    let _e46 = v;
    let _e47 = v;
    cap = (_e44 * sqrt(max((0.25f - (_e46 * _e47)), 0f)));
    let _e55 = k_1;
    if (_e55 > 1.5f) {
        local_2 = -1f;
    } else {
        local_2 = 1f;
    }
    let _e62 = local_2;
    way = _e62;
    let _e67 = x_3;
    let _e71 = k_1;
    let _e77 = way;
    let _e78 = px_1;
    let _e81 = cap;
    return smoothstep(-0.002f, 0.002f, ((((_e67 - 0.06f) - (0.09f * abs((_e71 - 2f)))) - (_e77 * _e78)) + _e81));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a_2: vec4<f32>;
    var b_2: vec4<f32>;
    var late: bool;
    var local_3: f32;
    var bend: f32;
    var asp: vec2<f32>;
    var own: vec3<f32>;
    var sum_2: vec2<f32> = vec2(0.0001f);
    var ma: vec2<f32>;
    var mb: vec2<f32>;
    var broad: vec4<f32> = vec4(0.000001f);
    var i_2: i32 = 0i;
    var local_4: vec4<f32>;
    var ca: vec4<f32>;
    var local_5: vec4<f32>;
    var cb: vec4<f32>;
    var l: vec2<f32>;
    var q: vec2<f32>;
    var local_6: vec4<f32>;
    var here: vec4<f32>;
    var acc: vec2<f32>;
    var local_7: f32;
    var soft: f32;
    var i_3: i32 = 0i;
    var g: f32;
    var q_1: vec2<f32>;
    var local_8: vec4<f32>;
    var c_3: vec4<f32>;
    var local_9: vec2<f32>;
    var melted: vec2<f32>;
    var y: f32;
    var local_10: f32;
    var local_11: f32;
    var p_6: vec2<f32>;
    var width_2: f32 = 0.14f;
    var x_4: f32;
    var bob: f32;
    var d1_: vec2<f32>;
    var d2_: vec2<f32>;
    var r2_: f32 = 0.0361f;
    var psi: f32;
    var u_2: f32;
    var l1_: f32;
    var l2_: f32;
    var inside: f32;
    var field: f32;
    var k_2: f32;
    var z_2: vec2<f32>;
    var local_12: f32;
    var n: vec2<f32>;
    var local_13: f32;
    var head: vec2<f32>;
    var aa: f32;
    var top: f32;
    var local_14: f32;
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
    let _e13 = uv_1;
    let _e14 = glt_getFromColor(_e13);
    a_2 = _e14;
    let _e16 = uv_1;
    let _e17 = glt_getToColor(_e16);
    b_2 = _e17;
    let _e19 = glt_progress;
    late = (_e19 > 0.5f);
    let _e25 = late;
    if _e25 {
        let _e27 = glt_progress;
        local_3 = (0.98f - _e27);
    } else {
        let _e29 = glt_progress;
        local_3 = (_e29 - 0.02f);
    }
    let _e33 = local_3;
    bend = smoothstep(0f, 1f, (_e33 / 0.36f));
    let _e38 = bend;
    let _e39 = bend;
    bend = (_e38 * _e39);
    let _e41 = glt_ratio;
    asp = vec2<f32>(_e41, 1f);
    let _e45 = a_2;
    let _e47 = a_2;
    let _e50 = b_2;
    let _e52 = b_2;
    let _e56 = a_2;
    let _e58 = b_2;
    own = (((_e45.xyz * _e47.w) + (_e50.xyz * _e52.w)) / vec3(max((_e56.w + _e58.w), 0.0001f)));
    let _e70 = own;
    let _e71 = glt_luma(_e70);
    let _e72 = own;
    let _e73 = glt_luma(_e72);
    let _e74 = own;
    let _e75 = glt_luma(_e74);
    ma = (0.0001f * vec2<f32>(_e71, (_e73 * _e75)));
    let _e80 = ma;
    mb = _e80;
    loop {
        let _e87 = i_2;
        if !((_e87 < glt_N)) {
            break;
        }
        {
            let _e93 = glt_progress;
            if (_e93 < glt_CAUGHT) {
                let _e95 = i_2;
                let _e96 = glt_spot(_e95);
                let _e97 = glt_getFromColor(_e96);
                local_4 = _e97;
            } else {
                local_4 = vec4(0f);
            }
            let _e101 = local_4;
            ca = _e101;
            let _e103 = glt_progress;
            if (_e103 > glt_FREED) {
                let _e105 = i_2;
                let _e106 = glt_spot(_e105);
                let _e107 = glt_getToColor(_e106);
                local_5 = _e107;
            } else {
                local_5 = vec4(0f);
            }
            let _e111 = local_5;
            cb = _e111;
            let _e113 = ca;
            let _e115 = glt_luma(_e113.xyz);
            let _e116 = cb;
            let _e118 = glt_luma(_e116.xyz);
            l = vec2<f32>(_e115, _e118);
            let _e121 = sum_2;
            let _e122 = ca;
            let _e124 = cb;
            sum_2 = (_e121 + vec2<f32>(_e122.w, _e124.w));
            let _e128 = ma;
            let _e129 = l;
            let _e131 = l;
            let _e133 = l;
            let _e137 = ca;
            ma = (_e128 + (vec2<f32>(_e129.x, (_e131.x * _e133.x)) * _e137.w));
            let _e141 = mb;
            let _e142 = l;
            let _e144 = l;
            let _e146 = l;
            let _e150 = cb;
            mb = (_e141 + (vec2<f32>(_e142.y, (_e144.y * _e146.y)) * _e150.w));
            let _e154 = uv_1;
            let _e155 = i_2;
            let _e156 = glt_spot(_e155);
            let _e158 = asp;
            q = ((_e154 - _e156) * _e158);
            let _e161 = broad;
            let _e162 = l;
            let _e166 = ca;
            let _e168 = (vec2<f32>(_e162.x, 1f) * _e166.w);
            let _e169 = l;
            let _e173 = cb;
            let _e175 = (vec2<f32>(_e169.y, 1f) * _e173.w);
            let _e183 = q;
            let _e184 = q;
            broad = (_e161 + (vec4<f32>(_e168.x, _e168.y, _e175.x, _e175.y) * exp((-26f * dot(_e183, _e184)))));
        }
        continuing {
            let _e90 = i_2;
            i_2 = (_e90 + 1i);
        }
    }
    let _e190 = ma;
    let _e191 = sum_2;
    ma = (_e190 / vec2(_e191.x));
    let _e195 = mb;
    let _e196 = sum_2;
    mb = (_e195 / vec2(_e196.y));
    let _e201 = ma;
    let _e203 = ma;
    let _e205 = ma;
    ma.y = (sqrt(max((_e201.y - (_e203.x * _e205.x)), 0f)) + 0.03f);
    let _e215 = mb;
    let _e217 = mb;
    let _e219 = mb;
    mb.y = (sqrt(max((_e215.y - (_e217.x * _e219.x)), 0f)) + 0.03f);
    let _e228 = late;
    if _e228 {
        let _e229 = b_2;
        local_6 = _e229;
    } else {
        let _e230 = a_2;
        local_6 = _e230;
    }
    let _e232 = local_6;
    here = _e232;
    let _e234 = here;
    let _e236 = glt_luma(_e234.xyz);
    let _e239 = here;
    acc = (vec2<f32>(_e236, 1f) * _e239.w);
    let _e243 = glt_progress;
    let _e245 = glt_progress;
    if ((_e243 < glt_FREED) || (_e245 > glt_CAUGHT)) {
        {
            let _e251 = late;
            if _e251 {
                let _e253 = glt_progress;
                local_7 = (1f - _e253);
            } else {
                let _e255 = glt_progress;
                local_7 = _e255;
            }
            let _e257 = local_7;
            soft = (0.045f * smoothstep(0f, 0.2f, _e257));
            loop {
                let _e263 = i_3;
                if !((_e263 < glt_TAPS)) {
                    break;
                }
                {
                    let _e270 = i_3;
                    g = (2.39996f * f32(_e270));
                    let _e274 = uv_1;
                    let _e275 = soft;
                    let _e276 = i_3;
                    let _e285 = g;
                    let _e287 = g;
                    let _e291 = asp;
                    let _e294 = glt_fold((_e274 + (((_e275 * sqrt(((f32(_e276) + 0.5f) / 14f))) * vec2<f32>(cos(_e285), sin(_e287))) / _e291)));
                    q_1 = _e294;
                    let _e296 = late;
                    if _e296 {
                        let _e297 = q_1;
                        let _e298 = glt_getToColor(_e297);
                        local_8 = _e298;
                    } else {
                        let _e299 = q_1;
                        let _e300 = glt_getFromColor(_e299);
                        local_8 = _e300;
                    }
                    let _e302 = local_8;
                    c_3 = _e302;
                    let _e304 = acc;
                    let _e305 = c_3;
                    let _e307 = glt_luma(_e305.xyz);
                    let _e310 = c_3;
                    acc = (_e304 + (vec2<f32>(_e307, 1f) * _e310.w));
                }
                continuing {
                    let _e266 = i_3;
                    i_3 = (_e266 + 1i);
                }
            }
        }
    }
    let _e314 = late;
    if _e314 {
        let _e315 = broad;
        local_9 = _e315.zw;
    } else {
        let _e317 = broad;
        local_9 = _e317.xy;
    }
    let _e320 = local_9;
    melted = _e320;
    let _e322 = acc;
    let _e324 = acc;
    let _e329 = melted;
    let _e331 = melted;
    let _e336 = bend;
    y = mix((_e322.x / max(_e324.y, 0.0001f)), (_e329.x / _e331.y), smoothstep(0f, 0.54f, _e336));
    let _e340 = y;
    let _e341 = late;
    if _e341 {
        let _e342 = mb;
        local_10 = _e342.x;
    } else {
        let _e344 = ma;
        local_10 = _e344.x;
    }
    let _e347 = local_10;
    let _e349 = late;
    if _e349 {
        let _e350 = mb;
        local_11 = _e350.y;
    } else {
        let _e352 = ma;
        local_11 = _e352.y;
    }
    let _e355 = local_11;
    y = ((_e340 - _e347) / _e355);
    let _e357 = uv_1;
    let _e361 = asp;
    p_6 = ((_e357 - vec2(0.5f)) * _e361);
    let _e369 = glt_progress;
    let _e372 = glt_progress;
    let _e373 = glt_ease(0f, 1f, _e372);
    let _e379 = glt_ratio;
    x_4 = (((2f * mix(_e369, _e373, 0.5f)) - 1f) * (_e379 + 0.5f));
    let _e386 = glt_progress;
    bob = (0.07f * sin((9f * _e386)));
    let _e391 = p_6;
    let _e392 = x_4;
    let _e393 = bob;
    d1_ = (_e391 - vec2<f32>(_e392, (_e393 - 0.23f)));
    let _e399 = p_6;
    let _e400 = x_4;
    let _e402 = bob;
    d2_ = (_e399 - vec2<f32>(-(_e400), (_e402 + 0.23f)));
    let _e412 = p_6;
    let _e416 = p_6;
    let _e420 = glt_progress;
    psi = (_e412.y + (0.02f * sin(((5f * _e416.x) + (6f * _e420)))));
    let _e427 = psi;
    let _e428 = r2_;
    let _e429 = d1_;
    let _e431 = d1_;
    let _e432 = d1_;
    let _e434 = r2_;
    let _e437 = d2_;
    let _e439 = d2_;
    let _e440 = d2_;
    let _e442 = r2_;
    psi = (_e427 - (_e428 * ((_e429.y / max(dot(_e431, _e432), _e434)) + (_e437.y / max(dot(_e439, _e440), _e442)))));
    let _e448 = psi;
    let _e449 = width_2;
    u_2 = (_e448 / _e449);
    let _e452 = d1_;
    l1_ = length(_e452);
    let _e455 = d2_;
    l2_ = length(_e455);
    let _e458 = l1_;
    let _e459 = l2_;
    inside = (glt_radius - min(_e458, _e459));
    let _e463 = y;
    let _e464 = u_2;
    let _e466 = bend;
    field = mix(_e463, (glt_GAP * _e464), _e466);
    let _e469 = field;
    k_2 = clamp(floor(((_e469 / glt_GAP) + 2f)), 0f, 3f);
    let _e478 = k_2;
    let _e479 = k_2;
    z_2 = ((vec2<f32>(_e478, (_e479 + 1f)) - vec2(2f)) * glt_GAP);
    let _e488 = inside;
    if (_e488 > -0.002f) {
        {
            let _e492 = field;
            let _e502 = l1_;
            let _e503 = l2_;
            if (_e502 < _e503) {
                local_12 = 2f;
            } else {
                local_12 = -2f;
            }
            let _e509 = local_12;
            z_2 = (vec2<f32>((clamp(floor(((_e492 / glt_GAP) + 2.5f)), 0f, 4f) - 2f), _e509) * glt_GAP);
        }
    }
    let _e512 = z_2;
    n = ((_e512 / vec2(0.62f)) + vec2(2f));
    let _e520 = n;
    let _e522 = u_2;
    let _e523 = x_4;
    let _e524 = p_6;
    let _e526 = width_2;
    let _e527 = glt_wakeOf(_e520.x, _e522, _e523, _e524.x, _e526);
    let _e528 = inside;
    if (_e528 > -0.002f) {
        local_13 = 1f;
    } else {
        let _e533 = n;
        let _e535 = u_2;
        let _e536 = x_4;
        let _e537 = p_6;
        let _e539 = width_2;
        let _e540 = glt_wakeOf(_e533.y, _e535, _e536, _e537.x, _e539);
        local_13 = _e540;
    }
    let _e542 = local_13;
    head = vec2<f32>(_e527, _e542);
    let _e549 = bend;
    aa = mix(0.03f, 0.0016f, smoothstep(0f, 0.5f, _e549));
    let _e553 = aa;
    let _e555 = aa;
    let _e557 = width_2;
    let _e559 = bend;
    let _e561 = field;
    let _e563 = z_2;
    let _e565 = z_2;
    top = smoothstep(-(_e553), _e555, (mix(0.22f, (_e557 / glt_GAP), _e559) * (_e561 - (0.5f * (_e563.x + _e565.y)))));
    let _e573 = inside;
    if (_e573 > -0.002f) {
        let _e580 = inside;
        local_14 = smoothstep(-0.0015f, 0.0015f, _e580);
    } else {
        let _e582 = top;
        local_14 = _e582;
    }
    let _e584 = local_14;
    top = _e584;
    let _e586 = top;
    let _e588 = top;
    share = vec2<f32>((1f - _e586), _e588);
    let _e591 = share;
    let _e593 = head;
    showA = dot(_e591, (vec2(1f) - _e593));
    let _e598 = share;
    let _e599 = head;
    showB = dot(_e598, _e599);
    let _e603 = own;
    a0_ = (0.000001f * vec4<f32>(_e603.x, _e603.y, _e603.z, 1f));
    let _e611 = a0_;
    a1_ = _e611;
    let _e613 = a0_;
    b0_ = _e613;
    let _e615 = a0_;
    b1_ = _e615;
    loop {
        let _e619 = i_4;
        if !((_e619 < glt_N)) {
            break;
        }
        {
            let _e625 = showA;
            if (_e625 > 0f) {
                {
                    let _e628 = i_4;
                    let _e629 = glt_spot(_e628);
                    let _e630 = glt_getFromColor(_e629);
                    c_4 = _e630;
                    let _e632 = c_4;
                    let _e634 = glt_luma(_e632.xyz);
                    let _e635 = ma;
                    let _e638 = ma;
                    let _e641 = z_2;
                    d = (vec2(((_e634 - _e635.x) / _e638.y)) - _e641);
                    let _e645 = c_4;
                    let _e649 = d;
                    let _e651 = d;
                    w = (_e645.w * (exp(((-6f * _e649) * _e651)) + vec2(0.001f)));
                    let _e659 = a0_;
                    let _e660 = c_4;
                    let _e661 = _e660.xyz;
                    let _e667 = w;
                    a0_ = (_e659 + (vec4<f32>(_e661.x, _e661.y, _e661.z, 1f) * _e667.x));
                    let _e671 = a1_;
                    let _e672 = c_4;
                    let _e673 = _e672.xyz;
                    let _e679 = w;
                    a1_ = (_e671 + (vec4<f32>(_e673.x, _e673.y, _e673.z, 1f) * _e679.y));
                }
            }
            let _e683 = showB;
            if (_e683 > 0f) {
                {
                    let _e686 = i_4;
                    let _e687 = glt_spot(_e686);
                    let _e688 = glt_getToColor(_e687);
                    c_5 = _e688;
                    let _e690 = c_5;
                    let _e692 = glt_luma(_e690.xyz);
                    let _e693 = mb;
                    let _e696 = mb;
                    let _e699 = z_2;
                    d_1 = (vec2(((_e692 - _e693.x) / _e696.y)) - _e699);
                    let _e703 = c_5;
                    let _e707 = d_1;
                    let _e709 = d_1;
                    w_1 = (_e703.w * (exp(((-6f * _e707) * _e709)) + vec2(0.001f)));
                    let _e717 = b0_;
                    let _e718 = c_5;
                    let _e719 = _e718.xyz;
                    let _e725 = w_1;
                    b0_ = (_e717 + (vec4<f32>(_e719.x, _e719.y, _e719.z, 1f) * _e725.x));
                    let _e729 = b1_;
                    let _e730 = c_5;
                    let _e731 = _e730.xyz;
                    let _e737 = w_1;
                    b1_ = (_e729 + (vec4<f32>(_e731.x, _e731.y, _e731.z, 1f) * _e737.y));
                }
            }
        }
        continuing {
            let _e622 = i_4;
            i_4 = (_e622 + 1i);
        }
    }
    let _e741 = a0_;
    let _e742 = ma;
    let _e743 = z_2;
    let _e745 = glt_paint(_e741, _e742, _e743.x);
    let _e746 = b0_;
    let _e747 = mb;
    let _e748 = z_2;
    let _e750 = glt_paint(_e746, _e747, _e748.x);
    let _e751 = head;
    c0_ = mix(_e745, _e750, vec3(_e751.x));
    let _e756 = a1_;
    let _e757 = ma;
    let _e758 = z_2;
    let _e760 = glt_paint(_e756, _e757, _e758.y);
    let _e761 = b1_;
    let _e762 = mb;
    let _e763 = z_2;
    let _e765 = glt_paint(_e761, _e762, _e763.y);
    let _e766 = head;
    c1_ = mix(_e760, _e765, vec3(_e766.y));
    let _e771 = c0_;
    let _e772 = c1_;
    let _e773 = top;
    col = mix(_e771, _e772, vec3(_e773));
    let _e779 = glt_progress;
    let _e784 = glt_progress;
    flatness = (smoothstep(0.02f, 0.2f, _e779) * (1f - smoothstep(0.8f, 0.98f, _e784)));
    let _e789 = here;
    let _e791 = col;
    let _e792 = flatness;
    let _e794 = mix(_e789.xyz, _e791, vec3(_e792));
    let _e795 = a_2;
    let _e797 = b_2;
    let _e801 = glt_progress;
    return vec4<f32>(_e794.x, _e794.y, _e794.z, mix(_e795.w, _e797.w, smoothstep(0.35f, 0.65f, _e801)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
