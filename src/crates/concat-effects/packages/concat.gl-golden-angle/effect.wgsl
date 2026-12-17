// SPDX-License-Identifier: MIT
// GoldenAngle from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_seeds: f32 = 900f;

const glt_drift: f32 = 1.1f;

const glt_TAU: f32 = 6.2831855f;

const glt_PX: f32 = 0.0012f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(n: f32) -> f32 {
    var n_1: f32;
    var q: f32;

    n_1 = n;
    let _e9 = n_1;
    q = fract((_e9 * 0.1031f));
    let _e14 = q;
    let _e15 = q;
    q = (_e14 * (_e15 + 33.33f));
    let _e19 = q;
    let _e20 = q;
    let _e21 = q;
    return fract((_e19 * (_e20 + _e21)));
}

fn glt_fold(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e11 = p_5;
    let _e13 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e11 - (floor((_e11 / _e13)) * _e13)))));
}

fn glt_premultiply(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e9 = c_1;
    let _e11 = c_1;
    let _e13 = (_e9.xyz * _e11.w);
    let _e14 = c_1;
    return vec4<f32>(_e13.x, _e13.y, _e13.z, _e14.w);
}

fn glt_paint(s: vec3<f32>, a: vec2<f32>, r: f32) -> vec4<f32> {
    var s_1: vec3<f32>;
    var a_1: vec2<f32>;
    var r_1: f32;
    var m: f32;
    var acc: vec4<f32> = vec4(0f);
    var i: i32 = 0i;
    var o: vec2<f32>;
    var q_1: vec2<f32>;

    s_1 = s;
    a_1 = a;
    r_1 = r;
    let _e15 = glt_progress;
    let _e19 = s_1;
    m = smoothstep(0f, 0.14f, ((_e15 - 0.26f) - (0.34f * fract((((_e19.z - (floor((_e19.z / 13f)) * 13f)) * 5f) / 13f)))));
    loop {
        let _e40 = i;
        if !((_e40 < 4i)) {
            break;
        }
        {
            let _e47 = i;
            let _e48 = f32(_e47);
            let _e54 = i;
            o = (vec2<f32>((_e48 - (floor((_e48 / 2f)) * 2f)), floor((f32(_e54) / 2f))) - vec2(0.5f));
            let _e64 = s_1;
            let _e66 = o;
            let _e67 = r_1;
            let _e70 = a_1;
            let _e75 = glt_fold((((_e64.xy + (_e66 * _e67)) / _e70) + vec2(0.5f)));
            q_1 = _e75;
            let _e77 = acc;
            let _e78 = q_1;
            let _e79 = glt_getFromColor(_e78);
            let _e80 = glt_premultiply(_e79);
            let _e81 = q_1;
            let _e82 = glt_getToColor(_e81);
            let _e83 = glt_premultiply(_e82);
            let _e84 = m;
            acc = (_e77 + mix(_e80, _e83, vec4(_e84)));
        }
        continuing {
            let _e44 = i;
            i = (_e44 + 1i);
        }
    }
    let _e88 = acc;
    return (_e88 * 0.25f);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a_2: vec2<f32>;
    var P: vec2<f32>;
    var r_2: f32;
    var c_2: f32;
    var w: f32;
    var turn: f32;
    var flow: f32;
    var first: f32;
    var k: f32;
    var core: bool;
    var ray: vec2<f32>;
    var bend: f32;
    var arm: vec2<f32>;
    var arm2_: f32;
    var s1_: vec3<f32> = vec3(0f);
    var s2_: vec3<f32> = vec3(0f);
    var d1_: f32 = 1000000000f;
    var d2_: f32 = 1000000000f;
    var n_2: f32 = 0f;
    var i_1: i32 = 0i;
    var an: f32;
    var u: vec2<f32>;
    var off: f32;
    var v: vec2<f32>;
    var an_1: f32;
    var s_2: vec3<f32>;
    var d: f32;
    var gap: f32;
    var edge: f32;
    var h: f32;
    var on: f32;
    var disc: f32;
    var seed: vec4<f32>;
    var line: f32;
    var local: vec4<f32>;
    var col: vec4<f32>;

    uv_1 = uv;
    let _e9 = glt_ratio;
    a_2 = vec2<f32>(_e9, 1f);
    let _e13 = uv_1;
    let _e17 = a_2;
    P = ((_e13 - vec2(0.5f)) * _e17);
    let _e20 = P;
    r_2 = max(length(_e20), 0.0001f);
    let _e26 = a_2;
    c_2 = ((0.5f * length(_e26)) / 30f);
    let _e36 = glt_progress;
    w = ((2f * _e36) - 1f);
    let _e45 = w;
    let _e48 = w;
    turn = (0.0069660246f + ((0.954f + ((_e45 * mix(0.45f, 1f, abs(_e48))) * glt_drift)) / 360f));
    let _e61 = glt_progress;
    flow = (10f * smoothstep(0f, 1f, _e61));
    let _e65 = flow;
    first = ceil(-(_e65));
    let _e69 = r_2;
    let _e70 = r_2;
    let _e72 = c_2;
    let _e73 = c_2;
    let _e76 = flow;
    k = floor(((((_e69 * _e70) / (_e72 * _e73)) - _e76) + 0.5f));
    let _e82 = k;
    core = (_e82 < 40f);
    let _e86 = P;
    let _e87 = r_2;
    ray = (_e86 / vec2(_e87));
    let _e92 = turn;
    bend = (fract(((13f * _e92) + 0.375f)) - 0.5f);
    let _e101 = c_2;
    let _e103 = c_2;
    let _e105 = r_2;
    let _e107 = r_2;
    let _e109 = bend;
    arm = vec2<f32>((((6.5f * _e101) * _e103) / _e105), ((glt_TAU * _e107) * _e109));
    let _e113 = arm;
    let _e114 = arm;
    arm2_ = max(dot(_e113, _e114), 0.000000001f);
    loop {
        let _e133 = i_1;
        if !((_e133 < 64i)) {
            break;
        }
        {
            let _e140 = core;
            if _e140 {
                let _e141 = first;
                let _e142 = i_1;
                n_2 = (_e141 + f32(_e142));
            } else {
                {
                    let _e145 = i_1;
                    if (_e145 > 25i) {
                        break;
                    }
                    let _e148 = i_1;
                    let _e149 = f32(_e148);
                    if ((_e149 - (floor((_e149 / 2f)) * 2f)) < 0.5f) {
                        {
                            let _e157 = k;
                            let _e158 = i_1;
                            n_2 = ((_e157 + floor((f32(_e158) * 0.5f))) - 6f);
                            let _e166 = n_2;
                            let _e170 = n_2;
                            let _e171 = turn;
                            an = (glt_TAU * fract((fract((_e166 * 0.375f)) + (_e170 * _e171))));
                            let _e177 = an;
                            let _e179 = an;
                            u = vec2<f32>(cos(_e177), sin(_e179));
                            let _e183 = ray;
                            let _e185 = u;
                            let _e188 = ray;
                            let _e190 = u;
                            let _e194 = ray;
                            let _e195 = u;
                            off = atan2(((_e183.x * _e185.y) - (_e188.y * _e190.x)), dot(_e194, _e195));
                            let _e199 = c_2;
                            let _e200 = n_2;
                            let _e201 = flow;
                            let _e207 = r_2;
                            let _e209 = r_2;
                            let _e210 = off;
                            v = vec2<f32>(((_e199 * sqrt(max((_e200 + _e201), 0f))) - _e207), (_e209 * _e210));
                            let _e214 = n_2;
                            let _e216 = v;
                            let _e217 = arm;
                            let _e220 = arm2_;
                            n_2 = (_e214 + (13f * floor((-(dot(_e216, _e217)) / _e220))));
                        }
                    } else {
                        let _e225 = n_2;
                        n_2 = (_e225 + 13f);
                    }
                }
            }
            let _e228 = n_2;
            let _e229 = first;
            if (_e228 < _e229) {
                continue;
            }
            let _e231 = n_2;
            let _e235 = n_2;
            let _e236 = turn;
            an_1 = (glt_TAU * fract((fract((_e231 * 0.375f)) + (_e235 * _e236))));
            let _e242 = c_2;
            let _e243 = n_2;
            let _e244 = flow;
            let _e248 = an_1;
            let _e250 = an_1;
            let _e253 = ((_e242 * sqrt((_e243 + _e244))) * vec2<f32>(cos(_e248), sin(_e250)));
            let _e254 = n_2;
            s_2 = vec3<f32>(_e253.x, _e253.y, _e254);
            let _e259 = s_2;
            let _e261 = P;
            let _e263 = s_2;
            let _e265 = P;
            d = dot((_e259.xy - _e261), (_e263.xy - _e265));
            let _e269 = d;
            let _e270 = d1_;
            if (_e269 < _e270) {
                {
                    let _e272 = d1_;
                    d2_ = _e272;
                    let _e273 = s1_;
                    s2_ = _e273;
                    let _e274 = d;
                    d1_ = _e274;
                    let _e275 = s_2;
                    s1_ = _e275;
                }
            } else {
                let _e276 = d;
                let _e277 = d2_;
                if (_e276 < _e277) {
                    {
                        let _e279 = d;
                        d2_ = _e279;
                        let _e280 = s_2;
                        s2_ = _e280;
                    }
                }
            }
        }
        continuing {
            let _e137 = i_1;
            i_1 = (_e137 + 1i);
        }
    }
    let _e281 = s2_;
    let _e283 = s1_;
    gap = max(length((_e281.xy - _e283.xy)), 0.00001f);
    let _e291 = d2_;
    let _e292 = d1_;
    let _e295 = gap;
    edge = ((0.5f * (_e291 - _e292)) / _e295);
    let _e298 = s1_;
    let _e302 = glt_hash((_e298.z + 100f));
    h = _e302;
    let _e306 = glt_progress;
    let _e310 = h;
    let _e320 = h;
    let _e323 = glt_progress;
    on = (smoothstep(0f, 1f, (((_e306 - 0.02f) - (0.1f * _e310)) / 0.2f)) * smoothstep(0f, 1f, (((0.98f - (0.1f * _e320)) - _e323) / 0.2f)));
    let _e332 = on;
    let _e335 = c_2;
    let _e339 = on;
    let _e342 = d1_;
    let _e349 = on;
    disc = smoothstep(-0.0012f, glt_PX, (((((_e332 * 2.2f) * _e335) + smoothstep(0.7f, 1f, _e339)) - sqrt(_e342)) - (0.0024f * (1f - _e349))));
    let _e355 = disc;
    let _e358 = on;
    disc = (_e355 * smoothstep(0f, 0.1f, _e358));
    let _e361 = s1_;
    let _e362 = a_2;
    let _e364 = c_2;
    let _e366 = glt_paint(_e361, _e362, (0.5f * _e364));
    let _e367 = s2_;
    let _e368 = a_2;
    let _e370 = c_2;
    let _e372 = glt_paint(_e367, _e368, (0.5f * _e370));
    let _e376 = edge;
    seed = mix(_e366, _e372, vec4((0.5f - (0.5f * smoothstep(0f, glt_PX, _e376)))));
    let _e384 = on;
    let _e386 = on;
    let _e390 = gap;
    let _e391 = arm2_;
    line = (((0.28f * _e384) * _e386) * smoothstep(0.008f, 0.022f, min(_e390, sqrt(_e391))));
    let _e397 = seed;
    let _e399 = seed;
    let _e402 = line;
    let _e408 = edge;
    let _e413 = (_e399.xyz * (1f - (_e402 * (1f - smoothstep(0f, 0.0048f, _e408)))));
    seed.x = _e413.x;
    seed.y = _e413.y;
    seed.z = _e413.z;
    let _e420 = glt_progress;
    if (_e420 < 0.5f) {
        let _e423 = uv_1;
        let _e424 = glt_getFromColor(_e423);
        local = _e424;
    } else {
        let _e425 = uv_1;
        let _e426 = glt_getToColor(_e425);
        local = _e426;
    }
    let _e428 = local;
    let _e429 = glt_premultiply(_e428);
    let _e430 = seed;
    let _e431 = disc;
    col = mix(_e429, _e430, vec4(_e431));
    let _e435 = col;
    let _e437 = col;
    let _e442 = (_e435.xyz / vec3(max(_e437.w, 0.00001f)));
    let _e443 = col;
    return vec4<f32>(_e442.x, _e442.y, _e442.z, _e443.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
