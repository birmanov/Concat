// SPDX-License-Identifier: MIT
// SparkCurtain from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_density: f32 = 0.6f;

const glt_streak: f32 = 0.5f;

const glt_hotColor: vec4<f32> = vec4<f32>(1f, 0.9f, 0.62f, 1f);

const glt_coolColor: vec4<f32> = vec4<f32>(1f, 0.42f, 0.08f, 1f);

const glt_SPREAD: f32 = 0.1f;

const glt_BURN: f32 = 0.6f;

const glt_V0_: f32 = 2.5f;

const glt_G: f32 = 12f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_scHash(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e13 = p_5;
    p3_ = fract((vec3<f32>(_e13.xyx) * 0.1031f));
    let _e20 = p3_;
    let _e21 = p3_;
    let _e22 = p3_;
    p3_ = (_e20 + vec3(dot(_e21, (_e22.yzx + vec3(33.33f)))));
    let _e30 = p3_;
    let _e32 = p3_;
    let _e35 = p3_;
    return fract(((_e30.x + _e32.y) * _e35.z));
}

fn glt_scNoise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e13 = p_7;
    i = floor(_e13);
    let _e16 = p_7;
    let _e17 = i;
    f = (_e16 - _e17);
    let _e20 = f;
    let _e21 = f;
    let _e25 = f;
    f = ((_e20 * _e21) * (vec2(3f) - (2f * _e25)));
    let _e30 = i;
    let _e31 = glt_scHash(_e30);
    let _e32 = i;
    let _e37 = glt_scHash((_e32 + vec2<f32>(1f, 0f)));
    let _e38 = f;
    let _e41 = i;
    let _e46 = glt_scHash((_e41 + vec2<f32>(0f, 1f)));
    let _e47 = i;
    let _e52 = glt_scHash((_e47 + vec2<f32>(1f, 1f)));
    let _e53 = f;
    let _e56 = f;
    return mix(mix(_e31, _e37, _e38.x), mix(_e46, _e52, _e53.x), _e56.y);
}

fn glt_scIgnite(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e13 = x_1;
    return ((glt_SPREAD * abs((_e13 - 0.5f))) * 2f);
}

fn glt_scEmit(te: f32, ign: f32) -> f32 {
    var te_1: f32;
    var ign_1: f32;

    te_1 = te;
    ign_1 = ign;
    let _e15 = ign_1;
    let _e16 = ign_1;
    let _e19 = te_1;
    let _e22 = ign_1;
    let _e26 = ign_1;
    let _e28 = te_1;
    return (smoothstep(_e15, (_e16 + 0.025f), _e19) * (1f - smoothstep(((_e22 + glt_BURN) - 0.1f), (_e26 + glt_BURN), _e28)));
}

fn glt_scAge(y: f32) -> f32 {
    var y_1: f32;
    var d: f32;

    y_1 = y;
    let _e14 = y_1;
    d = (1f - _e14);
    let _e23 = d;
    return ((sqrt((6.25f + (24f * _e23))) - glt_V0_) / glt_G);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t: f32;
    var age: f32;
    var te_2: f32;
    var ign_2: f32;
    var v: f32;
    var sparks: f32 = 0f;
    var glow: f32 = 0f;
    var shutter: f32 = 0.009f;
    var l: i32 = 0i;
    var fl: f32;
    var cw: f32;
    var period: f32;
    var px: f32;
    var ci: f32;
    var win: f32;
    var ph: f32;
    var q: f32;
    var k: f32;
    var f_1: f32;
    var j: i32;
    var kk: f32;
    var ff: f32;
    var h1_: f32;
    var h2_: f32;
    var h3_: f32;
    var sx: f32;
    var dx: f32;
    var emitT: f32;
    var on: f32;
    var dt: f32;
    var dy: f32;
    var w: f32;
    var tail: f32;
    var b: f32;
    var cool: f32;
    var curtain: f32;
    var passed: f32;
    var nq: vec2<f32>;
    var n: f32;
    var m: f32;
    var ca: vec4<f32>;
    var cb: vec4<f32>;
    var bg: vec4<f32>;
    var hot: vec4<f32> = vec4<f32>(1f, 0.9f, 0.62f, 1f);
    var warm: vec4<f32> = vec4<f32>(1f, 0.42f, 0.08f, 1f);
    var fr: f32;
    var front: f32;
    var fy: f32;
    var burning: f32;
    var fuse: f32;
    var light: vec4<f32>;
    var prem: vec3<f32>;
    var alpha: f32;
    var local: vec3<f32>;

    uv_1 = uv;
    let _e13 = glt_progress;
    t = _e13;
    let _e15 = uv_1;
    let _e17 = glt_scAge(_e15.y);
    age = _e17;
    let _e19 = t;
    let _e20 = age;
    te_2 = (_e19 - _e20);
    let _e23 = uv_1;
    let _e25 = glt_scIgnite(_e23.x);
    ign_2 = _e25;
    let _e27 = age;
    v = (glt_V0_ + (glt_G * _e27));
    loop {
        let _e43 = l;
        if !((_e43 < 3i)) {
            break;
        }
        {
            let _e50 = l;
            fl = f32(_e50);
            let _e55 = fl;
            cw = (0.008f + (0.003f * _e55));
            let _e61 = fl;
            period = (0.011f + (0.005f * _e61));
            let _e65 = uv_1;
            let _e67 = glt_ratio;
            let _e70 = fl;
            px = ((_e65.x * _e67) + (0.37f * _e70));
            let _e74 = px;
            let _e75 = cw;
            ci = floor((_e74 / _e75));
            let _e82 = px;
            let _e83 = cw;
            let _e85 = ci;
            win = (1f - smoothstep(0.3f, 0.5f, abs((((_e82 / _e83) - _e85) - 0.5f))));
            let _e93 = ci;
            let _e95 = fl;
            let _e98 = glt_scHash(vec2<f32>(_e93, (3.1f + _e95)));
            ph = _e98;
            let _e100 = te_2;
            let _e101 = period;
            let _e103 = ph;
            q = ((_e100 / _e101) + _e103);
            let _e106 = q;
            k = floor(_e106);
            let _e109 = q;
            let _e110 = k;
            f_1 = (_e109 - _e110);
            j = 0i;
            loop {
                let _e115 = j;
                if !((_e115 < 3i)) {
                    break;
                }
                {
                    let _e122 = k;
                    let _e123 = j;
                    kk = (_e122 - f32(_e123));
                    let _e127 = f_1;
                    let _e128 = j;
                    ff = (_e127 + f32(_e128));
                    let _e132 = ci;
                    let _e133 = kk;
                    let _e138 = fl;
                    let _e141 = glt_scHash(vec2<f32>(_e132, (((_e133 * 1.37f) + 11f) + _e138)));
                    h1_ = _e141;
                    let _e143 = ci;
                    let _e146 = fl;
                    let _e148 = kk;
                    let _e152 = glt_scHash(vec2<f32>(((_e143 + 27f) + _e146), (_e148 * 0.73f)));
                    h2_ = _e152;
                    let _e154 = ci;
                    let _e159 = fl;
                    let _e161 = kk;
                    let _e163 = glt_scHash(vec2<f32>((((_e154 * 0.31f) + 41f) + _e159), _e161));
                    h3_ = _e163;
                    let _e165 = ci;
                    let _e169 = h1_;
                    let _e175 = h3_;
                    let _e179 = age;
                    let _e182 = cw;
                    sx = ((((_e165 + 0.5f) + (0.3f * (_e169 - 0.5f))) + ((0.8f * (_e175 - 0.5f)) * _e179)) * _e182);
                    let _e185 = px;
                    let _e186 = sx;
                    dx = (_e185 - _e186);
                    let _e189 = kk;
                    let _e190 = ph;
                    let _e192 = period;
                    emitT = ((_e189 - _e190) * _e192);
                    let _e196 = emitT;
                    let _e197 = sx;
                    let _e199 = fl;
                    let _e202 = glt_ratio;
                    let _e204 = glt_scIgnite(((_e197 - (0.37f * _e199)) / _e202));
                    let _e205 = glt_scEmit(_e196, _e204);
                    let _e208 = h2_;
                    let _e212 = h1_;
                    on = step((1f - (glt_density * _e205)), (((_e208 * 0.998f) + (0.001f * _e212)) + 0.001f));
                    let _e219 = ff;
                    let _e220 = period;
                    dt = (_e219 * _e220);
                    let _e223 = dt;
                    let _e224 = v;
                    dy = (_e223 * _e224);
                    let _e229 = h3_;
                    w = (0.0008f + (0.0005f * _e229));
                    let _e233 = dt;
                    let _e235 = shutter;
                    let _e241 = ff;
                    tail = (exp((-(_e233) / _e235)) * (1f - smoothstep(2.2f, 3f, _e241)));
                    let _e246 = win;
                    let _e247 = on;
                    let _e251 = h1_;
                    let _e253 = h1_;
                    let _e258 = h1_;
                    let _e265 = age;
                    let _e268 = h1_;
                    b = (((_e246 * _e247) * ((0.4f + ((0.6f * _e251) * _e253)) + (1.5f * step(0.93f, _e258)))) * (0.7f + (0.3f * sin(((_e265 * 70f) + (_e268 * 40f))))));
                    let _e277 = sparks;
                    let _e278 = b;
                    let _e279 = dx;
                    let _e281 = dx;
                    let _e283 = w;
                    let _e284 = w;
                    let _e288 = tail;
                    let _e291 = dx;
                    let _e292 = dx;
                    let _e294 = dy;
                    let _e295 = dy;
                    let _e300 = w;
                    let _e302 = w;
                    sparks = (_e277 + (_e278 * ((exp(((-(_e279) * _e281) / (_e283 * _e284))) * _e288) + (2.5f * exp((-(((_e291 * _e292) + (_e294 * _e295))) / ((4f * _e300) * _e302)))))));
                    let _e310 = glow;
                    let _e311 = b;
                    let _e312 = dx;
                    let _e314 = dx;
                    let _e320 = tail;
                    glow = (_e310 + ((_e311 * exp(((-(_e312) * _e314) / 0.000008f))) * _e320));
                }
                continuing {
                    let _e119 = j;
                    j = (_e119 + 1i);
                }
            }
        }
        continuing {
            let _e47 = l;
            l = (_e47 + 1i);
        }
    }
    let _e325 = age;
    cool = smoothstep(0f, 0.2f, _e325);
    let _e328 = sparks;
    let _e331 = cool;
    sparks = (_e328 * (1f - (0.35f * _e331)));
    let _e335 = te_2;
    let _e336 = ign_2;
    let _e337 = glt_scEmit(_e335, _e336);
    curtain = _e337;
    let _e339 = te_2;
    let _e340 = ign_2;
    passed = clamp((((_e339 - _e340) - 0.1f) / 0.36f), 0f, 1f);
    let _e352 = uv_1;
    let _e353 = glt_ratio;
    nq = (_e352 * vec2<f32>(_e353, 1f));
    let _e359 = nq;
    let _e364 = glt_scNoise((_e359 * vec2<f32>(28f, 3f)));
    let _e367 = nq;
    let _e372 = glt_scNoise((_e367 * vec2<f32>(7f, 5f)));
    n = ((0.6f * _e364) + (0.4f * _e372));
    let _e379 = passed;
    let _e384 = n;
    m = smoothstep(0f, 0.25f, (((1.5f * _e379) - 0.25f) + (0.4f * (_e384 - 0.5f))));
    let _e391 = uv_1;
    let _e392 = glt_getFromColor(_e391);
    ca = _e392;
    let _e394 = uv_1;
    let _e395 = glt_getToColor(_e394);
    cb = _e395;
    let _e397 = ca;
    let _e399 = ca;
    let _e401 = (_e397.xyz * _e399.w);
    let _e402 = ca;
    let _e408 = cb;
    let _e410 = cb;
    let _e412 = (_e408.xyz * _e410.w);
    let _e413 = cb;
    let _e419 = m;
    bg = mix(vec4<f32>(_e401.x, _e401.y, _e401.z, _e402.w), vec4<f32>(_e412.x, _e412.y, _e412.z, _e413.w), vec4(_e419));
    let _e469 = t;
    let _e470 = ign_2;
    fr = ((_e469 - _e470) / 0.008f);
    let _e475 = fr;
    let _e477 = fr;
    let _e482 = t;
    front = (exp((-(_e475) * _e477)) * smoothstep(0f, 0.03f, _e482));
    let _e487 = uv_1;
    fy = ((1f - _e487.y) / 0.004f);
    let _e493 = t;
    let _e494 = ign_2;
    let _e495 = glt_scEmit(_e493, _e494);
    burning = _e495;
    let _e498 = burning;
    let _e501 = front;
    let _e504 = fy;
    let _e506 = fy;
    let _e511 = burning;
    let _e514 = front;
    let _e518 = uv_1;
    fuse = ((((0.8f * _e498) + (1.5f * _e501)) * exp((-(_e504) * _e506))) + (((0.22f * _e511) + (0.5f * _e514)) * exp((-((1f - _e518.y)) * 9f))));
    let _e528 = sparks;
    let _e531 = hot;
    let _e532 = warm;
    let _e533 = cool;
    let _e538 = glow;
    let _e541 = curtain;
    let _e544 = warm;
    let _e547 = fuse;
    let _e548 = hot;
    light = clamp((((min(_e528, 1f) * mix(_e531, _e532, vec4(_e533))) + (((0.25f * _e538) + (0.1f * _e541)) * _e544)) + (_e547 * _e548)), vec4(0f), vec4(1f));
    let _e557 = bg;
    let _e561 = curtain;
    prem = (_e557.xyz * (1f - (0.3f * _e561)));
    let _e568 = prem;
    let _e572 = light;
    prem = (vec3(1f) - ((vec3(1f) - _e568) * (vec3(1f) - _e572.xyz)));
    let _e579 = bg;
    let _e581 = light;
    let _e584 = bg;
    alpha = (_e579.w + (_e581.w * (1f - _e584.w)));
    let _e590 = alpha;
    if (_e590 > 0f) {
        let _e593 = prem;
        let _e594 = alpha;
        local = min((_e593 / vec3(_e594)), vec3(1f));
    } else {
        local = vec3(0f);
    }
    let _e603 = local;
    let _e604 = alpha;
    return vec4<f32>(_e603.x, _e603.y, _e603.z, _e604);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
