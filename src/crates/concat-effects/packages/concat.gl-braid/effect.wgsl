// SPDX-License-Identifier: MIT
// Braid from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_thick: f32 = 0.085f;

const glt_vivid: f32 = 1.5f;

const glt_N: i32 = 12i;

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
    let _e9 = c_1;
    return dot(_e9, vec3<f32>(0.299f, 0.587f, 0.114f));
}

fn glt_fold(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e11 = p_5;
    let _e13 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e11 - (floor((_e11 / _e13)) * _e13)))));
}

fn glt_spot(i: i32) -> vec2<f32> {
    var i_1: i32;

    i_1 = i;
    let _e12 = i_1;
    return fract(((vec2<f32>(0.754878f, 0.56984f) * f32(_e12)) + vec2(0.4f)));
}

fn glt_ease(a: f32, b: f32, x: f32) -> f32 {
    var a_1: f32;
    var b_1: f32;
    var x_1: f32;

    a_1 = a;
    b_1 = b;
    x_1 = x;
    let _e13 = x_1;
    let _e14 = a_1;
    let _e16 = b_1;
    let _e17 = a_1;
    x_1 = clamp(((_e13 - _e14) / (_e16 - _e17)), 0f, 1f);
    let _e23 = x_1;
    let _e24 = x_1;
    let _e26 = x_1;
    let _e28 = x_1;
    let _e29 = x_1;
    return (((_e23 * _e24) * _e26) * ((_e28 * ((_e29 * 6f) - 15f)) + 10f));
}

fn glt_ink(k: f32, stats: vec2<f32>, incoming: bool, own: vec3<f32>) -> vec3<f32> {
    var k_1: f32;
    var stats_1: vec2<f32>;
    var incoming_1: bool;
    var own_1: vec3<f32>;
    var z: f32;
    var sum: vec4<f32>;
    var i_2: i32 = 0i;
    var local: vec4<f32>;
    var c_2: vec4<f32>;
    var d: f32;
    var c_3: vec3<f32>;

    k_1 = k;
    stats_1 = stats;
    incoming_1 = incoming;
    own_1 = own;
    let _e15 = k_1;
    z = ((_e15 - 2f) * glt_GAP);
    let _e21 = own_1;
    sum = (0.000001f * vec4<f32>(_e21.x, _e21.y, _e21.z, 1f));
    loop {
        let _e31 = i_2;
        if !((_e31 < glt_N)) {
            break;
        }
        {
            let _e37 = incoming_1;
            if _e37 {
                let _e38 = i_2;
                let _e39 = glt_spot(_e38);
                let _e40 = glt_getToColor(_e39);
                local = _e40;
            } else {
                let _e41 = i_2;
                let _e42 = glt_spot(_e41);
                let _e43 = glt_getFromColor(_e42);
                local = _e43;
            }
            let _e45 = local;
            c_2 = _e45;
            let _e47 = c_2;
            let _e49 = glt_luma(_e47.xyz);
            let _e50 = stats_1;
            let _e53 = stats_1;
            let _e56 = z;
            d = (((_e49 - _e50.x) / _e53.y) - _e56);
            let _e59 = sum;
            let _e60 = c_2;
            let _e61 = _e60.xyz;
            let _e67 = c_2;
            let _e71 = d;
            let _e73 = d;
            sum = (_e59 + (vec4<f32>(_e61.x, _e61.y, _e61.z, 1f) * (_e67.w * (exp(((-6f * _e71) * _e73)) + 0.001f))));
        }
        continuing {
            let _e34 = i_2;
            i_2 = (_e34 + 1i);
        }
    }
    let _e81 = sum;
    let _e83 = sum;
    c_3 = (_e81.xyz / vec3(_e83.w));
    let _e88 = stats_1;
    let _e91 = z;
    let _e93 = stats_1;
    let _e97 = c_3;
    let _e98 = c_3;
    let _e99 = glt_luma(_e98);
    return clamp((vec3((_e88.x + ((1.2f * _e91) * _e93.y))) + ((_e97 - vec3(_e99)) * glt_vivid)), vec3(0f), vec3(1f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a_2: vec4<f32>;
    var b_2: vec4<f32>;
    var late: bool;
    var local_1: vec4<f32>;
    var here: vec4<f32>;
    var local_2: f32;
    var bend: f32;
    var asp: vec2<f32>;
    var own_2: vec3<f32>;
    var sum_1: vec2<f32> = vec2(0.0001f);
    var ma: vec2<f32>;
    var mb: vec2<f32>;
    var i_3: i32 = 0i;
    var ca: vec4<f32>;
    var cb: vec4<f32>;
    var l: vec2<f32>;
    var acc: vec2<f32>;
    var soft: f32;
    var i_4: i32 = 0i;
    var n: f32;
    var q: vec2<f32>;
    var local_3: vec4<f32>;
    var c_4: vec4<f32>;
    var local_4: f32;
    var local_5: f32;
    var y: f32;
    var p_6: vec2<f32>;
    var aa: f32;
    var go: f32;
    var q_1: vec2<f32>;
    var th: f32;
    var showA: vec4<f32> = vec4(0f);
    var showB: vec4<f32>;
    var turn: f32;
    var change: f32;
    var ground: vec2<f32>;
    var top: f32 = -9f;
    var k_2: i32 = 0i;
    var f: f32;
    var ph: f32;
    var away: f32;
    var dy: f32;
    var s: f32;
    var z_1: f32;
    var field: f32;
    var cover: f32;
    var rim: f32;
    var run: f32;
    var off: f32;
    var head: f32;
    var both: vec2<f32>;
    var mine: vec4<f32>;
    var keep: f32;
    var col: vec3<f32> = vec3(0f);
    var k_3: i32 = 0i;
    var one: vec4<f32>;
    var local_6: vec2<f32>;
    var w: vec2<f32>;
    var flatness: f32;

    uv_1 = uv;
    let _e9 = uv_1;
    let _e10 = glt_getFromColor(_e9);
    a_2 = _e10;
    let _e12 = uv_1;
    let _e13 = glt_getToColor(_e12);
    b_2 = _e13;
    let _e15 = glt_progress;
    late = (_e15 > 0.5f);
    let _e19 = late;
    if _e19 {
        let _e20 = b_2;
        local_1 = _e20;
    } else {
        let _e21 = a_2;
        local_1 = _e21;
    }
    let _e23 = local_1;
    here = _e23;
    let _e25 = late;
    if _e25 {
        let _e29 = glt_progress;
        local_2 = (1f - smoothstep(0.64f, 0.97f, _e29));
    } else {
        let _e34 = glt_progress;
        local_2 = smoothstep(0.03f, 0.36f, _e34);
    }
    let _e37 = local_2;
    bend = _e37;
    let _e39 = bend;
    let _e40 = bend;
    bend = (_e39 * _e40);
    let _e42 = glt_ratio;
    asp = vec2<f32>(_e42, 1f);
    let _e46 = a_2;
    let _e48 = a_2;
    let _e51 = b_2;
    let _e53 = b_2;
    let _e57 = a_2;
    let _e59 = b_2;
    own_2 = (((_e46.xyz * _e48.w) + (_e51.xyz * _e53.w)) / vec3(max((_e57.w + _e59.w), 0.0001f)));
    let _e71 = own_2;
    let _e72 = glt_luma(_e71);
    let _e73 = own_2;
    let _e74 = glt_luma(_e73);
    let _e75 = own_2;
    let _e76 = glt_luma(_e75);
    ma = (0.0001f * vec2<f32>(_e72, (_e74 * _e76)));
    let _e81 = ma;
    mb = _e81;
    loop {
        let _e85 = i_3;
        if !((_e85 < glt_N)) {
            break;
        }
        {
            let _e91 = i_3;
            let _e92 = glt_spot(_e91);
            let _e93 = glt_getFromColor(_e92);
            ca = _e93;
            let _e95 = i_3;
            let _e96 = glt_spot(_e95);
            let _e97 = glt_getToColor(_e96);
            cb = _e97;
            let _e99 = ca;
            let _e101 = glt_luma(_e99.xyz);
            let _e102 = cb;
            let _e104 = glt_luma(_e102.xyz);
            l = vec2<f32>(_e101, _e104);
            let _e107 = sum_1;
            let _e108 = ca;
            let _e110 = cb;
            sum_1 = (_e107 + vec2<f32>(_e108.w, _e110.w));
            let _e114 = ma;
            let _e115 = l;
            let _e117 = l;
            let _e119 = l;
            let _e123 = ca;
            ma = (_e114 + (vec2<f32>(_e115.x, (_e117.x * _e119.x)) * _e123.w));
            let _e127 = mb;
            let _e128 = l;
            let _e130 = l;
            let _e132 = l;
            let _e136 = cb;
            mb = (_e127 + (vec2<f32>(_e128.y, (_e130.y * _e132.y)) * _e136.w));
        }
        continuing {
            let _e88 = i_3;
            i_3 = (_e88 + 1i);
        }
    }
    let _e140 = ma;
    let _e141 = sum_1;
    ma = (_e140 / vec2(_e141.x));
    let _e145 = mb;
    let _e146 = sum_1;
    mb = (_e145 / vec2(_e146.y));
    let _e151 = ma;
    let _e153 = ma;
    let _e155 = ma;
    ma.y = (sqrt(max((_e151.y - (_e153.x * _e155.x)), 0f)) + 0.03f);
    let _e165 = mb;
    let _e167 = mb;
    let _e169 = mb;
    mb.y = (sqrt(max((_e165.y - (_e167.x * _e169.x)), 0f)) + 0.03f);
    let _e178 = here;
    let _e180 = glt_luma(_e178.xyz);
    let _e183 = here;
    acc = (vec2<f32>(_e180, 1f) * max(_e183.w, 0.0001f));
    let _e189 = bend;
    if (_e189 < 1f) {
        {
            let _e194 = glt_progress;
            let _e199 = glt_progress;
            soft = (smoothstep(0f, 0.2f, _e194) * (1f - smoothstep(0.8f, 1f, _e199)));
            loop {
                let _e206 = i_4;
                if !((_e206 < 6i)) {
                    break;
                }
                {
                    let _e213 = i_4;
                    n = (f32(_e213) * 1.0472f);
                    let _e218 = uv_1;
                    let _e221 = i_4;
                    let _e222 = f32(_e221);
                    let _e230 = soft;
                    let _e232 = n;
                    let _e234 = n;
                    let _e238 = asp;
                    let _e241 = glt_fold((_e218 + ((((0.02f + (0.015f * (_e222 - (floor((_e222 / 2f)) * 2f)))) * _e230) * vec2<f32>(cos(_e232), sin(_e234))) / _e238)));
                    q = _e241;
                    let _e243 = late;
                    if _e243 {
                        let _e244 = q;
                        let _e245 = glt_getToColor(_e244);
                        local_3 = _e245;
                    } else {
                        let _e246 = q;
                        let _e247 = glt_getFromColor(_e246);
                        local_3 = _e247;
                    }
                    let _e249 = local_3;
                    c_4 = _e249;
                    let _e251 = acc;
                    let _e252 = c_4;
                    let _e254 = glt_luma(_e252.xyz);
                    let _e257 = c_4;
                    acc = (_e251 + (vec2<f32>(_e254, 1f) * _e257.w));
                }
                continuing {
                    let _e210 = i_4;
                    i_4 = (_e210 + 1i);
                }
            }
        }
    }
    let _e261 = acc;
    let _e263 = acc;
    let _e266 = late;
    if _e266 {
        let _e267 = mb;
        local_4 = _e267.x;
    } else {
        let _e269 = ma;
        local_4 = _e269.x;
    }
    let _e272 = local_4;
    let _e274 = late;
    if _e274 {
        let _e275 = mb;
        local_5 = _e275.y;
    } else {
        let _e277 = ma;
        local_5 = _e277.y;
    }
    let _e280 = local_5;
    y = (((_e261.x / _e263.y) - _e272) / _e280);
    let _e283 = uv_1;
    let _e287 = asp;
    p_6 = ((_e283 - vec2(0.5f)) * _e287);
    let _e292 = bend;
    aa = mix(0.012f, 0.0025f, _e292);
    let _e295 = glt_progress;
    let _e298 = glt_progress;
    let _e299 = glt_ease(0f, 1f, _e298);
    go = mix(_e295, _e299, 0.4f);
    let _e303 = p_6;
    let _e307 = p_6;
    let _e312 = p_6;
    let _e316 = p_6;
    q_1 = vec2<f32>(((_e303.x * 0.985f) + (_e307.y * 0.17f)), ((_e312.y * 0.985f) - (_e316.x * 0.17f)));
    let _e324 = q_1;
    let _e328 = go;
    th = ((3f * _e324.x) - (8f * _e328));
    let _e335 = showA;
    showB = _e335;
    let _e339 = glt_progress;
    let _e340 = glt_ease(0.3f, 0.7f, _e339);
    turn = _e340;
    let _e345 = turn;
    let _e346 = glt_ratio;
    let _e352 = p_6;
    change = smoothstep(-0.002f, 0.002f, ((((_e345 * (_e346 + 1f)) * 0.5f) - (length(_e352) * 0.9f)) - 0.02f));
    let _e362 = change;
    let _e364 = change;
    ground = vec2<f32>((1f - _e362), _e364);
    loop {
        let _e372 = k_2;
        if !((_e372 < 4i)) {
            break;
        }
        {
            let _e379 = k_2;
            f = f32(_e379);
            let _e382 = th;
            let _e384 = f;
            ph = (_e382 + (1.5708f * _e384));
            let _e388 = q_1;
            let _e391 = ph;
            away = (_e388.y - (0.3f * sin(_e391)));
            let _e397 = ph;
            dy = (0.9f * cos(_e397));
            let _e401 = away;
            let _e404 = dy;
            let _e405 = dy;
            s = max((glt_thick - (abs(_e401) / sqrt((1f + (_e404 * _e405))))), -0.11f);
            let _e415 = f;
            let _e418 = ph;
            let _e425 = bend;
            z_1 = mix(-(_e415), sin(((2f * _e418) + 0.5f)), smoothstep(0.05f, 0.5f, _e425));
            let _e429 = z_1;
            let _e430 = top;
            if (_e429 > _e430) {
                {
                    let _e433 = f;
                    let _e439 = y;
                    let _e442 = s;
                    let _e443 = bend;
                    field = mix((0.22f * ((((_e433 - 2f) * glt_GAP) + 0.31f) - _e439)), _e442, _e443);
                    let _e446 = aa;
                    let _e448 = aa;
                    let _e449 = field;
                    cover = smoothstep(-(_e446), _e448, _e449);
                    let _e452 = aa;
                    let _e454 = aa;
                    let _e455 = field;
                    let _e457 = bend;
                    let _e461 = bend;
                    rim = (smoothstep(-(_e452), _e454, (_e455 + (0.012f * _e457))) * _e461);
                    let _e466 = f;
                    let _e471 = f;
                    let _e474 = glt_progress;
                    let _e475 = glt_ease((0.3f + (0.05f * _e466)), (0.62f + (0.05f * _e471)), _e474);
                    run = _e475;
                    let _e480 = away;
                    let _e481 = away;
                    off = sqrt(max((0.0072250003f - (_e480 * _e481)), 0f));
                    let _e494 = run;
                    let _e497 = glt_ratio;
                    let _e502 = q_1;
                    let _e505 = off;
                    head = smoothstep(-0.002f, 0.002f, (((mix(-1f, 1f, _e494) * ((0.5f * _e497) + 0.4f)) - _e502.x) + _e505));
                    let _e510 = head;
                    let _e512 = head;
                    both = vec2<f32>((1f - _e510), _e512);
                    let _e520 = f;
                    mine = step(abs((vec4<f32>(0f, 1f, 2f, 3f) - vec4(_e520))), vec4(0.5f));
                    let _e529 = rim;
                    let _e532 = cover;
                    keep = ((1f - _e529) * (1f - _e532));
                    let _e536 = ground;
                    let _e537 = keep;
                    let _e539 = both;
                    let _e540 = rim;
                    let _e543 = cover;
                    ground = ((_e536 * _e537) + ((_e539 * _e540) * (1f - _e543)));
                    let _e547 = showA;
                    let _e548 = keep;
                    let _e550 = mine;
                    let _e551 = cover;
                    let _e552 = both;
                    showA = ((_e547 * _e548) + (_e550 * (_e551 * _e552.x)));
                    let _e557 = showB;
                    let _e558 = keep;
                    let _e560 = mine;
                    let _e561 = cover;
                    let _e562 = both;
                    showB = ((_e557 * _e558) + (_e560 * (_e561 * _e562.y)));
                    let _e567 = field;
                    let _e572 = bend;
                    if (_e567 > (-0.012f * smoothstep(0.8f, 1f, _e572))) {
                        let _e576 = z_1;
                        top = _e576;
                    }
                }
            }
        }
        continuing {
            let _e376 = k_2;
            k_2 = (_e376 + 1i);
        }
    }
    loop {
        let _e582 = k_3;
        if !((_e582 < 5i)) {
            break;
        }
        {
            let _e594 = k_3;
            one = step(abs((vec4<f32>(0f, 1f, 2f, 3f) - vec4(f32(_e594)))), vec4(0.5f));
            let _e603 = k_3;
            if (_e603 == 4i) {
                let _e606 = ground;
                local_6 = _e606;
            } else {
                let _e607 = one;
                let _e608 = showA;
                let _e610 = one;
                let _e611 = showB;
                local_6 = vec2<f32>(dot(_e607, _e608), dot(_e610, _e611));
            }
            let _e615 = local_6;
            w = _e615;
            let _e617 = w;
            if (_e617.x > 0f) {
                let _e621 = col;
                let _e622 = w;
                let _e624 = k_3;
                let _e626 = ma;
                let _e628 = own_2;
                let _e629 = glt_ink(f32(_e624), _e626, false, _e628);
                col = (_e621 + (_e622.x * _e629));
            }
            let _e632 = w;
            if (_e632.y > 0f) {
                let _e636 = col;
                let _e637 = w;
                let _e639 = k_3;
                let _e641 = mb;
                let _e643 = own_2;
                let _e644 = glt_ink(f32(_e639), _e641, true, _e643);
                col = (_e636 + (_e637.y * _e644));
            }
        }
        continuing {
            let _e586 = k_3;
            k_3 = (_e586 + 1i);
        }
    }
    let _e649 = glt_progress;
    let _e654 = glt_progress;
    flatness = (smoothstep(0.02f, 0.2f, _e649) * (1f - smoothstep(0.8f, 0.98f, _e654)));
    let _e659 = here;
    let _e661 = col;
    let _e662 = flatness;
    let _e664 = mix(_e659.xyz, _e661, vec3(_e662));
    let _e665 = a_2;
    let _e667 = b_2;
    let _e671 = glt_progress;
    return vec4<f32>(_e664.x, _e664.y, _e664.z, mix(_e665.w, _e667.w, smoothstep(0.35f, 0.65f, _e671)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
