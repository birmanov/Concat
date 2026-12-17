// SPDX-License-Identifier: MIT
// Drape from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_folds: f32 = 6f;

const glt_depth: f32 = 0.7f;

const glt_sway: f32 = 0.4f;

const glt_shadow: f32 = 0.5f;

const glt_PI: f32 = 3.1415927f;

const glt_STEPS: i32 = 24i;

const glt_DEPTH: f32 = 0.8f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e14 = v_1;
    let _e16 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e14 - (floor((_e14 / _e16)) * _e16)))));
}

fn glt_hash11_(p_4: f32) -> f32 {
    var p_5: f32;

    p_5 = p_4;
    let _e12 = p_5;
    p_5 = fract((_e12 * 0.1031f));
    let _e16 = p_5;
    let _e17 = p_5;
    p_5 = (_e16 * (_e17 + 33.33f));
    let _e21 = p_5;
    let _e22 = p_5;
    let _e23 = p_5;
    p_5 = (_e21 * (_e22 + _e23));
    let _e26 = p_5;
    return fract(_e26);
}

fn glt_noise1_(x: f32) -> f32 {
    var x_1: f32;
    var i: f32;
    var f: f32;

    x_1 = x;
    let _e12 = x_1;
    i = floor(_e12);
    let _e15 = x_1;
    let _e16 = i;
    f = (_e15 - _e16);
    let _e19 = i;
    let _e20 = glt_hash11_(_e19);
    let _e21 = i;
    let _e24 = glt_hash11_((_e21 + 1f));
    let _e25 = f;
    let _e26 = f;
    let _e30 = f;
    return mix(_e20, _e24, ((_e25 * _e26) * (3f - (2f * _e30))));
}

fn glt_topEdge(x_2: f32, m: vec4<f32>) -> f32 {
    var x_3: f32;
    var m_1: vec4<f32>;
    var c: f32;

    x_3 = x_2;
    m_1 = m;
    let _e15 = x_3;
    c = ((2f * _e15) - 1f);
    let _e20 = m_1;
    let _e23 = m_1;
    let _e27 = c;
    let _e28 = c;
    return (_e20.y - ((0.08f * _e23.x) * (1f - (_e27 * _e28))));
}

fn glt_sidePull(sy: f32, gT: f32) -> f32 {
    var sy_1: f32;
    var gT_1: f32;

    sy_1 = sy;
    gT_1 = gT;
    let _e15 = gT_1;
    let _e19 = sy_1;
    return ((0.035f * _e15) * (0.3f + (0.7f * clamp(_e19, 0f, 1f))));
}

fn glt_cloth(p_6: vec2<f32>, m_2: vec4<f32>, foldN: f32) -> vec4<f32> {
    var p_7: vec2<f32>;
    var m_3: vec4<f32>;
    var foldN_1: f32;
    var gT_2: f32;
    var botY: f32;
    var x_4: f32;
    var top: f32;
    var sy_2: f32;
    var pull: f32;
    var xc: f32;
    var wander: f32;
    var ph: f32;
    var d: f32;
    var amp: f32;
    var w: f32;
    var prof: f32;
    var dt: f32;
    var crease: f32;
    var on: bool;
    var local: vec4<f32>;

    p_7 = p_6;
    m_3 = m_2;
    foldN_1 = foldN;
    let _e16 = m_3;
    gT_2 = _e16.x;
    let _e19 = m_3;
    botY = _e19.z;
    let _e22 = p_7;
    let _e24 = m_3;
    x_4 = (_e22.x - _e24.w);
    let _e28 = x_4;
    let _e29 = m_3;
    let _e30 = glt_topEdge(_e28, _e29);
    top = _e30;
    let _e32 = p_7;
    let _e34 = botY;
    let _e36 = top;
    let _e37 = botY;
    sy_2 = ((_e32.y - _e34) / max((_e36 - _e37), 0.0001f));
    let _e43 = sy_2;
    let _e44 = gT_2;
    let _e45 = glt_sidePull(_e43, _e44);
    pull = _e45;
    let _e47 = x_4;
    let _e48 = pull;
    let _e52 = pull;
    xc = ((_e47 - _e48) / (1f - (2f * _e52)));
    let _e58 = foldN_1;
    let _e60 = xc;
    let _e63 = sy_2;
    let _e68 = glt_noise1_(((((0.5f * _e58) * _e60) + (2.5f * _e63)) + 5.3f));
    let _e74 = sy_2;
    wander = (((_e68 - 0.5f) * 2.4f) * (1f - _e74));
    let _e81 = foldN_1;
    let _e82 = xc;
    let _e86 = foldN_1;
    let _e88 = xc;
    let _e92 = glt_noise1_((((0.7f * _e86) * _e88) + 1.7f));
    let _e96 = wander;
    ph = ((6.2831855f * ((_e81 * _e82) + (0.6f * _e92))) + _e96);
    let _e102 = foldN_1;
    let _e104 = xc;
    let _e107 = sy_2;
    let _e112 = glt_noise1_(((((1.1f * _e102) * _e104) + (1.4f * _e107)) + 7f));
    d = (0.15f + (0.85f * _e112));
    let _e119 = gT_2;
    let _e123 = sy_2;
    let _e125 = sy_2;
    let _e132 = foldN_1;
    amp = (((0.56f * _e119) * (0.3f + ((0.7f * _e123) * sqrt(max(_e125, 0f))))) / max(_e132, 2f));
    let _e138 = foldN_1;
    w = (0.6f / _e138);
    let _e141 = amp;
    let _e143 = w;
    let _e144 = xc;
    let _e147 = w;
    let _e149 = xc;
    amp = (_e141 * (smoothstep(0f, _e143, _e144) * smoothstep(0f, _e147, (1f - _e149))));
    let _e156 = ph;
    prof = (0.5f - (0.5f * cos(_e156)));
    let _e162 = sy_2;
    let _e164 = top;
    let _e165 = botY;
    dt = ((1f - _e162) * (_e164 - _e165));
    let _e171 = dt;
    let _e177 = dt;
    let _e180 = ph;
    crease = (exp((-30f * _e171)) * (0.5f + (0.5f * sin(((80f * _e177) + (0.7f * _e180))))));
    let _e188 = sy_2;
    let _e191 = sy_2;
    let _e195 = xc;
    let _e199 = xc;
    on = ((((_e188 >= 0f) && (_e191 <= 1f)) && (_e195 >= 0f)) && (_e199 <= 1f));
    let _e204 = on;
    if _e204 {
        let _e205 = amp;
        let _e206 = d;
        let _e207 = prof;
        let _e210 = crease;
        let _e214 = xc;
        let _e215 = sy_2;
        let _e216 = ph;
        local = vec4<f32>((_e205 * ((_e206 * _e207) + (0.15f * _e210))), _e214, _e215, _e216);
    } else {
        local = vec4(-1f);
    }
    let _e222 = local;
    return _e222;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t: f32;
    var topY: f32;
    var botY_1: f32;
    var f_1: f32;
    var foldN_2: f32;
    var shiftX: f32;
    var view: vec2<f32>;
    var zMax: f32;
    var m_4: vec4<f32>;
    var zA: f32;
    var zB: f32 = 0f;
    var found: bool = false;
    var dA: f32 = 0f;
    var dB: f32 = 0f;
    var onA: bool = false;
    var i_1: i32 = 0i;
    var z: f32;
    var s: vec4<f32>;
    var dz: f32;
    var zHit: f32;
    var za: f32;
    var j: i32 = 0i;
    var zm: f32;
    var hp: vec2<f32>;
    var local_1: vec4<f32>;
    var hit: vec4<f32>;
    var col: vec4<f32> = vec4(0f);
    var cover: f32 = 0f;
    var xc_1: f32;
    var sy_3: f32;
    var ph_1: f32;
    var slope: f32;
    var mu: f32;
    var u: f32;
    var h: f32;
    var comp: f32;
    var v_2: f32;
    var tex: vec4<f32>;
    var span: f32;
    var e: f32 = 0.002f;
    var hx: f32;
    var hy: f32;
    var local_2: f32;
    var hx0_: f32;
    var local_3: f32;
    var hy0_: f32;
    var nrm: vec3<f32>;
    var light: vec3<f32> = vec3<f32>(-0.390935f, 0.30406055f, 0.8687445f);
    var diffuse: f32;
    var valley: f32;
    var ao: f32;
    var rim: f32;
    var under: f32;
    var back: f32;
    var aa: f32;
    var inside: f32;
    var local_4: f32;
    var to: vec4<f32>;
    var x_5: f32;
    var pull_1: f32;
    var outside: f32;
    var sh: f32;

    uv_1 = uv;
    let _e12 = glt_progress;
    t = _e12;
    let _e16 = t;
    let _e20 = t;
    topY = (1f - ((1.06f * _e16) * (0.35f + (0.65f * _e20))));
    let _e28 = t;
    let _e30 = t;
    let _e32 = t;
    botY_1 = (((-0.75f * _e28) * _e30) * _e32);
    let _e37 = t;
    let _e40 = t;
    let _e44 = t;
    f_1 = (1f - (((1f - _e37) * (1f - _e40)) * (1f - _e44)));
    let _e50 = glt_ratio;
    foldN_2 = max(1f, floor(((glt_folds * min(_e50, 1f)) + 0.5f)));
    let _e65 = t;
    let _e69 = f_1;
    shiftX = ((0.014f * sin((6.2831855f * _e65))) * _e69);
    let _e76 = t;
    let _e80 = f_1;
    view = vec2<f32>((0.75f + ((0.2f * sin((glt_PI * _e76))) * _e80)), -0.35f);
    let _e92 = f_1;
    let _e94 = foldN_2;
    zMax = ((0.644f * _e92) / max(_e94, 2f));
    let _e99 = f_1;
    let _e100 = topY;
    let _e101 = botY_1;
    let _e102 = shiftX;
    m_4 = vec4<f32>(_e99, _e100, _e101, _e102);
    let _e105 = zMax;
    zA = _e105;
    loop {
        let _e119 = i_1;
        if !((_e119 < glt_STEPS)) {
            break;
        }
        {
            let _e125 = found;
            if !(_e125) {
                {
                    let _e127 = zMax;
                    let _e129 = i_1;
                    z = max((_e127 * (1f - (f32(_e129) / 23f))), 0f);
                    let _e141 = uv_1;
                    let _e142 = view;
                    let _e143 = z;
                    let _e146 = m_4;
                    let _e147 = foldN_2;
                    let _e148 = glt_cloth((_e141 - (_e142 * _e143)), _e146, _e147);
                    s = _e148;
                    let _e150 = s;
                    let _e152 = z;
                    dz = (_e150.x - _e152);
                    let _e155 = s;
                    let _e159 = dz;
                    if ((_e155.x >= 0f) && (_e159 >= 0f)) {
                        {
                            found = true;
                            let _e164 = z;
                            zB = _e164;
                            let _e165 = dz;
                            dB = _e165;
                        }
                    } else {
                        {
                            let _e166 = z;
                            zA = _e166;
                            let _e167 = dz;
                            dA = _e167;
                            let _e168 = s;
                            onA = (_e168.x >= 0f);
                        }
                    }
                }
            }
        }
        continuing {
            let _e122 = i_1;
            i_1 = (_e122 + 1i);
        }
    }
    let _e172 = zB;
    zHit = _e172;
    let _e174 = found;
    let _e175 = zA;
    let _e176 = zB;
    if (_e174 && (_e175 > _e176)) {
        {
            let _e179 = onA;
            if _e179 {
                {
                    let _e180 = zA;
                    let _e181 = zB;
                    let _e182 = dA;
                    let _e183 = dA;
                    let _e184 = dB;
                    zHit = mix(_e180, _e181, (_e182 / (_e183 - _e184)));
                }
            } else {
                {
                    let _e188 = zA;
                    za = _e188;
                    loop {
                        let _e192 = j;
                        if !((_e192 < 5i)) {
                            break;
                        }
                        {
                            let _e200 = za;
                            let _e201 = zHit;
                            zm = (0.5f * (_e200 + _e201));
                            let _e205 = uv_1;
                            let _e206 = view;
                            let _e207 = zm;
                            let _e210 = m_4;
                            let _e211 = foldN_2;
                            let _e212 = glt_cloth((_e205 - (_e206 * _e207)), _e210, _e211);
                            let _e214 = zm;
                            if (_e212.x >= _e214) {
                                let _e216 = zm;
                                zHit = _e216;
                            } else {
                                let _e217 = zm;
                                za = _e217;
                            }
                        }
                        continuing {
                            let _e196 = j;
                            j = (_e196 + 1i);
                        }
                    }
                }
            }
        }
    }
    let _e218 = uv_1;
    let _e219 = view;
    let _e220 = zHit;
    hp = (_e218 - (_e219 * _e220));
    let _e224 = found;
    if _e224 {
        let _e225 = hp;
        let _e226 = m_4;
        let _e227 = foldN_2;
        let _e228 = glt_cloth(_e225, _e226, _e227);
        local_1 = _e228;
    } else {
        local_1 = vec4(-1f);
    }
    let _e233 = local_1;
    hit = _e233;
    let _e235 = found;
    let _e236 = hit;
    if (_e235 && (_e236.x < 0f)) {
        {
            let _e241 = zB;
            zHit = _e241;
            let _e242 = uv_1;
            let _e243 = view;
            let _e244 = zB;
            hp = (_e242 - (_e243 * _e244));
            let _e247 = hp;
            let _e248 = m_4;
            let _e249 = foldN_2;
            let _e250 = glt_cloth(_e247, _e248, _e249);
            hit = _e250;
        }
    }
    let _e256 = hit;
    if (_e256.x >= 0f) {
        {
            let _e260 = hit;
            xc_1 = _e260.y;
            let _e263 = hit;
            sy_3 = _e263.z;
            let _e266 = hit;
            ph_1 = _e266.w;
            let _e269 = zMax;
            let _e271 = foldN_2;
            slope = ((glt_PI * _e269) * _e271);
            let _e275 = slope;
            let _e277 = slope;
            let _e281 = slope;
            let _e283 = slope;
            mu = min((((0.25f * _e275) * _e277) / (1f + ((0.25f * _e281) * _e283))), 0.5f);
            let _e290 = xc_1;
            let _e291 = mu;
            let _e293 = ph_1;
            let _e300 = foldN_2;
            u = (_e290 - ((_e291 * sin((2f * _e293))) / (12.566371f * _e300)));
            let _e305 = topY;
            let _e306 = botY_1;
            h = max((_e305 - _e306), 0.0001f);
            let _e312 = h;
            comp = max((1f - _e312), 0f);
            let _e317 = sy_3;
            let _e319 = comp;
            let _e322 = comp;
            let _e323 = sy_3;
            let _e325 = sy_3;
            let _e327 = sy_3;
            v_2 = ((_e317 * (1f - _e319)) + (((_e322 * _e323) * _e325) * _e327));
            let _e331 = u;
            let _e332 = v_2;
            let _e334 = glt_mirror(vec2<f32>(_e331, _e332));
            let _e335 = glt_getFromColor(_e334);
            tex = _e335;
            let _e337 = hp;
            let _e339 = shiftX;
            let _e341 = m_4;
            let _e342 = glt_topEdge((_e337.x - _e339), _e341);
            let _e343 = botY_1;
            span = (_e342 - _e343);
            let _e348 = hp;
            let _e349 = e;
            let _e353 = m_4;
            let _e354 = foldN_2;
            let _e355 = glt_cloth((_e348 + vec2<f32>(_e349, 0f)), _e353, _e354);
            hx = _e355.x;
            let _e358 = hp;
            let _e360 = e;
            let _e363 = m_4;
            let _e364 = foldN_2;
            let _e365 = glt_cloth((_e358 + vec2<f32>(0f, _e360)), _e363, _e364);
            hy = _e365.x;
            let _e368 = hx;
            if (_e368 >= 0f) {
                let _e371 = hx;
                local_2 = _e371;
            } else {
                let _e372 = hit;
                local_2 = _e372.x;
            }
            let _e375 = local_2;
            hx0_ = _e375;
            let _e377 = hy;
            if (_e377 >= 0f) {
                let _e380 = hy;
                local_3 = _e380;
            } else {
                let _e381 = hit;
                local_3 = _e381.x;
            }
            let _e384 = local_3;
            hy0_ = _e384;
            let _e386 = hx0_;
            let _e387 = hit;
            let _e391 = e;
            let _e393 = hy0_;
            let _e394 = hit;
            let _e398 = e;
            nrm = normalize(vec3<f32>((-((_e386 - _e387.x)) / _e391), (-((_e393 - _e394.x)) / _e398), 1f));
            let _e416 = nrm;
            let _e417 = light;
            let _e421 = light;
            let _e426 = f_1;
            diffuse = mix(1f, (max(dot(_e416, _e417), 0f) / _e421.z), min(1f, (3f * _e426)));
            let _e434 = ph_1;
            valley = (1f - (0.5f - (0.5f * cos(_e434))));
            let _e444 = f_1;
            let _e446 = valley;
            let _e448 = valley;
            let _e452 = sy_3;
            ao = (1f - ((((0.42000002f * _e444) * _e446) * _e448) * (0.35f + (0.65f * _e452))));
            let _e459 = sy_3;
            let _e462 = span;
            let _e469 = f_1;
            rim = ((exp(((-((1f - _e459)) * _e462) * 70f)) * 0.35f) * _e469);
            let _e472 = hit;
            let _e474 = zHit;
            under = max((_e472.x - _e474), 0f);
            let _e480 = under;
            let _e482 = zMax;
            back = min(1f, (_e480 / max((0.1f * _e482), 0.000001f)));
            let _e489 = tex;
            let _e491 = tex;
            let _e493 = diffuse;
            let _e494 = ao;
            let _e497 = rim;
            let _e502 = back;
            let _e506 = (_e491.xyz * (((_e493 * _e494) * (1f - _e497)) * (1f - (0.6f * _e502))));
            tex.x = _e506.x;
            tex.y = _e506.y;
            tex.z = _e506.z;
            let _e513 = tex;
            col = _e513;
            let _e515 = f_1;
            aa = (0.003f * _e515);
            let _e519 = sy_3;
            let _e521 = span;
            let _e523 = view;
            let _e525 = under;
            let _e528 = xc_1;
            let _e530 = xc_1;
            inside = min((((1f - _e519) * _e521) - (_e523.y * _e525)), min(_e528, (1f - _e530)));
            let _e535 = aa;
            if (_e535 > 0f) {
                let _e538 = inside;
                let _e539 = aa;
                local_4 = clamp((_e538 / _e539), 0f, 1f);
            } else {
                local_4 = 1f;
            }
            let _e546 = local_4;
            cover = _e546;
            let _e547 = cover;
            if (_e547 >= 1f) {
                let _e550 = col;
                return _e550;
            }
        }
    }
    let _e551 = uv_1;
    let _e552 = glt_getToColor(_e551);
    to = _e552;
    let _e554 = uv_1;
    let _e556 = shiftX;
    x_5 = (_e554.x - _e556);
    let _e559 = uv_1;
    let _e561 = botY_1;
    let _e563 = x_5;
    let _e564 = m_4;
    let _e565 = glt_topEdge(_e563, _e564);
    let _e566 = botY_1;
    let _e571 = f_1;
    let _e572 = glt_sidePull(((_e559.y - _e561) / max((_e565 - _e566), 0.0001f)), _e571);
    pull_1 = _e572;
    let _e574 = uv_1;
    let _e576 = x_5;
    let _e577 = m_4;
    let _e578 = glt_topEdge(_e576, _e577);
    let _e580 = x_5;
    let _e582 = x_5;
    let _e586 = pull_1;
    outside = max((_e574.y - _e578), (max(-(_e580), (_e582 - 1f)) - _e586));
    let _e590 = outside;
    let _e598 = f_1;
    let _e602 = t;
    sh = (((glt_shadow * exp((-(max(_e590, 0f)) * 16f))) * _e598) * clamp((8f * (1f - _e602)), 0f, 1f));
    let _e610 = to;
    let _e614 = sh;
    let _e617 = (_e610.xyz * (1f - (0.8f * _e614)));
    let _e618 = to;
    let _e624 = col;
    let _e625 = cover;
    return mix(vec4<f32>(_e617.x, _e617.y, _e617.z, _e618.w), _e624, vec4(_e625));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
