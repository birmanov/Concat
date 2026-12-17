// SPDX-License-Identifier: MIT
// SkyLanterns from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_dusk: f32 = 0.85f;

const glt_glow: f32 = 0.8f;

const glt_flame: vec3<f32> = vec3<f32>(1f, 0.66f, 0.28f);

const glt_COUNT: i32 = 18i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(p_4: f32) -> f32 {
    var p_5: f32;

    p_5 = p_4;
    let _e9 = p_5;
    p_5 = fract((_e9 * 0.1031f));
    let _e13 = p_5;
    let _e14 = p_5;
    p_5 = (_e13 * (_e14 + 33.33f));
    let _e18 = p_5;
    let _e19 = p_5;
    let _e20 = p_5;
    p_5 = (_e18 * (_e19 + _e20));
    let _e23 = p_5;
    return fract(_e23);
}

fn glt_profile(y: f32, lip: f32) -> f32 {
    var y_1: f32;
    var lip_1: f32;
    var v: f32;
    var t: f32;
    var b: f32;
    var w: f32;
    var m: f32;

    y_1 = y;
    lip_1 = lip;
    let _e11 = y_1;
    v = clamp(_e11, -1f, 1f);
    let _e17 = v;
    t = max(_e17, 0f);
    let _e21 = v;
    b = max(-(_e21), 0f);
    let _e28 = t;
    let _e29 = t;
    let _e31 = t;
    let _e33 = t;
    let _e42 = b;
    let _e44 = b;
    w = ((0.72f * sqrt(max((1f - (((_e28 * _e29) * _e31) * _e33)), 0f))) * (1f - ((0.3f * _e42) * _e44)));
    let _e49 = lip_1;
    let _e52 = v;
    let _e56 = lip_1;
    m = (max(((_e49 - 1f) - _e52), 0f) / _e56);
    let _e59 = w;
    let _e61 = m;
    let _e62 = m;
    return (_e59 * sqrt(max((1f - (_e61 * _e62)), 0f)));
}

fn glt_steep(y_2: f32, lip_2: f32) -> f32 {
    var y_3: f32;
    var lip_3: f32;
    var g: f32;

    y_3 = y_2;
    lip_3 = lip_2;
    let _e11 = y_3;
    let _e14 = lip_3;
    let _e15 = glt_profile((_e11 + 0.01f), _e14);
    let _e16 = y_3;
    let _e19 = lip_3;
    let _e20 = glt_profile((_e16 - 0.01f), _e19);
    g = ((_e15 - _e20) * 50f);
    let _e26 = g;
    let _e27 = g;
    return sqrt((1f + (_e26 * _e27)));
}

fn glt_paper(l: vec2<f32>, w_1: f32, k: f32, lip_4: f32, flick: f32) -> vec4<f32> {
    var l_1: vec2<f32>;
    var w_2: f32;
    var k_1: f32;
    var lip_5: f32;
    var flick_1: f32;
    var mouth: f32;
    var local: f32;
    var x: f32;
    var turn: f32;
    var bx: f32;
    var crop: vec2<f32>;
    var c: vec4<f32>;
    var f: vec2<f32>;
    var core: f32;
    var lit: vec3<f32>;
    var e: vec2<f32>;
    var r: f32;
    var inside: f32;
    var hole: vec3<f32>;

    l_1 = l;
    w_2 = w_1;
    k_1 = k;
    lip_5 = lip_4;
    flick_1 = flick;
    let _e17 = glt_ratio;
    let _e18 = lip_5;
    let _e21 = lip_5;
    let _e22 = glt_profile((_e18 - 1f), _e21);
    let _e23 = k_1;
    mouth = mix(_e17, _e22, _e23);
    let _e26 = l_1;
    let _e28 = l_1;
    let _e30 = lip_5;
    if (_e28.y < (_e30 - 1f)) {
        let _e34 = mouth;
        local = _e34;
    } else {
        let _e35 = w_2;
        local = _e35;
    }
    let _e37 = local;
    x = clamp((_e26.x / max(_e37, 0.0001f)), -1f, 1f);
    let _e46 = x;
    turn = asin((_e46 * 0.999f));
    let _e51 = x;
    let _e52 = turn;
    let _e55 = k_1;
    bx = mix(_e51, (_e52 * 0.6366f), _e55);
    let _e61 = glt_ratio;
    let _e63 = glt_ratio;
    let _e70 = k_1;
    crop = mix(vec2(1f), min(vec2<f32>((0.8f / _e61), (_e63 / 0.8f)), vec2(1f)), vec2(_e70));
    let _e76 = bx;
    let _e77 = l_1;
    let _e81 = crop;
    let _e90 = glt_getFromColor(clamp((vec2(0.5f) + ((0.5f * vec2<f32>(_e76, _e77.y)) * _e81)), vec2(0f), vec2(1f)));
    c = _e90;
    let _e92 = l_1;
    f = ((_e92 + vec2<f32>(0f, 0.7f)) * vec2<f32>(1.25f, 0.72f));
    let _e102 = f;
    let _e103 = f;
    let _e107 = flick_1;
    core = (exp(-(dot(_e102, _e103))) * _e107);
    let _e110 = c;
    let _e147 = core;
    lit = (((_e110.xyz * 0.75f) + vec3<f32>(0.2f, 0.13200001f, 0.056f)) * mix(vec3<f32>(0.7f, 0.58f, 0.56f), vec3<f32>(1.8499999f, 1.408f, 0.91400003f), vec3(_e147)));
    let _e152 = lit;
    let _e163 = core;
    let _e165 = core;
    lit = (_e152 + ((vec3<f32>(0.3f, 0.19800001f, 0.08400001f) * _e163) * _e165));
    let _e168 = lit;
    let _e171 = x;
    let _e173 = x;
    let _e175 = x;
    let _e177 = x;
    lit = (_e168 * (1f - ((((0.45f * _e171) * _e173) * _e175) * _e177)));
    let _e181 = lit;
    let _e186 = l_1;
    lit = (_e181 * (1f - (0.13f * smoothstep(0.88f, 1f, cos((_e186.y * 20f))))));
    let _e195 = lit;
    let _e200 = turn;
    lit = (_e195 * (1f - (0.07f * smoothstep(0.92f, 1f, cos((_e200 * 9f))))));
    let _e208 = l_1;
    let _e210 = mouth;
    let _e212 = l_1;
    let _e216 = lip_5;
    let _e218 = lip_5;
    e = vec2<f32>((_e208.x / _e210), (((_e212.y + 1f) - _e216) / _e218));
    let _e222 = e;
    r = length(_e222);
    let _e228 = r;
    inside = (1f - smoothstep(0.82f, 0.92f, _e228));
    let _e234 = e;
    let _e235 = e;
    let _e244 = flick_1;
    hole = ((glt_flame * (0.45f + (0.95f * exp((-(dot(_e234, _e235)) * 2.5f))))) * _e244);
    let _e247 = lit;
    let _e265 = r;
    lit = mix(_e247, vec3<f32>(0.45f, 0.23760001f, 0.08400001f), vec3((1f - smoothstep(0.98f, 1.06f, _e265))));
    let _e270 = lit;
    let _e271 = hole;
    let _e272 = inside;
    lit = mix(_e270, _e271, vec3(_e272));
    let _e275 = c;
    let _e277 = lit;
    let _e278 = k_1;
    let _e281 = c;
    let _e283 = (mix(_e275.xyz, _e277, vec3(_e278)) * _e281.w);
    let _e284 = c;
    return vec4<f32>(_e283.x, _e283.y, _e283.z, _e284.w);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_6: f32;
    var asp: vec2<f32>;
    var q: vec2<f32>;
    var side: f32;
    var night: f32;
    var c_1: vec4<f32>;
    var lum: f32;
    var moon: vec3<f32>;
    var halo: vec3<f32> = vec3(0f);
    var i: i32 = 0i;
    var f_1: f32;
    var z: f32;
    var sz: f32;
    var t_1: f32;
    var v_1: f32;
    var x_1: f32;
    var y_4: f32;
    var d: vec2<f32>;
    var sw: f32;
    var on: f32;
    var flick_2: f32;
    var w_3: f32;
    var m_1: f32;
    var s: vec4<f32>;
    var k_2: f32;
    var up: f32;
    var S: f32;
    var lip_6: f32;
    var pos: vec2<f32>;
    var d_1: vec2<f32>;
    var sw_1: f32;
    var flick_3: f32;
    var w_4: f32;
    var slack: f32;
    var m_2: f32;
    var s_1: vec4<f32>;
    var local_1: vec4<f32>;

    uv_1 = uv;
    let _e9 = glt_progress;
    p_6 = _e9;
    let _e11 = glt_ratio;
    asp = vec2<f32>(_e11, 1f);
    let _e15 = uv_1;
    let _e19 = asp;
    q = ((_e15 - vec2(0.5f)) * _e19);
    let _e22 = glt_ratio;
    side = min(_e22, 1f);
    let _e28 = p_6;
    let _e33 = p_6;
    night = (smoothstep(0f, 0.25f, _e28) * (1f - smoothstep(0.66f, 1f, _e33)));
    let _e38 = uv_1;
    let _e39 = glt_getToColor(_e38);
    c_1 = _e39;
    let _e41 = c_1;
    lum = dot(_e41.xyz, vec3<f32>(0.299f, 0.587f, 0.114f));
    let _e49 = lum;
    let _e51 = c_1;
    moon = ((mix(vec3(_e49), _e51.xyz, vec3(0.6f)) * vec3<f32>(0.32f, 0.42f, 0.78f)) + vec3<f32>(0.02f, 0.03f, 0.08f));
    let _e67 = c_1;
    let _e69 = c_1;
    let _e71 = moon;
    let _e72 = night;
    let _e76 = c_1;
    let _e78 = (mix(_e69.xyz, _e71, vec3((glt_dusk * _e72))) * _e76.w);
    c_1.x = _e78.x;
    c_1.y = _e78.y;
    c_1.z = _e78.z;
    loop {
        let _e90 = i;
        if !((_e90 < glt_COUNT)) {
            break;
        }
        {
            let _e96 = i;
            f_1 = f32(_e96);
            let _e101 = f_1;
            z = (0.2f + ((0.8f * _e101) / 17f));
            let _e112 = z;
            let _e113 = z;
            let _e116 = side;
            sz = (mix(0.028f, 0.115f, (_e112 * _e113)) * mix(_e116, 1f, 0.15f));
            let _e122 = p_6;
            let _e126 = f_1;
            let _e129 = glt_hash((_e126 + 3f));
            t_1 = ((_e122 - 0.17f) - (0.2f * _e129));
            let _e133 = t_1;
            if (_e133 <= 0f) {
                continue;
            }
            let _e136 = f_1;
            v_1 = ((fract(((_e136 * 0.618034f) + 0.2f)) * 2f) - 1f);
            let _e148 = glt_ratio;
            let _e152 = v_1;
            let _e155 = v_1;
            let _e159 = v_1;
            let _e165 = z;
            x_1 = (((0.5f * (_e148 + 0.06f)) * sign(_e152)) * mix(abs(_e155), (0.5f + (0.5f * abs(_e159))), smoothstep(0.25f, 0.5f, _e165)));
            let _e170 = x_1;
            let _e172 = side;
            let _e174 = p_6;
            let _e177 = f_1;
            x_1 = (_e170 + ((0.025f * _e172) * sin(((_e174 * 8f) + (_e177 * 2.1f)))));
            let _e187 = sz;
            let _e190 = t_1;
            let _e193 = z;
            let _e199 = t_1;
            let _e201 = t_1;
            y_4 = (((-0.5f - (1.3f * _e187)) + (_e190 * (1.5f + (1.4f * _e193)))) + ((0.7f * _e199) * _e201));
            let _e205 = q;
            let _e206 = x_1;
            let _e207 = y_4;
            d = (_e205 - vec2<f32>(_e206, _e207));
            let _e212 = p_6;
            let _e215 = f_1;
            sw = (0.1f * sin(((_e212 * 9f) + (_e215 * 1.7f))));
            let _e222 = d;
            let _e224 = sw;
            let _e225 = d;
            let _e229 = d;
            let _e231 = sw;
            let _e232 = d;
            let _e237 = sz;
            d = (vec2<f32>((_e222.x + (_e224 * _e225.y)), (_e229.y - (_e231 * _e232.x))) / vec2(_e237));
            let _e242 = t_1;
            on = smoothstep(0f, 0.06f, _e242);
            let _e247 = p_6;
            let _e250 = f_1;
            flick_2 = (0.92f + (0.08f * sin(((_e247 * 60f) + (_e250 * 4f)))));
            let _e258 = halo;
            let _e259 = on;
            let _e262 = d;
            let _e263 = d;
            let _e271 = d;
            let _e280 = flick_2;
            halo = (_e258 + (((_e259 * glt_flame) * ((0.3f * exp((-(dot(_e262, _e263)) * 0.55f))) + (0.06f * exp((-(length(_e271)) * 0.7f))))) * _e280));
            let _e283 = d;
            let _e288 = d;
            if ((abs(_e283.x) < 0.8f) && (abs(_e288.y) < 1f)) {
                {
                    let _e294 = d;
                    let _e297 = glt_profile(_e294.y, 0.09f);
                    w_3 = _e297;
                    let _e301 = sz;
                    let _e303 = d;
                    let _e306 = glt_steep(_e303.y, 0.09f);
                    let _e308 = w_3;
                    let _e309 = d;
                    m_1 = smoothstep(0f, ((0.003f / _e301) * _e306), (_e308 - abs(_e309.x)));
                    let _e315 = d;
                    let _e316 = w_3;
                    let _e319 = flick_2;
                    let _e320 = glt_paper(_e315, _e316, 1f, 0.09f, _e319);
                    s = _e320;
                    let _e322 = s;
                    let _e324 = s;
                    let _e327 = s;
                    let _e339 = s;
                    let _e344 = z;
                    let _e347 = mix(_e324.xyz, (((0.75f * _e327.xyz) * vec3<f32>(0.8f, 0.85f, 1f)) + (vec3<f32>(0.03f, 0.03f, 0.06f) * _e339.w)), vec3((1f - _e344)));
                    s.x = _e347.x;
                    s.y = _e347.y;
                    s.z = _e347.z;
                    let _e354 = s;
                    let _e355 = m_1;
                    let _e357 = c_1;
                    let _e359 = s;
                    let _e361 = m_1;
                    c_1 = ((_e354 * _e355) + (_e357 * (1f - (_e359.w * _e361))));
                }
            }
        }
        continuing {
            let _e93 = i;
            i = (_e93 + 1i);
        }
    }
    let _e368 = p_6;
    k_2 = smoothstep(0.01f, 0.3f, _e368);
    let _e373 = p_6;
    up = smoothstep(0.2f, 0.92f, _e373);
    let _e378 = side;
    let _e382 = p_6;
    S = mix(0.5f, (0.15f * _e378), smoothstep(0f, 0.6f, _e382));
    let _e387 = k_2;
    lip_6 = max((0.09f * _e387), 0.001f);
    let _e393 = glt_ratio;
    let _e397 = p_6;
    let _e401 = side;
    let _e403 = p_6;
    let _e408 = k_2;
    let _e412 = up;
    let _e414 = up;
    let _e417 = up;
    let _e421 = k_2;
    let _e424 = up;
    pos = vec2<f32>((((0.26f * _e393) * smoothstep(0.08f, 0.55f, _e397)) + (((0.03f * _e401) * sin((_e403 * 8f))) * _e408)), ((((1f * _e412) * _e414) + (0.1f * _e417)) - ((0.03f * _e421) * (1f - _e424))));
    let _e430 = q;
    let _e431 = pos;
    d_1 = (_e430 - _e431);
    let _e435 = p_6;
    let _e440 = k_2;
    sw_1 = ((0.08f * sin((_e435 * 9f))) * _e440);
    let _e443 = d_1;
    let _e445 = sw_1;
    let _e446 = d_1;
    let _e450 = d_1;
    let _e452 = sw_1;
    let _e453 = d_1;
    let _e458 = S;
    d_1 = (vec2<f32>((_e443.x + (_e445 * _e446.y)), (_e450.y - (_e452 * _e453.x))) / vec2(_e458));
    let _e463 = p_6;
    flick_3 = (0.94f + (0.06f * sin((_e463 * 50f))));
    let _e470 = glt_ratio;
    let _e471 = d_1;
    let _e473 = lip_6;
    let _e474 = glt_profile(_e471.y, _e473);
    let _e475 = k_2;
    w_4 = mix(_e470, _e474, _e475);
    let _e479 = S;
    let _e482 = k_2;
    let _e489 = p_6;
    slack = (((0.004f / _e479) * (1f - _e482)) + (0.03f * (1f - smoothstep(0f, 0.05f, _e489))));
    let _e497 = S;
    let _e500 = d_1;
    let _e502 = lip_6;
    let _e503 = glt_steep(_e500.y, _e502);
    let _e504 = k_2;
    let _e507 = w_4;
    let _e508 = slack;
    let _e510 = d_1;
    let _e517 = S;
    let _e520 = slack;
    let _e522 = d_1;
    m_2 = (smoothstep(0f, ((0.004f / _e497) * mix(1f, _e503, _e504)), ((_e507 + _e508) - abs(_e510.x))) * smoothstep(0f, (0.004f / _e517), ((1f + _e520) - abs(_e522.y))));
    let _e529 = halo;
    let _e530 = k_2;
    let _e533 = d_1;
    let _e534 = d_1;
    let _e542 = d_1;
    let _e551 = flick_3;
    halo = (_e529 + (((_e530 * glt_flame) * ((0.5f * exp((-(dot(_e533, _e534)) * 0.5f))) + (0.12f * exp((-(length(_e542)) * 0.6f))))) * _e551));
    let _e554 = c_1;
    let _e556 = c_1;
    let _e558 = night;
    let _e562 = halo;
    let _e565 = c_1;
    let _e568 = c_1;
    let _e573 = (_e556.xyz + ((((glt_glow * _e558) * 0.55f) * _e562) * (vec3((0.35f * _e565.w)) + _e568.xyz)));
    c_1.x = _e573.x;
    c_1.y = _e573.y;
    c_1.z = _e573.z;
    let _e580 = d_1;
    let _e581 = w_4;
    let _e582 = k_2;
    let _e583 = lip_6;
    let _e584 = flick_3;
    let _e585 = glt_paper(_e580, _e581, _e582, _e583, _e584);
    s_1 = _e585;
    let _e587 = s_1;
    let _e588 = m_2;
    let _e590 = c_1;
    let _e592 = m_2;
    let _e594 = s_1;
    let _e596 = k_2;
    c_1 = ((_e587 * _e588) + (_e590 * (1f - (_e592 * mix(1f, _e594.w, _e596)))));
    let _e602 = c_1;
    if (_e602.w > 0f) {
        let _e606 = c_1;
        let _e608 = c_1;
        let _e611 = (_e606.xyz / vec3(_e608.w));
        let _e612 = c_1;
        local_1 = vec4<f32>(_e611.x, _e611.y, _e611.z, _e612.w);
    } else {
        local_1 = vec4(0f);
    }
    let _e621 = local_1;
    return _e621;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
