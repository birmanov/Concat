// SPDX-License-Identifier: MIT
// TileConveyor from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_order: i32 = 2i;

const glt_gap: f32 = 0.26f;

const glt_shading: f32 = 0.6f;

const glt_tray: vec4<f32> = vec4<f32>(0.11f, 0.11f, 0.13f, 1f);

const glt_track: vec4<f32> = vec4<f32>(0.62f, 0.6f, 0.55f, 1f);

const glt_EDGE: f32 = 0.0016f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_cellAt(d: f32, n: f32) -> vec2<f32> {
    var d_1: f32;
    var n_1: f32;
    var p_4: vec2<f32> = vec2(0f);
    var t: f32;
    var s: f32 = 1f;
    var i: i32 = 0i;
    var rx: f32;
    var ry: f32;

    d_1 = d;
    n_1 = n;
    let _e13 = d_1;
    if (_e13 < 0f) {
        return vec2<f32>(-1f, 0f);
    }
    let _e20 = d_1;
    let _e21 = n_1;
    let _e22 = n_1;
    if (_e20 > ((_e21 * _e22) - 0.5f)) {
        let _e27 = n_1;
        return vec2<f32>(_e27, 0f);
    }
    let _e33 = d_1;
    t = _e33;
    loop {
        let _e39 = i;
        if !((_e39 < 3i)) {
            break;
        }
        {
            let _e46 = s;
            let _e47 = n_1;
            if (_e46 < _e47) {
                {
                    let _e49 = t;
                    let _e52 = floor((_e49 / 2f));
                    rx = (_e52 - (floor((_e52 / 2f)) * 2f));
                    let _e59 = t;
                    let _e65 = rx;
                    ry = abs(((_e59 - (floor((_e59 / 2f)) * 2f)) - _e65));
                    let _e69 = ry;
                    if (_e69 < 0.5f) {
                        {
                            let _e72 = rx;
                            if (_e72 > 0.5f) {
                                let _e75 = s;
                                let _e78 = p_4;
                                p_4 = (vec2((_e75 - 1f)) - _e78);
                            }
                            let _e81 = p_4;
                            p_4 = _e81.yx;
                        }
                    }
                    let _e83 = p_4;
                    let _e84 = s;
                    let _e85 = rx;
                    let _e86 = ry;
                    p_4 = (_e83 + (_e84 * vec2<f32>(_e85, _e86)));
                    let _e90 = t;
                    t = floor((_e90 / 4f));
                    let _e94 = s;
                    s = (_e94 * 2f);
                }
            }
        }
        continuing {
            let _e43 = i;
            i = (_e43 + 1i);
        }
    }
    let _e97 = p_4;
    return _e97;
}

fn glt_indexAt(c: vec2<f32>, n_2: f32) -> f32 {
    var c_1: vec2<f32>;
    var n_3: f32;
    var d_2: f32 = 0f;
    var p_5: vec2<f32>;
    var s_1: f32;
    var i_1: i32 = 0i;
    var rx_1: f32;
    var ry_1: f32;
    var local: f32;

    c_1 = c;
    n_3 = n_2;
    let _e15 = c_1;
    p_5 = _e15;
    let _e17 = n_3;
    s_1 = (_e17 / 2f);
    loop {
        let _e23 = i_1;
        if !((_e23 < 3i)) {
            break;
        }
        {
            let _e30 = s_1;
            if (_e30 >= 1f) {
                {
                    let _e33 = p_5;
                    let _e35 = s_1;
                    let _e37 = floor((_e33.x / _e35));
                    rx_1 = (_e37 - (floor((_e37 / 2f)) * 2f));
                    let _e44 = p_5;
                    let _e46 = s_1;
                    let _e48 = floor((_e44.y / _e46));
                    ry_1 = (_e48 - (floor((_e48 / 2f)) * 2f));
                    let _e55 = d_2;
                    let _e56 = s_1;
                    let _e57 = s_1;
                    let _e59 = rx_1;
                    if (_e59 > 0.5f) {
                        let _e63 = ry_1;
                        local = (3f - _e63);
                    } else {
                        let _e65 = ry_1;
                        local = _e65;
                    }
                    let _e67 = local;
                    d_2 = (_e55 + ((_e56 * _e57) * _e67));
                    let _e70 = ry_1;
                    if (_e70 < 0.5f) {
                        {
                            let _e73 = rx_1;
                            if (_e73 > 0.5f) {
                                let _e76 = n_3;
                                let _e79 = p_5;
                                p_5 = (vec2((_e76 - 1f)) - _e79);
                            }
                            let _e82 = p_5;
                            p_5 = _e82.yx;
                        }
                    }
                    let _e84 = s_1;
                    s_1 = (_e84 / 2f);
                }
            }
        }
        continuing {
            let _e27 = i_1;
            i_1 = (_e27 + 1i);
        }
    }
    let _e87 = d_2;
    return _e87;
}

fn glt_turns(a: vec2<f32>, c_2: vec2<f32>, b: vec2<f32>) -> f32 {
    var a_1: vec2<f32>;
    var c_3: vec2<f32>;
    var b_1: vec2<f32>;

    a_1 = a;
    c_3 = c_2;
    b_1 = b;
    let _e15 = a_1;
    let _e16 = c_3;
    a_1 = (_e15 - _e16);
    let _e18 = b_1;
    let _e19 = c_3;
    b_1 = (_e18 - _e19);
    let _e21 = a_1;
    let _e23 = b_1;
    let _e26 = a_1;
    let _e28 = b_1;
    return abs(((_e21.x * _e23.y) - (_e26.y * _e28.x)));
}

fn glt_sdBox(p_6: vec2<f32>, b_2: vec2<f32>, r: f32) -> f32 {
    var p_7: vec2<f32>;
    var b_3: vec2<f32>;
    var r_1: f32;
    var q: vec2<f32>;

    p_7 = p_6;
    b_3 = b_2;
    r_1 = r;
    let _e15 = p_7;
    let _e17 = b_3;
    let _e19 = r_1;
    q = ((abs(_e15) - _e17) + vec2(_e19));
    let _e23 = q;
    let _e28 = q;
    let _e30 = q;
    let _e36 = r_1;
    return ((length(max(_e23, vec2(0f))) + min(max(_e28.x, _e30.y), 0f)) - _e36);
}

fn glt_sdSegment(p_8: vec2<f32>, a_2: vec2<f32>, b_4: vec2<f32>) -> f32 {
    var p_9: vec2<f32>;
    var a_3: vec2<f32>;
    var b_5: vec2<f32>;
    var pa: vec2<f32>;
    var ba: vec2<f32>;

    p_9 = p_8;
    a_3 = a_2;
    b_5 = b_4;
    let _e15 = p_9;
    let _e16 = a_3;
    pa = (_e15 - _e16);
    let _e19 = b_5;
    let _e20 = a_3;
    ba = (_e19 - _e20);
    let _e23 = pa;
    let _e24 = ba;
    let _e25 = pa;
    let _e26 = ba;
    let _e28 = ba;
    let _e29 = ba;
    return length((_e23 - (_e24 * clamp((dot(_e25, _e26) / dot(_e28, _e29)), 0f, 1f))));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e13 = v_1;
    return (vec2(1f) - abs((vec2(1f) - abs(_e13))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var n_4: f32 = 4f;
    var N: f32;
    var asp: vec2<f32>;
    var open: f32;
    var q_1: f32;
    var D: f32;
    var K: f32;
    var f: f32;
    var g: vec2<f32>;
    var cell: vec2<f32>;
    var dc: f32;
    var px: f32;
    var hs: f32;
    var radius: f32;
    var gs: vec2<f32>;
    var tw: f32;
    var cc: vec2<f32>;
    var dl: f32;
    var col: vec4<f32>;
    var shadow: f32 = 0f;
    var acc: vec4<f32> = vec4(0f);
    var alpha: f32 = 0f;
    var i_2: i32 = 0i;
    var nc: vec2<f32>;
    var entry: bool;
    var local_1: f32;
    var k: f32;
    var j: f32;
    var c1_: vec2<f32>;
    var lc: vec2<f32>;
    var lp: vec2<f32>;
    var lim: f32;
    var local_2: f32;
    var h: f32;
    var local_3: f32;
    var hb: vec2<f32>;
    var sd: f32;
    var fade: f32;
    var cover: f32;
    var local_4: f32;
    var src: vec2<f32>;
    var suv: vec2<f32>;
    var local_5: vec4<f32>;
    var c_4: vec4<f32>;
    var rim: f32;
    var lit: f32;

    uv_1 = uv;
    let _e21 = n_4;
    let _e22 = n_4;
    N = (_e21 * _e22);
    let _e25 = glt_ratio;
    asp = vec2<f32>(_e25, 1f);
    let _e31 = glt_progress;
    let _e36 = glt_progress;
    open = (smoothstep(0f, 0.12f, _e31) * (1f - smoothstep(0.88f, 1f, _e36)));
    let _e41 = glt_progress;
    q_1 = clamp(((_e41 - 0.07f) / 0.86f), 0f, 1f);
    let _e50 = N;
    let _e51 = q_1;
    let _e52 = q_1;
    let _e53 = q_1;
    let _e57 = q_1;
    D = (_e50 * mix(_e51, ((_e52 * _e53) * (3f - (2f * _e57))), 0.7f));
    let _e65 = D;
    K = floor(_e65);
    let _e68 = D;
    let _e69 = K;
    f = (_e68 - _e69);
    let _e72 = f;
    let _e75 = f;
    f = (_e72 - ((0.5f * sin((6.2831855f * _e75))) / 6.2831855f));
    let _e82 = uv_1;
    let _e83 = n_4;
    g = (_e82 * _e83);
    let _e86 = g;
    let _e89 = n_4;
    cell = clamp(floor(_e86), vec2(0f), vec2((_e89 - 1f)));
    let _e96 = cell;
    let _e97 = n_4;
    let _e98 = glt_indexAt(_e96, _e97);
    dc = _e98;
    let _e100 = n_4;
    px = (glt_EDGE * _e100);
    let _e110 = open;
    hs = (0.5f - (0.13f * _e110));
    let _e115 = open;
    radius = (0.1f * _e115);
    let _e118 = g;
    let _e119 = asp;
    gs = (_e118 * _e119);
    let _e123 = glt_ratio;
    tw = (0.1f * min(_e123, 1f));
    let _e128 = cell;
    let _e132 = asp;
    cc = ((_e128 + vec2(0.5f)) * _e132);
    let _e135 = gs;
    let _e136 = cc;
    let _e137 = dc;
    let _e140 = n_4;
    let _e141 = glt_cellAt((_e137 - 1f), _e140);
    let _e145 = asp;
    let _e147 = glt_sdSegment(_e135, _e136, ((_e141 + vec2(0.5f)) * _e145));
    let _e148 = gs;
    let _e149 = cc;
    let _e150 = dc;
    let _e153 = n_4;
    let _e154 = glt_cellAt((_e150 + 1f), _e153);
    let _e158 = asp;
    let _e160 = glt_sdSegment(_e148, _e149, ((_e154 + vec2(0.5f)) * _e158));
    dl = min(_e147, _e160);
    let _e164 = tw;
    let _e165 = px;
    let _e167 = tw;
    let _e168 = px;
    let _e170 = dl;
    let _e177 = tw;
    let _e179 = dl;
    col = mix(glt_tray, glt_track, vec4(((1f - smoothstep((_e164 - _e165), (_e167 + _e168), _e170)) * (0.65f + (0.35f * smoothstep(0f, (0.35f * _e177), _e179))))));
    loop {
        let _e196 = i_2;
        if !((_e196 < 9i)) {
            break;
        }
        {
            let _e203 = cell;
            let _e204 = i_2;
            let _e205 = f32(_e204);
            let _e211 = i_2;
            nc = ((_e203 + vec2<f32>((_e205 - (floor((_e205 / 3f)) * 3f)), floor((f32(_e211) / 3f)))) - vec2(1f));
            let _e222 = nc;
            let _e227 = nc;
            entry = ((_e222.x == -1f) && (_e227.y == 0f));
            let _e233 = entry;
            let _e235 = nc;
            let _e237 = nc;
            let _e242 = nc;
            let _e244 = nc;
            let _e247 = n_4;
            if (!(_e233) && ((min(_e235.x, _e237.y) < 0f) || (max(_e242.x, _e244.y) > (_e247 - 1f)))) {
                continue;
            }
            let _e253 = entry;
            if _e253 {
                local_1 = -1f;
            } else {
                let _e256 = nc;
                let _e257 = n_4;
                let _e258 = glt_indexAt(_e256, _e257);
                local_1 = _e258;
            }
            let _e260 = local_1;
            k = _e260;
            let _e262 = k;
            let _e263 = K;
            j = (_e262 - _e263);
            let _e266 = j;
            let _e267 = N;
            if (_e266 < -(_e267)) {
                continue;
            }
            let _e270 = k;
            let _e273 = n_4;
            let _e274 = glt_cellAt((_e270 + 1f), _e273);
            c1_ = _e274;
            let _e276 = g;
            let _e280 = nc;
            let _e281 = c1_;
            let _e282 = f;
            lc = ((_e276 - vec2(0.5f)) - mix(_e280, _e281, vec2(_e282)));
            let _e287 = lc;
            let _e288 = asp;
            lp = (_e287 * _e288);
            let _e294 = f;
            let _e297 = f;
            let _e308 = open;
            lim = mix(0.5f, (0.25f + (0.5f * (sqrt((((_e294 - 0.5f) * (_e297 - 0.5f)) + 0.0025f)) - 0.05f))), _e308);
            let _e311 = k;
            let _e314 = n_4;
            let _e315 = glt_cellAt((_e311 - 1f), _e314);
            let _e316 = nc;
            let _e317 = c1_;
            let _e318 = glt_turns(_e315, _e316, _e317);
            let _e319 = nc;
            let _e320 = c1_;
            let _e321 = k;
            let _e324 = n_4;
            let _e325 = glt_cellAt((_e321 + 2f), _e324);
            let _e326 = glt_turns(_e319, _e320, _e325);
            if (max(_e318, _e326) > 0.5f) {
                let _e330 = hs;
                let _e331 = lim;
                local_2 = min(_e330, _e331);
            } else {
                let _e333 = hs;
                local_2 = _e333;
            }
            let _e335 = local_2;
            h = _e335;
            let _e337 = h;
            let _e338 = asp;
            let _e341 = px;
            let _e344 = open;
            let _e347 = k;
            let _e350 = k;
            let _e351 = N;
            if ((_e347 >= 0f) && (_e350 < _e351)) {
                local_3 = 1f;
            } else {
                local_3 = -1f;
            }
            let _e358 = local_3;
            hb = ((_e337 * _e338) + vec2((((3f * _e341) * (1f - _e344)) * _e358)));
            let _e363 = lp;
            let _e364 = hb;
            let _e365 = radius;
            let _e366 = h;
            let _e368 = glt_sdBox(_e363, _e364, (_e365 * _e366));
            sd = _e368;
            let _e373 = lc;
            let _e376 = lc;
            fade = (1f - smoothstep(0.4f, 0.5f, max(abs(_e373.x), abs(_e376.y))));
            let _e383 = shadow;
            let _e384 = open;
            let _e385 = fade;
            let _e391 = lp;
            let _e397 = hb;
            let _e398 = radius;
            let _e399 = h;
            let _e401 = glt_sdBox((_e391 - vec2<f32>(0.04f, -0.06f)), _e397, (_e398 * _e399));
            shadow = max(_e383, ((_e384 * _e385) * (1f - smoothstep(-0.04f, 0.12f, _e401))));
            let _e407 = px;
            let _e409 = px;
            let _e410 = sd;
            cover = (1f - smoothstep(-(_e407), _e409, _e410));
            let _e414 = cover;
            if (_e414 <= 0f) {
                continue;
            }
            let _e417 = j;
            if (_e417 >= 0f) {
                let _e420 = j;
                local_4 = _e420;
            } else {
                let _e421 = j;
                let _e422 = N;
                local_4 = (_e421 + _e422);
            }
            let _e425 = local_4;
            let _e426 = n_4;
            let _e427 = glt_cellAt(_e425, _e426);
            src = _e427;
            let _e429 = src;
            let _e434 = lp;
            let _e436 = h;
            let _e437 = asp;
            let _e441 = n_4;
            let _e444 = glt_mirror((((_e429 + vec2(0.5f)) + ((0.5f * _e434) / (_e436 * _e437))) / vec2(_e441)));
            suv = _e444;
            let _e446 = j;
            if (_e446 >= 0f) {
                let _e449 = suv;
                let _e450 = glt_getFromColor(_e449);
                local_5 = _e450;
            } else {
                let _e451 = suv;
                let _e452 = glt_getToColor(_e451);
                local_5 = _e452;
            }
            let _e454 = local_5;
            c_4 = _e454;
            let _e459 = sd;
            rim = (1f - smoothstep(0f, 0.05f, -(_e459)));
            let _e464 = lp;
            let _e465 = hb;
            lit = dot(normalize(((_e464 / _e465) + vec2(0.00001f))), vec2<f32>(-0.7071f, 0.7071f));
            let _e477 = c_4;
            let _e479 = c_4;
            let _e482 = open;
            let _e484 = rim;
            let _e487 = lit;
            let _e491 = rim;
            let _e497 = (_e479.xyz * (1f + ((glt_shading * _e482) * (((_e484 * 0.35f) * _e487) - (0.08f * (1f - _e491))))));
            c_4.x = _e497.x;
            c_4.y = _e497.y;
            c_4.z = _e497.z;
            let _e504 = acc;
            let _e505 = c_4;
            let _e506 = cover;
            acc = mix(_e504, _e505, vec4(_e506));
            let _e509 = alpha;
            let _e511 = cover;
            alpha = mix(_e509, 1f, _e511);
        }
        continuing {
            let _e200 = i_2;
            i_2 = (_e200 + 1i);
        }
    }
    let _e513 = col;
    let _e515 = col;
    let _e521 = shadow;
    let _e524 = (_e515.xyz * (1f - (0.36f * _e521)));
    col.x = _e524.x;
    col.y = _e524.y;
    col.z = _e524.z;
    let _e531 = col;
    let _e532 = acc;
    let _e533 = alpha;
    let _e538 = alpha;
    return mix(_e531, (_e532 / vec4(max(_e533, 0.0001f))), vec4(_e538));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
