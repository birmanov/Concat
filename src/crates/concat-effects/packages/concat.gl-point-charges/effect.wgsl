// SPDX-License-Identifier: MIT
// PointCharges from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_charges: f32 = 4f;

const glt_turns: f32 = 0.6f;

const glt_rim: f32 = 0.7f;

const glt_TAU: f32 = 6.2831855f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_mirrorUv(u: vec2<f32>) -> vec2<f32> {
    var u_1: vec2<f32>;

    u_1 = u;
    let _e11 = u_1;
    let _e13 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e11 - (floor((_e11 / _e13)) * _e13)))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var asp: vec2<f32>;
    var m: f32;
    var R: f32;
    var L: f32;
    var n: f32 = 4f;
    var enter: f32;
    var g0_: f32;
    var world: f32;
    var s: f32;
    var left: f32;
    var turn: f32;
    var e: f32;
    var aa: f32;
    var spread: vec2<f32>;
    var push: f32;
    var z: vec2<f32>;
    var zx: vec4<f32>;
    var zy: vec4<f32>;
    var wx: vec4<f32>;
    var wy: vec4<f32>;
    var i: i32 = 0i;
    var k: f32;
    var x: f32;
    var q: f32;
    var a: f32;
    var c: vec2<f32>;
    var dx: vec4<f32>;
    var dy: vec4<f32>;
    var d: vec4<f32>;
    var sum: vec4<f32> = vec4(0f);
    var j: i32 = 0i;
    var local: vec2<f32>;
    var local_1: vec2<f32>;
    var local_2: vec2<f32>;
    var w: vec2<f32>;
    var l: f32;
    var g: f32;
    var f: vec4<f32>;
    var t: vec4<f32>;
    var col: vec4<f32>;
    var local_3: vec4<f32>;

    uv_1 = uv;
    let _e9 = glt_progress;
    p_4 = _e9;
    let _e11 = glt_ratio;
    asp = vec2<f32>(_e11, 1f);
    let _e15 = glt_ratio;
    m = min(_e15, 1f);
    let _e20 = m;
    R = (0.5f * _e20);
    let _e24 = asp;
    let _e27 = R;
    L = log(((0.53f * length(_e24)) / _e27));
    let _e41 = p_4;
    enter = smoothstep(0f, 0.28f, _e41);
    let _e44 = L;
    let _e46 = enter;
    let _e48 = L;
    let _e52 = p_4;
    g0_ = mix(mix(_e44, 0.45f, _e46), -(_e48), smoothstep(0.4f, 1f, _e52));
    let _e56 = L;
    let _e60 = enter;
    let _e66 = p_4;
    world = (exp((-((_e56 + 0.2f)) * _e60)) * (1f - smoothstep(0.35f, 1f, _e66)));
    let _e73 = p_4;
    s = smoothstep(0.34f, 0.95f, _e73);
    let _e79 = p_4;
    left = (1f - smoothstep(0.45f, 0.9f, _e79));
    let _e88 = p_4;
    turn = (3.7699115f * smoothstep(0f, 1f, _e88));
    let _e94 = p_4;
    let _e100 = p_4;
    e = ((glt_rim * smoothstep(0f, 0.15f, _e94)) * (1f - smoothstep(0.8f, 1f, _e100)));
    let _e108 = p_4;
    let _e114 = p_4;
    aa = ((0.001f * smoothstep(0f, 0.1f, _e108)) * (1f - smoothstep(0.9f, 1f, _e114)));
    let _e119 = asp;
    let _e121 = m;
    let _e125 = R;
    spread = (min(_e119, vec2((1.35f * _e121))) / vec2(_e125));
    let _e130 = glt_ratio;
    let _e134 = m;
    push = ((2f * max(_e130, 1f)) / _e134);
    let _e137 = uv_1;
    let _e141 = asp;
    let _e146 = R;
    z = ((((_e137 - vec2(0.5f)) * _e141) + vec2(0.00001f)) / vec2(_e146));
    let _e150 = z;
    let _e152 = aa;
    let _e153 = R;
    zx = (vec4(_e150.x) + ((_e152 / _e153) * vec4<f32>(1.5f, 0.5f, -0.5f, -1.5f)));
    let _e166 = z;
    let _e168 = aa;
    let _e169 = R;
    zy = (vec4(_e166.y) + ((_e168 / _e169) * vec4<f32>(0.5f, -1.5f, 1.5f, -0.5f)));
    let _e182 = world;
    let _e183 = zx;
    wx = (_e182 * _e183);
    let _e186 = world;
    let _e187 = zy;
    wy = (_e186 * _e187);
    loop {
        let _e192 = i;
        if !((_e192 < 6i)) {
            break;
        }
        {
            let _e199 = i;
            k = f32(_e199);
            let _e202 = k;
            let _e203 = n;
            if (_e202 >= _e203) {
                break;
            }
            let _e205 = p_4;
            let _e207 = k;
            x = clamp(((_e205 - (0.03f * _e207)) / 0.4f), 0f, 1f);
            let _e217 = n;
            let _e221 = x;
            let _e223 = x;
            let _e226 = x;
            let _e229 = x;
            q = ((((min((1f / _e217), 0.4f) * _e221) * _e223) * (2f - _e226)) / (_e229 + 0.03f));
            let _e234 = k;
            let _e235 = n;
            let _e240 = turn;
            a = ((glt_TAU * ((_e234 / _e235) + 0.11f)) + _e240);
            let _e245 = k;
            let _e252 = a;
            let _e254 = a;
            let _e258 = spread;
            c = (((0.31f - (0.05f * cos(((glt_TAU * _e245) * 0.618f)))) * vec2<f32>(cos(_e252), sin(_e254))) * _e258);
            let _e261 = i;
            if (_e261 == 0i) {
                {
                    let _e264 = q;
                    let _e266 = s;
                    q = mix(_e264, 1f, _e266);
                    let _e268 = c;
                    let _e270 = s;
                    c = (_e268 * (1f - _e270));
                }
            } else {
                {
                    let _e273 = q;
                    let _e274 = left;
                    q = (_e273 * _e274);
                    let _e276 = c;
                    let _e278 = push;
                    let _e279 = s;
                    c = (_e276 * (1f + (_e278 * _e279)));
                }
            }
            let _e283 = zx;
            let _e284 = c;
            dx = (_e283 - vec4(_e284.x));
            let _e289 = zy;
            let _e290 = c;
            dy = (_e289 - vec4(_e290.y));
            let _e295 = q;
            let _e296 = dx;
            let _e297 = dx;
            let _e299 = dy;
            let _e300 = dy;
            d = (vec4(_e295) / max(((_e296 * _e297) + (_e299 * _e300)), vec4(0.000000000001f)));
            let _e309 = wx;
            let _e310 = d;
            let _e311 = dx;
            wx = (_e309 + (_e310 * _e311));
            let _e314 = wy;
            let _e315 = d;
            let _e316 = dy;
            wy = (_e314 - (_e315 * _e316));
        }
        continuing {
            let _e196 = i;
            i = (_e196 + 1i);
        }
    }
    loop {
        let _e324 = j;
        if !((_e324 < 4i)) {
            break;
        }
        {
            let _e331 = j;
            if (_e331 == 0i) {
                let _e334 = wx;
                let _e336 = wy;
                local_2 = vec2<f32>(_e334.x, _e336.x);
            } else {
                let _e339 = j;
                if (_e339 == 1i) {
                    let _e342 = wx;
                    let _e344 = wy;
                    local_1 = vec2<f32>(_e342.y, _e344.y);
                } else {
                    let _e347 = j;
                    if (_e347 == 2i) {
                        let _e350 = wx;
                        let _e352 = wy;
                        local = vec2<f32>(_e350.z, _e352.z);
                    } else {
                        let _e355 = wx;
                        let _e357 = wy;
                        local = vec2<f32>(_e355.w, _e357.w);
                    }
                    let _e361 = local;
                    local_1 = _e361;
                }
                let _e363 = local_1;
                local_2 = _e363;
            }
            let _e365 = local_2;
            w = _e365;
            let _e367 = w;
            let _e368 = w;
            l = max(dot(_e367, _e368), 0.000000001f);
            let _e374 = l;
            let _e377 = g0_;
            g = ((0.5f * log(_e374)) - _e377);
            let _e380 = w;
            let _e381 = R;
            let _e383 = asp;
            let _e388 = glt_mirrorUv((((_e380 * _e381) / _e383) + vec2(0.5f)));
            let _e389 = glt_getFromColor(_e388);
            f = _e389;
            let _e391 = w;
            let _e393 = w;
            let _e397 = l;
            let _e400 = R;
            let _e402 = asp;
            let _e407 = glt_mirrorUv(((((vec2<f32>(_e391.x, -(_e393.y)) / vec2(_e397)) * _e400) / _e402) + vec2(0.5f)));
            let _e408 = glt_getToColor(_e407);
            t = _e408;
            let _e410 = f;
            let _e412 = f;
            let _e414 = (_e410.xyz * _e412.w);
            let _e415 = f;
            let _e421 = t;
            let _e423 = t;
            let _e425 = (_e421.xyz * _e423.w);
            let _e426 = t;
            let _e435 = g;
            col = mix(vec4<f32>(_e414.x, _e414.y, _e414.z, _e415.w), vec4<f32>(_e425.x, _e425.y, _e425.z, _e426.w), vec4(smoothstep(-0.02f, 0.02f, _e435)));
            let _e440 = col;
            let _e442 = col;
            let _e446 = e;
            let _e448 = g;
            let _e456 = (_e442.xyz * (1f - ((0.5f * _e446) * exp((-(abs(_e448)) * 6f)))));
            col.x = _e456.x;
            col.y = _e456.y;
            col.z = _e456.z;
            let _e463 = col;
            let _e465 = col;
            let _e468 = e;
            let _e470 = g;
            let _e474 = g;
            let _e482 = col;
            let _e486 = (_e465.xyz + vec3((((0.45f * _e468) * exp(((-((_e470 - 0.12f)) * (_e474 - 0.12f)) * 200f))) * _e482.w)));
            col.x = _e486.x;
            col.y = _e486.y;
            col.z = _e486.z;
            let _e493 = sum;
            let _e494 = col;
            sum = (_e493 + _e494);
        }
        continuing {
            let _e328 = j;
            j = (_e328 + 1i);
        }
    }
    let _e496 = sum;
    if (_e496.w > 0f) {
        let _e500 = sum;
        let _e502 = sum;
        let _e505 = (_e500.xyz / vec3(_e502.w));
        let _e507 = sum;
        local_3 = vec4<f32>(_e505.x, _e505.y, _e505.z, (0.25f * _e507.w));
    } else {
        local_3 = vec4(0f);
    }
    let _e517 = local_3;
    return _e517;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
