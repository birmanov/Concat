// SPDX-License-Identifier: MIT
// Jackhammer from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_spacing: f32 = 0.27f;

const glt_dust: f32 = 0.6f;

const glt_plaster: vec4<f32> = vec4<f32>(0.86f, 0.83f, 0.77f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e8 = p_5;
    p3_ = fract((vec3<f32>(_e8.xyx) * 0.1031f));
    let _e15 = p3_;
    let _e16 = p3_;
    let _e17 = p3_;
    p3_ = (_e15 + vec3(dot(_e16, (_e17.yzx + vec3(33.33f)))));
    let _e25 = p3_;
    let _e27 = p3_;
    let _e30 = p3_;
    return fract(((_e25.x + _e27.y) * _e30.z));
}

fn glt_hash2_(p_6: vec2<f32>) -> vec2<f32> {
    var p_7: vec2<f32>;

    p_7 = p_6;
    let _e8 = p_7;
    let _e9 = glt_hash(_e8);
    let _e10 = p_7;
    let _e14 = glt_hash((_e10 + vec2(19.19f)));
    return vec2<f32>(_e9, _e14);
}

fn glt_noise(p_8: vec2<f32>) -> f32 {
    var p_9: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_9 = p_8;
    let _e8 = p_9;
    i = floor(_e8);
    let _e11 = p_9;
    let _e12 = i;
    f = (_e11 - _e12);
    let _e15 = f;
    let _e16 = f;
    let _e20 = f;
    f = ((_e15 * _e16) * (vec2(3f) - (2f * _e20)));
    let _e25 = i;
    let _e26 = glt_hash(_e25);
    let _e27 = i;
    let _e32 = glt_hash((_e27 + vec2<f32>(1f, 0f)));
    let _e33 = f;
    let _e36 = i;
    let _e41 = glt_hash((_e36 + vec2<f32>(0f, 1f)));
    let _e42 = i;
    let _e47 = glt_hash((_e42 + vec2<f32>(1f, 1f)));
    let _e48 = f;
    let _e51 = f;
    return mix(mix(_e26, _e32, _e33.x), mix(_e41, _e47, _e48.x), _e51.y);
}

fn glt_strikeTime(cell: vec2<f32>, u: vec2<f32>) -> f32 {
    var cell_1: vec2<f32>;
    var u_1: vec2<f32>;
    var n: f32;
    var h: f32;

    cell_1 = cell;
    u_1 = u;
    let _e12 = u_1;
    let _e19 = u_1;
    let _e23 = u_1;
    n = (0.5f + (0.25f * (sin(((_e12.x * 4f) + 1.7f)) + sin((((_e19.y * 3.5f) + (_e23.x * 1.6f)) + 0.3f)))));
    let _e35 = n;
    h = clamp(((_e35 - 0.2f) / 0.6f), 0f, 1f);
    let _e47 = h;
    let _e50 = cell_1;
    let _e54 = glt_hash((_e50 + vec2(3.7f)));
    return (0.05f + (0.55f * clamp(((0.7f * _e47) + (0.3f * _e54)), 0f, 1f)));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e10 = v_1;
    let _e12 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e10 - (floor((_e10 / _e12)) * _e12)))));
}

fn glt_over(dst: vec4<f32>, c: vec3<f32>, a: f32) -> vec4<f32> {
    var dst_1: vec4<f32>;
    var c_1: vec3<f32>;
    var a_1: f32;
    var oa: f32;

    dst_1 = dst;
    c_1 = c;
    a_1 = a;
    let _e12 = a_1;
    let _e13 = dst_1;
    let _e16 = a_1;
    oa = (_e12 + (_e13.w * (1f - _e16)));
    let _e21 = dst_1;
    let _e23 = c_1;
    let _e24 = a_1;
    let _e25 = oa;
    let _e30 = mix(_e21.xyz, _e23, vec3((_e24 / max(_e25, 0.00001f))));
    let _e31 = oa;
    return vec4<f32>(_e30.x, _e30.y, _e30.z, _e31);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var tp: f32;
    var p_10: vec2<f32>;
    var C: f32 = glt_spacing;
    var g: vec2<f32>;
    var cs: f32;
    var cg: vec2<f32>;
    var d1_: f32 = 9f;
    var d2_: f32 = 9f;
    var cA: vec2<f32> = vec2(0f);
    var cB: vec2<f32> = vec2(0f);
    var idA: vec2<f32> = vec2(0f);
    var idB: vec2<f32> = vec2(0f);
    var y: i32 = -1i;
    var x: i32;
    var id: vec2<f32>;
    var c_2: vec2<f32>;
    var d: f32;
    var n_1: vec2<f32>;
    var e: f32;
    var jA: f32;
    var jB: f32;
    var rag: f32;
    var kA: f32 = -9f;
    var kB: f32 = -9f;
    var crack: f32 = -9f;
    var puff: f32 = 0f;
    var hit: vec2<f32> = vec2(0f);
    var hitCell: vec2<f32> = vec2(0f);
    var y_1: i32 = -1i;
    var x_1: i32;
    var cell_2: vec2<f32>;
    var site: vec2<f32>;
    var age: f32;
    var struck: f32;
    var ga: f32;
    var grow: f32;
    var rad: f32;
    var d_1: vec2<f32>;
    var r: f32;
    var ck: f32;
    var da: f32;
    var pr: f32;
    var q: f32;
    var fw: f32;
    var fA: f32;
    var fB: f32;
    var end: f32;
    var aa: f32 = 0.0015f;
    var thr: f32;
    var solid: f32;
    var from_: vec4<f32>;
    var wall: vec4<f32>;
    var dh: vec2<f32>;
    var radial: f32;
    var ray: f32;
    var line: f32;
    var to: vec4<f32>;
    var edgeB: f32;
    var rimW: f32;
    var rim: f32;
    var shade: f32;
    var hole: vec4<f32>;
    var lit: f32;
    var col: vec4<f32>;
    var wisp: f32;
    var pa: f32;

    uv_1 = uv;
    let _e10 = glt_progress;
    tp = (0.04f + (0.8f * _e10));
    let _e14 = uv_1;
    let _e15 = glt_ratio;
    p_10 = (_e14 * vec2<f32>(_e15, 1f));
    let _e21 = p_10;
    let _e22 = C;
    g = floor((_e21 / vec2(_e22)));
    let _e27 = C;
    cs = (_e27 * 0.16f);
    let _e31 = p_10;
    let _e32 = cs;
    cg = floor((_e31 / vec2(_e32)));
    loop {
        let _e56 = y;
        if !((_e56 <= 1i)) {
            break;
        }
        {
            x = -1i;
            loop {
                let _e66 = x;
                if !((_e66 <= 1i)) {
                    break;
                }
                {
                    let _e73 = cg;
                    let _e74 = x;
                    let _e76 = y;
                    id = (_e73 + vec2<f32>(f32(_e74), f32(_e76)));
                    let _e81 = id;
                    let _e86 = id;
                    let _e87 = glt_hash2_(_e86);
                    let _e90 = cs;
                    c_2 = (((_e81 + vec2(0.25f)) + (0.5f * _e87)) * _e90);
                    let _e93 = p_10;
                    let _e94 = c_2;
                    d = length((_e93 - _e94));
                    let _e98 = d;
                    let _e99 = d1_;
                    if (_e98 < _e99) {
                        {
                            let _e101 = d1_;
                            d2_ = _e101;
                            let _e102 = cA;
                            cB = _e102;
                            let _e103 = idA;
                            idB = _e103;
                            let _e104 = d;
                            d1_ = _e104;
                            let _e105 = c_2;
                            cA = _e105;
                            let _e106 = id;
                            idA = _e106;
                        }
                    } else {
                        let _e107 = d;
                        let _e108 = d2_;
                        if (_e107 < _e108) {
                            {
                                let _e110 = d;
                                d2_ = _e110;
                                let _e111 = c_2;
                                cB = _e111;
                                let _e112 = id;
                                idB = _e112;
                            }
                        }
                    }
                }
                continuing {
                    let _e70 = x;
                    x = (_e70 + 1i);
                }
            }
        }
        continuing {
            let _e60 = y;
            y = (_e60 + 1i);
        }
    }
    let _e113 = cB;
    let _e114 = cA;
    n_1 = normalize((_e113 - _e114));
    let _e119 = cA;
    let _e120 = cB;
    let _e123 = p_10;
    let _e125 = n_1;
    e = dot(((0.5f * (_e119 + _e120)) - _e123), _e125);
    let _e129 = cs;
    let _e131 = idA;
    let _e132 = glt_hash(_e131);
    jA = ((0.25f * _e129) * (_e132 - 0.5f));
    let _e138 = cs;
    let _e140 = idB;
    let _e141 = glt_hash(_e140);
    jB = ((0.25f * _e138) * (_e141 - 0.5f));
    let _e147 = C;
    let _e149 = p_10;
    let _e150 = C;
    let _e155 = glt_noise(((_e149 / vec2(_e150)) * 3f));
    rag = ((0.1f * _e147) * (_e155 - 0.5f));
    loop {
        let _e180 = y_1;
        if !((_e180 <= 1i)) {
            break;
        }
        {
            x_1 = -1i;
            loop {
                let _e190 = x_1;
                if !((_e190 <= 1i)) {
                    break;
                }
                {
                    let _e197 = g;
                    let _e198 = x_1;
                    let _e200 = y_1;
                    cell_2 = (_e197 + vec2<f32>(f32(_e198), f32(_e200)));
                    let _e205 = cell_2;
                    let _e210 = cell_2;
                    let _e211 = glt_hash2_(_e210);
                    let _e214 = C;
                    site = (((_e205 + vec2(0.35f)) + (0.3f * _e211)) * _e214);
                    let _e217 = tp;
                    let _e218 = cell_2;
                    let _e219 = site;
                    let _e220 = glt_ratio;
                    let _e224 = glt_strikeTime(_e218, (_e219 / vec2<f32>(_e220, 1f)));
                    age = (_e217 - _e224);
                    let _e228 = age;
                    struck = step(0f, _e228);
                    let _e231 = age;
                    ga = clamp((_e231 / 0.3f), 0f, 1f);
                    let _e241 = ga;
                    let _e245 = ga;
                    let _e247 = ga;
                    grow = ((0.2f * smoothstep(0f, 0.15f, _e241)) + ((0.8f * _e245) * _e247));
                    let _e251 = C;
                    let _e254 = grow;
                    let _e258 = rag;
                    let _e260 = struck;
                    let _e264 = struck;
                    rad = ((((_e251 * (0.06f + (0.9f * _e254))) + _e258) * _e260) - (9f * (1f - _e264)));
                    let _e269 = kA;
                    let _e270 = rad;
                    let _e271 = cA;
                    let _e272 = site;
                    let _e276 = jA;
                    kA = max(_e269, ((_e270 - length((_e271 - _e272))) - _e276));
                    let _e279 = kB;
                    let _e280 = rad;
                    let _e281 = cB;
                    let _e282 = site;
                    let _e286 = jB;
                    kB = max(_e279, ((_e280 - length((_e281 - _e282))) - _e286));
                    let _e289 = p_10;
                    let _e290 = site;
                    d_1 = (_e289 - _e290);
                    let _e293 = d_1;
                    r = length(_e293);
                    let _e296 = rad;
                    let _e297 = C;
                    let _e302 = age;
                    let _e307 = C;
                    let _e310 = r;
                    ck = (min((_e296 + ((_e297 * 0.55f) * smoothstep(0f, 0.06f, _e302))), (1.25f * _e307)) - _e310);
                    let _e313 = ck;
                    let _e314 = crack;
                    if (_e313 > _e314) {
                        {
                            let _e316 = ck;
                            crack = _e316;
                            let _e317 = site;
                            hit = _e317;
                            let _e318 = cell_2;
                            hitCell = _e318;
                        }
                    }
                    let _e319 = age;
                    da = clamp((_e319 / 0.16f), 0f, 1f);
                    let _e327 = d_1;
                    let _e329 = C;
                    let _e332 = da;
                    d_1.y = (_e327.y + ((_e329 * 0.25f) * _e332));
                    let _e335 = C;
                    let _e338 = da;
                    pr = (_e335 * (0.3f + (0.6f * _e338)));
                    let _e344 = d_1;
                    let _e345 = d_1;
                    let _e347 = pr;
                    let _e348 = pr;
                    q = max((1f - (dot(_e344, _e345) / (_e347 * _e348))), 0f);
                    let _e355 = puff;
                    let _e356 = q;
                    let _e358 = da;
                    let _e363 = age;
                    puff = max(_e355, ((_e356 * (1f - _e358)) * smoothstep(0f, 0.015f, _e363)));
                }
                continuing {
                    let _e194 = x_1;
                    x_1 = (_e194 + 1i);
                }
            }
        }
        continuing {
            let _e184 = y_1;
            y_1 = (_e184 + 1i);
        }
    }
    let _e368 = C;
    fw = (0.07f * _e368);
    let _e371 = kA;
    let _e372 = fw;
    let _e379 = glt_progress;
    let _e383 = idA;
    let _e387 = glt_hash((_e383 + vec2(9f)));
    fA = max(clamp((_e371 / _e372), 0f, 1f), smoothstep(0f, 0.08f, ((_e379 - 0.82f) - (0.08f * _e387))));
    let _e393 = kB;
    let _e394 = fw;
    let _e401 = glt_progress;
    let _e405 = idB;
    let _e409 = glt_hash((_e405 + vec2(9f)));
    fB = max(clamp((_e393 / _e394), 0f, 1f), smoothstep(0f, 0.08f, ((_e401 - 0.82f) - (0.08f * _e409))));
    let _e418 = glt_progress;
    end = (1f - smoothstep(0.85f, 1f, _e418));
    let _e424 = aa;
    let _e427 = cs;
    let _e429 = fA;
    thr = mix(-(_e424), (1.3f * _e427), _e429);
    let _e432 = thr;
    let _e433 = aa;
    let _e435 = thr;
    let _e436 = e;
    let _e440 = fA;
    solid = (smoothstep((_e432 - _e433), _e435, _e436) * (1f - step(1f, _e440)));
    let _e445 = uv_1;
    let _e448 = fA;
    let _e450 = fA;
    let _e454 = glt_mirror((_e445 + vec2<f32>(0f, ((0.05f * _e448) * _e450))));
    let _e455 = glt_getFromColor(_e454);
    from_ = _e455;
    let _e457 = from_;
    wall = _e457;
    let _e459 = wall;
    let _e461 = wall;
    let _e465 = fA;
    let _e468 = (_e461.xyz * (1f - (0.25f * _e465)));
    wall.x = _e468.x;
    wall.y = _e468.y;
    wall.z = _e468.z;
    let _e475 = p_10;
    let _e476 = hit;
    dh = ((_e475 - _e476) + vec2(0.00001f));
    let _e482 = n_1;
    let _e485 = n_1;
    let _e488 = dh;
    radial = abs(dot(vec2<f32>(-(_e482.y), _e485.x), normalize(_e488)));
    let _e493 = dh;
    let _e495 = dh;
    let _e502 = hitCell;
    let _e506 = glt_hash((_e502 + vec2(7f)));
    ray = abs((fract(((atan2(_e493.y, _e495.x) * 1.1140846f) + _e506)) - 0.5f));
    let _e515 = aa;
    let _e518 = aa;
    let _e520 = e;
    let _e525 = radial;
    let _e531 = ray;
    line = (((1f - smoothstep((0.6f * _e515), (1.6f * _e518), _e520)) * smoothstep(0.45f, 0.65f, _e525)) * (1f - smoothstep(0.12f, 0.2f, _e531)));
    let _e536 = wall;
    let _e538 = wall;
    let _e542 = line;
    let _e546 = C;
    let _e548 = crack;
    let _e553 = fA;
    let _e558 = (_e538.xyz * (1f - (((0.75f * _e542) * smoothstep(0f, (0.35f * _e546), _e548)) * (1f - step(1f, _e553)))));
    wall.x = _e558.x;
    wall.y = _e558.y;
    wall.z = _e558.z;
    let _e565 = uv_1;
    let _e566 = glt_getToColor(_e565);
    to = _e566;
    let _e571 = fB;
    let _e574 = end;
    edgeB = ((1f - smoothstep(0f, 0.5f, _e571)) * _e574);
    let _e578 = C;
    let _e582 = n_1;
    rimW = ((0.035f * _e578) * (0.7f + (0.8f * max(dot(-(_e582), vec2<f32>(0f, -1f)), 0f))));
    let _e596 = rimW;
    let _e597 = aa;
    let _e599 = rimW;
    let _e600 = e;
    let _e603 = edgeB;
    rim = ((1f - smoothstep((_e596 - _e597), _e599, _e600)) * _e603);
    let _e607 = rimW;
    let _e608 = rimW;
    let _e610 = C;
    let _e613 = e;
    let _e616 = edgeB;
    shade = ((1f - smoothstep(_e607, (_e608 + (0.08f * _e610)), _e613)) * _e616);
    let _e619 = to;
    let _e623 = shade;
    let _e626 = (_e619.xyz * (1f - (0.5f * _e623)));
    let _e627 = to;
    hole = vec4<f32>(_e626.x, _e626.y, _e626.z, _e627.w);
    let _e636 = n_1;
    lit = (0.7f + (0.3f * dot(-(_e636), vec2<f32>(-0.6f, 0.8f))));
    let _e646 = hole;
    let _e653 = lit;
    let _e655 = rim;
    let _e662 = glt_over(_e646, (vec3<f32>(0.86f, 0.83f, 0.77f) * _e653), (_e655 * 1f));
    hole = _e662;
    let _e663 = hole;
    let _e664 = wall;
    let _e665 = solid;
    col = mix(_e663, _e664, vec4(_e665));
    let _e670 = p_10;
    let _e671 = C;
    let _e677 = tp;
    let _e682 = glt_noise((((_e670 / vec2(_e671)) * 5f) + vec2<f32>(0f, (_e677 * 6f))));
    let _e685 = p_10;
    let _e686 = C;
    let _e691 = tp;
    let _e696 = glt_noise((((_e685 / vec2(_e686)) * 11f) - vec2((_e691 * 4f))));
    wisp = ((0.65f * _e682) + (0.35f * _e696));
    let _e703 = puff;
    let _e706 = wisp;
    let _e711 = end;
    pa = ((0.75f * smoothstep(0.08f, 0.6f, ((_e703 * glt_dust) * (0.3f + _e706)))) * _e711);
    let _e714 = col;
    let _e721 = pa;
    let _e728 = glt_over(_e714, vec3<f32>(0.86f, 0.83f, 0.77f), (_e721 * 1f));
    return _e728;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
