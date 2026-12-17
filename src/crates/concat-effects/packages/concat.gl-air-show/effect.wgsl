// SPDX-License-Identifier: MIT
// AirShow from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_stagger: f32 = 0.5f;

const glt_billow: f32 = 1f;

const glt_leaderColor: vec4<f32> = vec4<f32>(0.97f, 0.97f, 0.96f, 1f);

const glt_innerColor: vec4<f32> = vec4<f32>(0.16f, 0.38f, 0.9f, 1f);

const glt_outerColor: vec4<f32> = vec4<f32>(0.93f, 0.17f, 0.2f, 1f);

const glt_jetColor: vec4<f32> = vec4<f32>(0.82f, 0.84f, 0.88f, 1f);

const glt_SPACING: f32 = 0.072f;

const glt_JET: f32 = 0.017f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_asHash(p_4: vec2<f32>) -> f32 {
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

fn glt_asNoise(p_6: vec2<f32>) -> f32 {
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
    let _e31 = glt_asHash(_e30);
    let _e32 = i;
    let _e37 = glt_asHash((_e32 + vec2<f32>(1f, 0f)));
    let _e38 = f;
    let _e41 = i;
    let _e46 = glt_asHash((_e41 + vec2<f32>(0f, 1f)));
    let _e47 = i;
    let _e52 = glt_asHash((_e47 + vec2<f32>(1f, 1f)));
    let _e53 = f;
    let _e56 = f;
    return mix(mix(_e31, _e37, _e38.x), mix(_e46, _e52, _e53.x), _e56.y);
}

fn glt_asFbm(p_8: vec2<f32>) -> f32 {
    var p_9: vec2<f32>;
    var s: f32 = 0f;
    var w: f32 = 0.5f;
    var i_1: i32 = 0i;

    p_9 = p_8;
    loop {
        let _e19 = i_1;
        if !((_e19 < 4i)) {
            break;
        }
        {
            let _e26 = s;
            let _e27 = w;
            let _e28 = p_9;
            let _e29 = glt_asNoise(_e28);
            s = (_e26 + (_e27 * _e29));
            let _e40 = p_9;
            p_9 = ((mat2x2<f32>(vec2<f32>(1.6f, 1.2f), vec2<f32>(-1.2f, 1.6f)) * _e40) + vec2(5.3f));
            let _e45 = w;
            w = (_e45 * 0.5f);
        }
        continuing {
            let _e23 = i_1;
            i_1 = (_e23 + 1i);
        }
    }
    let _e48 = s;
    return (_e48 / 0.9375f);
}

fn glt_asJet(d: vec2<f32>) -> f32 {
    var d_1: vec2<f32>;
    var aa: f32 = 0.18f;
    var body: f32;
    var wing: f32;
    var tail: f32;

    d_1 = d;
    let _e16 = aa;
    let _e18 = aa;
    let _e19 = d_1;
    let _e26 = d_1;
    let _e32 = d_1;
    let _e38 = d_1;
    body = (1f - smoothstep(-(_e16), _e18, max((abs(_e19.y) - (0.26f * (1f - smoothstep(0.2f, 1.6f, _e26.x)))), max((_e32.x - 1.6f), (-3.2f - _e38.x)))));
    let _e47 = aa;
    let _e49 = aa;
    let _e50 = d_1;
    let _e55 = d_1;
    let _e62 = d_1;
    let _e66 = d_1;
    wing = (1f - smoothstep(-(_e47), _e49, max(max((((abs(_e50.y) * 0.9f) + _e55.x) + 0.3f), (-2.5f - _e62.x)), (abs(_e66.y) - 1.7f))));
    let _e76 = aa;
    let _e78 = aa;
    let _e79 = d_1;
    let _e84 = d_1;
    let _e91 = d_1;
    let _e95 = d_1;
    tail = (1f - smoothstep(-(_e76), _e78, max(max((((abs(_e79.y) * 0.9f) + _e84.x) + 2.4f), (-3.2f - _e91.x)), (abs(_e95.y) - 0.75f))));
    let _e104 = body;
    let _e105 = wing;
    let _e106 = tail;
    return max(_e104, max(_e105, _e106));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t: f32;
    var p_10: vec2<f32>;
    var a: vec2<f32>;
    var back: f32 = 0.0828f;
    var edge: f32;
    var speed: f32;
    var lead: f32;
    var wind: vec2<f32> = vec2<f32>(0.05f, 0.06f);
    var s_1: vec2<f32>;
    var n1_: f32;
    var pq: vec2<f32>;
    var pf: f32;
    var lat: f32;
    var jet: f32 = 0f;
    var jetSide: f32 = 0f;
    var dens: f32 = 0f;
    var dsq: f32 = 0f;
    var reach: f32 = 0f;
    var col: vec4<f32> = vec4(0f);
    var i_2: i32 = 0i;
    var c: f32;
    var ac: f32;
    var hx: f32;
    var y0_: f32;
    var jd: vec2<f32>;
    var jv: f32;
    var age: f32;
    var grow: f32;
    var w_1: f32;
    var dy: f32;
    var prof: f32;
    var d_2: f32;
    var local: vec4<f32>;
    var local_1: vec4<f32>;
    var sc: vec4<f32>;
    var thin: f32;
    var keep: f32;
    var alpha: f32;
    var r: f32;
    var a0_: vec4<f32>;
    var b0_: vec4<f32>;
    var base: vec4<f32>;
    var local_2: vec4<f32>;
    var lit: f32;
    var smoke: vec3<f32>;
    var outc: vec4<f32>;
    var jc: vec3<f32>;

    uv_1 = uv;
    let _e13 = glt_progress;
    t = _e13;
    let _e15 = uv_1;
    let _e19 = glt_ratio;
    let _e21 = uv_1;
    p_10 = vec2<f32>(((_e15.x - 0.5f) * _e19), (_e21.y - 0.5f));
    let _e28 = p_10;
    let _e32 = p_10;
    let _e38 = p_10;
    let _e42 = p_10;
    a = vec2<f32>(((0.9903f * _e28.x) + (0.1392f * _e32.y)), ((-0.1392f * _e38.x) + (0.9903f * _e42.y)));
    let _e57 = glt_ratio;
    edge = ((0.5f * _e57) / 0.9903f);
    let _e63 = edge;
    let _e66 = back;
    let _e72 = glt_ratio;
    speed = (((((2f * _e63) + (4f * _e66)) + 0.07f) + (0.07f * _e72)) / 0.6f);
    let _e78 = edge;
    let _e84 = speed;
    let _e85 = t;
    lead = ((-(_e78) - 0.034f) + (_e84 * _e85));
    let _e93 = a;
    let _e94 = wind;
    let _e95 = t;
    s_1 = (_e93 - (_e94 * _e95));
    let _e99 = s_1;
    let _e104 = t;
    let _e108 = glt_asFbm(((_e99 * 2.2f) + vec2<f32>(0f, (0.3f * _e104))));
    n1_ = _e108;
    let _e110 = s_1;
    let _e114 = n1_;
    let _e115 = s_1;
    let _e121 = glt_asNoise(((_e115 * 2.2f) + vec2(7.1f)));
    let _e126 = t;
    let _e130 = t;
    pq = (((_e110 * 7f) + (1.2f * vec2<f32>(_e114, _e121))) - vec2<f32>((0.4f * _e126), (-0.6f * _e130)));
    let _e137 = pq;
    let _e138 = glt_asFbm(_e137);
    pf = smoothstep(0.2f, 0.8f, _e138);
    let _e141 = n1_;
    lat = ((glt_billow * (_e141 - 0.5f)) * 0.25f);
    loop {
        let _e163 = i_2;
        if !((_e163 < 9i)) {
            break;
        }
        {
            let _e170 = i_2;
            c = (f32(_e170) - 4f);
            let _e175 = c;
            ac = abs(_e175);
            let _e178 = lead;
            let _e179 = ac;
            let _e180 = back;
            hx = (_e178 - (_e179 * _e180));
            let _e184 = c;
            y0_ = (_e184 * glt_SPACING);
            let _e187 = a;
            let _e189 = hx;
            let _e191 = a;
            let _e193 = y0_;
            jd = (vec2<f32>((_e187.x - _e189), (_e191.y - _e193)) / vec2(0.017f));
            let _e200 = jd;
            let _e205 = jd;
            let _e211 = jd;
            if (((abs(_e200.y) < 2f) && (_e205.x > -3.5f)) && (_e211.x < 2f)) {
                {
                    let _e216 = jd;
                    let _e217 = glt_asJet(_e216);
                    jv = _e217;
                    let _e219 = jv;
                    let _e220 = jet;
                    if (_e219 > _e220) {
                        {
                            let _e222 = jv;
                            jet = _e222;
                            let _e223 = jd;
                            jetSide = _e223.y;
                        }
                    }
                }
            }
            let _e225 = hx;
            let _e230 = a;
            let _e233 = speed;
            age = max((((_e225 - 0.051000003f) - _e230.x) / _e233), 0f);
            let _e240 = age;
            grow = smoothstep(0f, 0.35f, _e240);
            let _e245 = age;
            let _e249 = n1_;
            let _e255 = age;
            w_1 = (0.005f + (((0.85f * _e245) * (0.7f + (0.6f * _e249))) / (1f + (1.4f * _e255))));
            let _e261 = a;
            let _e263 = y0_;
            let _e265 = wind;
            let _e267 = age;
            let _e270 = lat;
            let _e271 = grow;
            let _e274 = w_1;
            let _e276 = pf;
            let _e282 = grow;
            dy = (((((_e261.y - _e263) - (_e265.y * _e267)) + (_e270 * _e271)) / _e274) + (((glt_billow * (_e276 - 0.5f)) * 2.2f) * _e282));
            let _e286 = dy;
            let _e288 = dy;
            let _e293 = age;
            prof = (exp((-(_e286) * _e288)) * smoothstep(0f, 0.02f, _e293));
            let _e297 = prof;
            let _e300 = w_1;
            d_2 = ((_e297 * 0.08f) / (_e300 + 0.02f));
            let _e305 = dens;
            let _e306 = d_2;
            dens = (_e305 + _e306);
            let _e308 = dsq;
            let _e309 = d_2;
            let _e310 = d_2;
            dsq = (_e308 + (_e309 * _e310));
            let _e313 = ac;
            if (_e313 < 0.5f) {
                local_1 = glt_leaderColor;
            } else {
                let _e316 = ac;
                if (_e316 < 2.5f) {
                    local = glt_innerColor;
                } else {
                    local = glt_outerColor;
                }
                let _e320 = local;
                local_1 = _e320;
            }
            let _e322 = local_1;
            sc = _e322;
            let _e324 = col;
            let _e325 = sc;
            let _e326 = d_2;
            let _e328 = d_2;
            col = (_e324 + ((_e325 * _e326) * _e328));
            let _e331 = reach;
            let _e334 = dy;
            let _e336 = dy;
            let _e341 = age;
            reach = (_e331 + (exp(((-0.5f * _e334) * _e336)) * smoothstep(0.05f, 0.3f, _e341)));
        }
        continuing {
            let _e167 = i_2;
            i_2 = (_e167 + 1i);
        }
    }
    let _e345 = col;
    let _e346 = dsq;
    col = (_e345 / vec4(max(_e346, 0.000001f)));
    let _e351 = t;
    let _e359 = pf;
    thin = ((((_e351 - 0.5f) / 0.5f) * 1.6f) - (0.6f * _e359));
    let _e366 = thin;
    keep = (1f - smoothstep(0f, 1f, _e366));
    let _e372 = dens;
    let _e376 = pf;
    let _e383 = keep;
    alpha = ((0.94f * (1f - exp((-(_e372) * (1.2f + (3f * _e376)))))) * _e383);
    let _e388 = reach;
    let _e392 = thin;
    r = max(smoothstep(0.3f, 0.9f, _e388), smoothstep(0f, 1f, (_e392 + 0.35f)));
    let _e398 = uv_1;
    let _e399 = glt_getFromColor(_e398);
    a0_ = _e399;
    let _e401 = uv_1;
    let _e402 = glt_getToColor(_e401);
    b0_ = _e402;
    let _e404 = a0_;
    let _e406 = a0_;
    let _e408 = (_e404.xyz * _e406.w);
    let _e409 = a0_;
    let _e415 = b0_;
    let _e417 = b0_;
    let _e419 = (_e415.xyz * _e417.w);
    let _e420 = b0_;
    let _e426 = r;
    base = mix(vec4<f32>(_e408.x, _e408.y, _e408.z, _e409.w), vec4<f32>(_e419.x, _e419.y, _e419.z, _e420.w), vec4(_e426));
    let _e430 = base;
    if (_e430.w > 0f) {
        let _e434 = base;
        let _e436 = base;
        let _e439 = (_e434.xyz / vec3(_e436.w));
        let _e440 = base;
        local_2 = vec4<f32>(_e439.x, _e439.y, _e439.z, _e440.w);
    } else {
        local_2 = vec4(0f);
    }
    let _e449 = local_2;
    base = _e449;
    let _e452 = pq;
    let _e455 = glt_asNoise((_e452 * 0.6f));
    let _e456 = pq;
    let _e463 = glt_asNoise(((_e456 * 0.6f) - vec2<f32>(0f, 0.3f)));
    let _e468 = pf;
    lit = ((1f + (0.7f * (_e455 - _e463))) + (0.12f * (_e468 - 0.5f)));
    let _e474 = col;
    let _e480 = pf;
    let _e485 = lit;
    smoke = clamp((mix(_e474.xyz, vec3(0.95f), vec3((0.25f + (0.2f * _e480)))) * _e485), vec3(0f), vec3(1f));
    let _e493 = base;
    let _e494 = smoke;
    let _e495 = col;
    let _e501 = alpha;
    outc = mix(_e493, vec4<f32>(_e494.x, _e494.y, _e494.z, _e495.w), vec4(_e501));
    let _e516 = jetSide;
    jc = (vec3<f32>(0.82f, 0.84f, 0.88f) * mix(0.55f, 1f, smoothstep(-0.3f, 0.3f, _e516)));
    let _e521 = outc;
    let _e522 = jc;
    let _e532 = jet;
    return mix(_e521, vec4<f32>(_e522.x, _e522.y, _e522.z, 1f), vec4(_e532));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
