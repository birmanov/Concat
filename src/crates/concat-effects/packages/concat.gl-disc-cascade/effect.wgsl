// SPDX-License-Identifier: MIT
// DiscCascade from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_levels: i32 = 3i;

const glt_shadow: f32 = 0.5f;

const glt_PI: f32 = 3.1415927f;

const glt_D: f32 = 1.5f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_ease3_(x: f32) -> f32 {
    var x_1: f32;
    var y: f32;
    var local: f32;

    x_1 = x;
    let _e9 = x_1;
    x_1 = clamp(_e9, 0f, 1f);
    let _e15 = x_1;
    y = (2f - (2f * _e15));
    let _e19 = x_1;
    if (_e19 < 0.5f) {
        let _e23 = x_1;
        let _e25 = x_1;
        let _e27 = x_1;
        local = (((4f * _e23) * _e25) * _e27);
    } else {
        let _e31 = y;
        let _e33 = y;
        let _e35 = y;
        local = (1f - (((0.5f * _e31) * _e33) * _e35));
    }
    let _e39 = local;
    return _e39;
}

fn glt_bump(x_2: f32) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e9 = x_3;
    return sin((glt_PI * clamp(_e9, 0f, 1f)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var N: f32 = 3f;
    var q: f32;
    var asp: vec2<f32>;
    var p_4: vec2<f32>;
    var lit: f32 = 1f;
    var n: f32 = 8f;
    var i: i32 = 3i;
    var k: f32;
    var a: f32;
    var m: f32;
    var t: f32;
    var t0_: f32;
    var t1_: f32;
    var local_1: f32;
    var cc: vec2<f32>;
    var d: vec2<f32>;
    var R: f32;
    var l: f32;
    var aa: f32;
    var seam: f32;
    var cell: vec2<f32>;
    var ls: f32;
    var b: f32;
    var c: f32;
    var s: f32;
    var x_4: f32;
    var col: vec4<f32>;

    uv_1 = uv;
    let _e15 = glt_progress;
    let _e17 = N;
    q = (_e15 * (((2f * _e17) - 1f) + glt_D));
    let _e24 = glt_ratio;
    asp = vec2<f32>(_e24, 1f);
    let _e28 = uv_1;
    p_4 = _e28;
    loop {
        let _e36 = i;
        if !((_e36 >= 0i)) {
            break;
        }
        {
            let _e43 = i;
            k = f32(_e43);
            let _e46 = k;
            let _e47 = N;
            if (_e46 >= _e47) {
                {
                    let _e49 = n;
                    n = (_e49 * 0.5f);
                    continue;
                }
            }
            let _e54 = k;
            let _e55 = N;
            if (_e54 == (_e55 - 1f)) {
                {
                    let _e59 = q;
                    let _e60 = k;
                    t = ((_e59 - _e60) / 2.5f);
                    let _e70 = t;
                    let _e71 = glt_ease3_(_e70);
                    a = (6.2831855f * fract(_e71));
                    let _e74 = t;
                    let _e75 = glt_bump(_e74);
                    m = _e75;
                }
            } else {
                {
                    let _e76 = q;
                    let _e77 = k;
                    t0_ = ((_e76 - _e77) / glt_D);
                    let _e81 = q;
                    let _e83 = N;
                    let _e87 = k;
                    t1_ = ((_e81 - (((2f * _e83) - 1f) - _e87)) / glt_D);
                    let _e92 = t0_;
                    let _e93 = glt_ease3_(_e92);
                    let _e94 = t1_;
                    let _e95 = glt_ease3_(_e94);
                    a = (glt_PI * (_e93 - _e95));
                    let _e98 = t0_;
                    let _e99 = glt_bump(_e98);
                    let _e100 = t1_;
                    let _e101 = glt_bump(_e100);
                    m = (_e99 + _e101);
                }
            }
            let _e103 = m;
            m = clamp(_e103, 0f, 1f);
            let _e107 = a;
            let _e108 = k;
            if ((_e108 - (floor((_e108 / 2f)) * 2f)) < 0.5f) {
                local_1 = 1f;
            } else {
                local_1 = -1f;
            }
            let _e120 = local_1;
            a = (_e107 * _e120);
            let _e122 = p_4;
            let _e123 = n;
            let _e129 = n;
            cc = ((floor((_e122 * _e123)) + vec2(0.5f)) / vec2(_e129));
            let _e133 = p_4;
            let _e134 = cc;
            let _e136 = asp;
            d = ((_e133 - _e134) * _e136);
            let _e140 = glt_ratio;
            let _e144 = n;
            R = ((0.5f * min(_e140, 1f)) / _e144);
            let _e147 = d;
            l = length(_e147);
            aa = 0.002f;
            let _e154 = aa;
            let _e155 = l;
            let _e156 = R;
            seam = (1f - smoothstep(0f, _e154, abs((_e155 - _e156))));
            let _e162 = lit;
            let _e164 = seam;
            let _e166 = a;
            let _e173 = m;
            lit = (_e162 * (1f - (_e164 * ((0.2f * abs(sin((_e166 * 0.5f)))) + (0.35f * _e173)))));
            let _e180 = asp;
            let _e182 = n;
            let _e185 = d;
            cell = (((0.5f * _e180) / vec2(_e182)) - abs(_e185));
            let _e189 = d;
            let _e199 = R;
            ls = length((_e189 - (vec2<f32>(0.024f, -0.036000002f) * _e199)));
            let _e204 = lit;
            let _e209 = m;
            let _e211 = R;
            let _e212 = aa;
            let _e214 = R;
            let _e215 = l;
            let _e219 = R;
            let _e222 = R;
            let _e225 = ls;
            let _e231 = R;
            let _e233 = cell;
            let _e235 = cell;
            lit = (_e204 * (1f - ((((0.3f * _e209) * smoothstep((_e211 - _e212), _e214, _e215)) * (1f - smoothstep((_e219 * 0.85f), (_e222 * 1.12f), _e225))) * smoothstep(0f, (0.1f * _e231), min(_e233.x, _e235.y)))));
            let _e242 = l;
            let _e243 = R;
            if (_e242 < _e243) {
                {
                    let _e245 = a;
                    let _e247 = R;
                    let _e248 = aa;
                    let _e250 = R;
                    let _e251 = l;
                    b = (_e245 * (1f - smoothstep((_e247 - _e248), _e250, _e251)));
                    let _e256 = b;
                    c = cos(_e256);
                    let _e259 = b;
                    s = sin(_e259);
                    let _e262 = p_4;
                    let _e263 = c;
                    let _e264 = s;
                    let _e265 = s;
                    let _e267 = c;
                    let _e271 = d;
                    let _e273 = d;
                    let _e275 = asp;
                    p_4 = (_e262 + (((mat2x2<f32>(vec2<f32>(_e263, _e264), vec2<f32>(-(_e265), _e267)) * _e271) - _e273) / _e275));
                    let _e278 = lit;
                    let _e281 = m;
                    let _e283 = R;
                    let _e286 = R;
                    let _e287 = l;
                    let _e290 = d;
                    lit = (_e278 * (1f + (((0.12f * _e281) * smoothstep((_e283 * 0.8f), _e286, _e287)) * dot(normalize((_e290 + vec2(0.000001f))), vec2<f32>(-0.6f, 0.8f)))));
                }
            }
            let _e303 = n;
            n = (_e303 * 0.5f);
        }
        continuing {
            let _e40 = i;
            i = (_e40 - 1i);
        }
    }
    let _e306 = N;
    let _e309 = N;
    let _e313 = q;
    x_4 = smoothstep((_e306 - 0.9f), ((_e309 + glt_D) - 0.1f), _e313);
    let _e316 = p_4;
    let _e317 = glt_getFromColor(_e316);
    let _e318 = p_4;
    let _e319 = glt_getToColor(_e318);
    let _e320 = x_4;
    col = mix(_e317, _e319, vec4(_e320));
    let _e324 = col;
    let _e326 = col;
    let _e328 = lit;
    let _e329 = (_e326.xyz * _e328);
    col.x = _e329.x;
    col.y = _e329.y;
    col.z = _e329.z;
    let _e336 = col;
    return _e336;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
