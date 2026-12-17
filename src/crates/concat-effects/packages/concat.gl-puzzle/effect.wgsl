// SPDX-License-Identifier: MIT
// Puzzle from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_pieces: f32 = 5f;

const glt_shadow: f32 = 0.6f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(c: vec2<f32>) -> f32 {
    var c_1: vec2<f32>;
    var p_4: vec2<f32>;

    c_1 = c;
    let _e7 = c_1;
    p_4 = fract((_e7 * vec2<f32>(0.1031f, 0.103f)));
    let _e14 = p_4;
    let _e15 = p_4;
    let _e16 = p_4;
    p_4 = (_e14 + vec2(dot(_e15, (_e16.yx + vec2(33.33f)))));
    let _e24 = p_4;
    let _e26 = p_4;
    let _e29 = p_4;
    return fract(((_e24.x + _e26.y) * _e29.x));
}

fn glt_boxDist(p_5: vec2<f32>, halfSize: vec2<f32>) -> f32 {
    var p_6: vec2<f32>;
    var halfSize_1: vec2<f32>;
    var q: vec2<f32>;

    p_6 = p_5;
    halfSize_1 = halfSize;
    let _e9 = p_6;
    let _e11 = halfSize_1;
    q = (abs(_e9) - _e11);
    let _e14 = q;
    let _e19 = q;
    let _e21 = q;
    return (length(max(_e14, vec2(0f))) + min(max(_e19.x, _e21.y), 0f));
}

fn glt_pieceDist(p_7: vec2<f32>, c_2: vec2<f32>, grid: vec2<f32>, aspect: f32) -> f32 {
    var p_8: vec2<f32>;
    var c_3: vec2<f32>;
    var grid_1: vec2<f32>;
    var aspect_1: f32;
    var halfSize_2: vec2<f32>;
    var d: f32;
    var tabs: f32 = 1000f;
    var e: i32 = 0i;
    var local: vec2<f32>;
    var local_1: vec2<f32>;
    var local_2: vec2<f32>;
    var dir: vec2<f32>;
    var key: vec2<f32>;
    var next: vec2<f32>;
    var local_3: vec2<f32>;
    var h: f32;
    var tab: bool;
    var local_4: f32;
    var out1_: vec2<f32>;
    var along: vec2<f32>;
    var edge: vec2<f32>;
    var k: f32;

    p_8 = p_7;
    c_3 = c_2;
    grid_1 = grid;
    aspect_1 = aspect;
    let _e14 = aspect_1;
    halfSize_2 = vec2<f32>((0.5f * _e14), 0.5f);
    let _e19 = p_8;
    let _e20 = halfSize_2;
    let _e21 = glt_boxDist(_e19, _e20);
    d = _e21;
    loop {
        let _e27 = e;
        if !((_e27 < 4i)) {
            break;
        }
        {
            let _e34 = e;
            if (_e34 == 0i) {
                local_2 = vec2<f32>(1f, 0f);
            } else {
                let _e40 = e;
                if (_e40 == 1i) {
                    local_1 = vec2<f32>(-1f, 0f);
                } else {
                    let _e47 = e;
                    if (_e47 == 2i) {
                        local = vec2<f32>(0f, 1f);
                    } else {
                        local = vec2<f32>(0f, -1f);
                    }
                    let _e58 = local;
                    local_1 = _e58;
                }
                let _e60 = local_1;
                local_2 = _e60;
            }
            let _e62 = local_2;
            dir = _e62;
            let _e64 = c_3;
            let _e65 = dir;
            key = (_e64 + min(_e65, vec2(0f)));
            let _e71 = c_3;
            let _e72 = dir;
            next = (_e71 + _e72);
            let _e75 = next;
            let _e79 = next;
            let _e84 = next;
            let _e86 = grid_1;
            let _e90 = next;
            let _e92 = grid_1;
            if ((((_e75.x >= 0f) && (_e79.y >= 0f)) && (_e84.x < _e86.x)) && (_e90.y < _e92.y)) {
                {
                    let _e96 = key;
                    let _e97 = e;
                    if (_e97 < 2i) {
                        local_3 = vec2(0f);
                    } else {
                        local_3 = vec2<f32>(71f, 37f);
                    }
                    let _e106 = local_3;
                    let _e108 = glt_hash((_e96 + _e106));
                    h = _e108;
                    let _e110 = h;
                    let _e113 = dir;
                    let _e115 = dir;
                    tab = ((_e110 < 0.5f) == ((_e113.x + _e115.y) > 0f));
                    let _e122 = dir;
                    let _e123 = tab;
                    if _e123 {
                        local_4 = 1f;
                    } else {
                        local_4 = -1f;
                    }
                    let _e128 = local_4;
                    out1_ = (_e122 * _e128);
                    let _e131 = dir;
                    let _e134 = dir;
                    along = vec2<f32>(abs(_e131.y), abs(_e134.x));
                    let _e139 = dir;
                    let _e140 = halfSize_2;
                    let _e142 = along;
                    let _e143 = h;
                    edge = ((_e139 * _e140) + ((_e142 * (fract((_e143 * 2f)) - 0.5f)) * 0.16f));
                    let _e154 = p_8;
                    let _e155 = edge;
                    let _e157 = out1_;
                    let _e164 = p_8;
                    let _e165 = edge;
                    let _e167 = out1_;
                    let _e171 = dir;
                    let _e175 = along;
                    let _e179 = glt_boxDist(((_e164 - _e165) - (_e167 * 0.06f)), ((abs(_e171) * 0.08f) + (_e175 * 0.085f)));
                    k = min((length(((_e154 - _e155) - (_e157 * 0.15f))) - 0.125f), _e179);
                    let _e182 = tab;
                    if _e182 {
                        let _e183 = tabs;
                        let _e184 = k;
                        tabs = min(_e183, _e184);
                    } else {
                        let _e186 = d;
                        let _e187 = k;
                        d = max(_e186, -(_e187));
                    }
                }
            }
        }
        continuing {
            let _e31 = e;
            e = (_e31 + 1i);
        }
    }
    let _e190 = d;
    let _e191 = tabs;
    return min(_e190, _e191);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var local_5: f32;
    var rows: f32;
    var local_6: f32;
    var cols: f32;
    var grid_2: vec2<f32>;
    var aspect_2: f32;
    var g: vec2<f32>;
    var cell: vec2<f32>;
    var aa: f32 = 0.01f;
    var boardSum: f32 = 0f;
    var allSum: f32 = 0f;
    var prio1_: f32 = -1f;
    var prio2_: f32 = -1f;
    var cov1_: f32 = 0f;
    var cov2_: f32 = 0f;
    var shade1_: f32 = 1f;
    var shade2_: f32 = 1f;
    var uv1_: vec2<f32>;
    var uv2_: vec2<f32>;
    var shadowAll: f32 = 0f;
    var seam: f32 = 1f;
    var i: i32 = 0i;
    var c_4: vec2<f32>;
    var center: vec2<f32>;
    var local_7: vec2<f32>;
    var h_1: f32;
    var diag: f32;
    var delay: f32;
    var t: f32;
    var d0_: f32;
    var w: f32;
    var lift: f32;
    var fall: f32;
    var s: f32;
    var a: f32;
    var off: vec2<f32>;
    var rot: mat2x2<f32>;
    var pl: vec2<f32>;
    var dp: f32;
    var cov: f32;
    var shade: f32;
    var puv: vec2<f32>;
    var sl: vec2<f32>;
    var sh: f32;
    var prio: f32;
    var base: vec4<f32>;
    var p2_: vec4<f32>;
    var p1_: vec4<f32>;

    uv_1 = uv;
    let _e7 = glt_ratio;
    if (_e7 < 1f) {
        let _e10 = glt_ratio;
        local_5 = floor(((glt_pieces / _e10) + 0.5f));
    } else {
        local_5 = glt_pieces;
    }
    let _e16 = local_5;
    rows = _e16;
    let _e18 = glt_ratio;
    if (_e18 < 1f) {
        local_6 = glt_pieces;
    } else {
        let _e21 = glt_ratio;
        local_6 = floor(((glt_pieces * _e21) + 0.5f));
    }
    let _e27 = local_6;
    cols = _e27;
    let _e29 = cols;
    let _e30 = rows;
    grid_2 = vec2<f32>(_e29, _e30);
    let _e33 = glt_ratio;
    let _e34 = rows;
    let _e36 = cols;
    aspect_2 = ((_e33 * _e34) / _e36);
    let _e39 = uv_1;
    let _e40 = grid_2;
    g = (_e39 * _e40);
    let _e43 = g;
    cell = floor(_e43);
    let _e66 = uv_1;
    uv1_ = _e66;
    let _e68 = uv_1;
    uv2_ = _e68;
    loop {
        let _e76 = i;
        if !((_e76 < 9i)) {
            break;
        }
        {
            let _e83 = cell;
            let _e84 = i;
            let _e85 = f32(_e84);
            let _e91 = i;
            c_4 = ((_e83 + vec2<f32>((_e85 - (floor((_e85 / 3f)) * 3f)), floor((f32(_e91) / 3f)))) - vec2(1f));
            let _e102 = c_4;
            let _e106 = c_4;
            let _e111 = c_4;
            let _e113 = cols;
            let _e116 = c_4;
            let _e118 = rows;
            if ((((_e102.x < 0f) || (_e106.y < 0f)) || (_e111.x >= _e113)) || (_e116.y >= _e118)) {
                continue;
            }
            let _e121 = c_4;
            center = (_e121 + vec2(0.5f));
            let _e126 = g;
            let _e127 = center;
            let _e129 = aspect_2;
            local_7 = ((_e126 - _e127) * vec2<f32>(_e129, 1f));
            let _e134 = c_4;
            let _e139 = glt_hash((_e134 + vec2<f32>(13f, 7f)));
            h_1 = _e139;
            let _e141 = c_4;
            let _e143 = cols;
            let _e149 = rows;
            let _e152 = c_4;
            let _e155 = rows;
            diag = (((_e141.x / max((_e143 - 1f), 1f)) + (((_e149 - 1f) - _e152.y) / max((_e155 - 1f), 1f))) * 0.5f);
            let _e165 = diag;
            let _e167 = h_1;
            let _e171 = diag;
            let _e174 = diag;
            delay = ((_e165 + (((1.2f * (_e167 - 0.5f)) * _e171) * (1f - _e174))) * 0.6f);
            let _e181 = glt_progress;
            let _e182 = delay;
            t = clamp(((_e181 - _e182) / 0.4f), 0f, 1f);
            let _e190 = local_7;
            let _e191 = c_4;
            let _e192 = grid_2;
            let _e193 = aspect_2;
            let _e194 = glt_pieceDist(_e190, _e191, _e192, _e193);
            d0_ = _e194;
            let _e197 = aa;
            let _e199 = aa;
            let _e200 = d0_;
            w = (1f - smoothstep(-(_e197), _e199, _e200));
            let _e204 = allSum;
            let _e205 = w;
            allSum = (_e204 + _e205);
            let _e207 = t;
            if (_e207 <= 0f) {
                {
                    let _e210 = boardSum;
                    let _e211 = w;
                    boardSum = (_e210 + _e211);
                    let _e213 = seam;
                    let _e214 = d0_;
                    seam = min(_e213, abs(_e214));
                    continue;
                }
            }
            let _e219 = t;
            lift = smoothstep(0f, 0.25f, _e219);
            let _e222 = boardSum;
            let _e223 = w;
            let _e227 = t;
            boardSum = (_e222 + (_e223 * (1f - smoothstep(0f, 0.1f, _e227))));
            let _e232 = t;
            fall = clamp(((_e232 - 0.2f) / 0.8f), 0f, 1f);
            let _e241 = fall;
            let _e242 = fall;
            fall = (_e241 * _e242);
            let _e245 = fall;
            s = max((1f - _e245), 0.001f);
            let _e250 = h_1;
            let _e255 = fall;
            a = (((_e250 - 0.5f) * 3f) * _e255);
            let _e261 = fall;
            off = vec2<f32>(0f, (-1.2f * _e261));
            let _e265 = a;
            let _e267 = a;
            let _e270 = a;
            let _e272 = a;
            rot = mat2x2<f32>(vec2<f32>(cos(_e265), -(sin(_e267))), vec2<f32>(sin(_e270), cos(_e272)));
            let _e278 = rot;
            let _e279 = local_7;
            let _e280 = off;
            let _e283 = s;
            pl = ((_e278 * (_e279 - _e280)) / vec2(_e283));
            let _e287 = pl;
            let _e288 = c_4;
            let _e289 = grid_2;
            let _e290 = aspect_2;
            let _e291 = glt_pieceDist(_e287, _e288, _e289, _e290);
            dp = _e291;
            let _e294 = aa;
            let _e296 = aa;
            let _e297 = dp;
            let _e298 = s;
            let _e302 = s;
            cov = ((1f - smoothstep(-(_e294), _e296, (_e297 * _e298))) * min((_e302 * 20f), 1f));
            let _e311 = fall;
            let _e316 = lift;
            let _e321 = dp;
            shade = ((1f - (0.5f * _e311)) * (1f - ((0.3f * _e316) * (1f - smoothstep(0f, 0.035f, -(_e321))))));
            let _e329 = center;
            let _e330 = pl;
            let _e331 = aspect_2;
            let _e336 = grid_2;
            puv = ((_e329 + (_e330 / vec2<f32>(_e331, 1f))) / _e336);
            let _e339 = rot;
            let _e340 = local_7;
            let _e341 = off;
            let _e347 = lift;
            let _e351 = s;
            sl = ((_e339 * ((_e340 - _e341) - (vec2<f32>(0.08f, -0.1f) * _e347))) / vec2(_e351));
            let _e359 = sl;
            let _e360 = c_4;
            let _e361 = grid_2;
            let _e362 = aspect_2;
            let _e363 = glt_pieceDist(_e359, _e360, _e361, _e362);
            let _e364 = s;
            let _e368 = lift;
            let _e371 = fall;
            sh = ((((1f - smoothstep(-0.05f, 0.12f, (_e363 * _e364))) * _e368) * (1f - _e371)) * glt_shadow);
            let _e376 = shadowAll;
            let _e377 = sh;
            let _e378 = w;
            let _e379 = lift;
            let _e384 = t;
            shadowAll = max(_e376, max(_e377, (((_e378 * _e379) * (1f - smoothstep(0.2f, 0.5f, _e384))) * glt_shadow)));
            let _e391 = delay;
            prio = _e391;
            let _e393 = cov;
            let _e396 = prio;
            let _e397 = prio1_;
            if ((_e393 > 0f) && (_e396 > _e397)) {
                {
                    let _e400 = prio1_;
                    prio2_ = _e400;
                    let _e401 = cov1_;
                    cov2_ = _e401;
                    let _e402 = uv1_;
                    uv2_ = _e402;
                    let _e403 = shade1_;
                    shade2_ = _e403;
                    let _e404 = prio;
                    prio1_ = _e404;
                    let _e405 = cov;
                    cov1_ = _e405;
                    let _e406 = puv;
                    uv1_ = _e406;
                    let _e407 = shade;
                    shade1_ = _e407;
                }
            } else {
                let _e408 = cov;
                let _e411 = prio;
                let _e412 = prio2_;
                if ((_e408 > 0f) && (_e411 > _e412)) {
                    {
                        let _e415 = prio;
                        prio2_ = _e415;
                        let _e416 = cov;
                        cov2_ = _e416;
                        let _e417 = puv;
                        uv2_ = _e417;
                        let _e418 = shade;
                        shade2_ = _e418;
                    }
                }
            }
        }
        continuing {
            let _e80 = i;
            i = (_e80 + 1i);
        }
    }
    let _e419 = uv_1;
    let _e420 = glt_getToColor(_e419);
    let _e421 = uv_1;
    let _e422 = glt_getFromColor(_e421);
    let _e423 = boardSum;
    let _e424 = allSum;
    base = mix(_e420, _e422, vec4((_e423 / max(_e424, 0.001f))));
    let _e431 = base;
    let _e433 = base;
    let _e436 = shadowAll;
    let _e442 = glt_progress;
    let _e448 = seam;
    let _e454 = (_e433.xyz * ((1f - _e436) * (1f - ((0.4f * smoothstep(0f, 0.1f, _e442)) * (1f - smoothstep(0f, 0.015f, _e448))))));
    base.x = _e454.x;
    base.y = _e454.y;
    base.z = _e454.z;
    let _e461 = uv2_;
    let _e462 = glt_getFromColor(_e461);
    p2_ = _e462;
    let _e464 = p2_;
    let _e466 = p2_;
    let _e468 = shade2_;
    let _e469 = (_e466.xyz * _e468);
    p2_.x = _e469.x;
    p2_.y = _e469.y;
    p2_.z = _e469.z;
    let _e476 = uv1_;
    let _e477 = glt_getFromColor(_e476);
    p1_ = _e477;
    let _e479 = p1_;
    let _e481 = p1_;
    let _e483 = shade1_;
    let _e484 = (_e481.xyz * _e483);
    p1_.x = _e484.x;
    p1_.y = _e484.y;
    p1_.z = _e484.z;
    let _e491 = base;
    let _e492 = p2_;
    let _e493 = cov2_;
    let _e496 = p1_;
    let _e497 = cov1_;
    return mix(mix(_e491, _e492, vec4(_e493)), _e496, vec4(_e497));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
