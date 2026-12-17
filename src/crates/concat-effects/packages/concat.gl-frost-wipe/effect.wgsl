// SPDX-License-Identifier: MIT
// FrostWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_spread: f32 = 0.5f;

const glt_scale: f32 = 5f;

const glt_blur: f32 = 0.5f;

const glt_color: vec4<f32> = vec4<f32>(0.86f, 0.93f, 1f, 1f);

const glt_TAPS: i32 = 12i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash12_(v: vec2<f32>) -> f32 {
    var v_1: vec2<f32>;
    var v3_: vec3<f32>;

    v_1 = v;
    let _e10 = v_1;
    v3_ = fract((vec3<f32>(_e10.xyx) * 0.1031f));
    let _e17 = v3_;
    let _e18 = v3_;
    let _e19 = v3_;
    v3_ = (_e17 + vec3(dot(_e18, (_e19.yzx + vec3(33.33f)))));
    let _e27 = v3_;
    let _e29 = v3_;
    let _e32 = v3_;
    return fract(((_e27.x + _e29.y) * _e32.z));
}

fn glt_vnoise(v_2: vec2<f32>) -> f32 {
    var v_3: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    v_3 = v_2;
    let _e10 = v_3;
    i = floor(_e10);
    let _e13 = v_3;
    f = fract(_e13);
    let _e16 = f;
    let _e17 = f;
    let _e21 = f;
    f = ((_e16 * _e17) * (vec2(3f) - (2f * _e21)));
    let _e26 = i;
    let _e27 = glt_hash12_(_e26);
    let _e28 = i;
    let _e33 = glt_hash12_((_e28 + vec2<f32>(1f, 0f)));
    let _e34 = f;
    let _e37 = i;
    let _e42 = glt_hash12_((_e37 + vec2<f32>(0f, 1f)));
    let _e43 = i;
    let _e48 = glt_hash12_((_e43 + vec2<f32>(1f, 1f)));
    let _e49 = f;
    let _e52 = f;
    return mix(mix(_e27, _e33, _e34.x), mix(_e42, _e48, _e49.x), _e52.y);
}

fn glt_ridged(v_4: vec2<f32>) -> f32 {
    var v_5: vec2<f32>;
    var sum: f32 = 0f;
    var amp: f32 = 0.5f;
    var i_1: i32 = 0i;
    var n: f32;

    v_5 = v_4;
    loop {
        let _e16 = i_1;
        if !((_e16 < 4i)) {
            break;
        }
        {
            let _e25 = v_5;
            let _e26 = glt_vnoise(_e25);
            n = (1f - abs(((2f * _e26) - 1f)));
            let _e33 = sum;
            let _e34 = amp;
            let _e35 = n;
            let _e37 = n;
            sum = (_e33 + ((_e34 * _e35) * _e37));
            let _e48 = v_5;
            v_5 = ((mat2x2<f32>(vec2<f32>(1.6f, 1.2f), vec2<f32>(-1.2f, 1.6f)) * _e48) + vec2(4.7f));
            let _e53 = amp;
            amp = (_e53 * 0.5f);
        }
        continuing {
            let _e20 = i_1;
            i_1 = (_e20 + 1i);
        }
    }
    let _e56 = sum;
    return (_e56 / 0.9375f);
}

fn glt_grains(v_6: vec2<f32>) -> vec4<f32> {
    var v_7: vec2<f32>;
    var i_2: vec2<f32>;
    var f_1: vec2<f32>;
    var d1_: f32 = 8f;
    var d2_: f32 = 8f;
    var seed: vec3<f32> = vec3(0f);
    var y: i32 = -1i;
    var x: i32;
    var c: vec2<f32>;
    var o: vec2<f32>;
    var d: f32;

    v_7 = v_6;
    let _e10 = v_7;
    i_2 = floor(_e10);
    let _e13 = v_7;
    f_1 = fract(_e13);
    loop {
        let _e26 = y;
        if !((_e26 <= 1i)) {
            break;
        }
        {
            x = -1i;
            loop {
                let _e36 = x;
                if !((_e36 <= 1i)) {
                    break;
                }
                {
                    let _e43 = x;
                    let _e45 = y;
                    c = vec2<f32>(f32(_e43), f32(_e45));
                    let _e49 = c;
                    let _e50 = i_2;
                    let _e51 = c;
                    let _e53 = glt_hash12_((_e50 + _e51));
                    let _e54 = i_2;
                    let _e55 = c;
                    let _e60 = glt_hash12_(((_e54 + _e55) + vec2(17.3f)));
                    let _e63 = f_1;
                    o = ((_e49 + vec2<f32>(_e53, _e60)) - _e63);
                    let _e66 = o;
                    let _e67 = o;
                    d = dot(_e66, _e67);
                    let _e70 = d;
                    let _e71 = d1_;
                    if (_e70 < _e71) {
                        {
                            let _e73 = d1_;
                            d2_ = _e73;
                            let _e74 = d;
                            d1_ = _e74;
                            let _e75 = i_2;
                            let _e76 = c;
                            let _e81 = glt_hash12_(((_e75 + _e76) + vec2(41.9f)));
                            let _e82 = o;
                            let _e83 = -(_e82);
                            seed = vec3<f32>(_e81, _e83.x, _e83.y);
                        }
                    } else {
                        let _e87 = d;
                        let _e88 = d2_;
                        if (_e87 < _e88) {
                            {
                                let _e90 = d;
                                d2_ = _e90;
                            }
                        }
                    }
                }
                continuing {
                    let _e40 = x;
                    x = (_e40 + 1i);
                }
            }
        }
        continuing {
            let _e30 = y;
            y = (_e30 + 1i);
        }
    }
    let _e91 = d2_;
    let _e93 = d1_;
    let _e96 = seed;
    return vec4<f32>((sqrt(_e91) - sqrt(_e93)), _e96.x, _e96.y, _e96.z);
}

fn glt_mirror(v_8: vec2<f32>) -> vec2<f32> {
    var v_9: vec2<f32>;

    v_9 = v_8;
    let _e12 = v_9;
    let _e14 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e12 - (floor((_e12 / _e14)) * _e14)))));
}

fn glt_image(uv: vec2<f32>, m: f32) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var m_1: f32;

    uv_1 = uv;
    m_1 = m;
    let _e12 = m_1;
    if (_e12 <= 0f) {
        let _e15 = uv_1;
        let _e16 = glt_getFromColor(_e15);
        return _e16;
    }
    let _e17 = m_1;
    if (_e17 >= 1f) {
        let _e20 = uv_1;
        let _e21 = glt_getToColor(_e20);
        return _e21;
    }
    let _e22 = uv_1;
    let _e23 = glt_getFromColor(_e22);
    let _e24 = uv_1;
    let _e25 = glt_getToColor(_e24);
    let _e26 = m_1;
    return mix(_e23, _e25, vec4(_e26));
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var p_4: f32;
    var h: f32;
    var a: f32;
    var m_2: f32;
    var q: vec2<f32>;
    var dEdge: vec2<f32>;
    var depth: f32;
    var reach: f32 = 0.5f;
    var front: f32;
    var gv: vec2<f32>;
    var gr: vec4<f32>;
    var u: f32;
    var dir: vec2<f32>;
    var t: f32;
    var needle: f32;
    var nh: f32;
    var len: f32;
    var r: f32;
    var rf: f32;
    var grow: f32;
    var field: f32;
    var inside: f32;
    var f_2: f32;
    var haze: f32;
    var frost: f32;
    var thick: f32;
    var full: f32;
    var radius: f32;
    var rot: f32;
    var rgb: vec3<f32> = vec3(0f);
    var alpha: f32 = 0f;
    var i_3: i32 = 0i;
    var k: f32;
    var th: f32;
    var off: vec2<f32>;
    var c_1: vec4<f32>;
    var local: vec3<f32>;
    var stem: f32;
    var needles: f32;
    var glint: f32;
    var veins: f32;
    var rim: f32;
    var ice: vec3<f32>;
    var cover: f32;
    var under: vec4<f32>;
    var res: vec4<f32>;
    var sq: vec2<f32>;
    var cell: vec2<f32>;
    var d_1: vec2<f32>;
    var star: f32;
    var tw: f32;
    var sparkle: f32;
    var light: f32;

    uv_3 = uv_2;
    let _e10 = glt_progress;
    p_4 = _e10;
    let _e14 = p_4;
    h = (1f - abs(((2f * _e14) - 1f)));
    let _e21 = h;
    a = clamp((_e21 / 0.85f), 0f, 1f);
    let _e28 = a;
    let _e31 = a;
    a = (_e28 * (1.6f - (0.6f * _e31)));
    let _e37 = p_4;
    m_2 = smoothstep(0.47f, 0.53f, _e37);
    let _e40 = a;
    if (_e40 <= 0f) {
        let _e43 = uv_3;
        let _e44 = m_2;
        let _e45 = glt_image(_e43, _e44);
        return _e45;
    }
    let _e46 = uv_3;
    let _e47 = glt_ratio;
    q = (_e46 * vec2<f32>(_e47, 1f));
    let _e52 = uv_3;
    let _e54 = uv_3;
    let _e58 = glt_ratio;
    dEdge = (min(_e52, (vec2(1f) - _e54)) * vec2<f32>(_e58, 1f));
    let _e63 = dEdge;
    let _e65 = dEdge;
    let _e69 = glt_ratio;
    depth = (min(_e63.x, _e65.y) / (0.5f * min(_e69, 1f)));
    let _e77 = depth;
    let _e80 = depth;
    depth = (1f - ((1f - _e77) * (1f - _e80)));
    let _e96 = reach;
    let _e100 = a;
    front = mix(-0.1f, ((1f + _e96) + 0.2f), _e100);
    let _e103 = depth;
    let _e104 = front;
    if (_e103 > (_e104 + 0.08f)) {
        let _e108 = uv_3;
        let _e109 = m_2;
        let _e110 = glt_image(_e108, _e109);
        return _e110;
    }
    let _e111 = q;
    gv = (_e111 * glt_scale);
    let _e114 = gv;
    let _e116 = gv;
    let _e119 = glt_vnoise((_e116 * 1.7f));
    let _e120 = gv;
    let _e126 = glt_vnoise(((_e120 * 1.7f) + vec2(23.1f)));
    let _e130 = glt_grains((_e114 + (0.35f * vec2<f32>(_e119, _e126))));
    gr = _e130;
    let _e133 = gr;
    u = ((2f * _e133.y) - 1f);
    let _e140 = u;
    let _e141 = u;
    let _e145 = u;
    let _e149 = u;
    let _e150 = u;
    dir = (vec2<f32>((1f - (_e140 * _e141)), (2f * _e145)) / vec2((1f + (_e149 * _e150))));
    let _e156 = gr;
    let _e158 = dir;
    t = (dot(_e156.zw, _e158) * 7f);
    let _e165 = t;
    needle = (1f - abs(((2f * fract(_e165)) - 1f)));
    let _e173 = gr;
    let _e176 = t;
    nh = fract((_e173.y + (0.618034f * floor(_e176))));
    let _e184 = nh;
    len = mix(0.15f, 0.6f, _e184);
    let _e187 = gv;
    let _e190 = glt_ridged((_e187 * 1.3f));
    r = _e190;
    let _e192 = gv;
    let _e198 = glt_ridged(((_e192 * 4f) + vec2(11f)));
    rf = _e198;
    let _e200 = gr;
    let _e204 = gr;
    let _e206 = len;
    let _e211 = needle;
    let _e217 = nh;
    grow = min((_e200.x * 3.5f), ((((_e204.x / _e206) * 0.5f) + ((1f - _e211) * 1.2f)) + (0.2f * fract((_e217 * 13.7f)))));
    let _e225 = depth;
    let _e226 = reach;
    let _e228 = grow;
    let _e234 = r;
    let _e242 = rf;
    field = ((_e225 + (_e226 * ((0.8f * min(_e228, 1f)) + (0.2f * (1f - _e234))))) + (0.1f * (1f - _e242)));
    let _e247 = front;
    let _e248 = field;
    inside = (_e247 - _e248);
    let _e253 = inside;
    f_2 = smoothstep(0f, 0.03f, _e253);
    let _e259 = rf;
    let _e265 = inside;
    haze = ((0.4f * smoothstep(0.9f, 1f, _e259)) * smoothstep(-0.08f, 0f, _e265));
    let _e269 = f_2;
    let _e270 = haze;
    frost = max(_e269, _e270);
    let _e273 = frost;
    if (_e273 <= 0f) {
        let _e276 = uv_3;
        let _e277 = m_2;
        let _e278 = glt_image(_e276, _e277);
        return _e278;
    }
    let _e281 = inside;
    thick = smoothstep(0f, 0.5f, _e281);
    let _e286 = h;
    full = smoothstep(0.75f, 0.95f, _e286);
    let _e294 = frost;
    let _e298 = thick;
    radius = ((0.019f * _e294) * (0.5f + (0.5f * _e298)));
    let _e304 = q;
    let _e308 = glt_hash12_(floor((_e304 * 90f)));
    rot = (6.2831855f * _e308);
    loop {
        let _e318 = i_3;
        if !((_e318 < glt_TAPS)) {
            break;
        }
        {
            let _e324 = i_3;
            k = ((f32(_e324) + 0.5f) / 12f);
            let _e332 = rot;
            let _e333 = i_3;
            th = (_e332 + (f32(_e333) * 2.3999631f));
            let _e339 = k;
            let _e341 = th;
            let _e343 = th;
            let _e347 = radius;
            off = ((sqrt(_e339) * vec2<f32>(cos(_e341), sin(_e343))) * _e347);
            let _e350 = uv_3;
            let _e351 = off;
            let _e352 = glt_ratio;
            let _e357 = glt_mirror((_e350 + (_e351 / vec2<f32>(_e352, 1f))));
            let _e358 = m_2;
            let _e359 = glt_image(_e357, _e358);
            c_1 = _e359;
            let _e361 = rgb;
            let _e362 = c_1;
            let _e364 = c_1;
            rgb = (_e361 + (_e362.xyz * _e364.w));
            let _e368 = alpha;
            let _e369 = c_1;
            alpha = (_e368 + _e369.w);
        }
        continuing {
            let _e321 = i_3;
            i_3 = (_e321 + 1i);
        }
    }
    let _e372 = alpha;
    alpha = (_e372 / 12f);
    let _e376 = alpha;
    if (_e376 > 0f) {
        let _e379 = rgb;
        let _e380 = alpha;
        local = (_e379 / vec3((_e380 * 12f)));
    } else {
        local = vec3(0f);
    }
    let _e389 = local;
    rgb = _e389;
    let _e393 = gr;
    stem = (1f - smoothstep(0f, 0.03f, _e393.x));
    let _e400 = needle;
    let _e404 = len;
    let _e405 = gr;
    needles = (smoothstep(0.7f, 1f, _e400) * (1f - smoothstep(0f, _e404, _e405.x)));
    let _e413 = rf;
    glint = (0.4f + (0.6f * _e413));
    let _e417 = glint;
    let _e419 = stem;
    let _e422 = needles;
    let _e429 = r;
    veins = clamp(((_e417 * max((0.35f * _e419), (0.55f * _e422))) + (0.3f * smoothstep(0.6f, 0.95f, _e429))), 0f, 1f);
    let _e439 = inside;
    let _e444 = inside;
    rim = (smoothstep(0f, 0.02f, _e439) * (1f - smoothstep(0.02f, 0.07f, _e444)));
    let _e457 = veins;
    ice = clamp((vec3<f32>(0.86f, 0.93f, 1f) * (0.82f + (0.25f * _e457))), vec3(0f), vec3(1f));
    let _e467 = frost;
    let _e470 = thick;
    let _e474 = veins;
    cover = (_e467 * ((0.35f + (0.3f * _e470)) + (0.25f * _e474)));
    let _e479 = cover;
    let _e480 = frost;
    let _e481 = full;
    cover = clamp(mix(_e479, _e480, _e481), 0f, 1f);
    let _e486 = rgb;
    let _e496 = frost;
    let _e500 = (_e486 * mix(vec3(1f), vec3<f32>(0.86f, 0.93f, 1f), vec3((0.5f * _e496))));
    let _e501 = alpha;
    under = vec4<f32>(_e500.x, _e500.y, _e500.z, _e501);
    let _e507 = under;
    let _e508 = ice;
    let _e518 = cover;
    res = mix(_e507, vec4<f32>(_e508.x, _e508.y, _e508.z, 1f), vec4(_e518));
    let _e522 = q;
    sq = (_e522 * 36f);
    let _e526 = sq;
    cell = floor(_e526);
    let _e529 = sq;
    let _e530 = cell;
    let _e536 = cell;
    let _e540 = glt_hash12_((_e536 + vec2(1.3f)));
    let _e541 = cell;
    let _e545 = glt_hash12_((_e541 + vec2(5.9f)));
    d_1 = abs((((_e529 - _e530) - vec2(0.25f)) - (0.5f * vec2<f32>(_e540, _e545))));
    let _e554 = d_1;
    let _e562 = d_1;
    let _e564 = d_1;
    let _e570 = d_1;
    let _e572 = d_1;
    star = (max(0f, (1f - (9f * length(_e554)))) + max(0f, ((1f - (4f * (_e562.x + _e564.y))) - (30f * min(_e570.x, _e572.y)))));
    let _e583 = cell;
    let _e587 = glt_hash12_((_e583 + vec2(9.1f)));
    let _e589 = p_4;
    tw = (0.5f + (0.5f * sin((6.2831855f * (_e587 + (2f * _e589))))));
    let _e598 = cell;
    let _e602 = glt_hash12_((_e598 + vec2(3.7f)));
    let _e604 = star;
    let _e608 = tw;
    let _e610 = f_2;
    let _e614 = veins;
    sparkle = ((((step(0.82f, _e602) * min(_e604, 1f)) * _e608) * _e610) * (0.4f + (0.6f * _e614)));
    let _e620 = rim;
    let _e623 = sparkle;
    light = clamp(((0.4f * _e620) + (0.8f * _e623)), 0f, 1f);
    let _e630 = res;
    let _e641 = mix(vec3<f32>(0.86f, 0.93f, 1f), vec3(1f), vec3(0.6f));
    let _e651 = light;
    res = mix(_e630, vec4<f32>(_e641.x, _e641.y, _e641.z, 1f), vec4(_e651));
    let _e654 = res;
    return clamp(_e654, vec4(0f), vec4(1f));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
