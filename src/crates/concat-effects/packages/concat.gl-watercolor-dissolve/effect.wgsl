// SPDX-License-Identifier: MIT
// WatercolorDissolve from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_edges: f32 = 0.6f;

const glt_blooms: f32 = 0.5f;

const glt_granulation: f32 = 0.5f;

const glt_paper: vec4<f32> = vec4<f32>(0.98f, 0.96f, 0.92f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_wcHash(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e9 = p_5;
    p3_ = fract((vec3<f32>(_e9.xyx) * 0.1031f));
    let _e16 = p3_;
    let _e17 = p3_;
    let _e18 = p3_;
    p3_ = fract((_e16 + vec3(dot(_e17, (_e18.yzx + vec3(33.33f))))));
    let _e27 = p3_;
    let _e29 = p3_;
    let _e32 = p3_;
    return fract((((_e27.x + _e29.y) * _e32.z) * 37f));
}

fn glt_wcNoise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e9 = p_7;
    i = floor(_e9);
    let _e12 = p_7;
    f = fract(_e12);
    let _e15 = f;
    let _e16 = f;
    let _e20 = f;
    f = ((_e15 * _e16) * (vec2(3f) - (2f * _e20)));
    let _e25 = i;
    let _e26 = glt_wcHash(_e25);
    let _e27 = i;
    let _e32 = glt_wcHash((_e27 + vec2<f32>(1f, 0f)));
    let _e33 = f;
    let _e36 = i;
    let _e41 = glt_wcHash((_e36 + vec2<f32>(0f, 1f)));
    let _e42 = i;
    let _e47 = glt_wcHash((_e42 + vec2<f32>(1f, 1f)));
    let _e48 = f;
    let _e51 = f;
    return mix(mix(_e26, _e32, _e33.x), mix(_e41, _e47, _e48.x), _e51.y);
}

fn glt_wcFbm(p_8: vec2<f32>) -> f32 {
    var p_9: vec2<f32>;
    var v: f32 = 0f;
    var a: f32 = 0.5f;
    var i_1: i32 = 0i;
    var z: f32;

    p_9 = p_8;
    loop {
        let _e15 = i_1;
        if !((_e15 < 4i)) {
            break;
        }
        {
            let _e22 = v;
            let _e23 = a;
            let _e24 = p_9;
            let _e25 = glt_wcNoise(_e24);
            v = (_e22 + (_e23 * _e25));
            let _e36 = p_9;
            p_9 = ((mat2x2<f32>(vec2<f32>(1.6f, 1.2f), vec2<f32>(-1.2f, 1.6f)) * _e36) + vec2(5.7f));
            let _e41 = a;
            a = (_e41 * 0.5f);
        }
        continuing {
            let _e19 = i_1;
            i_1 = (_e19 + 1i);
        }
    }
    let _e44 = v;
    z = (((_e44 / 0.9375f) - 0.5f) / 0.11f);
    let _e54 = z;
    let _e57 = z;
    let _e58 = z;
    return (0.5f + ((0.5f * _e54) / sqrt((1f + (_e57 * _e58)))));
}

fn glt_wcFold(p_10: vec2<f32>) -> vec2<f32> {
    var p_11: vec2<f32>;

    p_11 = p_10;
    let _e11 = p_11;
    let _e13 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e11 - (floor((_e11 / _e13)) * _e13)))));
}

fn glt_wcFront(start: f32, dur: f32, margin: f32) -> f32 {
    var start_1: f32;
    var dur_1: f32;
    var margin_1: f32;
    var s: f32;

    start_1 = start;
    dur_1 = dur;
    margin_1 = margin;
    let _e13 = glt_progress;
    let _e14 = start_1;
    let _e16 = dur_1;
    s = clamp(((_e13 - _e14) / _e16), 0f, 1f);
    let _e22 = s;
    let _e23 = s;
    let _e24 = s;
    let _e28 = s;
    s = mix(_e22, ((_e23 * _e24) * (3f - (2f * _e28))), 0.5f);
    let _e34 = s;
    let _e37 = margin_1;
    let _e41 = margin_1;
    return ((_e34 * (1f + (2f * _e37))) - _e41);
}

fn glt_wcRim(d: f32, w: f32) -> f32 {
    var d_1: f32;
    var w_1: f32;
    var r: f32;

    d_1 = d;
    w_1 = w;
    let _e13 = w_1;
    let _e14 = d_1;
    r = (1f - smoothstep(0f, _e13, _e14));
    let _e21 = d_1;
    let _e23 = r;
    let _e25 = r;
    return ((smoothstep(-0.006f, 0.004f, _e21) * _e23) * _e25);
}

fn glt_wcLuma(c: vec3<f32>) -> f32 {
    var c_1: vec3<f32>;

    c_1 = c;
    let _e9 = c_1;
    return dot(_e9, vec3<f32>(0.299f, 0.587f, 0.114f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var q: vec2<f32>;
    var px: vec2<f32>;
    var from_: vec4<f32>;
    var gq: vec2<f32>;
    var grain: f32;
    var tooth: f32;
    var w_2: vec2<f32>;
    var run: vec4<f32>;
    var i_2: i32 = 0i;
    var a_1: f32;
    var f_1: vec4<f32>;
    var local: vec3<f32>;
    var fromRun: vec3<f32>;
    var d0_: f32;
    var lift: f32;
    var stain: vec3<f32>;
    var c_2: vec3<f32>;
    var alpha: f32;
    var hand: vec2<f32>;
    var broad: vec4<f32> = vec4(0f);
    var fine: vec4<f32> = vec4(0f);
    var i_3: i32 = 0i;
    var a_2: f32;
    var b: vec4<f32>;
    var f_2: vec4<f32>;
    var broadC: vec3<f32>;
    var fineC: vec3<f32>;
    var pool: f32;
    var d1_: f32;
    var cov1_: f32;
    var k1_: f32;
    var g1_: vec3<f32>;
    var bq: vec2<f32>;
    var bc: vec2<f32>;
    var frill: f32;
    var inBloom: f32 = 0f;
    var bloomRim: f32 = 0f;
    var j: i32 = -1i;
    var i_4: i32;
    var cell: vec2<f32>;
    var ctr: vec2<f32>;
    var g: f32;
    var r_1: f32;
    var d_2: f32;
    var inside: f32;
    var t2_: f32;
    var d2_: f32;
    var cov2_: f32;
    var g2_: vec3<f32>;
    var wash: vec3<f32>;
    var settle: f32;
    var a1_: f32;
    var to: vec4<f32>;
    var t3_: f32;
    var d3_: f32;
    var cov3_: f32;
    var last: vec3<f32>;

    uv_1 = uv;
    let _e9 = glt_progress;
    if (_e9 >= 0.98f) {
        let _e12 = uv_1;
        let _e13 = glt_getToColor(_e12);
        return _e13;
    }
    let _e14 = uv_1;
    let _e16 = glt_ratio;
    let _e18 = uv_1;
    q = vec2<f32>((_e14.x * _e16), _e18.y);
    let _e23 = glt_ratio;
    px = vec2<f32>((1f / _e23), 1f);
    let _e28 = uv_1;
    let _e29 = glt_getFromColor(_e28);
    from_ = _e29;
    let _e39 = q;
    gq = (mat2x2<f32>(vec2<f32>(0.8f, 0.6f), vec2<f32>(-0.6f, 0.8f)) * _e39);
    let _e43 = gq;
    let _e46 = glt_wcNoise((_e43 * 120f));
    let _e49 = gq;
    let _e55 = glt_wcNoise(((_e49 * 50f) + vec2(3.1f)));
    grain = ((0.55f * _e46) + (0.45f * _e55));
    let _e60 = grain;
    tooth = (0.03f * (_e60 - 0.5f));
    let _e65 = q;
    let _e71 = glt_wcNoise(((_e65 * 2.5f) + vec2(1.3f)));
    let _e72 = q;
    let _e78 = glt_wcNoise(((_e72 * 2.5f) + vec2(8.1f)));
    w_2 = (vec2<f32>(_e71, _e78) - vec2(0.5f));
    let _e84 = from_;
    let _e86 = from_;
    let _e88 = (_e84.xyz * _e86.w);
    let _e89 = from_;
    run = vec4<f32>(_e88.x, _e88.y, _e88.z, _e89.w);
    loop {
        let _e98 = i_2;
        if !((_e98 < 4i)) {
            break;
        }
        {
            let _e105 = i_2;
            a_1 = ((f32(_e105) * 1.570796f) + 0.8f);
            let _e112 = uv_1;
            let _e114 = a_1;
            let _e116 = a_1;
            let _e120 = px;
            let _e123 = glt_wcFold((_e112 + ((0.007f * vec2<f32>(cos(_e114), sin(_e116))) * _e120)));
            let _e124 = glt_getFromColor(_e123);
            f_1 = _e124;
            let _e126 = run;
            let _e127 = f_1;
            let _e129 = f_1;
            let _e131 = (_e127.xyz * _e129.w);
            let _e132 = f_1;
            run = (_e126 + vec4<f32>(_e131.x, _e131.y, _e131.z, _e132.w));
        }
        continuing {
            let _e102 = i_2;
            i_2 = (_e102 + 1i);
        }
    }
    let _e139 = run;
    if (_e139.w > 0f) {
        let _e143 = run;
        let _e145 = run;
        local = (_e143.xyz / vec3(_e145.w));
    } else {
        let _e149 = from_;
        local = _e149.xyz;
    }
    let _e152 = local;
    fromRun = _e152;
    let _e157 = glt_wcFront(0f, 0.4f, 0.1f);
    let _e158 = q;
    let _e162 = w_2;
    let _e168 = glt_wcFbm((((_e158 * 2.8f) + (0.9f * _e162)) + vec2(11f)));
    d0_ = (_e157 - _e168);
    let _e174 = d0_;
    lift = smoothstep(-0.03f, 0.06f, _e174);
    let _e189 = fromRun;
    stain = mix(vec3<f32>(0.98f, 0.96f, 0.92f), (vec3<f32>(0.98f, 0.96f, 0.92f) * _e189), vec3(0.12f));
    let _e195 = from_;
    let _e197 = fromRun;
    let _e198 = stain;
    let _e201 = d0_;
    let _e205 = lift;
    c_2 = mix(_e195.xyz, mix(_e197, _e198, vec3(smoothstep(0f, 0.1f, _e201))), vec3(_e205));
    let _e209 = c_2;
    let _e212 = d0_;
    let _e214 = glt_wcRim(_e212, 0.05f);
    let _e217 = fromRun;
    let _e218 = glt_wcLuma(_e217);
    let _e221 = lift;
    c_2 = (_e209 * (1f - (((0.18f * _e214) * (1f - _e218)) * _e221)));
    let _e225 = c_2;
    let _e228 = lift;
    let _e233 = d0_;
    let _e240 = glt_progress;
    let _e247 = grain;
    let _e251 = lift;
    c_2 = (_e225 * ((1f - (((0.06f * _e228) * (1f - smoothstep(0.05f, 0.4f, _e233))) * (1f - smoothstep(0.35f, 0.6f, _e240)))) * (1f - ((0.05f * (_e247 - 0.5f)) * _e251))));
    let _e256 = from_;
    let _e263 = lift;
    alpha = mix(_e256.w, 1f, _e263);
    let _e266 = glt_progress;
    if (_e266 <= 0.07f) {
        let _e269 = c_2;
        let _e270 = alpha;
        return vec4<f32>(_e269.x, _e269.y, _e269.z, _e270);
    }
    let _e275 = uv_1;
    let _e277 = w_2;
    let _e279 = px;
    hand = (_e275 + ((0.012f * _e277) * _e279));
    loop {
        let _e291 = i_3;
        if !((_e291 < 8i)) {
            break;
        }
        {
            let _e298 = i_3;
            a_2 = ((f32(_e298) * 0.785398f) + 0.3f);
            let _e305 = hand;
            let _e307 = a_2;
            let _e309 = a_2;
            let _e313 = px;
            let _e316 = glt_wcFold((_e305 + ((0.035f * vec2<f32>(cos(_e307), sin(_e309))) * _e313)));
            let _e317 = glt_getToColor(_e316);
            b = _e317;
            let _e319 = hand;
            let _e321 = a_2;
            let _e324 = a_2;
            let _e328 = px;
            let _e331 = glt_wcFold((_e319 + ((0.012f * vec2<f32>(-(sin(_e321)), cos(_e324))) * _e328)));
            let _e332 = glt_getToColor(_e331);
            f_2 = _e332;
            let _e334 = broad;
            let _e335 = b;
            let _e337 = b;
            let _e339 = (_e335.xyz * _e337.w);
            let _e340 = b;
            broad = (_e334 + vec4<f32>(_e339.x, _e339.y, _e339.z, _e340.w));
            let _e347 = fine;
            let _e348 = f_2;
            let _e350 = f_2;
            let _e352 = (_e348.xyz * _e350.w);
            let _e353 = f_2;
            fine = (_e347 + vec4<f32>(_e352.x, _e352.y, _e352.z, _e353.w));
        }
        continuing {
            let _e295 = i_3;
            i_3 = (_e295 + 1i);
        }
    }
    let _e360 = broad;
    let _e362 = broad;
    broadC = (_e360.xyz / vec3(max(_e362.w, 0.001f)));
    let _e369 = fine;
    let _e371 = fine;
    fineC = (_e369.xyz / vec3(max(_e371.w, 0.001f)));
    let _e379 = broad;
    broad.w = (_e379.w / 8f);
    let _e384 = fine;
    fine.w = (_e384.w / 8f);
    let _e388 = q;
    let _e391 = w_2;
    let _e398 = glt_wcNoise((((_e388 * 4f) + (_e391 * 2f)) + vec2(31f)));
    pool = _e398;
    let _e403 = glt_wcFront(0.07f, 0.43f, 0.12f);
    let _e404 = q;
    let _e408 = w_2;
    let _e414 = glt_wcFbm((((_e404 * 3f) + (1.2f * _e408)) + vec2(2f)));
    d1_ = (_e403 - _e414);
    let _e420 = d1_;
    let _e422 = lift;
    cov1_ = (smoothstep(-0.05f, 0.03f, _e420) * _e422);
    let _e426 = broad;
    k1_ = (0.55f * _e426.w);
    let _e432 = broadC;
    let _e435 = pool;
    let _e438 = broad;
    g1_ = mix(vec3(1f), _e432, vec3(((0.4f + (0.3f * _e435)) * _e438.w)));
    let _e444 = q;
    bq = (_e444 / vec2(0.3f));
    let _e449 = bq;
    bc = floor(_e449);
    let _e453 = q;
    let _e456 = glt_wcNoise((_e453 * 14f));
    let _e459 = q;
    let _e465 = glt_wcNoise(((_e459 * 33f) + vec2(4f)));
    let _e469 = q;
    let _e475 = glt_wcNoise(((_e469 * 80f) + vec2(9f)));
    frill = (((0.5f * _e456) + (0.3f * _e465)) + (0.2f * _e475));
    loop {
        let _e486 = j;
        if !((_e486 <= 1i)) {
            break;
        }
        {
            i_4 = -1i;
            loop {
                let _e496 = i_4;
                if !((_e496 <= 1i)) {
                    break;
                }
                {
                    let _e503 = bc;
                    let _e504 = i_4;
                    let _e506 = j;
                    cell = (_e503 + vec2<f32>(f32(_e504), f32(_e506)));
                    let _e511 = cell;
                    let _e516 = glt_wcHash((_e511 + vec2<f32>(17f, 53f)));
                    if (_e516 < glt_blooms) {
                        {
                            let _e518 = cell;
                            let _e523 = cell;
                            let _e528 = glt_wcHash((_e523 + vec2<f32>(3f, 71f)));
                            let _e529 = cell;
                            let _e534 = glt_wcHash((_e529 + vec2<f32>(89f, 9f)));
                            ctr = ((_e518 + vec2(0.3f)) + (0.4f * vec2<f32>(_e528, _e534)));
                            let _e539 = d1_;
                            let _e543 = cell;
                            let _e548 = glt_wcHash((_e543 + vec2<f32>(5f, 37f)));
                            g = clamp((((_e539 - 0.08f) - (0.2f * _e548)) / 0.3f), 0f, 1f);
                            let _e559 = g;
                            let _e562 = g;
                            let _e566 = g;
                            g = (1f - (((1f - _e559) * (1f - _e562)) * (1f - _e566)));
                            let _e570 = g;
                            let _e573 = cell;
                            let _e578 = glt_wcHash((_e573 + vec2<f32>(61f, 7f)));
                            let _e584 = frill;
                            r_1 = ((_e570 * (0.18f + (0.14f * _e578))) * (0.45f + (1.1f * _e584)));
                            let _e589 = r_1;
                            let _e590 = bq;
                            let _e591 = ctr;
                            d_2 = (_e589 - length((_e590 - _e591)));
                            let _e599 = d_2;
                            inside = smoothstep(-0.015f, 0.015f, _e599);
                            let _e602 = inBloom;
                            let _e603 = inside;
                            let _e606 = r_1;
                            inBloom = max(_e602, (_e603 * smoothstep(0f, 0.25f, _e606)));
                            let _e610 = bloomRim;
                            let _e611 = inside;
                            let _e615 = d_2;
                            let _e621 = r_1;
                            bloomRim = max(_e610, ((_e611 * (1f - smoothstep(0f, 0.05f, _e615))) * smoothstep(0f, 0.1f, _e621)));
                        }
                    }
                }
                continuing {
                    let _e500 = i_4;
                    i_4 = (_e500 + 1i);
                }
            }
        }
        continuing {
            let _e490 = j;
            j = (_e490 + 1i);
        }
    }
    let _e625 = g1_;
    let _e628 = g1_;
    let _e632 = inBloom;
    g1_ = mix(_e625, mix(vec3(1f), _e628, vec3(0.55f)), vec3(_e632));
    let _e635 = g1_;
    let _e638 = g1_;
    let _e639 = g1_;
    let _e643 = bloomRim;
    g1_ = (_e635 * mix(vec3(1f), ((_e638 * _e639) * 0.9f), vec3(_e643)));
    let _e647 = g1_;
    let _e650 = g1_;
    let _e654 = d1_;
    let _e656 = glt_wcRim(_e654, 0.06f);
    g1_ = (_e647 * mix(vec3(1f), _e650, vec3((0.48000002f * _e656))));
    let _e661 = q;
    let _e665 = w_2;
    let _e671 = glt_wcFbm((((_e661 * 3.2f) - (1f * _e665)) + vec2(7f)));
    let _e673 = fineC;
    let _e674 = glt_wcLuma(_e673);
    let _e675 = fine;
    let _e680 = tooth;
    t2_ = clamp((mix(_e671, mix(1f, _e674, _e675.w), 0.55f) + _e680), 0f, 1f);
    let _e689 = glt_wcFront(0.25f, 0.42f, 0.1f);
    let _e690 = t2_;
    d2_ = (_e689 - _e690);
    let _e696 = d2_;
    let _e698 = cov1_;
    cov2_ = (smoothstep(-0.006f, 0.004f, _e696) * _e698);
    let _e703 = fineC;
    let _e707 = pool;
    let _e711 = fine;
    let _e718 = broadC;
    let _e720 = broad;
    g2_ = clamp((mix(vec3(1f), _e703, vec3(((0.75f + (0.2f * (1f - _e707))) * _e711.w))) / mix(vec3(1f), _e718, vec3((0.55f * _e720.w)))), vec3(0f), vec3(1f));
    let _e732 = g2_;
    let _e735 = g2_;
    let _e736 = g2_;
    let _e740 = d2_;
    let _e742 = glt_wcRim(_e740, 0.07f);
    g2_ = (_e732 * mix(vec3(1f), ((_e735 * _e736) * 0.92f), vec3((glt_edges * _e742))));
    let _e749 = g1_;
    let _e750 = cov1_;
    let _e755 = g2_;
    let _e756 = cov2_;
    wash = (mix(vec3(1f), _e749, vec3(_e750)) * mix(vec3(1f), _e755, vec3(_e756)));
    let _e761 = grain;
    let _e767 = q;
    let _e773 = glt_wcNoise(((_e767 * 18f) + vec2(9f)));
    settle = clamp((((_e761 - 0.5f) * 2f) + (0.5f * (_e773 - 0.5f))), -0.4f, 1f);
    let _e783 = wash;
    let _e788 = settle;
    let _e791 = wash;
    let _e792 = glt_wcLuma(_e791);
    wash = min((_e783 * (1f - ((0.225f * _e788) * (1f - _e792)))), vec3(1f));
    let _e800 = alpha;
    let _e802 = alpha;
    let _e804 = cov1_;
    let _e805 = k1_;
    let _e807 = cov2_;
    let _e810 = fine;
    a1_ = (_e800 + ((1f - _e802) * clamp(((_e804 * _e805) + ((_e807 * 0.35f) * _e810.w)), 0f, 1f)));
    let _e820 = c_2;
    let _e821 = wash;
    let _e823 = wash;
    let _e824 = a1_;
    let _e825 = alpha;
    let _e827 = a1_;
    c_2 = mix((_e820 * _e821), _e823, vec3(((_e824 - _e825) / max(_e827, 0.001f))));
    let _e833 = a1_;
    alpha = _e833;
    let _e834 = uv_1;
    let _e835 = glt_getToColor(_e834);
    to = _e835;
    let _e837 = q;
    let _e841 = w_2;
    let _e847 = glt_wcFbm((((_e837 * 3.6f) + (0.8f * _e841)) + vec2(19f)));
    let _e849 = fineC;
    let _e850 = glt_wcLuma(_e849);
    let _e851 = fine;
    let _e856 = tooth;
    t3_ = clamp((mix(_e847, mix(1f, _e850, _e851.w), 0.45f) + _e856), 0f, 1f);
    let _e865 = glt_wcFront(0.45f, 0.53f, 0.1f);
    let _e866 = t3_;
    d3_ = (_e865 - _e866);
    let _e872 = d3_;
    cov3_ = smoothstep(-0.006f, 0.004f, _e872);
    let _e875 = to;
    let _e879 = to;
    let _e886 = d3_;
    let _e888 = glt_wcRim(_e886, 0.05f);
    last = (_e875.xyz * mix(vec3(1f), (_e879.xyz * 0.9f), vec3((0.42000002f * _e888))));
    let _e894 = c_2;
    let _e895 = last;
    let _e896 = cov3_;
    let _e898 = mix(_e894, _e895, vec3(_e896));
    let _e899 = alpha;
    let _e900 = to;
    let _e902 = cov3_;
    return vec4<f32>(_e898.x, _e898.y, _e898.z, mix(_e899, _e900.w, _e902));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
