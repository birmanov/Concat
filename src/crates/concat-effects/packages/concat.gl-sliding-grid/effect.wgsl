// SPDX-License-Identifier: MIT
// SlidingGrid from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_thickness: f32 = 0.016f;

const glt_lineColor: vec4<f32> = vec4<f32>(0.04f, 0.04f, 0.04f, 1f);

const glt_shift: f32 = 0.7f;

const glt_vivid: f32 = 0.8f;

const glt_LEVELS: i32 = 4i;

const glt_TAPS: i32 = 16i;

const glt_SPOTS: i32 = 7i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(n: f32) -> f32 {
    var n_1: f32;

    n_1 = n;
    let _e12 = n_1;
    n_1 = fract((_e12 * 0.1031f));
    let _e16 = n_1;
    let _e17 = n_1;
    n_1 = (_e16 * (_e17 + 33.33f));
    let _e21 = n_1;
    let _e22 = n_1;
    let _e23 = n_1;
    n_1 = (_e21 * (_e22 + _e23));
    let _e26 = n_1;
    return fract(_e26);
}

fn glt_fold(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e14 = p_5;
    let _e16 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e14 - (floor((_e14 / _e16)) * _e16)))));
}

fn glt_pixel(p_6: vec2<f32>, incoming: bool) -> vec4<f32> {
    var p_7: vec2<f32>;
    var incoming_1: bool;
    var local: vec4<f32>;

    p_7 = p_6;
    incoming_1 = incoming;
    let _e14 = incoming_1;
    if _e14 {
        let _e15 = p_7;
        let _e16 = glt_getToColor(_e15);
        local = _e16;
    } else {
        let _e17 = p_7;
        let _e18 = glt_getFromColor(_e17);
        local = _e18;
    }
    let _e20 = local;
    return _e20;
}

fn glt_paint(lo: vec2<f32>, hi: vec2<f32>, incoming_2: bool) -> vec4<f32> {
    var lo_1: vec2<f32>;
    var hi_1: vec2<f32>;
    var incoming_3: bool;
    var acc: vec4<f32> = vec4(0f);
    var total: f32 = 0f;
    var i: i32 = 0i;
    var c: vec4<f32>;
    var w: f32;
    var c_1: vec3<f32>;
    var y: f32;

    lo_1 = lo;
    hi_1 = hi;
    incoming_3 = incoming_2;
    loop {
        let _e23 = i;
        if !((_e23 < glt_SPOTS)) {
            break;
        }
        {
            let _e29 = lo_1;
            let _e30 = hi_1;
            let _e36 = i;
            let _e47 = incoming_3;
            let _e48 = glt_pixel(mix(_e29, _e30, (vec2(0.15f) + (0.7f * fract(((vec2<f32>(0.754878f, 0.56984f) * f32(_e36)) + vec2(0.4f)))))), _e47);
            c = _e48;
            let _e51 = c;
            let _e53 = c;
            let _e55 = c;
            let _e60 = c;
            let _e62 = c;
            let _e64 = c;
            w = ((0.05f + max(_e51.x, max(_e53.y, _e55.z))) - min(_e60.x, min(_e62.y, _e64.z)));
            let _e70 = w;
            let _e71 = w;
            w = (_e70 * _e71);
            let _e73 = acc;
            let _e74 = c;
            let _e76 = c;
            let _e78 = (_e74.xyz * _e76.w);
            let _e79 = c;
            let _e85 = w;
            acc = (_e73 + (vec4<f32>(_e78.x, _e78.y, _e78.z, _e79.w) * _e85));
            let _e88 = total;
            let _e89 = w;
            total = (_e88 + _e89);
        }
        continuing {
            let _e26 = i;
            i = (_e26 + 1i);
        }
    }
    let _e91 = acc;
    let _e93 = acc;
    c_1 = (_e91.xyz / vec3(max(_e93.w, 0.00001f)));
    let _e100 = c_1;
    y = dot(_e100, vec3<f32>(0.299f, 0.587f, 0.114f));
    let _e107 = y;
    let _e108 = c_1;
    let _e109 = y;
    let _e122 = clamp((vec3(_e107) + ((_e108 - vec3(_e109)) * 1.8f)), vec3(0f), vec3(1f));
    let _e123 = acc;
    let _e125 = total;
    return vec4<f32>(_e122.x, _e122.y, _e122.z, (_e123.w / _e125));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var late: bool;
    var local_1: f32;
    var u: f32;
    var frame: vec2<f32>;
    var p_8: vec2<f32>;
    var lo_2: vec2<f32> = vec2(0f);
    var hi_2: vec2<f32>;
    var restLo: vec2<f32>;
    var restHi: vec2<f32>;
    var id: f32 = 1f;
    var edge: f32 = 1f;
    var width: f32;
    var l: i32 = 0i;
    var rest: f32;
    var local_2: f32;
    var s: f32;
    var enter: f32;
    var local_3: f32;
    var local_4: vec2<f32>;
    var axis: vec2<f32>;
    var at: vec2<f32>;
    var restAt: vec2<f32>;
    var v: f32;
    var side: f32;
    var sunk: f32;
    var here: vec4<f32>;
    var acc_1: vec4<f32>;
    var r: f32;
    var i_1: i32 = 0i;
    var a: f32;
    var c_2: vec4<f32>;
    var soft: vec4<f32>;
    var pour: f32;
    var way: f32;
    var q: vec2<f32>;
    var local_5: vec2<f32>;
    var tall: bool;
    var local_6: f32;
    var len: f32;
    var local_7: f32;
    var front: f32;
    var flow: f32;
    var flat0_: vec4<f32>;
    var flat1_: vec4<f32>;
    var local_8: vec4<f32>;
    var col: vec4<f32>;
    var sink: f32;
    var ink: f32;

    uv_1 = uv;
    let _e12 = glt_progress;
    late = (_e12 > 0.5f);
    let _e16 = late;
    if _e16 {
        let _e18 = glt_progress;
        local_1 = (1f - _e18);
    } else {
        let _e20 = glt_progress;
        local_1 = _e20;
    }
    let _e22 = local_1;
    u = _e22;
    let _e24 = glt_ratio;
    frame = vec2<f32>(_e24, 1f);
    let _e28 = uv_1;
    let _e29 = frame;
    p_8 = (_e28 * _e29);
    let _e35 = frame;
    hi_2 = _e35;
    let _e37 = lo_2;
    restLo = _e37;
    let _e39 = hi_2;
    restHi = _e39;
    let _e48 = glt_ratio;
    let _e54 = u;
    width = ((0.008f * min(_e48, 1f)) * smoothstep(0f, 0.15f, _e54));
    loop {
        let _e60 = l;
        if !((_e60 < glt_LEVELS)) {
            break;
        }
        {
            let _e66 = l;
            let _e71 = id;
            let _e74 = glt_hash((_e71 + 11f));
            if ((_e66 == 3i) && (_e74 < 0.45f)) {
                {
                    let _e78 = id;
                    id = (_e78 * 2f);
                    continue;
                }
            }
            let _e83 = id;
            let _e86 = glt_hash((_e83 + 2f));
            rest = (0.3f + (0.4f * _e86));
            let _e90 = rest;
            let _e94 = id;
            let _e97 = glt_hash((_e94 + 60f));
            if (_e97 > 0.5f) {
                local_2 = 6f;
            } else {
                local_2 = -6f;
            }
            let _e104 = local_2;
            let _e105 = glt_progress;
            let _e110 = id;
            let _e113 = glt_hash((_e110 + 80f));
            s = (_e90 + (0.182f * sin((((_e104 * (_e105 - 0.5f)) + (2f * _e113)) - 1f))));
            let _e124 = u;
            let _e126 = l;
            enter = smoothstep(0f, 0.28f, (_e124 - (0.025f * f32(_e126))));
            let _e132 = id;
            let _e135 = glt_hash((_e132 + 31f));
            let _e138 = late;
            if ((_e135 > 0.5f) != _e138) {
                local_3 = 1.06f;
            } else {
                local_3 = -0.06f;
            }
            let _e144 = local_3;
            let _e145 = s;
            let _e146 = enter;
            s = mix(_e144, _e145, _e146);
            let _e148 = l;
            let _e149 = f32(_e148);
            let _e157 = glt_ratio;
            if (((_e149 - (floor((_e149 / 2f)) * 2f)) < 0.5f) == (_e157 >= 1f)) {
                local_4 = vec2<f32>(1f, 0f);
            } else {
                local_4 = vec2<f32>(0f, 1f);
            }
            let _e168 = local_4;
            axis = _e168;
            let _e170 = lo_2;
            let _e171 = hi_2;
            let _e172 = s;
            at = mix(_e170, _e171, vec2(_e172));
            let _e176 = restLo;
            let _e177 = restHi;
            let _e178 = rest;
            restAt = mix(_e176, _e177, vec2(_e178));
            let _e182 = p_8;
            let _e183 = at;
            let _e185 = axis;
            v = dot((_e182 - _e183), _e185);
            let _e188 = edge;
            let _e189 = v;
            let _e191 = width;
            edge = min(_e188, (abs(_e189) - _e191));
            let _e195 = v;
            side = step(0f, _e195);
            let _e198 = lo_2;
            let _e199 = at;
            let _e200 = axis;
            let _e201 = side;
            lo_2 = mix(_e198, _e199, (_e200 * _e201));
            let _e204 = hi_2;
            let _e205 = at;
            let _e206 = axis;
            let _e208 = side;
            hi_2 = mix(_e204, _e205, (_e206 * (1f - _e208)));
            let _e212 = restLo;
            let _e213 = restAt;
            let _e214 = axis;
            let _e215 = side;
            restLo = mix(_e212, _e213, (_e214 * _e215));
            let _e218 = restHi;
            let _e219 = restAt;
            let _e220 = axis;
            let _e222 = side;
            restHi = mix(_e218, _e219, (_e220 * (1f - _e222)));
            let _e226 = id;
            let _e229 = side;
            id = ((_e226 * 2f) + _e229);
        }
        continuing {
            let _e63 = l;
            l = (_e63 + 1i);
        }
    }
    let _e231 = u;
    sunk = clamp(((_e231 - 0.08f) / 0.32f), 0f, 1f);
    let _e240 = uv_1;
    let _e241 = late;
    let _e242 = glt_pixel(_e240, _e241);
    here = _e242;
    let _e244 = here;
    let _e245 = _e244.xyz;
    let _e251 = here;
    acc_1 = ((vec4<f32>(_e245.x, _e245.y, _e245.z, 1f) * _e251.w) + vec4<f32>(0f, 0f, 0f, 0.00001f));
    let _e264 = u;
    r = (0.03f * smoothstep(0.02f, 0.3f, _e264));
    loop {
        let _e270 = i_1;
        if !((_e270 < glt_TAPS)) {
            break;
        }
        {
            let _e277 = i_1;
            a = (2.399963f * f32(_e277));
            let _e281 = uv_1;
            let _e282 = r;
            let _e283 = i_1;
            let _e292 = a;
            let _e294 = a;
            let _e298 = frame;
            let _e301 = glt_fold((_e281 + (((_e282 * sqrt(((f32(_e283) + 0.5f) / 16f))) * vec2<f32>(cos(_e292), sin(_e294))) / _e298)));
            let _e302 = late;
            let _e303 = glt_pixel(_e301, _e302);
            c_2 = _e303;
            let _e305 = acc_1;
            let _e306 = c_2;
            let _e307 = _e306.xyz;
            let _e313 = c_2;
            acc_1 = (_e305 + (vec4<f32>(_e307.x, _e307.y, _e307.z, 1f) * _e313.w));
        }
        continuing {
            let _e273 = i_1;
            i_1 = (_e273 + 1i);
        }
    }
    let _e317 = acc_1;
    let _e319 = acc_1;
    let _e322 = (_e317.xyz / vec3(_e319.w));
    let _e323 = here;
    soft = vec4<f32>(_e322.x, _e322.y, _e322.z, _e323.w);
    let _e330 = soft;
    let _e332 = here;
    let _e334 = soft;
    let _e338 = u;
    let _e341 = mix(_e332.xyz, _e334.xyz, vec3(smoothstep(0f, 0.1f, _e338)));
    soft.x = _e341.x;
    soft.y = _e341.y;
    soft.z = _e341.z;
    let _e350 = glt_progress;
    let _e354 = id;
    let _e357 = glt_hash((_e354 + 90f));
    pour = smoothstep(0f, 1f, (((_e350 - 0.38f) - (0.1f * _e357)) / 0.14f));
    let _e364 = id;
    let _e367 = glt_hash((_e364 + 70f));
    way = _e367;
    let _e369 = p_8;
    let _e370 = lo_2;
    let _e372 = hi_2;
    let _e373 = lo_2;
    q = ((_e369 - _e370) / max((_e372 - _e373), vec2(0.0001f)));
    let _e380 = way;
    if (_e380 < 0.5f) {
        let _e383 = q;
        local_5 = _e383;
    } else {
        let _e385 = q;
        local_5 = (vec2(1f) - _e385);
    }
    let _e389 = local_5;
    q = _e389;
    let _e390 = hi_2;
    let _e392 = lo_2;
    let _e395 = hi_2;
    let _e397 = lo_2;
    tall = ((_e390.y - _e392.y) > (_e395.x - _e397.x));
    let _e402 = tall;
    if _e402 {
        let _e403 = hi_2;
        let _e405 = lo_2;
        local_6 = (_e403.y - _e405.y);
    } else {
        let _e408 = hi_2;
        let _e410 = lo_2;
        local_6 = (_e408.x - _e410.x);
    }
    let _e414 = local_6;
    len = _e414;
    let _e416 = tall;
    if _e416 {
        let _e417 = q;
        local_7 = _e417.y;
    } else {
        let _e419 = q;
        local_7 = _e419.x;
    }
    let _e422 = local_7;
    let _e423 = pour;
    let _e425 = len;
    front = ((_e422 - _e423) * _e425);
    let _e432 = front;
    let _e436 = pour;
    flow = (1f - smoothstep(-0.0015f, 0.0015f, (_e432 + mix(0.0015f, -0.0015f, _e436))));
    let _e442 = restLo;
    let _e443 = frame;
    restLo = (_e442 / _e443);
    let _e445 = restHi;
    let _e446 = frame;
    restHi = (_e445 / _e446);
    let _e448 = restLo;
    let _e449 = restHi;
    let _e451 = glt_paint(_e448, _e449, false);
    flat0_ = _e451;
    let _e453 = restLo;
    let _e454 = restHi;
    let _e456 = glt_paint(_e453, _e454, true);
    flat1_ = _e456;
    let _e458 = late;
    if _e458 {
        let _e459 = flat1_;
        local_8 = _e459;
    } else {
        let _e460 = flat0_;
        local_8 = _e460;
    }
    let _e462 = local_8;
    col = _e462;
    let _e467 = sunk;
    let _e469 = sunk;
    let _e471 = soft;
    let _e473 = col;
    sink = smoothstep(0f, 0.12f, (((1.9f * _e467) * _e469) - length((_e471.xyz - _e473.xyz))));
    let _e480 = flat0_;
    let _e481 = flat1_;
    let _e482 = flow;
    col = mix(_e480, _e481, vec4(_e482));
    let _e485 = col;
    let _e487 = soft;
    let _e489 = col;
    let _e491 = sink;
    let _e493 = mix(_e487.xyz, _e489.xyz, vec3(_e491));
    col.x = _e493.x;
    col.y = _e493.y;
    col.z = _e493.z;
    let _e501 = here;
    let _e503 = col;
    let _e505 = sink;
    col.w = mix(_e501.w, _e503.w, _e505);
    let _e511 = edge;
    ink = (1f - smoothstep(-0.0015f, 0.0015f, _e511));
    let _e515 = ink;
    let _e518 = width;
    ink = (_e515 * smoothstep(0f, 0.002f, _e518));
    let _e521 = col;
    let _e533 = col;
    let _e537 = ink;
    return mix(_e521, vec4<f32>(0.04f, 0.04f, 0.04f, (1f * _e533.w)), vec4(_e537));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
