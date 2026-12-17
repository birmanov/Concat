// SPDX-License-Identifier: MIT
// FacetedGlass from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_facets: f32 = 5f;

const glt_refraction: f32 = 0.1f;

const glt_bevel: f32 = 0.6f;

const glt_highlight: vec4<f32> = vec4<f32>(1f, 0.98f, 0.92f, 1f);

const glt_seed: f32 = 0f;

const glt_AA: f32 = 0.0015f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash22_(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e11 = p_5;
    p3_ = fract((vec3<f32>(_e11.xyx) * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e21 = p3_;
    let _e22 = p3_;
    let _e23 = p3_;
    p3_ = (_e21 + vec3(dot(_e22, (_e23.yzx + vec3(33.33f)))));
    let _e31 = p3_;
    let _e33 = p3_;
    let _e36 = p3_;
    return fract(((_e31.xx + _e33.yz) * _e36.zy));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e13 = v_1;
    let _e15 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e13 - (floor((_e13 / _e15)) * _e15)))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var h: f32;
    var amount: f32;
    var n: f32 = 5f;
    var aspect: vec2<f32>;
    var p_6: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;
    var offset: vec2<f32> = vec2<f32>(0f, 0f);
    var bw: f32;
    var mg: vec2<f32> = vec2(0f);
    var mr: vec2<f32> = vec2(0f);
    var md: f32 = 8f;
    var y: i32 = -1i;
    var x: i32;
    var g: vec2<f32>;
    var r: vec2<f32>;
    var d: f32;
    var edge: f32 = 8f;
    var normal: vec2<f32> = vec2(0f);
    var y_1: i32 = -2i;
    var x_1: i32;
    var g_1: vec2<f32>;
    var r_1: vec2<f32>;
    var dr: vec2<f32>;
    var dn: vec2<f32>;
    var e: f32;
    var w: f32;
    var nl: f32;
    var local: vec2<f32>;
    var id: vec2<f32>;
    var h1_: vec2<f32>;
    var h2_: vec2<f32>;
    var h3_: vec2<f32>;
    var angle: f32;
    var dir: vec2<f32>;
    var shift: vec2<f32>;
    var zoom: f32;
    var tilt: f32;
    var q: vec2<f32>;
    var view: vec2<f32>;
    var bv: f32;
    var bend: vec2<f32>;
    var start: f32;
    var m: f32;
    var d_1: vec2<f32>;
    var s: vec2<f32>;
    var ca: vec4<f32>;
    var cb: vec4<f32>;
    var c: vec4<f32>;
    var light: vec2<f32> = vec2<f32>(-0.6f, 0.8f);
    var slope: vec2<f32>;
    var facetLight: f32;
    var lit: f32;
    var k: f32 = 0.6f;
    var glow: f32;
    var shade: f32;
    var turn: f32;
    var seam: f32;
    var local_1: vec4<f32>;

    uv_1 = uv;
    let _e13 = glt_progress;
    h = (1f - abs(((2f * _e13) - 1f)));
    let _e20 = h;
    let _e21 = h;
    let _e25 = h;
    amount = ((_e20 * _e21) * (3f - (2f * _e25)));
    let _e34 = glt_ratio;
    aspect = vec2<f32>(_e34, 1f);
    let _e38 = uv_1;
    let _e39 = aspect;
    let _e41 = n;
    p_6 = ((_e38 * _e39) * _e41);
    let _e44 = p_6;
    i = floor(_e44);
    let _e47 = p_6;
    let _e48 = i;
    f = (_e47 - _e48);
    let _e61 = amount;
    bw = (0.18f * _e61);
    loop {
        let _e75 = y;
        if !((_e75 <= 1i)) {
            break;
        }
        {
            x = -1i;
            loop {
                let _e85 = x;
                if !((_e85 <= 1i)) {
                    break;
                }
                {
                    let _e92 = x;
                    let _e94 = y;
                    g = vec2<f32>(f32(_e92), f32(_e94));
                    let _e98 = g;
                    let _e103 = i;
                    let _e104 = g;
                    let _e106 = offset;
                    let _e108 = glt_hash22_(((_e103 + _e104) + _e106));
                    let _e111 = f;
                    r = (((_e98 + vec2(0.1f)) + (0.8f * _e108)) - _e111);
                    let _e114 = r;
                    let _e115 = r;
                    d = dot(_e114, _e115);
                    let _e118 = d;
                    let _e119 = md;
                    if (_e118 < _e119) {
                        {
                            let _e121 = d;
                            md = _e121;
                            let _e122 = r;
                            mr = _e122;
                            let _e123 = g;
                            mg = _e123;
                        }
                    }
                }
                continuing {
                    let _e89 = x;
                    x = (_e89 + 1i);
                }
            }
        }
        continuing {
            let _e79 = y;
            y = (_e79 + 1i);
        }
    }
    loop {
        let _e132 = y_1;
        if !((_e132 <= 2i)) {
            break;
        }
        {
            x_1 = -2i;
            loop {
                let _e142 = x_1;
                if !((_e142 <= 2i)) {
                    break;
                }
                {
                    let _e149 = mg;
                    let _e150 = x_1;
                    let _e152 = y_1;
                    g_1 = (_e149 + vec2<f32>(f32(_e150), f32(_e152)));
                    let _e157 = g_1;
                    let _e162 = i;
                    let _e163 = g_1;
                    let _e165 = offset;
                    let _e167 = glt_hash22_(((_e162 + _e163) + _e165));
                    let _e170 = f;
                    r_1 = (((_e157 + vec2(0.1f)) + (0.8f * _e167)) - _e170);
                    let _e173 = r_1;
                    let _e174 = mr;
                    dr = (_e173 - _e174);
                    let _e177 = dr;
                    let _e178 = dr;
                    if (dot(_e177, _e178) > 0.00001f) {
                        {
                            let _e182 = dr;
                            dn = normalize(_e182);
                            let _e186 = mr;
                            let _e187 = r_1;
                            let _e190 = dn;
                            e = dot((0.5f * (_e186 + _e187)), _e190);
                            let _e193 = edge;
                            let _e194 = e;
                            edge = min(_e193, _e194);
                            let _e197 = e;
                            let _e198 = bw;
                            w = max((1f - (_e197 / _e198)), 0f);
                            let _e204 = normal;
                            let _e205 = dn;
                            let _e206 = w;
                            let _e208 = w;
                            normal = (_e204 + ((_e205 * _e206) * _e208));
                        }
                    }
                }
                continuing {
                    let _e146 = x_1;
                    x_1 = (_e146 + 1i);
                }
            }
        }
        continuing {
            let _e136 = y_1;
            y_1 = (_e136 + 1i);
        }
    }
    let _e211 = normal;
    nl = length(_e211);
    let _e214 = nl;
    if (_e214 > 0f) {
        let _e217 = normal;
        let _e218 = nl;
        local = (_e217 / vec2(_e218));
    } else {
        local = vec2(0f);
    }
    let _e224 = local;
    normal = _e224;
    let _e225 = i;
    let _e226 = mg;
    let _e228 = offset;
    id = ((_e225 + _e226) + _e228);
    let _e231 = id;
    let _e235 = glt_hash22_((_e231 + vec2(31.7f)));
    h1_ = _e235;
    let _e237 = id;
    let _e241 = glt_hash22_((_e237 + vec2(59.3f)));
    h2_ = _e241;
    let _e243 = id;
    let _e247 = glt_hash22_((_e243 + vec2(97.1f)));
    h3_ = _e247;
    let _e250 = h1_;
    angle = (6.2831855f * _e250.x);
    let _e254 = angle;
    let _e256 = angle;
    dir = vec2<f32>(cos(_e254), sin(_e256));
    let _e260 = dir;
    let _e263 = h1_;
    shift = ((_e260 * (0.4f + (0.6f * _e263.y))) * glt_refraction);
    let _e270 = h2_;
    zoom = (((_e270.x - 0.5f) * 6f) * glt_refraction);
    let _e278 = h2_;
    tilt = (((_e278.y - 0.5f) * 2f) * glt_refraction);
    let _e286 = mr;
    let _e288 = n;
    q = (-(_e286) / vec2(_e288));
    let _e292 = q;
    let _e294 = zoom;
    let _e296 = q;
    let _e299 = q;
    let _e302 = tilt;
    let _e306 = q;
    let _e307 = tilt;
    view = (((-(_e292) * _e294) + (vec2<f32>(-(_e296.y), _e299.x) * sin(_e302))) + (_e306 * (cos(_e307) - 1f)));
    let _e316 = bw;
    let _e317 = edge;
    bv = (1f - smoothstep(0f, _e316, _e317));
    let _e321 = bv;
    let _e322 = bv;
    bv = (_e321 * _e322);
    let _e324 = normal;
    let _e325 = bv;
    bend = (((_e324 * _e325) * 0.4f) * glt_refraction);
    let _e333 = h3_;
    start = (0.15f + (0.5f * _e333.x));
    let _e338 = start;
    let _e339 = start;
    let _e342 = glt_progress;
    m = smoothstep(_e338, (_e339 + 0.2f), _e342);
    let _e345 = amount;
    let _e346 = view;
    let _e347 = bend;
    d_1 = (_e345 * (_e346 + _e347));
    let _e351 = amount;
    let _e352 = shift;
    s = (_e351 * _e352);
    let _e355 = uv_1;
    let _e356 = s;
    let _e357 = d_1;
    let _e359 = aspect;
    let _e362 = glt_mirror((_e355 + ((_e356 + _e357) / _e359)));
    let _e363 = glt_getFromColor(_e362);
    ca = _e363;
    let _e365 = uv_1;
    let _e366 = d_1;
    let _e367 = s;
    let _e369 = aspect;
    let _e372 = glt_mirror((_e365 + ((_e366 - _e367) / _e369)));
    let _e373 = glt_getToColor(_e372);
    cb = _e373;
    let _e375 = ca;
    let _e377 = ca;
    let _e379 = (_e375.xyz * _e377.w);
    let _e380 = ca;
    let _e386 = cb;
    let _e388 = cb;
    let _e390 = (_e386.xyz * _e388.w);
    let _e391 = cb;
    let _e397 = m;
    c = mix(vec4<f32>(_e379.x, _e379.y, _e379.z, _e380.w), vec4<f32>(_e390.x, _e390.y, _e390.z, _e391.w), vec4(_e397));
    let _e410 = dir;
    let _e413 = h1_;
    slope = (_e410 * (0.4f + (0.6f * _e413.y)));
    let _e420 = amount;
    let _e422 = slope;
    let _e423 = light;
    facetLight = ((0.12f * _e420) * dot(_e422, _e423));
    let _e427 = normal;
    let _e428 = light;
    lit = dot(_e427, _e428);
    let _e436 = k;
    let _e437 = bv;
    let _e439 = lit;
    let _e445 = amount;
    glow = ((((_e436 * _e437) * max(_e439, 0f)) * 1.1f) * _e445);
    let _e448 = k;
    let _e449 = bv;
    let _e451 = lit;
    let _e458 = amount;
    shade = ((((_e448 * _e449) * max(-(_e451), 0f)) * 0.6f) * _e458);
    let _e462 = m;
    turn = sin((3.1415927f * _e462));
    let _e466 = glow;
    let _e467 = k;
    let _e470 = amount;
    let _e472 = turn;
    let _e474 = turn;
    glow = (_e466 + ((((_e467 * 0.15f) * _e470) * _e472) * _e474));
    let _e478 = amount;
    let _e485 = edge;
    let _e486 = n;
    seam = ((0.6f * _e478) * (1f - smoothstep(0f, 0.003f, ((_e485 / _e486) - 0.00075f))));
    let _e496 = c;
    let _e498 = c;
    let _e501 = facetLight;
    let _e504 = shade;
    let _e508 = seam;
    let _e511 = (_e498.xyz * (((1f + _e501) * (1f - _e504)) * (1f - _e508)));
    c.x = _e511.x;
    c.y = _e511.y;
    c.z = _e511.z;
    let _e518 = c;
    let _e520 = c;
    let _e538 = glow;
    let _e540 = c;
    let _e543 = (_e520.xyz + ((vec3<f32>(1f, 0.98f, 0.92f) * _e538) * _e540.w));
    c.x = _e543.x;
    c.y = _e543.y;
    c.z = _e543.z;
    let _e550 = c;
    if (_e550.w > 0f) {
        let _e554 = c;
        let _e556 = c;
        let _e564 = clamp((_e554.xyz / vec3(_e556.w)), vec3(0f), vec3(1f));
        let _e565 = c;
        local_1 = vec4<f32>(_e564.x, _e564.y, _e564.z, _e565.w);
    } else {
        local_1 = vec4(0f);
    }
    let _e574 = local_1;
    return _e574;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
