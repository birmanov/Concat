// SPDX-License-Identifier: MIT
// FoldedInk from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_margin: f32 = 0.7f;

const glt_vivid: f32 = 1.5f;

const glt_N: i32 = 9i;

const glt_TAPS: i32 = 3i;

const glt_MORE: i32 = 6i;

const glt_FREED: f32 = 0.36f;

const glt_CAUGHT: f32 = 0.64f;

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

fn glt_toned(c_2: vec4<f32>) -> vec2<f32> {
    var c_3: vec4<f32>;

    c_3 = c_2;
    let _e13 = c_3;
    let _e15 = glt_luma(_e13.xyz);
    let _e18 = c_3;
    return (vec2<f32>(_e15, 1f) * _e18.w);
}

fn glt_paint(sum: vec4<f32>, stats: vec2<f32>, z: f32) -> vec3<f32> {
    var sum_1: vec4<f32>;
    var stats_1: vec2<f32>;
    var z_1: f32;
    var c_4: vec3<f32>;

    sum_1 = sum;
    stats_1 = stats;
    z_1 = z;
    let _e17 = sum_1;
    let _e19 = sum_1;
    c_4 = (_e17.xyz / vec3(_e19.w));
    let _e24 = stats_1;
    let _e27 = z_1;
    let _e29 = stats_1;
    let _e33 = c_4;
    let _e34 = c_4;
    let _e35 = glt_luma(_e34);
    return clamp((vec3((_e24.x + ((1.2f * _e27) * _e29.y))) + ((_e33 - vec3(_e35)) * glt_vivid)), vec3(0f), vec3(1f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var turn: f32;
    var soft: f32;
    var asp: vec2<f32>;
    var own: vec3<f32>;
    var sum_2: vec2<f32> = vec2(0.0001f);
    var ma: vec2<f32>;
    var mb: vec2<f32>;
    var broadA: vec4<f32> = vec4(0.000001f);
    var broadB: vec4<f32>;
    var i_2: i32 = 0i;
    var local: vec4<f32>;
    var ca: vec4<f32>;
    var local_1: vec4<f32>;
    var cb: vec4<f32>;
    var l: vec2<f32>;
    var q: vec2<f32>;
    var m: vec2<f32>;
    var w: vec2<f32>;
    var la: vec2<f32>;
    var lb: vec2<f32>;
    var fineA: vec4<f32> = vec4(0.000001f);
    var fineB: vec4<f32>;
    var i_3: i32 = 0i;
    var n: f32;
    var q_1: vec2<f32>;
    var m_1: vec2<f32>;
    var late: bool;
    var more: vec4<f32> = vec4(0f);
    var i_4: i32 = 0i;
    var n_1: f32;
    var q_2: vec2<f32>;
    var m_2: vec2<f32>;
    var local_2: vec4<f32>;
    var local_3: f32;
    var local_4: vec4<f32>;
    var local_5: vec4<f32>;
    var melt: f32;
    var ya: vec2<f32>;
    var yb: vec2<f32>;
    var light: f32;
    var ys: vec2<f32>;
    var x: f32;
    var rim: f32;
    var inks: vec2<f32> = vec2(0f);
    var top: f32 = 1f;
    var j: i32 = 0i;
    var k: f32;
    var lag: f32;
    var sym: f32;
    var f: f32;
    var wet: f32;
    var h: f32;
    var local_6: f32;
    var m_3: f32;
    var local_7: f32;
    var z_2: vec2<f32>;
    var a0_: vec4<f32>;
    var a1_: vec4<f32>;
    var b0_: vec4<f32>;
    var b1_: vec4<f32>;
    var i_5: i32 = 0i;
    var c_5: vec4<f32>;
    var d: vec2<f32>;
    var w_1: vec2<f32>;
    var c_6: vec4<f32>;
    var d_1: vec2<f32>;
    var w_2: vec2<f32>;
    var c0_: vec3<f32>;
    var c1_: vec3<f32>;
    var col: vec3<f32>;
    var soak: f32;
    var dry: f32;
    var local_8: vec3<f32>;

    uv_1 = uv;
    let _e13 = uv_1;
    let _e14 = glt_getFromColor(_e13);
    a = _e14;
    let _e16 = uv_1;
    let _e17 = glt_getToColor(_e16);
    b = _e17;
    let _e19 = glt_progress;
    turn = smoothstep(glt_FREED, glt_CAUGHT, _e19);
    let _e25 = glt_progress;
    let _e31 = glt_progress;
    soft = ((0.035f * smoothstep(0f, 0.2f, _e25)) * (1f - smoothstep(0.8f, 1f, _e31)));
    let _e36 = glt_ratio;
    asp = vec2<f32>(_e36, 1f);
    let _e40 = a;
    let _e42 = a;
    let _e45 = b;
    let _e47 = b;
    let _e51 = a;
    let _e53 = b;
    own = (((_e40.xyz * _e42.w) + (_e45.xyz * _e47.w)) / vec3(max((_e51.w + _e53.w), 0.0001f)));
    let _e65 = own;
    let _e66 = glt_luma(_e65);
    let _e67 = own;
    let _e68 = glt_luma(_e67);
    let _e69 = own;
    let _e70 = glt_luma(_e69);
    ma = (0.0001f * vec2<f32>(_e66, (_e68 * _e70)));
    let _e75 = ma;
    mb = _e75;
    let _e80 = broadA;
    broadB = _e80;
    loop {
        let _e84 = i_2;
        if !((_e84 < glt_N)) {
            break;
        }
        {
            let _e90 = glt_progress;
            if (_e90 < glt_CAUGHT) {
                let _e92 = i_2;
                let _e93 = glt_spot(_e92);
                let _e94 = glt_getFromColor(_e93);
                local = _e94;
            } else {
                local = vec4(0f);
            }
            let _e98 = local;
            ca = _e98;
            let _e100 = glt_progress;
            if (_e100 > glt_FREED) {
                let _e102 = i_2;
                let _e103 = glt_spot(_e102);
                let _e104 = glt_getToColor(_e103);
                local_1 = _e104;
            } else {
                local_1 = vec4(0f);
            }
            let _e108 = local_1;
            cb = _e108;
            let _e110 = ca;
            let _e112 = glt_luma(_e110.xyz);
            let _e113 = cb;
            let _e115 = glt_luma(_e113.xyz);
            l = vec2<f32>(_e112, _e115);
            let _e118 = sum_2;
            let _e119 = ca;
            let _e121 = cb;
            sum_2 = (_e118 + vec2<f32>(_e119.w, _e121.w));
            let _e125 = ma;
            let _e126 = l;
            let _e128 = l;
            let _e130 = l;
            let _e134 = ca;
            ma = (_e125 + (vec2<f32>(_e126.x, (_e128.x * _e130.x)) * _e134.w));
            let _e138 = mb;
            let _e139 = l;
            let _e141 = l;
            let _e143 = l;
            let _e147 = cb;
            mb = (_e138 + (vec2<f32>(_e139.y, (_e141.y * _e143.y)) * _e147.w));
            let _e151 = uv_1;
            let _e152 = i_2;
            let _e153 = glt_spot(_e152);
            let _e155 = asp;
            q = ((_e151 - _e153) * _e155);
            let _e159 = uv_1;
            let _e162 = uv_1;
            let _e165 = i_2;
            let _e166 = glt_spot(_e165);
            let _e168 = asp;
            m = ((vec2<f32>((1f - _e159.x), _e162.y) - _e166) * _e168);
            let _e173 = q;
            let _e174 = q;
            let _e176 = m;
            let _e177 = m;
            w = exp((-26f * vec2<f32>(dot(_e173, _e174), dot(_e176, _e177))));
            let _e183 = ca;
            let _e184 = glt_toned(_e183);
            la = _e184;
            let _e186 = cb;
            let _e187 = glt_toned(_e186);
            lb = _e187;
            let _e189 = broadA;
            let _e190 = la;
            let _e191 = w;
            let _e193 = (_e190 * _e191.x);
            let _e194 = la;
            let _e195 = w;
            let _e197 = (_e194 * _e195.y);
            broadA = (_e189 + vec4<f32>(_e193.x, _e193.y, _e197.x, _e197.y));
            let _e204 = broadB;
            let _e205 = lb;
            let _e206 = w;
            let _e208 = (_e205 * _e206.x);
            let _e209 = lb;
            let _e210 = w;
            let _e212 = (_e209 * _e210.y);
            broadB = (_e204 + vec4<f32>(_e208.x, _e208.y, _e212.x, _e212.y));
        }
        continuing {
            let _e87 = i_2;
            i_2 = (_e87 + 1i);
        }
    }
    let _e219 = ma;
    let _e220 = sum_2;
    ma = (_e219 / vec2(_e220.x));
    let _e224 = mb;
    let _e225 = sum_2;
    mb = (_e224 / vec2(_e225.y));
    let _e230 = ma;
    let _e232 = ma;
    let _e234 = ma;
    ma.y = (sqrt(max((_e230.y - (_e232.x * _e234.x)), 0f)) + 0.03f);
    let _e244 = mb;
    let _e246 = mb;
    let _e248 = mb;
    mb.y = (sqrt(max((_e244.y - (_e246.x * _e248.x)), 0f)) + 0.03f);
    let _e260 = fineA;
    fineB = _e260;
    loop {
        let _e264 = i_3;
        if !((_e264 < glt_TAPS)) {
            break;
        }
        {
            let _e270 = i_3;
            n = ((f32(_e270) * 2.0944f) + 0.5f);
            let _e277 = uv_1;
            let _e278 = soft;
            let _e279 = n;
            let _e281 = n;
            let _e285 = asp;
            let _e288 = glt_fold((_e277 + ((_e278 * vec2<f32>(cos(_e279), sin(_e281))) / _e285)));
            q_1 = _e288;
            let _e291 = q_1;
            let _e294 = q_1;
            m_1 = vec2<f32>((1f - _e291.x), _e294.y);
            let _e298 = glt_progress;
            if (_e298 < glt_CAUGHT) {
                let _e300 = fineA;
                let _e301 = q_1;
                let _e302 = glt_getFromColor(_e301);
                let _e303 = glt_toned(_e302);
                let _e304 = m_1;
                let _e305 = glt_getFromColor(_e304);
                let _e306 = glt_toned(_e305);
                fineA = (_e300 + vec4<f32>(_e303.x, _e303.y, _e306.x, _e306.y));
            }
            let _e313 = glt_progress;
            if (_e313 > glt_FREED) {
                let _e315 = fineB;
                let _e316 = q_1;
                let _e317 = glt_getToColor(_e316);
                let _e318 = glt_toned(_e317);
                let _e319 = m_1;
                let _e320 = glt_getToColor(_e319);
                let _e321 = glt_toned(_e320);
                fineB = (_e315 + vec4<f32>(_e318.x, _e318.y, _e321.x, _e321.y));
            }
        }
        continuing {
            let _e267 = i_3;
            i_3 = (_e267 + 1i);
        }
    }
    let _e328 = glt_progress;
    let _e330 = glt_progress;
    if ((_e328 < glt_FREED) || (_e330 > glt_CAUGHT)) {
        {
            let _e333 = glt_progress;
            late = (_e333 > 0.5f);
            loop {
                let _e342 = i_4;
                if !((_e342 < glt_MORE)) {
                    break;
                }
                {
                    let _e349 = i_4;
                    n_1 = ((2.39996f * f32(_e349)) + 1.5f);
                    let _e355 = uv_1;
                    let _e356 = soft;
                    let _e359 = i_4;
                    let _e364 = n_1;
                    let _e366 = n_1;
                    let _e370 = asp;
                    let _e373 = glt_fold((_e355 + (((_e356 * (0.35f + (0.1f * f32(_e359)))) * vec2<f32>(cos(_e364), sin(_e366))) / _e370)));
                    q_2 = _e373;
                    let _e376 = q_2;
                    let _e379 = q_2;
                    m_2 = vec2<f32>((1f - _e376.x), _e379.y);
                    let _e383 = more;
                    let _e384 = late;
                    if _e384 {
                        let _e385 = q_2;
                        let _e386 = glt_getToColor(_e385);
                        let _e387 = glt_toned(_e386);
                        let _e388 = m_2;
                        let _e389 = glt_getToColor(_e388);
                        let _e390 = glt_toned(_e389);
                        local_2 = vec4<f32>(_e387.x, _e387.y, _e390.x, _e390.y);
                    } else {
                        let _e396 = q_2;
                        let _e397 = glt_getFromColor(_e396);
                        let _e398 = glt_toned(_e397);
                        let _e399 = m_2;
                        let _e400 = glt_getFromColor(_e399);
                        let _e401 = glt_toned(_e400);
                        local_2 = vec4<f32>(_e398.x, _e398.y, _e401.x, _e401.y);
                    }
                    let _e408 = local_2;
                    more = (_e383 + _e408);
                }
                continuing {
                    let _e345 = i_4;
                    i_4 = (_e345 + 1i);
                }
            }
            let _e410 = more;
            let _e413 = late;
            if _e413 {
                let _e414 = glt_progress;
                local_3 = (_e414 - glt_CAUGHT);
            } else {
                let _e416 = glt_progress;
                local_3 = (glt_FREED - _e416);
            }
            let _e419 = local_3;
            more = (_e410 * smoothstep(0f, 0.18f, _e419));
            let _e422 = fineA;
            let _e423 = late;
            if _e423 {
                local_4 = vec4(0f);
            } else {
                let _e426 = more;
                local_4 = _e426;
            }
            let _e428 = local_4;
            fineA = (_e422 + _e428);
            let _e430 = fineB;
            let _e431 = late;
            if _e431 {
                let _e432 = more;
                local_5 = _e432;
            } else {
                local_5 = vec4(0f);
            }
            let _e436 = local_5;
            fineB = (_e430 + _e436);
        }
    }
    let _e441 = glt_progress;
    let _e447 = glt_progress;
    melt = ((0.45f * smoothstep(0.1f, 0.36f, _e441)) * (1f - smoothstep(0.64f, 0.9f, _e447)));
    let _e452 = fineA;
    let _e454 = fineA;
    let _e457 = broadA;
    let _e459 = broadA;
    let _e462 = melt;
    ya = mix((_e452.xz / _e454.yw), (_e457.xz / _e459.yw), vec2(_e462));
    let _e466 = fineB;
    let _e468 = fineB;
    let _e471 = broadB;
    let _e473 = broadB;
    let _e476 = melt;
    yb = mix((_e466.xz / _e468.yw), (_e471.xz / _e473.yw), vec2(_e476));
    let _e480 = ya;
    let _e482 = yb;
    let _e484 = turn;
    light = clamp(mix(_e480.x, _e482.x, _e484), 0f, 1f);
    let _e490 = ya;
    let _e491 = ma;
    let _e495 = ma;
    let _e499 = yb;
    let _e500 = mb;
    let _e504 = mb;
    let _e508 = turn;
    ys = mix(((_e490 - vec2(_e491.x)) / vec2(_e495.y)), ((_e499 - vec2(_e500.x)) / vec2(_e504.y)), vec2(_e508));
    let _e512 = uv_1;
    let _e517 = glt_ratio;
    x = (abs((_e512.x - 0.5f)) * _e517);
    let _e526 = uv_1;
    rim = (1.8199999f * smoothstep(0.35f, 1.05f, length((((2f * _e526) - vec2(1f)) * vec2<f32>(0.95f, 0.9f)))));
    loop {
        let _e546 = j;
        if !((_e546 < 5i)) {
            break;
        }
        {
            let _e553 = j;
            k = f32(_e553);
            let _e557 = k;
            lag = (0.05f * _e557);
            let _e561 = lag;
            let _e564 = lag;
            let _e566 = glt_progress;
            let _e570 = lag;
            let _e573 = lag;
            let _e575 = glt_progress;
            sym = (smoothstep((0.06f + _e561), (0.3f + _e564), _e566) * (1f - smoothstep((0.64f - _e570), (0.96f - _e573), _e575)));
            let _e580 = ys;
            let _e582 = ys;
            let _e584 = ys;
            let _e587 = sym;
            f = mix(_e580.x, min(_e582.x, _e584.y), _e587);
            let _e592 = uv_1;
            let _e597 = x;
            let _e602 = k;
            wet = (0.12f * sin((((31f * _e592.y) + (3f * sin((19f * _e597)))) + _e602)));
            let _e607 = f;
            let _e608 = sym;
            let _e609 = wet;
            let _e610 = rim;
            let _e616 = k;
            h = ((_e607 + (_e608 * ((_e609 + _e610) + 0.25f))) - ((_e616 - 2.5f) * glt_GAP));
            let _e622 = j;
            if (_e622 == 0i) {
                local_6 = 1f;
            } else {
                let _e629 = h;
                local_6 = smoothstep(-0.06f, 0.06f, _e629);
            }
            let _e632 = local_6;
            m_3 = _e632;
            let _e634 = m_3;
            if (_e634 > 0f) {
                {
                    let _e637 = top;
                    if (_e637 > 0.5f) {
                        let _e640 = inks;
                        local_7 = _e640.y;
                    } else {
                        let _e642 = inks;
                        local_7 = _e642.x;
                    }
                    let _e645 = local_7;
                    let _e646 = k;
                    inks = vec2<f32>(_e645, _e646);
                    let _e648 = m_3;
                    top = _e648;
                }
            }
        }
        continuing {
            let _e550 = j;
            j = (_e550 + 1i);
        }
    }
    let _e649 = inks;
    z_2 = ((_e649 - vec2(2f)) * glt_GAP);
    let _e656 = own;
    a0_ = (0.000001f * vec4<f32>(_e656.x, _e656.y, _e656.z, 1f));
    let _e664 = a0_;
    a1_ = _e664;
    let _e666 = a0_;
    b0_ = _e666;
    let _e668 = a0_;
    b1_ = _e668;
    loop {
        let _e672 = i_5;
        if !((_e672 < glt_N)) {
            break;
        }
        {
            let _e678 = turn;
            if (_e678 < 1f) {
                {
                    let _e681 = i_5;
                    let _e682 = glt_spot(_e681);
                    let _e683 = glt_getFromColor(_e682);
                    c_5 = _e683;
                    let _e685 = c_5;
                    let _e687 = glt_luma(_e685.xyz);
                    let _e688 = ma;
                    let _e691 = ma;
                    let _e694 = z_2;
                    d = (vec2(((_e687 - _e688.x) / _e691.y)) - _e694);
                    let _e698 = c_5;
                    let _e702 = d;
                    let _e704 = d;
                    w_1 = (_e698.w * (exp(((-6f * _e702) * _e704)) + vec2(0.001f)));
                    let _e712 = a0_;
                    let _e713 = c_5;
                    let _e714 = _e713.xyz;
                    let _e720 = w_1;
                    a0_ = (_e712 + (vec4<f32>(_e714.x, _e714.y, _e714.z, 1f) * _e720.x));
                    let _e724 = a1_;
                    let _e725 = c_5;
                    let _e726 = _e725.xyz;
                    let _e732 = w_1;
                    a1_ = (_e724 + (vec4<f32>(_e726.x, _e726.y, _e726.z, 1f) * _e732.y));
                }
            }
            let _e736 = turn;
            if (_e736 > 0f) {
                {
                    let _e739 = i_5;
                    let _e740 = glt_spot(_e739);
                    let _e741 = glt_getToColor(_e740);
                    c_6 = _e741;
                    let _e743 = c_6;
                    let _e745 = glt_luma(_e743.xyz);
                    let _e746 = mb;
                    let _e749 = mb;
                    let _e752 = z_2;
                    d_1 = (vec2(((_e745 - _e746.x) / _e749.y)) - _e752);
                    let _e756 = c_6;
                    let _e760 = d_1;
                    let _e762 = d_1;
                    w_2 = (_e756.w * (exp(((-6f * _e760) * _e762)) + vec2(0.001f)));
                    let _e770 = b0_;
                    let _e771 = c_6;
                    let _e772 = _e771.xyz;
                    let _e778 = w_2;
                    b0_ = (_e770 + (vec4<f32>(_e772.x, _e772.y, _e772.z, 1f) * _e778.x));
                    let _e782 = b1_;
                    let _e783 = c_6;
                    let _e784 = _e783.xyz;
                    let _e790 = w_2;
                    b1_ = (_e782 + (vec4<f32>(_e784.x, _e784.y, _e784.z, 1f) * _e790.y));
                }
            }
        }
        continuing {
            let _e675 = i_5;
            i_5 = (_e675 + 1i);
        }
    }
    let _e794 = a0_;
    let _e795 = ma;
    let _e796 = z_2;
    let _e798 = glt_paint(_e794, _e795, _e796.x);
    let _e799 = b0_;
    let _e800 = mb;
    let _e801 = z_2;
    let _e803 = glt_paint(_e799, _e800, _e801.x);
    let _e804 = turn;
    c0_ = mix(_e798, _e803, vec3(_e804));
    let _e808 = a1_;
    let _e809 = ma;
    let _e810 = z_2;
    let _e812 = glt_paint(_e808, _e809, _e810.y);
    let _e813 = b1_;
    let _e814 = mb;
    let _e815 = z_2;
    let _e817 = glt_paint(_e813, _e814, _e815.y);
    let _e818 = turn;
    c1_ = mix(_e812, _e817, vec3(_e818));
    let _e822 = c0_;
    let _e823 = c1_;
    let _e824 = top;
    col = mix(_e822, _e823, vec3(_e824));
    let _e830 = glt_progress;
    let _e832 = light;
    soak = smoothstep(0f, 0.1f, (_e830 - (0.1f * _e832)));
    let _e839 = glt_progress;
    let _e842 = light;
    dry = smoothstep(0f, 0.16f, (_e839 - mix(0.84f, 0.66f, _e842)));
    let _e847 = glt_progress;
    if (_e847 > 0.5f) {
        let _e850 = b;
        local_8 = _e850.xyz;
    } else {
        let _e852 = a;
        local_8 = _e852.xyz;
    }
    let _e855 = local_8;
    let _e856 = col;
    let _e857 = soak;
    let _e859 = dry;
    let _e863 = mix(_e855, _e856, vec3((_e857 * (1f - _e859))));
    let _e864 = a;
    let _e866 = b;
    let _e868 = turn;
    return vec4<f32>(_e863.x, _e863.y, _e863.z, mix(_e864.w, _e866.w, _e868));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
