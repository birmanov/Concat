// SPDX-License-Identifier: MIT
// CryoJets from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_jets: f32 = 5f;

const glt_chase: f32 = 0.5f;

const glt_fogColor: vec4<f32> = vec4<f32>(0.97f, 0.98f, 1f, 1f);

const glt_shadeColor: vec4<f32> = vec4<f32>(0.72f, 0.8f, 0.92f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_cjHash(p_4: f32) -> f32 {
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

fn glt_cjHash2_(v: vec2<f32>) -> f32 {
    var v_1: vec2<f32>;
    var v3_: vec3<f32>;

    v_1 = v;
    let _e9 = v_1;
    v3_ = fract((vec3<f32>(_e9.xyx) * 0.1031f));
    let _e16 = v3_;
    let _e17 = v3_;
    let _e18 = v3_;
    v3_ = (_e16 + vec3(dot(_e17, (_e18.yzx + vec3(33.33f)))));
    let _e26 = v3_;
    let _e28 = v3_;
    let _e31 = v3_;
    return fract(((_e26.x + _e28.y) * _e31.z));
}

fn glt_cjNoise(v_2: vec2<f32>) -> f32 {
    var v_3: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    v_3 = v_2;
    let _e9 = v_3;
    i = floor(_e9);
    let _e12 = v_3;
    f = fract(_e12);
    let _e15 = f;
    let _e16 = f;
    let _e20 = f;
    f = ((_e15 * _e16) * (vec2(3f) - (2f * _e20)));
    let _e25 = i;
    let _e26 = glt_cjHash2_(_e25);
    let _e27 = i;
    let _e32 = glt_cjHash2_((_e27 + vec2<f32>(1f, 0f)));
    let _e33 = f;
    let _e36 = i;
    let _e41 = glt_cjHash2_((_e36 + vec2<f32>(0f, 1f)));
    let _e42 = i;
    let _e47 = glt_cjHash2_((_e42 + vec2<f32>(1f, 1f)));
    let _e48 = f;
    let _e51 = f;
    return mix(mix(_e26, _e32, _e33.x), mix(_e41, _e47, _e48.x), _e51.y);
}

fn glt_cjFbm(v_4: vec2<f32>) -> f32 {
    var v_5: vec2<f32>;
    var s: f32 = 0f;
    var w: f32 = 0.5f;
    var i_1: i32 = 0i;

    v_5 = v_4;
    loop {
        let _e15 = i_1;
        if !((_e15 < 4i)) {
            break;
        }
        {
            let _e22 = s;
            let _e23 = w;
            let _e24 = v_5;
            let _e25 = glt_cjNoise(_e24);
            s = (_e22 + (_e23 * _e25));
            let _e36 = v_5;
            v_5 = ((mat2x2<f32>(vec2<f32>(1.6f, 1.2f), vec2<f32>(-1.2f, 1.6f)) * _e36) + vec2(5.3f));
            let _e41 = w;
            w = (_e41 * 0.5f);
        }
        continuing {
            let _e19 = i_1;
            i_1 = (_e19 + 1i);
        }
    }
    let _e44 = s;
    return (_e44 / 0.9375f);
}

fn glt_cjGrow(a: f32, y: f32, sp: f32) -> f32 {
    var a_1: f32;
    var y_1: f32;
    var sp_1: f32;

    a_1 = a;
    y_1 = y;
    sp_1 = sp;
    let _e13 = sp_1;
    let _e16 = a_1;
    let _e19 = a_1;
    let _e21 = a_1;
    let _e25 = y_1;
    let _e28 = a_1;
    let _e32 = sp_1;
    return (_e13 * (1f - exp((-(((0.08f + _e16) + ((30f * _e19) * _e21))) - ((_e25 * (0.2f + (0.6f * _e28))) / _e32)))));
}

fn glt_cjTop(a_2: f32) -> f32 {
    var a_3: f32;

    a_3 = a_2;
    let _e11 = a_3;
    return (1.7f * (1f - exp((-(_e11) * 9f))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_6: f32;
    var n: f32;
    var sp_2: f32;
    var P: vec2<f32>;
    var k0_: f32;
    var minOff: f32;
    var span: f32 = 0.17f;
    var fog: f32 = 0f;
    var lit: f32 = 0f;
    var wsum: f32 = 0f;
    var rev: f32 = 0f;
    var j: i32 = -1i;
    var k: f32;
    var valid: f32;
    var dx: f32;
    var order: f32;
    var t0_: f32;
    var a_4: f32;
    var an: f32;
    var x: f32;
    var rise: f32;
    var yc: f32;
    var top: f32;
    var grow: f32;
    var c0_: f32;
    var h: f32;
    var q: vec2<f32>;
    var b: f32;
    var y_2: f32;
    var m: f32;
    var erode: f32;
    var d: f32;
    var aR: f32;
    var topR: f32;
    var r: f32;
    var base: vec4<f32>;
    var c: vec4<f32>;

    uv_1 = uv;
    let _e9 = glt_progress;
    p_6 = _e9;
    let _e12 = glt_ratio;
    n = max(2f, floor(((glt_jets * sqrt((_e12 / 1.778f))) + 0.5f)));
    let _e22 = glt_ratio;
    let _e23 = n;
    sp_2 = (_e22 / _e23);
    let _e26 = uv_1;
    let _e28 = glt_ratio;
    let _e30 = uv_1;
    P = vec2<f32>((_e26.x * _e28), _e30.y);
    let _e34 = P;
    let _e36 = sp_2;
    k0_ = floor((_e34.x / _e36));
    let _e42 = n;
    minOff = (0.5f - (0.5f * (_e42 - (floor((_e42 / 2f)) * 2f))));
    loop {
        let _e68 = j;
        if !((_e68 <= 1i)) {
            break;
        }
        {
            let _e75 = k0_;
            let _e76 = j;
            k = (_e75 + f32(_e76));
            let _e81 = k;
            let _e83 = k;
            let _e84 = n;
            valid = (step(0f, _e81) * step(_e83, (_e84 - 1f)));
            let _e90 = P;
            let _e92 = k;
            let _e95 = sp_2;
            dx = (_e90.x - ((_e92 + 0.5f) * _e95));
            let _e99 = k;
            let _e103 = n;
            let _e107 = minOff;
            let _e110 = n;
            let _e114 = minOff;
            order = ((abs(((_e99 + 0.5f) - (0.5f * _e103))) - _e107) / max((((0.5f * _e110) - 0.5f) - _e114), 0.5f));
            let _e120 = span;
            let _e121 = order;
            let _e125 = k;
            let _e128 = glt_cjHash((_e125 + 7f));
            t0_ = ((_e120 * _e121) * (0.85f + (0.15f * _e128)));
            let _e133 = p_6;
            let _e134 = t0_;
            a_4 = max((_e133 - _e134), 0f);
            let _e139 = a_4;
            let _e141 = t0_;
            an = (_e139 / (1f - _e141));
            let _e145 = an;
            x = (max((_e145 - 0.12f), 0f) / 0.88f);
            let _e154 = x;
            let _e158 = x;
            rise = ((1.05f * _e154) * (0.6f + (0.4f * _e158)));
            let _e163 = P;
            let _e165 = rise;
            yc = (_e163.y - _e165);
            let _e168 = a_4;
            let _e169 = glt_cjTop(_e168);
            top = _e169;
            let _e171 = a_4;
            let _e172 = yc;
            let _e175 = sp_2;
            let _e176 = glt_cjGrow(_e171, max(_e172, 0f), _e175);
            grow = _e176;
            let _e180 = sp_2;
            c0_ = (0.1f + (0.4f * _e180));
            let _e185 = yc;
            let _e188 = c0_;
            let _e192 = yc;
            let _e195 = c0_;
            h = (log((1f + (max(_e185, 0f) / _e188))) + (min(_e192, 0f) / _e195));
            let _e199 = dx;
            let _e200 = grow;
            let _e204 = k;
            let _e205 = glt_cjHash(_e204);
            let _e209 = h;
            let _e212 = a_4;
            let _e216 = k;
            q = vec2<f32>((((_e199 / _e200) * 1.6f) + (_e205 * 9f)), (((_e209 * 3.4f) - (_e212 * 9f)) + (_e216 * 3.7f)));
            let _e222 = q;
            let _e223 = glt_cjFbm(_e222);
            b = _e223;
            let _e225 = yc;
            let _e226 = b;
            let _e231 = top;
            y_2 = (_e225 + (((_e226 - 0.5f) * 0.3f) * _e231));
            let _e238 = dx;
            let _e240 = grow;
            let _e242 = b;
            let _e251 = top;
            let _e254 = top;
            let _e255 = y_2;
            m = ((1f - smoothstep(0.6f, 1.05f, ((abs(_e238) / _e240) + ((_e242 - 0.5f) * 1.4f)))) * (1f - smoothstep((_e251 - 0.25f), _e254, _e255)));
            let _e260 = m;
            let _e264 = dx;
            let _e266 = sp_2;
            let _e273 = yc;
            let _e274 = b;
            let _e279 = rise;
            m = (_e260 * ((1f - smoothstep(1.2f, 1.45f, (abs(_e264) / _e266))) * smoothstep(-0.15f, 0f, (_e273 + (((_e274 - 0.5f) * 0.5f) * min((_e279 * 4f), 1f))))));
            let _e292 = an;
            let _e294 = an;
            let _e296 = an;
            let _e297 = an;
            erode = (-0.4f + ((0.7f * _e292) * (sqrt(_e294) + (_e296 * _e297))));
            let _e303 = erode;
            let _e304 = erode;
            let _e307 = m;
            let _e310 = b;
            let _e316 = m;
            let _e319 = valid;
            d = ((smoothstep(_e303, (_e304 + 0.28f), (_e307 * smoothstep(0.15f, 0.85f, _e310))) * smoothstep(0f, 0.2f, _e316)) * _e319);
            let _e324 = fog;
            let _e327 = d;
            fog = (1f - ((1f - _e324) * (1f - _e327)));
            let _e331 = lit;
            let _e332 = d;
            let _e333 = b;
            lit = (_e331 + (_e332 * _e333));
            let _e336 = wsum;
            let _e337 = d;
            wsum = (_e336 + _e337);
            let _e339 = a_4;
            aR = min(_e339, 0.3f);
            let _e343 = aR;
            let _e344 = glt_cjTop(_e343);
            topR = (_e344 - 0.45f);
            let _e351 = dx;
            let _e353 = aR;
            let _e354 = P;
            let _e356 = sp_2;
            let _e357 = glt_cjGrow(_e353, _e354.y, _e356);
            let _e362 = topR;
            let _e365 = topR;
            let _e366 = P;
            r = ((1f - smoothstep(0.6f, 0.7f, (abs(_e351) / _e357))) * (1f - smoothstep((_e362 - 0.1f), _e365, _e366.y)));
            let _e372 = rev;
            let _e373 = r;
            let _e374 = valid;
            rev = max(_e372, (_e373 * _e374));
        }
        continuing {
            let _e72 = j;
            j = (_e72 + 1i);
        }
    }
    let _e377 = rev;
    let _e380 = p_6;
    rev = max(_e377, smoothstep(0.6f, 0.85f, _e380));
    let _e383 = uv_1;
    let _e384 = glt_getFromColor(_e383);
    let _e385 = uv_1;
    let _e386 = glt_getToColor(_e385);
    let _e387 = rev;
    base = mix(_e384, _e386, vec4(_e387));
    let _e393 = lit;
    let _e394 = wsum;
    let _e401 = uv_1;
    c = mix(glt_shadeColor, glt_fogColor, vec4((smoothstep(0.35f, 0.7f, (_e393 / max(_e394, 0.001f))) * (0.75f + (0.25f * _e401.y)))));
    let _e409 = base;
    let _e410 = c;
    let _e411 = fog;
    return mix(_e409, _e410, vec4(_e411));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
