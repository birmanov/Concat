// SPDX-License-Identifier: MIT
// ThreeInks from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_vivid: f32 = 1f;

const glt_size: f32 = 1f;

const glt_N: i32 = 14i;

const glt_FREED: f32 = 0.36f;

const glt_CAUGHT: f32 = 0.64f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_fold(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e12 = p_5;
    let _e14 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e12 - (floor((_e12 / _e14)) * _e14)))));
}

fn glt_spot(i: i32) -> vec2<f32> {
    var i_1: i32;

    i_1 = i;
    let _e13 = i_1;
    return fract(((vec2<f32>(0.754878f, 0.56984f) * f32(_e13)) + vec2(0.4f)));
}

fn glt_axes(c: vec3<f32>) -> vec3<f32> {
    var c_1: vec3<f32>;

    c_1 = c;
    let _e10 = c_1;
    let _e17 = c_1;
    let _e19 = c_1;
    let _e24 = c_1;
    let _e28 = c_1;
    let _e30 = c_1;
    return vec3<f32>(dot(_e10, vec3<f32>(0.299f, 0.587f, 0.114f)), (0.5f * (_e17.x - _e19.z)), ((0.5f * _e24.y) - (0.25f * (_e28.x + _e30.z))));
}

fn glt_colorOf(k: vec3<f32>) -> vec3<f32> {
    var k_1: vec3<f32>;
    var c_2: vec3<f32>;

    k_1 = k;
    let _e10 = k_1;
    let _e13 = k_1;
    let _e17 = k_1;
    c_2 = (vec3<f32>(_e10.y, 0f, -(_e13.y)) + (_e17.z * vec3<f32>(-0.6f, 0.6f, -0.6f)));
    let _e28 = c_2;
    let _e29 = k_1;
    let _e33 = c_2;
    return ((_e28 + vec3(_e29.x)) - vec3(dot(_e33, vec3<f32>(0.299f, 0.587f, 0.114f))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var late: bool;
    var ma: vec3<f32> = vec3(0f);
    var mb: vec3<f32> = vec3(0f);
    var va: vec3<f32> = vec3(0f);
    var vb: vec3<f32> = vec3(0f);
    var sum: vec2<f32> = vec2(0.0001f);
    var i_2: i32 = 0i;
    var local: vec4<f32>;
    var ca: vec4<f32>;
    var local_1: vec4<f32>;
    var cb: vec4<f32>;
    var ka: vec3<f32>;
    var kb: vec3<f32>;
    var local_2: vec4<f32>;
    var here: vec4<f32>;
    var lag: vec3<f32> = vec3<f32>(0f, 0.06f, 0.12f);
    var local_3: vec3<f32>;
    var bend: vec3<f32>;
    var y: vec3<f32> = vec3(0f);
    var melt: vec3<f32>;
    var acc: vec4<f32>;
    var local_4: vec3<f32>;
    var broad: vec4<f32>;
    var soft: f32;
    var i_3: i32 = 0i;
    var r: f32;
    var g: f32;
    var q: vec2<f32>;
    var local_5: vec4<f32>;
    var c_3: vec4<f32>;
    var i_4: i32 = 0i;
    var q_1: vec2<f32>;
    var local_6: vec4<f32>;
    var c_4: vec4<f32>;
    var local_7: vec3<f32>;
    var local_8: vec3<f32>;
    var p_6: vec2<f32>;
    var t: f32;
    var center: vec2<f32>;
    var disc: f32;
    var d: vec2<f32>;
    var band: f32;
    var e: vec2<f32>;
    var plane: f32;
    var aa: vec3<f32>;
    var ink: vec3<f32>;
    var turn: f32;
    var k_2: vec3<f32>;
    var col: vec3<f32>;
    var pa: vec4<f32> = vec4(0f);
    var pb: vec4<f32> = vec4(0f);
    var i_5: i32 = 0i;
    var q_2: vec4<f32>;
    var d_1: vec3<f32>;
    var q_3: vec4<f32>;
    var d_2: vec3<f32>;
    var near: vec3<f32>;
    var flatness: f32;

    uv_1 = uv;
    let _e10 = uv_1;
    let _e11 = glt_getFromColor(_e10);
    a = _e11;
    let _e13 = uv_1;
    let _e14 = glt_getToColor(_e13);
    b = _e14;
    let _e16 = glt_progress;
    late = (_e16 > 0.5f);
    loop {
        let _e37 = i_2;
        if !((_e37 < glt_N)) {
            break;
        }
        {
            let _e43 = glt_progress;
            if (_e43 < glt_CAUGHT) {
                let _e45 = i_2;
                let _e46 = glt_spot(_e45);
                let _e47 = glt_getFromColor(_e46);
                local = _e47;
            } else {
                local = vec4(0f);
            }
            let _e51 = local;
            ca = _e51;
            let _e53 = glt_progress;
            if (_e53 > glt_FREED) {
                let _e55 = i_2;
                let _e56 = glt_spot(_e55);
                let _e57 = glt_getToColor(_e56);
                local_1 = _e57;
            } else {
                local_1 = vec4(0f);
            }
            let _e61 = local_1;
            cb = _e61;
            let _e63 = ca;
            let _e65 = glt_axes(_e63.xyz);
            ka = _e65;
            let _e67 = cb;
            let _e69 = glt_axes(_e67.xyz);
            kb = _e69;
            let _e71 = sum;
            let _e72 = ca;
            let _e74 = cb;
            sum = (_e71 + vec2<f32>(_e72.w, _e74.w));
            let _e78 = ma;
            let _e79 = ka;
            let _e80 = ca;
            ma = (_e78 + (_e79 * _e80.w));
            let _e84 = mb;
            let _e85 = kb;
            let _e86 = cb;
            mb = (_e84 + (_e85 * _e86.w));
            let _e90 = va;
            let _e91 = ka;
            let _e92 = ka;
            let _e94 = ca;
            va = (_e90 + ((_e91 * _e92) * _e94.w));
            let _e98 = vb;
            let _e99 = kb;
            let _e100 = kb;
            let _e102 = cb;
            vb = (_e98 + ((_e99 * _e100) * _e102.w));
        }
        continuing {
            let _e40 = i_2;
            i_2 = (_e40 + 1i);
        }
    }
    let _e106 = ma;
    let _e107 = sum;
    ma = (_e106 / vec3(_e107.x));
    let _e111 = mb;
    let _e112 = sum;
    mb = (_e111 / vec3(_e112.y));
    let _e116 = va;
    let _e117 = sum;
    let _e121 = ma;
    let _e122 = ma;
    va = (sqrt(max(((_e116 / vec3(_e117.x)) - (_e121 * _e122)), vec3(0f))) + vec3(0.03f));
    let _e132 = vb;
    let _e133 = sum;
    let _e137 = mb;
    let _e138 = mb;
    vb = (sqrt(max(((_e132 / vec3(_e133.y)) - (_e137 * _e138)), vec3(0f))) + vec3(0.03f));
    let _e148 = late;
    if _e148 {
        let _e149 = b;
        local_2 = _e149;
    } else {
        let _e150 = a;
        local_2 = _e150;
    }
    let _e152 = local_2;
    here = _e152;
    let _e161 = late;
    if _e161 {
        let _e164 = lag;
        let _e167 = glt_progress;
        local_3 = ((vec3(0.96f) - _e164.zyx) - vec3(_e167));
    } else {
        let _e170 = glt_progress;
        let _e175 = lag;
        local_3 = ((vec3(_e170) - vec3(0.04f)) - _e175);
    }
    let _e178 = local_3;
    bend = smoothstep(vec3(0f), vec3(1f), (_e178 / vec3(0.2f)));
    let _e189 = bend;
    let _e191 = bend;
    let _e193 = bend;
    if (min(_e189.x, min(_e191.y, _e193.z)) < 1f) {
        {
            let _e201 = bend;
            melt = smoothstep(vec3(0f), vec3(0.55f), _e201);
            let _e206 = here;
            let _e208 = glt_axes(_e206.xyz);
            let _e214 = here;
            acc = (vec4<f32>(_e208.x, _e208.y, _e208.z, 1f) * _e214.w);
            let _e218 = late;
            if _e218 {
                let _e219 = mb;
                local_4 = _e219;
            } else {
                let _e220 = ma;
                local_4 = _e220;
            }
            let _e222 = local_4;
            broad = (vec4<f32>(_e222.x, _e222.y, _e222.z, 1f) * 0.001f);
            let _e231 = melt;
            let _e233 = melt;
            let _e235 = melt;
            if (min(_e231.x, min(_e233.y, _e235.z)) < 1f) {
                {
                    let _e243 = glt_progress;
                    let _e248 = glt_progress;
                    soft = (smoothstep(0f, 0.2f, _e243) * (1f - smoothstep(0.8f, 1f, _e248)));
                    loop {
                        let _e255 = i_3;
                        if !((_e255 < glt_N)) {
                            break;
                        }
                        {
                            let _e262 = soft;
                            let _e264 = i_3;
                            r = ((0.055f * _e262) * sqrt(((f32(_e264) + 0.5f) / 14f)));
                            let _e275 = i_3;
                            g = (2.39996f * f32(_e275));
                            let _e279 = uv_1;
                            let _e280 = r;
                            let _e281 = g;
                            let _e283 = g;
                            let _e287 = glt_ratio;
                            let _e292 = glt_fold((_e279 + ((_e280 * vec2<f32>(cos(_e281), sin(_e283))) / vec2<f32>(_e287, 1f))));
                            q = _e292;
                            let _e294 = late;
                            if _e294 {
                                let _e295 = q;
                                let _e296 = glt_getToColor(_e295);
                                local_5 = _e296;
                            } else {
                                let _e297 = q;
                                let _e298 = glt_getFromColor(_e297);
                                local_5 = _e298;
                            }
                            let _e300 = local_5;
                            c_3 = _e300;
                            let _e302 = acc;
                            let _e303 = c_3;
                            let _e305 = glt_axes(_e303.xyz);
                            let _e311 = c_3;
                            acc = (_e302 + (vec4<f32>(_e305.x, _e305.y, _e305.z, 1f) * _e311.w));
                        }
                        continuing {
                            let _e258 = i_3;
                            i_3 = (_e258 + 1i);
                        }
                    }
                }
            }
            let _e315 = melt;
            let _e317 = melt;
            let _e319 = melt;
            if (max(_e315.x, max(_e317.y, _e319.z)) > 0f) {
                {
                    loop {
                        let _e327 = i_4;
                        if !((_e327 < glt_N)) {
                            break;
                        }
                        {
                            let _e333 = uv_1;
                            let _e334 = i_4;
                            let _e335 = glt_spot(_e334);
                            let _e337 = glt_ratio;
                            q_1 = ((_e333 - _e335) * vec2<f32>(_e337, 1f));
                            let _e342 = late;
                            if _e342 {
                                let _e343 = i_4;
                                let _e344 = glt_spot(_e343);
                                let _e345 = glt_getToColor(_e344);
                                local_6 = _e345;
                            } else {
                                let _e346 = i_4;
                                let _e347 = glt_spot(_e346);
                                let _e348 = glt_getFromColor(_e347);
                                local_6 = _e348;
                            }
                            let _e350 = local_6;
                            c_4 = _e350;
                            let _e352 = broad;
                            let _e353 = c_4;
                            let _e355 = glt_axes(_e353.xyz);
                            let _e361 = c_4;
                            let _e366 = q_1;
                            let _e367 = q_1;
                            broad = (_e352 + ((vec4<f32>(_e355.x, _e355.y, _e355.z, 1f) * _e361.w) * exp((-26f * dot(_e366, _e367)))));
                        }
                        continuing {
                            let _e330 = i_4;
                            i_4 = (_e330 + 1i);
                        }
                    }
                }
            }
            let _e373 = acc;
            let _e375 = acc;
            let _e381 = broad;
            let _e383 = broad;
            let _e387 = melt;
            y = mix((_e373.xyz / vec3(max(_e375.w, 0.0001f))), (_e381.xyz / vec3(_e383.w)), _e387);
            let _e389 = y;
            let _e390 = late;
            if _e390 {
                let _e391 = mb;
                local_7 = _e391;
            } else {
                let _e392 = ma;
                local_7 = _e392;
            }
            let _e394 = local_7;
            let _e396 = late;
            if _e396 {
                let _e397 = vb;
                local_8 = _e397;
            } else {
                let _e398 = va;
                local_8 = _e398;
            }
            let _e400 = local_8;
            y = (((_e389 - _e394) / _e400) * 0.22f);
        }
    }
    let _e404 = uv_1;
    let _e408 = glt_ratio;
    p_6 = ((_e404 - vec2(0.5f)) * vec2<f32>(_e408, 1f));
    let _e413 = glt_progress;
    t = (_e413 * 3.14159f);
    let _e418 = glt_ratio;
    let _e420 = t;
    let _e424 = t;
    center = vec2<f32>(((0.22f * _e418) * cos(_e420)), (0.1f * sin(_e424)));
    let _e435 = glt_ratio;
    let _e440 = p_6;
    let _e441 = center;
    disc = ((0.36f * min(1f, (0.4f + (0.5f * _e435)))) - length((_e440 - _e441)));
    let _e446 = t;
    let _e452 = t;
    d = vec2<f32>(cos(((_e446 * 0.5f) + 0.6f)), sin(((_e452 * 0.5f) + 0.6f)));
    let _e463 = p_6;
    let _e464 = d;
    let _e467 = t;
    band = (0.17f - abs((dot(_e463, _e464) - (0.1f * cos(_e467)))));
    let _e474 = t;
    let _e481 = t;
    e = vec2<f32>(cos(((-(_e474) * 0.7f) + 2.2f)), sin(((-(_e481) * 0.7f) + 2.2f)));
    let _e490 = p_6;
    let _e491 = e;
    let _e495 = t;
    plane = (dot(_e490, _e491) - (0.08f * sin((2f * _e495))));
    let _e505 = bend;
    aa = mix(vec3(0.02f), vec3(0.002f), _e505);
    let _e508 = aa;
    let _e510 = aa;
    let _e511 = y;
    let _e512 = plane;
    let _e513 = disc;
    let _e514 = band;
    let _e516 = bend;
    ink = smoothstep(-(_e508), _e510, mix(_e511, vec3<f32>(_e512, _e513, _e514), _e516));
    let _e522 = glt_progress;
    turn = smoothstep(0.37f, 0.63f, _e522);
    let _e525 = turn;
    let _e526 = sum;
    let _e529 = turn;
    let _e530 = sum;
    let _e534 = turn;
    let _e536 = sum;
    turn = ((_e525 * _e526.y) / ((_e529 * _e530.y) + ((1f - _e534) * _e536.x)));
    let _e542 = ink;
    ink = (((2f * _e542) - vec3(1f)) * vec3<f32>(1.15f, 1.25f, 1.4f));
    let _e552 = ma;
    let _e553 = va;
    let _e554 = ink;
    let _e557 = mb;
    let _e558 = vb;
    let _e559 = ink;
    let _e562 = turn;
    k_2 = mix((_e552 + (_e553 * _e554)), (_e557 + (_e558 * _e559)), vec3(_e562));
    let _e566 = k_2;
    let _e567 = glt_colorOf(_e566);
    col = _e567;
    loop {
        let _e577 = i_5;
        if !((_e577 < glt_N)) {
            break;
        }
        {
            let _e583 = turn;
            if (_e583 < 1f) {
                {
                    let _e586 = i_5;
                    let _e587 = glt_spot(_e586);
                    let _e588 = glt_getFromColor(_e587);
                    q_2 = _e588;
                    let _e590 = q_2;
                    let _e592 = col;
                    d_1 = (_e590.xyz - _e592);
                    let _e595 = pa;
                    let _e596 = q_2;
                    let _e597 = _e596.xyz;
                    let _e603 = q_2;
                    let _e607 = d_1;
                    let _e608 = d_1;
                    pa = (_e595 + (vec4<f32>(_e597.x, _e597.y, _e597.z, 1f) * ((_e603.w * exp((-30f * dot(_e607, _e608)))) + 0.00001f)));
                }
            }
            let _e617 = turn;
            if (_e617 > 0f) {
                {
                    let _e620 = i_5;
                    let _e621 = glt_spot(_e620);
                    let _e622 = glt_getToColor(_e621);
                    q_3 = _e622;
                    let _e624 = q_3;
                    let _e626 = col;
                    d_2 = (_e624.xyz - _e626);
                    let _e629 = pb;
                    let _e630 = q_3;
                    let _e631 = _e630.xyz;
                    let _e637 = q_3;
                    let _e641 = d_2;
                    let _e642 = d_2;
                    pb = (_e629 + (vec4<f32>(_e631.x, _e631.y, _e631.z, 1f) * ((_e637.w * exp((-30f * dot(_e641, _e642)))) + 0.00001f)));
                }
            }
        }
        continuing {
            let _e580 = i_5;
            i_5 = (_e580 + 1i);
        }
    }
    let _e651 = pa;
    let _e653 = pa;
    let _e659 = pb;
    let _e661 = pb;
    let _e667 = turn;
    let _e670 = glt_axes(mix((_e651.xyz / vec3(max(_e653.w, 0.00001f))), (_e659.xyz / vec3(max(_e661.w, 0.00001f))), vec3(_e667)));
    near = _e670;
    let _e672 = k_2;
    let _e674 = k_2;
    let _e676 = near;
    let _e686 = (mix(_e674.yz, _e676.yz, vec2(0.6f)) * 1.6f);
    k_2.y = _e686.x;
    k_2.z = _e686.y;
    let _e691 = k_2;
    let _e692 = glt_colorOf(_e691);
    col = clamp(_e692, vec3(0f), vec3(1f));
    let _e700 = glt_progress;
    let _e705 = glt_progress;
    flatness = (smoothstep(0f, 0.16f, _e700) * (1f - smoothstep(0.84f, 1f, _e705)));
    let _e710 = here;
    let _e712 = col;
    let _e713 = flatness;
    let _e715 = mix(_e710.xyz, _e712, vec3(_e713));
    let _e716 = a;
    let _e718 = b;
    let _e722 = glt_progress;
    return vec4<f32>(_e715.x, _e715.y, _e715.z, mix(_e716.w, _e718.w, smoothstep(0.34f, 0.66f, _e722)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
