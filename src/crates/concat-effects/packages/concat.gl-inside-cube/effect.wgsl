// SPDX-License-Identifier: MIT
// InsideCube from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: vec2<f32> = vec2<f32>(1f, 0f);

const glt_fov: f32 = 90f;

const glt_shading: f32 = 0.6f;

const glt_background: vec4<f32> = vec4<f32>(0.09f, 0.09f, 0.1f, 1f);

const glt_PI: f32 = 3.1415927f;

const glt_EDGE: f32 = 0.002f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_premultiply(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e11 = c_1;
    let _e13 = c_1;
    let _e15 = (_e11.xyz * _e13.w);
    let _e16 = c_1;
    return vec4<f32>(_e15.x, _e15.y, _e15.z, _e16.w);
}

fn glt_cornerShadow(dist: f32, size: f32) -> f32 {
    var dist_1: f32;
    var size_1: f32;
    var k: f32;

    dist_1 = dist;
    size_1 = size;
    let _e15 = size_1;
    let _e16 = dist_1;
    k = (1f - smoothstep(0f, _e15, _e16));
    let _e20 = k;
    let _e21 = k;
    return (_e20 * _e21);
}

fn glt_wallColor(l: vec2<f32>, incoming: bool, vertical: bool, s: f32) -> vec4<f32> {
    var l_1: vec2<f32>;
    var incoming_1: bool;
    var vertical_1: bool;
    var s_1: f32;
    var h: vec2<f32>;
    var local: vec2<f32>;
    var p_4: vec2<f32>;
    var st: vec2<f32>;
    var local_1: vec4<f32>;

    l_1 = l;
    incoming_1 = incoming;
    vertical_1 = vertical;
    s_1 = s;
    let _e17 = l_1;
    let _e19 = s_1;
    let _e21 = l_1;
    h = vec2<f32>((_e17.x * _e19), _e21.y);
    let _e25 = vertical_1;
    if _e25 {
        let _e26 = h;
        local = _e26.yx;
    } else {
        let _e28 = h;
        local = _e28;
    }
    let _e30 = local;
    p_4 = _e30;
    let _e32 = p_4;
    let _e33 = glt_ratio;
    st = clamp(((_e32 / vec2<f32>(_e33, 1f)) + vec2(0.5f)), vec2(0f), vec2(1f));
    let _e46 = incoming_1;
    if _e46 {
        let _e47 = st;
        let _e48 = glt_getToColor(_e47);
        local_1 = _e48;
    } else {
        let _e49 = st;
        let _e50 = glt_getFromColor(_e49);
        local_1 = _e50;
    }
    let _e52 = local_1;
    let _e53 = glt_premultiply(_e52);
    return _e53;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var vertical_2: bool = false;
    var local_2: f32;
    var local_3: f32;
    var s_2: f32;
    var p_5: vec2<f32>;
    var local_4: vec2<f32>;
    var q: vec2<f32>;
    var local_5: f32;
    var A: f32;
    var local_6: f32;
    var B: f32;
    var F: f32;
    var e: f32;
    var th: f32;
    var c_2: f32;
    var sn: f32;
    var amount: f32;
    var aa: f32;
    var shadow: f32;
    var cam: vec2<f32>;
    var d: vec2<f32>;
    var P: vec2<f32>;
    var sc: f32;
    var local_7: f32;
    var tf: f32;
    var af: f32;
    var lf: vec2<f32>;
    var local_8: f32;
    var ti: f32;
    var ai: f32;
    var li: vec2<f32>;
    var size_2: f32;
    var edgeF: f32;
    var edgeI: f32;
    var shadeF: f32;
    var shadeI: f32;
    var wF: f32;
    var covF: f32;
    var covI: f32;
    var local_9: vec4<f32>;
    var colF: vec4<f32>;
    var local_10: vec4<f32>;
    var colI: vec4<f32>;
    var bg: vec4<f32>;
    var cov: f32;
    var tb: f32;
    var fl: vec2<f32>;
    var edgeB: f32;
    var col: vec4<f32>;
    var local_11: vec4<f32>;

    uv_1 = uv;
    let _e21 = vertical_2;
    if _e21 {
        local_2 = 0f;
    } else {
        local_2 = 1f;
    }
    let _e29 = local_2;
    if (_e29 < 0f) {
        local_3 = -1f;
    } else {
        local_3 = 1f;
    }
    let _e36 = local_3;
    s_2 = _e36;
    let _e38 = uv_1;
    let _e42 = glt_ratio;
    p_5 = ((_e38 - vec2(0.5f)) * vec2<f32>(_e42, 1f));
    let _e47 = vertical_2;
    if _e47 {
        let _e48 = p_5;
        local_4 = _e48.yx;
    } else {
        let _e50 = p_5;
        local_4 = _e50;
    }
    let _e52 = local_4;
    q = _e52;
    let _e55 = q;
    let _e57 = s_2;
    q.x = (_e55.x * _e57);
    let _e59 = vertical_2;
    if _e59 {
        local_5 = 0.5f;
    } else {
        let _e62 = glt_ratio;
        local_5 = (0.5f * _e62);
    }
    let _e65 = local_5;
    A = _e65;
    let _e67 = vertical_2;
    if _e67 {
        let _e69 = glt_ratio;
        local_6 = (0.5f * _e69);
    } else {
        local_6 = 0.5f;
    }
    let _e73 = local_6;
    B = _e73;
    let _e75 = A;
    F = (_e75 / 1f);
    let _e88 = glt_progress;
    e = smoothstep(0f, 1f, _e88);
    let _e94 = e;
    th = (1.5707964f * _e94);
    let _e97 = th;
    c_2 = cos(_e97);
    let _e100 = th;
    sn = sin(_e100);
    let _e103 = e;
    amount = max(sin((glt_PI * _e103)), 0f);
    let _e111 = amount;
    aa = ((glt_EDGE * min(1f, (40f * _e111))) + 0.000001f);
    let _e120 = amount;
    shadow = (glt_shading * min(1f, (4f * _e120)));
    let _e125 = A;
    let _e126 = F;
    let _e128 = e;
    cam = (((_e125 - _e126) * _e128) * vec2<f32>(1f, -1f));
    let _e136 = q;
    let _e138 = c_2;
    let _e140 = F;
    let _e141 = sn;
    let _e144 = F;
    let _e145 = c_2;
    let _e147 = q;
    let _e149 = sn;
    d = vec2<f32>(((_e136.x * _e138) + (_e140 * _e141)), ((_e144 * _e145) - (_e147.x * _e149)));
    let _e154 = A;
    let _e155 = F;
    let _e157 = cam;
    P = (vec2<f32>(_e154, _e155) - _e157);
    let _e160 = F;
    let _e161 = P;
    let _e163 = c_2;
    let _e165 = P;
    let _e167 = sn;
    let _e171 = P;
    let _e173 = sn;
    let _e175 = P;
    let _e177 = c_2;
    sc = ((_e160 * ((_e161.x * _e163) - (_e165.y * _e167))) / max(((_e171.x * _e173) + (_e175.y * _e177)), 0.000001f));
    let _e184 = d;
    if (_e184.y > 0.000001f) {
        let _e188 = F;
        let _e189 = cam;
        let _e192 = d;
        local_7 = ((_e188 - _e189.y) / _e192.y);
    } else {
        local_7 = 1000000f;
    }
    let _e197 = local_7;
    tf = _e197;
    let _e199 = cam;
    let _e201 = tf;
    let _e202 = d;
    af = (_e199.x + (_e201 * _e202.x));
    let _e207 = af;
    let _e208 = q;
    let _e210 = tf;
    lf = vec2<f32>(_e207, (_e208.y * _e210));
    let _e214 = d;
    if (_e214.x > 0.000001f) {
        let _e218 = A;
        let _e219 = cam;
        let _e222 = d;
        local_8 = ((_e218 - _e219.x) / _e222.x);
    } else {
        local_8 = 1000000f;
    }
    let _e227 = local_8;
    ti = _e227;
    let _e229 = F;
    let _e230 = A;
    let _e232 = cam;
    let _e234 = ti;
    let _e235 = d;
    ai = ((_e229 - _e230) - (_e232.y + (_e234 * _e235.y)));
    let _e241 = ai;
    let _e242 = q;
    let _e244 = ti;
    li = vec2<f32>(_e241, (_e242.y * _e244));
    let _e249 = A;
    let _e250 = B;
    size_2 = (0.8f * min(_e249, _e250));
    let _e254 = A;
    let _e255 = af;
    let _e257 = size_2;
    let _e258 = glt_cornerShadow((_e254 - _e255), _e257);
    let _e260 = B;
    let _e261 = lf;
    let _e265 = size_2;
    let _e266 = glt_cornerShadow((_e260 - abs(_e261.y)), _e265);
    edgeF = (_e258 + (0.5f * _e266));
    let _e270 = ai;
    let _e271 = A;
    let _e273 = size_2;
    let _e274 = glt_cornerShadow((_e270 + _e271), _e273);
    let _e276 = B;
    let _e277 = li;
    let _e281 = size_2;
    let _e282 = glt_cornerShadow((_e276 - abs(_e277.y)), _e281);
    edgeI = (_e274 + (0.5f * _e282));
    let _e291 = c_2;
    let _e297 = shadow;
    let _e299 = edgeF;
    shadeF = ((1f - (0.48000002f * (1f - _e291))) * (1f - ((0.7f * _e297) * min(_e299, 1f))));
    let _e311 = sn;
    let _e317 = shadow;
    let _e319 = edgeI;
    shadeI = ((1f - (0.48000002f * (1f - _e311))) * (1f - ((0.7f * _e317) * min(_e319, 1f))));
    let _e327 = sc;
    let _e328 = q;
    let _e331 = aa;
    wF = clamp((0.5f + ((_e327 - _e328.x) / _e331)), 0f, 1f);
    let _e338 = wF;
    let _e340 = B;
    let _e341 = tf;
    let _e343 = q;
    let _e347 = aa;
    let _e355 = af;
    let _e356 = A;
    let _e358 = d;
    let _e361 = tf;
    let _e362 = F;
    let _e364 = aa;
    covF = ((_e338 * clamp((0.5f + (((_e340 / _e341) - abs(_e343.y)) / _e347)), 0f, 1f)) * clamp((0.5f + (((_e355 + _e356) * _e358.y) / ((_e361 * _e362) * _e364))), 0f, 1f));
    let _e374 = wF;
    let _e377 = B;
    let _e378 = ti;
    let _e380 = q;
    let _e384 = aa;
    let _e392 = A;
    let _e393 = ai;
    let _e395 = d;
    let _e398 = ti;
    let _e399 = F;
    let _e401 = aa;
    covI = (((1f - _e374) * clamp((0.5f + (((_e377 / _e378) - abs(_e380.y)) / _e384)), 0f, 1f)) * clamp((0.5f + (((_e392 - _e393) * _e395.x) / ((_e398 * _e399) * _e401))), 0f, 1f));
    let _e410 = covF;
    if (_e410 > 0f) {
        let _e413 = lf;
        let _e415 = vertical_2;
        let _e416 = s_2;
        let _e417 = glt_wallColor(_e413, false, _e415, _e416);
        local_9 = _e417;
    } else {
        local_9 = vec4(0f);
    }
    let _e421 = local_9;
    colF = _e421;
    let _e423 = covI;
    if (_e423 > 0f) {
        let _e426 = li;
        let _e428 = vertical_2;
        let _e429 = s_2;
        let _e430 = glt_wallColor(_e426, true, _e428, _e429);
        local_10 = _e430;
    } else {
        local_10 = vec4(0f);
    }
    let _e434 = local_10;
    colI = _e434;
    let _e436 = colF;
    let _e438 = colF;
    let _e440 = shadeF;
    let _e441 = (_e438.xyz * _e440);
    colF.x = _e441.x;
    colF.y = _e441.y;
    colF.z = _e441.z;
    let _e448 = colI;
    let _e450 = colI;
    let _e452 = shadeI;
    let _e453 = (_e450.xyz * _e452);
    colI.x = _e453.x;
    colI.y = _e453.y;
    colI.z = _e453.z;
    let _e460 = glt_premultiply(glt_background);
    bg = _e460;
    let _e462 = covF;
    let _e463 = covI;
    cov = (_e462 + _e463);
    let _e466 = cov;
    if (_e466 < 1f) {
        {
            let _e469 = B;
            let _e470 = q;
            let _e476 = tf;
            let _e477 = ti;
            tb = min((_e469 / max(abs(_e470.y), 0.000001f)), min(_e476, _e477));
            let _e481 = cam;
            let _e482 = tb;
            let _e483 = d;
            fl = (_e481 + (_e482 * _e483));
            let _e487 = F;
            let _e488 = fl;
            let _e491 = size_2;
            let _e492 = glt_cornerShadow((_e487 - _e488.y), _e491);
            let _e493 = A;
            let _e494 = fl;
            let _e497 = size_2;
            let _e498 = glt_cornerShadow((_e493 - _e494.x), _e497);
            edgeB = (_e492 + _e498);
            let _e501 = bg;
            let _e503 = bg;
            let _e507 = shadow;
            let _e509 = edgeB;
            let _e514 = (_e503.xyz * (1f - ((0.5f * _e507) * min(_e509, 1f))));
            bg.x = _e514.x;
            bg.y = _e514.y;
            bg.z = _e514.z;
        }
    }
    let _e521 = colF;
    let _e522 = covF;
    let _e524 = colI;
    let _e525 = covI;
    let _e528 = bg;
    let _e530 = cov;
    col = (((_e521 * _e522) + (_e524 * _e525)) + (_e528 * (1f - _e530)));
    let _e535 = col;
    if (_e535.w > 0f) {
        let _e539 = col;
        let _e541 = col;
        let _e544 = (_e539.xyz / vec3(_e541.w));
        let _e545 = col;
        local_11 = vec4<f32>(_e544.x, _e544.y, _e544.z, _e545.w);
    } else {
        local_11 = vec4(0f);
    }
    let _e554 = local_11;
    return _e554;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
