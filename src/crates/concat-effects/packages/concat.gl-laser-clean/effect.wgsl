// SPDX-License-Identifier: MIT
// LaserClean from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_strokes: f32 = 3f;

const glt_sputter: f32 = 0.6f;

const glt_beamColor: vec4<f32> = vec4<f32>(0.86f, 0.84f, 1f, 1f);

const glt_heatColor: vec4<f32> = vec4<f32>(1f, 0.62f, 0.3f, 1f);

const glt_SPAN: f32 = 0.93f;

const glt_MARGIN: f32 = 0.15f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_lcHash(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e11 = p_5;
    p3_ = fract((vec3<f32>(_e11.xyx) * 0.1031f));
    let _e18 = p3_;
    let _e19 = p3_;
    let _e20 = p3_;
    p3_ = (_e18 + vec3(dot(_e19, (_e20.yzx + vec3(33.33f)))));
    let _e28 = p3_;
    let _e30 = p3_;
    let _e33 = p3_;
    return fract(((_e28.x + _e30.y) * _e33.z));
}

fn glt_lcNoise(x: f32) -> f32 {
    var x_1: f32;
    var i: f32;
    var f: f32;

    x_1 = x;
    let _e11 = x_1;
    i = floor(_e11);
    let _e14 = x_1;
    let _e15 = i;
    f = (_e14 - _e15);
    let _e18 = f;
    let _e19 = f;
    let _e23 = f;
    f = ((_e18 * _e19) * (3f - (2f * _e23)));
    let _e27 = i;
    let _e30 = glt_lcHash(vec2<f32>(_e27, 3.7f));
    let _e31 = i;
    let _e36 = glt_lcHash(vec2<f32>((_e31 + 1f), 3.7f));
    let _e37 = f;
    return mix(_e30, _e36, _e37);
}

fn glt_lcCenter(k: f32, s: f32, n: f32) -> f32 {
    var k_1: f32;
    var s_1: f32;
    var n_1: f32;

    k_1 = k;
    s_1 = s;
    n_1 = n;
    let _e15 = k_1;
    let _e18 = n_1;
    let _e21 = n_1;
    let _e23 = s_1;
    let _e26 = k_1;
    let _e34 = n_1;
    let _e36 = s_1;
    let _e39 = k_1;
    let _e43 = glt_lcNoise(((_e36 * 9f) + (_e39 * 17f)));
    return ((((_e15 + 0.5f) / _e18) + ((0.05f / _e21) * sin(((_e23 * 4f) + (_e26 * 2.3f))))) + ((0.04f / _e34) * (_e43 - 0.5f)));
}

fn glt_lcPass(k_2: f32, s_2: f32, len: f32, n_2: f32) -> f32 {
    var k_3: f32;
    var s_3: f32;
    var len_1: f32;
    var n_3: f32;
    var f_1: f32;

    k_3 = k_2;
    s_3 = s_2;
    len_1 = len;
    n_3 = n_2;
    let _e17 = s_3;
    let _e19 = len_1;
    f_1 = ((_e17 + glt_MARGIN) / (_e19 + 0.3f));
    let _e26 = k_3;
    if ((_e26 - (floor((_e26 / 2f)) * 2f)) > 0.5f) {
        let _e35 = f_1;
        f_1 = (1f - _e35);
    }
    let _e37 = k_3;
    let _e38 = f_1;
    let _e41 = n_3;
    return (((_e37 + _e38) * glt_SPAN) / _e41);
}

fn glt_lcSparks(rel: vec2<f32>, hw: f32, slot: f32, amount: f32) -> f32 {
    var rel_1: vec2<f32>;
    var hw_1: f32;
    var slot_1: f32;
    var amount_1: f32;
    var g: vec2<f32>;
    var shift: f32;
    var id: vec2<f32>;
    var seed: vec2<f32>;
    var c: vec2<f32>;
    var pc: vec2<f32>;
    var pos: vec2<f32>;
    var d: vec2<f32>;
    var r: f32;
    var l: f32;
    var t: f32;
    var dist: f32;
    var on: f32;

    rel_1 = rel;
    hw_1 = hw;
    slot_1 = slot;
    amount_1 = amount;
    let _e17 = rel_1;
    g = (_e17 / vec2(0.06f));
    let _e22 = g;
    let _e25 = slot_1;
    let _e29 = glt_lcHash(vec2<f32>(floor(_e22.y), (_e25 + 5.1f)));
    shift = _e29;
    let _e32 = g;
    let _e34 = shift;
    g.x = (_e32.x + _e34);
    let _e36 = g;
    id = floor(_e36);
    let _e39 = id;
    let _e40 = slot_1;
    seed = (_e39 + (_e40 * vec2<f32>(7.31f, 3.17f)));
    let _e49 = seed;
    let _e53 = glt_lcHash((_e49 + vec2(11.3f)));
    let _e54 = seed;
    let _e58 = glt_lcHash((_e54 + vec2(23.9f)));
    c = (vec2(0.32f) + (0.36f * vec2<f32>(_e53, _e58)));
    let _e64 = g;
    let _e65 = id;
    let _e67 = c;
    pc = ((_e64 - _e65) - _e67);
    let _e70 = id;
    let _e71 = c;
    let _e73 = shift;
    pos = (((_e70 + _e71) - vec2<f32>(_e73, 0f)) * 0.06f);
    let _e80 = pos;
    let _e82 = pos;
    let _e85 = pos;
    let _e88 = hw_1;
    d = normalize((vec2<f32>(_e80.x, (sign(_e82.y) * max((abs(_e85.y) - _e88), 0f))) + vec2(0.0001f)));
    let _e100 = seed;
    let _e104 = glt_lcHash((_e100 + vec2(41.7f)));
    r = (0.9f * (_e104 - 0.5f));
    let _e109 = d;
    let _e111 = r;
    let _e114 = d;
    let _e116 = r;
    let _e120 = d;
    let _e122 = r;
    let _e125 = d;
    let _e127 = r;
    d = vec2<f32>(((_e109.x * cos(_e111)) - (_e114.y * sin(_e116))), ((_e120.x * sin(_e122)) + (_e125.y * cos(_e127))));
    let _e134 = seed;
    let _e138 = glt_lcHash((_e134 + vec2(57.1f)));
    l = (0.06f + (0.19f * _e138));
    let _e142 = pc;
    let _e143 = d;
    let _e145 = l;
    let _e147 = l;
    t = clamp(dot(_e142, _e143), -(_e145), _e147);
    let _e150 = pc;
    let _e151 = d;
    let _e152 = t;
    dist = length((_e150 - (_e151 * _e152)));
    let _e158 = amount_1;
    let _e160 = seed;
    let _e161 = glt_lcHash(_e160);
    on = step((1f - _e158), _e161);
    let _e164 = on;
    let _e170 = dist;
    let _e178 = t;
    let _e179 = l;
    let _e183 = l;
    return ((_e164 * min(1f, (1.8f * (1f - smoothstep(0.02f, 0.07f, _e170))))) * (0.5f + ((0.5f * (_e178 + _e179)) / (2f * _e183))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var n_4: f32 = 3f;
    var tall: bool;
    var local: f32;
    var len_2: f32;
    var local_1: vec2<f32>;
    var a: vec2<f32>;
    var s_4: f32;
    var q: f32;
    var k0_: f32;
    var hw_2: f32;
    var tc: f32 = 9f;
    var j: i32 = -1i;
    var k_4: f32;
    var w: f32;
    var age: f32;
    var clean: f32;
    var col: vec4<f32>;
    var fade: f32;
    var slot_2: f32;
    var flick: f32;
    var ahead: f32;
    var since: f32;
    var heat: f32;
    var hot: vec3<f32>;
    var kc: f32;
    var lt: f32;
    var sb: f32;
    var lit: f32;
    var rel_2: vec2<f32>;
    var du: f32;
    var dv: f32;
    var band: f32;
    var dseg: f32;
    var bloom: f32;
    var rowFlick: f32;
    var glow: f32;
    var spray: f32;
    var spark: f32;
    var grit: f32;
    var light: f32;
    var sparkColor: vec4<f32>;

    uv_1 = uv;
    let _e16 = glt_ratio;
    tall = (_e16 < 1f);
    let _e20 = tall;
    if _e20 {
        let _e22 = glt_ratio;
        local = (1f / _e22);
    } else {
        let _e24 = glt_ratio;
        local = _e24;
    }
    let _e26 = local;
    len_2 = _e26;
    let _e28 = tall;
    if _e28 {
        let _e30 = uv_1;
        let _e33 = glt_ratio;
        let _e35 = uv_1;
        local_1 = vec2<f32>(((1f - _e30.y) / _e33), _e35.x);
    } else {
        let _e38 = uv_1;
        let _e40 = glt_ratio;
        let _e43 = uv_1;
        local_1 = vec2<f32>((_e38.x * _e40), (1f - _e43.y));
    }
    let _e48 = local_1;
    a = _e48;
    let _e50 = a;
    s_4 = _e50.x;
    let _e53 = a;
    q = _e53.y;
    let _e56 = q;
    let _e57 = n_4;
    k0_ = floor((_e56 * _e57));
    let _e62 = n_4;
    hw_2 = (0.62f / _e62);
    loop {
        let _e70 = j;
        if !((_e70 <= 1i)) {
            break;
        }
        {
            let _e77 = k0_;
            let _e78 = j;
            k_4 = (_e77 + f32(_e78));
            let _e82 = k_4;
            let _e85 = k_4;
            let _e86 = n_4;
            if ((_e82 < 0f) || (_e85 > (_e86 - 1f))) {
                continue;
            }
            let _e91 = hw_2;
            let _e93 = s_4;
            let _e96 = k_4;
            let _e100 = glt_lcNoise(((_e93 * 60f) + (_e96 * 5f)));
            w = (_e91 + (0.012f * (_e100 - 0.5f)));
            let _e106 = q;
            let _e107 = k_4;
            let _e108 = s_4;
            let _e109 = n_4;
            let _e110 = glt_lcCenter(_e107, _e108, _e109);
            let _e113 = w;
            if (abs((_e106 - _e110)) < _e113) {
                let _e115 = tc;
                let _e116 = k_4;
                let _e117 = s_4;
                let _e118 = len_2;
                let _e119 = n_4;
                let _e120 = glt_lcPass(_e116, _e117, _e118, _e119);
                tc = min(_e115, _e120);
            }
        }
        continuing {
            let _e74 = j;
            j = (_e74 + 1i);
        }
    }
    let _e122 = tc;
    let _e124 = q;
    let _e127 = glt_lcNoise((_e124 * 90f));
    tc = (_e122 + (0.0025f * (_e127 - 0.5f)));
    let _e132 = glt_progress;
    let _e133 = tc;
    age = (_e132 - _e133);
    let _e138 = age;
    clean = smoothstep(0f, 0.004f, _e138);
    let _e141 = uv_1;
    let _e142 = glt_getFromColor(_e141);
    let _e143 = uv_1;
    let _e144 = glt_getToColor(_e143);
    let _e145 = clean;
    col = mix(_e142, _e144, vec4(_e145));
    let _e151 = glt_progress;
    let _e158 = glt_progress;
    fade = (smoothstep(0f, 0.03f, _e151) * (1f - smoothstep(0.91f, 1f, _e158)));
    let _e163 = glt_progress;
    slot_2 = floor((_e163 * 240f));
    let _e170 = slot_2;
    let _e173 = glt_lcHash(vec2<f32>(_e170, 1.9f));
    flick = (0.8f + (0.2f * _e173));
    let _e180 = age;
    let _e183 = clean;
    let _e186 = fade;
    ahead = ((smoothstep(-0.01f, 0f, _e180) * (1f - _e183)) * _e186);
    let _e189 = col;
    let _e191 = col;
    let _e195 = ahead;
    let _e198 = (_e191.xyz * (1f - (0.7f * _e195)));
    col.x = _e198.x;
    col.y = _e198.y;
    col.z = _e198.z;
    let _e205 = age;
    since = max(_e205, 0f);
    let _e209 = clean;
    let _e210 = since;
    let _e216 = fade;
    heat = ((_e209 * exp((-(_e210) * 28f))) * _e216);
    let _e227 = since;
    hot = mix(vec3<f32>(1f, 0.62f, 0.3f), vec3(1f), vec3(exp((-(_e227) * 400f))));
    let _e235 = col;
    let _e237 = col;
    let _e239 = col;
    let _e243 = hot;
    let _e246 = heat;
    let _e254 = col;
    let _e258 = mix(_e237.xyz, ((_e239.xyz * 0.35f) + _e243), vec3((((0.85f * _e246) * 1f) * _e254.w)));
    col.x = _e258.x;
    col.y = _e258.y;
    col.z = _e258.z;
    let _e265 = glt_progress;
    let _e266 = n_4;
    let _e271 = n_4;
    kc = clamp(floor(((_e265 * _e266) / glt_SPAN)), 0f, (_e271 - 1f));
    let _e276 = glt_progress;
    let _e277 = n_4;
    let _e280 = kc;
    lt = clamp((((_e276 * _e277) / glt_SPAN) - _e280), 0f, 1f);
    let _e286 = kc;
    if ((_e286 - (floor((_e286 / 2f)) * 2f)) > 0.5f) {
        let _e295 = lt;
        lt = (1f - _e295);
    }
    let _e299 = lt;
    let _e300 = len_2;
    sb = (-0.15f + (_e299 * (_e300 + 0.3f)));
    let _e308 = fade;
    let _e313 = sb;
    let _e317 = len_2;
    let _e320 = len_2;
    let _e322 = sb;
    lit = ((_e308 * smoothstep(-0.15f, -0.02f, _e313)) * (1f - smoothstep((_e317 + 0.02f), (_e320 + glt_MARGIN), _e322)));
    let _e327 = s_4;
    let _e328 = sb;
    let _e330 = q;
    let _e331 = kc;
    let _e332 = sb;
    let _e333 = n_4;
    let _e334 = glt_lcCenter(_e331, _e332, _e333);
    rel_2 = vec2<f32>((_e327 - _e328), (_e330 - _e334));
    let _e338 = rel_2;
    du = abs(_e338.x);
    let _e342 = rel_2;
    let _e345 = hw_2;
    dv = max((abs(_e342.y) - _e345), 0f);
    let _e353 = dv;
    band = (1f - smoothstep(0f, 0.01f, _e353));
    let _e357 = du;
    let _e358 = dv;
    dseg = length(vec2<f32>(_e357, _e358));
    let _e362 = dseg;
    let _e367 = flick;
    let _e369 = lit;
    bloom = ((exp((-(_e362) / 0.16f)) * _e367) * _e369);
    let _e372 = col;
    let _e374 = col;
    let _e377 = bloom;
    let _e393 = (_e374.xyz * (vec3(1f) + ((_e377 * vec3<f32>(0.86f, 0.84f, 1f)) * 1f)));
    col.x = _e393.x;
    col.y = _e393.y;
    col.z = _e393.z;
    let _e402 = q;
    let _e406 = slot_2;
    let _e408 = glt_lcHash(vec2<f32>(floor((_e402 * 120f)), _e406));
    rowFlick = (0.7f + (0.3f * _e408));
    let _e412 = band;
    let _e413 = du;
    let _e418 = rowFlick;
    let _e421 = du;
    let _e430 = dseg;
    let _e436 = flick;
    glow = ((_e412 * ((exp((-(_e413) / 0.004f)) * _e418) + (0.45f * exp((-(_e421) / 0.02f))))) + ((0.35f * exp((-(_e430) / 0.05f))) * _e436));
    let _e440 = dseg;
    spray = exp((-(_e440) / 0.08f));
    let _e446 = rel_2;
    let _e447 = hw_2;
    let _e448 = slot_2;
    let _e452 = glt_lcSparks(_e446, _e447, _e448, 0.42000002f);
    let _e453 = spray;
    let _e455 = lit;
    spark = ((_e452 * _e453) * _e455);
    let _e463 = s_4;
    let _e464 = q;
    let _e469 = slot_2;
    let _e474 = glt_lcHash((floor((vec2<f32>(_e463, _e464) * 220f)) + vec2((_e469 * 7.31f))));
    let _e476 = du;
    let _e482 = band;
    grit = ((step(0.90999997f, _e474) * exp((-(_e476) / 0.03f))) * _e482);
    let _e485 = glow;
    let _e486 = grit;
    let _e488 = lit;
    light = min(((_e485 + _e486) * _e488), 1f);
    sparkColor = mix(glt_beamColor, glt_heatColor, vec4(0.75f));
    let _e507 = col;
    let _e509 = col;
    let _e511 = light;
    let _e525 = spark;
    let _e526 = sparkColor;
    let _e534 = sparkColor;
    let _e538 = (_e509.xyz + (((_e511 * vec3<f32>(0.86f, 0.84f, 1f)) * 1f) + ((_e525 * mix(_e526.xyz, vec3(1f), vec3(0.3f))) * _e534.w)));
    col.x = _e538.x;
    col.y = _e538.y;
    col.z = _e538.z;
    let _e546 = col;
    let _e548 = light;
    let _e555 = spark;
    let _e556 = sparkColor;
    col.w = max(_e546.w, min(((_e548 * 1f) + (_e555 * _e556.w)), 1f));
    let _e563 = col;
    return _e563;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
