// SPDX-License-Identifier: MIT
// SkiTracks from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_spacing: f32 = 0.26f;

const glt_powder: f32 = 0.8f;

const glt_snow: vec4<f32> = vec4<f32>(0.96f, 0.97f, 1f, 1f);

const glt_shade: vec4<f32> = vec4<f32>(0.55f, 0.64f, 0.82f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_stHash(n: f32) -> f32 {
    var n_1: f32;

    n_1 = n;
    let _e9 = n_1;
    let _e13 = n_1;
    return fract(((fract((_e9 * 0.1031f)) * fract(((_e13 * 0.1031f) + 33.33f))) * 47.53f));
}

fn glt_stNoise(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;
    var n_2: f32;

    p_5 = p_4;
    let _e9 = p_5;
    i = floor(_e9);
    let _e12 = p_5;
    let _e13 = i;
    f = (_e12 - _e13);
    let _e16 = f;
    let _e17 = f;
    let _e21 = f;
    f = ((_e16 * _e17) * (vec2(3f) - (2f * _e21)));
    let _e26 = i;
    let _e28 = i;
    n_2 = (_e26.x + (_e28.y * 57f));
    let _e34 = n_2;
    let _e35 = glt_stHash(_e34);
    let _e36 = n_2;
    let _e39 = glt_stHash((_e36 + 1f));
    let _e40 = f;
    let _e43 = n_2;
    let _e46 = glt_stHash((_e43 + 57f));
    let _e47 = n_2;
    let _e50 = glt_stHash((_e47 + 58f));
    let _e51 = f;
    let _e54 = f;
    return mix(mix(_e35, _e39, _e40.x), mix(_e46, _e50, _e51.x), _e54.y);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_6: f32;
    var q: vec2<f32>;
    var lanes: f32;
    var s: f32;
    var amp: f32;
    var wave: f32 = 8.976f;
    var v: f32 = 3f;
    var kk: f32 = 0.6f;
    var ka: f32;
    var wEnd: f32;
    var k0_: f32;
    var edge: f32 = 9f;
    var edge2_: f32 = 9f;
    var side: f32 = 0f;
    var spray: f32 = 0f;
    var twin: f32 = 0f;
    var i_1: i32 = 0i;
    var k: f32;
    var delay: f32;
    var a: f32;
    var sa: f32;
    var f_1: f32;
    var slope: f32;
    var dx: f32;
    var d: f32;
    var tr: f32;
    var u: f32;
    var w: f32;
    var local: f32;
    var dd: f32;
    var e: f32;
    var age: f32;
    var outward: f32;
    var fan: f32;
    var tail: f32;
    var a_1: vec4<f32>;
    var b: vec4<f32>;
    var relief: f32;
    var grain: f32;
    var puff: f32;
    var aa: f32 = 0.0015f;
    var cut: f32;
    var ridge: f32;
    var solo: f32;
    var sh: vec3<f32>;
    var lw: f32;
    var lit: f32;
    var wall: f32;
    var floorCol: vec3<f32>;
    var lo: f32;
    var lip: f32;
    var rim: vec3<f32>;
    var col: vec4<f32>;
    var dust: f32;

    uv_1 = uv;
    let _e9 = glt_progress;
    p_6 = _e9;
    let _e11 = uv_1;
    let _e13 = glt_ratio;
    let _e15 = uv_1;
    q = vec2<f32>((_e11.x * _e13), _e15.y);
    let _e20 = glt_ratio;
    lanes = max(1f, floor(((_e20 / glt_spacing) + 0.5f)));
    let _e27 = glt_ratio;
    let _e28 = lanes;
    s = (_e27 / _e28);
    let _e32 = s;
    amp = (0.42f * _e32);
    let _e44 = kk;
    ka = (1f / asin(_e44));
    let _e48 = s;
    let _e51 = amp;
    let _e57 = p_6;
    let _e59 = s;
    wEnd = (((_e48 * 0.54f) + (_e51 * 0.15f)) + ((smoothstep(0.92f, 1f, _e57) * _e59) * 0.12f));
    let _e65 = q;
    let _e67 = s;
    k0_ = floor((_e65.x / _e67));
    loop {
        let _e83 = i_1;
        if !((_e83 < 3i)) {
            break;
        }
        {
            let _e90 = k0_;
            let _e91 = i_1;
            k = ((_e90 + f32(_e91)) - 1f);
            let _e98 = k;
            let _e103 = glt_stHash(((_e98 * 7.3f) + 5f));
            delay = (0.04f * _e103);
            let _e106 = q;
            let _e108 = wave;
            let _e111 = k;
            let _e116 = glt_stHash(((_e111 * 3.7f) + 11f));
            a = ((_e106.y * _e108) + (0.3f * _e116));
            let _e120 = a;
            sa = sin(_e120);
            let _e123 = kk;
            let _e124 = sa;
            let _e127 = ka;
            f_1 = (asin((_e123 * _e124)) * _e127);
            let _e130 = amp;
            let _e131 = wave;
            let _e133 = kk;
            let _e135 = a;
            let _e138 = ka;
            let _e141 = kk;
            let _e142 = kk;
            let _e144 = sa;
            let _e146 = sa;
            slope = (((((_e130 * _e131) * _e133) * cos(_e135)) * _e138) / sqrt((1f - (((_e141 * _e142) * _e144) * _e146))));
            let _e152 = q;
            let _e154 = k;
            let _e158 = k;
            let _e163 = glt_stHash(((_e158 * 5.1f) + 2f));
            let _e168 = s;
            let _e171 = amp;
            let _e172 = f_1;
            dx = ((_e152.x - ((((_e154 + 0.5f) + (0.24f * _e163)) - 0.12f) * _e168)) - (_e171 * _e172));
            let _e176 = dx;
            let _e179 = slope;
            let _e180 = slope;
            d = (abs(_e176) / sqrt((1f + (_e179 * _e180))));
            let _e186 = p_6;
            let _e187 = delay;
            let _e190 = q;
            let _e193 = v;
            tr = ((_e186 - _e187) - ((1.025f - _e190.y) / _e193));
            let _e197 = tr;
            let _e198 = tr;
            let _e201 = p_6;
            u = clamp((_e197 / ((_e198 + 1f) - _e201)), 0f, 1f);
            let _e210 = sa;
            let _e214 = wEnd;
            let _e215 = u;
            let _e216 = u;
            w = mix((0.005f + (0.004f * abs(_e210))), _e214, (_e215 * _e216));
            let _e220 = tr;
            if (_e220 > 0f) {
                let _e223 = d;
                let _e224 = dx;
                let _e226 = u;
                local = mix(_e223, abs(_e224), _e226);
            } else {
                let _e228 = d;
                let _e229 = tr;
                let _e230 = v;
                local = length(vec2<f32>(_e228, (_e229 * _e230)));
            }
            let _e235 = local;
            dd = _e235;
            let _e237 = dd;
            let _e238 = w;
            e = (_e237 - _e238);
            let _e241 = e;
            let _e242 = edge;
            if (_e241 < _e242) {
                {
                    let _e244 = edge;
                    edge2_ = _e244;
                    let _e245 = e;
                    edge = _e245;
                    let _e246 = dx;
                    side = sign(_e246);
                }
            } else {
                {
                    let _e248 = edge2_;
                    let _e249 = e;
                    edge2_ = min(_e248, _e249);
                }
            }
            let _e251 = tr;
            age = max(_e251, 0f);
            let _e255 = twin;
            let _e259 = d;
            let _e260 = w;
            let _e267 = age;
            let _e274 = tr;
            twin = max(_e255, (((1f - smoothstep(0.001f, 0.0025f, abs((_e259 - (_e260 * 0.55f))))) * exp((-(_e267) * 6f))) * step(0f, _e274)));
            let _e278 = dx;
            let _e279 = sa;
            let _e282 = w;
            outward = ((_e278 * sign(_e279)) - _e282);
            let _e287 = sa;
            let _e293 = outward;
            let _e299 = age;
            let _e303 = outward;
            fan = ((smoothstep(0.5f, 1f, abs(_e287)) * smoothstep(-0.01f, 0.004f, _e293)) * (1f - smoothstep(0f, (0.02f + (_e299 * 0.9f)), _e303)));
            let _e311 = age;
            let _e315 = d;
            tail = (1f - smoothstep(0f, (0.02f + (_e311 * 0.7f)), _e315));
            let _e319 = spray;
            let _e320 = fan;
            let _e321 = tail;
            let _e323 = age;
            let _e332 = tr;
            let _e337 = s;
            let _e340 = s;
            let _e342 = dx;
            spray = max(_e319, (((max(_e320, _e321) * exp((-(_e323) * 5f))) * smoothstep(-0.006f, 0f, _e332)) * (1f - smoothstep((0.6f * _e337), (0.9f * _e340), abs(_e342)))));
        }
        continuing {
            let _e87 = i_1;
            i_1 = (_e87 + 1i);
        }
    }
    let _e348 = uv_1;
    let _e349 = glt_getFromColor(_e348);
    a_1 = _e349;
    let _e351 = uv_1;
    let _e352 = glt_getToColor(_e351);
    b = _e352;
    let _e357 = p_6;
    relief = (1f - smoothstep(0.62f, 1f, _e357));
    let _e361 = q;
    let _e364 = glt_stNoise((_e361 * 30f));
    grain = _e364;
    let _e366 = grain;
    let _e369 = q;
    let _e372 = p_6;
    let _e375 = p_6;
    let _e381 = glt_stNoise(((_e369 * 80f) - vec2<f32>((_e372 * 4f), (-(_e375) * 8f))));
    puff = ((_e366 * 0.4f) + (_e381 * 0.6f));
    let _e386 = edge;
    let _e387 = grain;
    let _e392 = relief;
    edge = (_e386 + (((_e387 - 0.5f) * 0.016f) * _e392));
    let _e398 = aa;
    let _e400 = aa;
    let _e401 = edge;
    cut = (1f - smoothstep(-(_e398), _e400, _e401));
    let _e405 = relief;
    let _e408 = p_6;
    ridge = (_e405 * smoothstep(0f, 0.015f, _e408));
    let _e412 = aa;
    let _e414 = aa;
    let _e415 = edge2_;
    let _e417 = relief;
    solo = (smoothstep(-(_e412), _e414, _e415) * _e417);
    sh = mix(vec3(1f), vec3<f32>(0.55f, 0.64f, 0.82f), vec3(1f));
    let _e437 = relief;
    lw = (0.007f * _e437);
    let _e442 = side;
    lit = (0.5f + (0.5f * _e442));
    let _e448 = lw;
    let _e449 = aa;
    let _e451 = edge;
    let _e455 = solo;
    wall = ((1f - smoothstep(0f, (_e448 + _e449), -(_e451))) * _e455);
    let _e458 = b;
    let _e460 = b;
    let _e462 = sh;
    let _e468 = relief;
    let _e472 = edge;
    let _e478 = lit;
    let _e481 = solo;
    floorCol = mix(_e458.xyz, (_e460.xyz * _e462), vec3((((0.85f * (1f - smoothstep(0f, ((0.025f * _e468) + 0.0001f), -(_e472)))) * (1f - _e478)) * _e481)));
    let _e486 = floorCol;
    let _e487 = b;
    let _e489 = sh;
    let _e493 = twin;
    let _e496 = relief;
    floorCol = mix(_e486, ((_e487.xyz * _e489) * 0.7f), vec3(((_e493 * 0.7f) * _e496)));
    let _e500 = floorCol;
    let _e507 = wall;
    let _e508 = lit;
    floorCol = mix(_e500, vec3<f32>(0.96f, 0.97f, 1f), vec3(((_e507 * _e508) * 0.9f)));
    let _e514 = lw;
    let _e517 = q;
    let _e520 = glt_stNoise((_e517 * 90f));
    lo = (_e514 * (0.4f + (1.2f * _e520)));
    let _e526 = lo;
    let _e527 = aa;
    let _e529 = lo;
    let _e530 = aa;
    let _e532 = edge;
    let _e535 = ridge;
    lip = ((1f - smoothstep((_e526 - _e527), (_e529 + _e530), _e532)) * _e535);
    let _e538 = a_1;
    let _e540 = a_1;
    let _e542 = sh;
    let _e545 = ridge;
    let _e548 = lo;
    let _e549 = lo;
    let _e552 = edge;
    let _e556 = lit;
    rim = mix(_e538.xyz, (_e540.xyz * _e542), vec3((((0.5f * _e545) * (1f - smoothstep(_e548, (_e549 + 0.02f), _e552))) * _e556)));
    let _e561 = rim;
    let _e570 = sh;
    let _e573 = lit;
    let _e575 = edge;
    let _e577 = lo;
    let _e588 = lip;
    rim = mix(_e561, (vec3<f32>(0.96f, 0.97f, 1f) * mix(vec3(1f), _e570, vec3(clamp((0.15f + (((0.6f * _e573) * _e575) / (_e577 + 0.0001f))), 0f, 1f)))), vec3(_e588));
    let _e591 = rim;
    let _e592 = a_1;
    let _e599 = lip;
    let _e605 = floorCol;
    let _e606 = b;
    let _e613 = wall;
    let _e614 = lit;
    let _e623 = cut;
    col = mix(vec4<f32>(_e591.x, _e591.y, _e591.z, mix(_e592.w, 1f, _e599)), vec4<f32>(_e605.x, _e605.y, _e605.z, mix(_e606.w, 1f, ((_e613 * _e614) * 0.9f))), vec4(_e623));
    let _e628 = relief;
    let _e633 = spray;
    let _e635 = puff;
    dust = (((0.95f * _e628) * glt_powder) * smoothstep(0.3f, 0.7f, (_e633 * (0.4f + _e635))));
    let _e641 = col;
    let _e642 = dust;
    return mix(_e641, glt_snow, vec4(_e642));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
