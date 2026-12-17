// SPDX-License-Identifier: MIT
// FlameJets from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_height: f32 = 0.85f;

const glt_shimmer: f32 = 1f;

const glt_flame: vec4<f32> = vec4<f32>(1f, 0.42f, 0.08f, 1f);

const glt_JETS: f32 = 6f;

const glt_LIFE: f32 = 0.55f;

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
    let _e10 = p_5;
    p3_ = fract((vec3<f32>(_e10.xyx) * 0.1031f));
    let _e17 = p3_;
    let _e18 = p3_;
    let _e19 = p3_;
    p3_ = (_e17 + vec3(dot(_e18, (_e19.yzx + vec3(33.33f)))));
    let _e27 = p3_;
    let _e29 = p3_;
    let _e32 = p3_;
    return fract(((_e27.x + _e29.y) * _e32.z));
}

fn glt_noise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e10 = p_7;
    i = floor(_e10);
    let _e13 = p_7;
    let _e14 = i;
    f = (_e13 - _e14);
    let _e17 = f;
    let _e18 = f;
    let _e22 = f;
    f = ((_e17 * _e18) * (vec2(3f) - (2f * _e22)));
    let _e27 = i;
    let _e28 = glt_hash(_e27);
    let _e29 = i;
    let _e34 = glt_hash((_e29 + vec2<f32>(1f, 0f)));
    let _e35 = f;
    let _e38 = i;
    let _e43 = glt_hash((_e38 + vec2<f32>(0f, 1f)));
    let _e44 = i;
    let _e49 = glt_hash((_e44 + vec2<f32>(1f, 1f)));
    let _e50 = f;
    let _e53 = f;
    return mix(mix(_e28, _e34, _e35.x), mix(_e43, _e49, _e50.x), _e53.y);
}

fn glt_fbm(p_8: vec2<f32>) -> f32 {
    var p_9: vec2<f32>;

    p_9 = p_8;
    let _e11 = p_9;
    let _e12 = glt_noise(_e11);
    let _e15 = p_9;
    let _e21 = glt_noise(((_e15 * 2.1f) + vec2(3.7f)));
    let _e25 = p_9;
    let _e31 = glt_noise(((_e25 * 4.3f) + vec2(8.1f)));
    return (((0.55f * _e12) + (0.3f * _e21)) + (0.15f * _e31));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e12 = v_1;
    let _e14 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e12 - (floor((_e12 / _e14)) * _e14)))));
}

fn glt_fireColor(k: f32) -> vec3<f32> {
    var k_1: f32;
    var tip: vec3<f32> = vec3<f32>(0.8f, 0.147f, 0.024f);
    var core: vec3<f32>;

    k_1 = k;
    core = mix(vec3<f32>(1f, 0.42f, 0.08f), vec3<f32>(1f, 0.97f, 0.85f), vec3(0.9f));
    let _e41 = tip;
    let _e50 = k_1;
    let _e54 = core;
    let _e57 = k_1;
    return mix(mix(_e41, vec3<f32>(1f, 0.42f, 0.08f), vec3(smoothstep(0.1f, 0.5f, _e50))), _e54, vec3(smoothstep(0.6f, 1f, _e57)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t: f32;
    var W: f32;
    var p_10: vec2<f32>;
    var gap: f32;
    var thin: f32;
    var n: f32;
    var n2_: f32;
    var n3_: f32;
    var edge: f32;
    var fire: f32 = 0f;
    var reveal: f32 = 0f;
    var rim: f32 = 0f;
    var glow: f32 = 0f;
    var i_1: f32 = 0f;
    var k_2: f32;
    var a: f32;
    var x0_: f32;
    var dxw: f32;
    var top: f32;
    var bot: f32;
    var along: f32;
    var wdt: f32;
    var dx: f32;
    var d: f32;
    var span: f32;
    var on: f32;
    var die: f32;
    var plumeTop: f32;
    var spread: f32;
    var burnt: f32;
    var settle: f32;
    var live: f32;
    var off: vec2<f32>;
    var q: vec2<f32>;
    var base: vec4<f32>;
    var c: vec3<f32>;
    var fa: f32;
    var fc: vec3<f32>;

    uv_1 = uv;
    let _e10 = glt_progress;
    t = _e10;
    let _e12 = glt_ratio;
    W = _e12;
    let _e14 = uv_1;
    let _e16 = W;
    let _e18 = uv_1;
    p_10 = vec2<f32>((_e14.x * _e16), _e18.y);
    let _e22 = W;
    gap = (_e22 / glt_JETS);
    let _e25 = W;
    thin = clamp((_e25 / 1.6f), 0.45f, 1f);
    let _e32 = p_10;
    let _e36 = thin;
    let _e38 = p_10;
    let _e42 = t;
    let _e47 = glt_fbm(vec2<f32>(((_e32.x * 5f) / _e36), ((_e38.y * 2.5f) - (_e42 * 12f))));
    n = _e47;
    let _e49 = p_10;
    let _e53 = thin;
    let _e57 = p_10;
    let _e61 = t;
    let _e66 = glt_fbm(vec2<f32>((((_e49.x * 11f) / _e53) + 4f), ((_e57.y * 5f) - (_e61 * 22f))));
    n2_ = _e66;
    let _e68 = p_10;
    let _e72 = thin;
    let _e74 = p_10;
    let _e78 = t;
    let _e83 = glt_noise(vec2<f32>(((_e68.x * 24f) / _e72), ((_e74.y * 12f) - (_e78 * 40f))));
    n3_ = _e83;
    let _e85 = p_10;
    let _e89 = t;
    let _e94 = glt_fbm(((_e85 * 7f) - vec2<f32>(0f, (_e89 * 1.5f))));
    edge = (_e94 - 0.5f);
    loop {
        let _e108 = i_1;
        if !((_e108 < glt_JETS)) {
            break;
        }
        {
            let _e114 = i_1;
            k_2 = floor(abs((_e114 - 2.5f)));
            let _e124 = t;
            let _e127 = k_2;
            a = (((_e124 - 0.02f) - (_e127 * 0.2f)) / glt_LIFE);
            let _e133 = gap;
            let _e134 = i_1;
            x0_ = (_e133 * (_e134 + 0.5f));
            let _e139 = p_10;
            let _e141 = x0_;
            dxw = (_e139.x - _e141);
            let _e146 = a;
            let _e150 = a;
            top = ((glt_height * smoothstep(0f, 0.2f, _e146)) + (0.8f * max((_e150 - 0.3f), 0f)));
            let _e159 = a;
            let _e165 = a;
            bot = (((3f * max((_e159 - 0.5f), 0f)) * max((_e165 - 0.5f), 0f)) - 0.02f);
            let _e174 = p_10;
            let _e176 = bot;
            let _e178 = top;
            let _e179 = bot;
            along = clamp(((_e174.y - _e176) / max((_e178 - _e179), 0.001f)), 0f, 1f);
            let _e188 = thin;
            let _e191 = along;
            let _e198 = a;
            let _e201 = along;
            wdt = (_e188 * ((0.02f + (0.13f * sqrt(_e191))) + ((0.05f * smoothstep(0.3f, 0.9f, _e198)) * _e201)));
            let _e206 = dxw;
            let _e207 = n;
            let _e212 = thin;
            let _e214 = along;
            let _e218 = wdt;
            let _e220 = n3_;
            dx = max(((abs((_e206 + ((((_e207 - 0.5f) * 0.25f) * _e212) * _e214))) / _e218) + ((_e220 - 0.5f) * 0.5f)), 0f);
            let _e230 = dx;
            let _e231 = dx;
            let _e236 = along;
            let _e240 = n2_;
            let _e245 = along;
            let _e249 = along;
            d = ((((1f - (_e230 * _e231)) * (1f - (0.5f * _e236))) + (((_e240 - 0.5f) * 1.2f) * _e245)) - (0.25f * _e249));
            let _e253 = bot;
            let _e256 = bot;
            let _e259 = p_10;
            let _e263 = top;
            let _e266 = top;
            let _e269 = p_10;
            let _e271 = n;
            span = (smoothstep((_e253 - 0.02f), (_e256 + 0.08f), _e259.y) * (1f - smoothstep((_e263 * 0.85f), (_e266 * 1.1f), (_e269.y + ((_e271 - 0.5f) * 0.3f)))));
            let _e283 = a;
            on = smoothstep(0f, 0.05f, _e283);
            let _e288 = a;
            die = smoothstep(0.45f, 1f, _e288);
            let _e291 = d;
            let _e292 = die;
            let _e293 = die;
            let _e297 = n2_;
            d = (_e291 - ((_e292 * _e293) * (1.4f + (0.4f * _e297))));
            let _e302 = fire;
            let _e305 = d;
            let _e307 = span;
            let _e309 = on;
            let _e313 = along;
            let _e318 = dx;
            let _e325 = die;
            fire = max(_e302, ((((smoothstep(0f, 0.6f, _e305) * _e307) * _e309) * ((1.1f - (0.7f * _e313)) + (0.3f * (1f - _e318)))) * (1f - (0.5f * _e325))));
            let _e330 = top;
            let _e334 = a;
            let _e339 = a;
            plumeTop = ((_e330 + (0.3f * smoothstep(0.1f, 0.6f, _e334))) + (0.6f * max((_e339 - 0.4f), 0f)));
            let _e347 = gap;
            let _e354 = a;
            let _e361 = uv_1;
            spread = (((_e347 * 3.4f) * (0.03f + (0.5f * smoothstep(0.1f, 0.9f, _e354)))) * (0.55f + (0.9f * _e361.y)));
            let _e370 = dxw;
            let _e372 = spread;
            let _e375 = edge;
            burnt = (1f - smoothstep(0.75f, 1f, ((abs(_e370) / _e372) + (1.3f * _e375))));
            let _e381 = burnt;
            let _e383 = plumeTop;
            let _e386 = plumeTop;
            let _e387 = p_10;
            let _e390 = edge;
            burnt = (_e381 * (1f - smoothstep((_e383 - 0.15f), _e386, (_e387.y + (0.4f * _e390)))));
            let _e396 = burnt;
            let _e399 = a;
            burnt = (_e396 * smoothstep(0.03f, 0.15f, _e399));
            let _e402 = reveal;
            let _e403 = burnt;
            reveal = max(_e402, _e403);
            let _e405 = rim;
            let _e406 = burnt;
            let _e408 = burnt;
            let _e416 = a;
            rim = max(_e405, (((_e406 * (1f - _e408)) * 4f) * (1f - smoothstep(0.5f, 1.1f, _e416))));
            let _e421 = glow;
            let _e422 = on;
            let _e424 = die;
            let _e427 = dxw;
            let _e428 = p_10;
            let _e430 = top;
            let _e441 = thin;
            glow = (_e421 + ((_e422 * (1f - _e424)) * exp(((-(length(vec2<f32>(_e427, max((_e428.y - (_e430 * 0.6f)), 0f)))) * 3.5f) / _e441))));
        }
        continuing {
            let _e111 = i_1;
            i_1 = (_e111 + 1f);
        }
    }
    let _e448 = t;
    settle = smoothstep(0.88f, 1f, _e448);
    let _e451 = reveal;
    let _e452 = settle;
    reveal = max(_e451, _e452);
    let _e455 = settle;
    live = (1f - _e455);
    let _e458 = live;
    let _e461 = glow;
    let _e466 = rim;
    let _e470 = n2_;
    let _e473 = n;
    let _e480 = t;
    off = ((((glt_shimmer * _e458) * ((0.003f * min(_e461, 1f)) + (0.016f * _e466))) * vec2<f32>((_e470 - 0.5f), (_e473 - 0.5f))) * smoothstep(0f, 0.08f, _e480));
    let _e484 = uv_1;
    let _e485 = off;
    let _e487 = glt_mirror((_e484 + _e485));
    q = _e487;
    let _e489 = q;
    let _e490 = glt_getFromColor(_e489);
    let _e491 = q;
    let _e492 = glt_getToColor(_e491);
    let _e493 = reveal;
    base = mix(_e490, _e492, vec4(_e493));
    let _e497 = base;
    let _e501 = glow;
    let _e503 = live;
    c = (_e497.xyz * (vec3(1f) + (((0.3f * _e501) * _e503) * vec3<f32>(1f, 0.42f, 0.08f))));
    let _e518 = fire;
    let _e520 = live;
    let _e528 = base;
    fa = (((smoothstep(0f, 0.6f, _e518) * _e520) * 1f) * _e528.w);
    let _e532 = fire;
    let _e535 = n3_;
    let _e539 = glt_fireColor((_e532 * (0.55f + (0.6f * _e535))));
    fc = _e539;
    let _e541 = c;
    let _e544 = fa;
    let _e548 = fc;
    let _e549 = fa;
    c = ((_e541 * (1f - (0.6f * _e544))) + (_e548 * _e549));
    let _e552 = c;
    let _e557 = clamp(_e552, vec3(0f), vec3(1f));
    let _e558 = base;
    return vec4<f32>(_e557.x, _e557.y, _e557.z, _e558.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
