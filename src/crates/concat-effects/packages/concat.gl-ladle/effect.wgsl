// SPDX-License-Identifier: MIT
// Ladle from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_pours: f32 = 7f;

const glt_N: i32 = 9i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash11_(p_4: f32) -> f32 {
    var p_5: f32;

    p_5 = p_4;
    let _e7 = p_5;
    p_5 = fract((_e7 * 0.1031f));
    let _e11 = p_5;
    let _e12 = p_5;
    p_5 = (_e11 * (_e12 + 33.33f));
    let _e16 = p_5;
    let _e17 = p_5;
    let _e18 = p_5;
    p_5 = (_e16 * (_e17 + _e18));
    let _e21 = p_5;
    return fract(_e21);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_6: vec2<f32>;
    var n: f32 = 7f;
    var acc: vec4<f32> = vec4(0f);
    var T: f32 = 1f;
    var i: i32 = 0i;
    var k: f32;
    var last: bool;
    var t0_: f32;
    var local: f32;
    var s: f32;
    var local_1: f32;
    var c: vec2<f32>;
    var far: vec2<f32>;
    var local_2: f32;
    var rmax: f32;
    var r: f32;
    var d: vec2<f32>;
    var l: f32;
    var a: f32;

    uv_1 = uv;
    let _e7 = uv_1;
    let _e9 = glt_ratio;
    let _e11 = uv_1;
    p_6 = vec2<f32>((_e7.x * _e9), _e11.y);
    loop {
        let _e29 = i;
        if !((_e29 < glt_N)) {
            break;
        }
        {
            let _e38 = i;
            k = f32((8i - _e38));
            let _e42 = k;
            let _e43 = n;
            if (_e42 < _e43) {
                {
                    let _e45 = k;
                    let _e46 = n;
                    last = (_e45 == (_e46 - 1f));
                    let _e52 = k;
                    let _e54 = n;
                    t0_ = ((0.72f * _e52) / _e54);
                    let _e57 = glt_progress;
                    let _e58 = t0_;
                    let _e60 = last;
                    if _e60 {
                        let _e62 = t0_;
                        local = (1f - _e62);
                    } else {
                        local = 0.3f;
                    }
                    let _e66 = local;
                    s = clamp(((_e57 - _e58) / _e66), 0f, 1f);
                    let _e72 = last;
                    if _e72 {
                        let _e73 = s;
                        let _e74 = s;
                        let _e78 = s;
                        local_1 = ((_e73 * _e74) * (3f - (2f * _e78)));
                    } else {
                        let _e84 = s;
                        let _e87 = s;
                        let _e91 = s;
                        local_1 = (1f - (((1f - _e84) * (1f - _e87)) * (1f - _e91)));
                    }
                    let _e96 = local_1;
                    s = _e96;
                    let _e100 = k;
                    let _e107 = glt_ratio;
                    let _e112 = k;
                    let _e117 = k;
                    let _e120 = glt_hash11_((_e117 + 3f));
                    c = vec2<f32>(((0.15f + (0.7f * fract((0.31f + (_e100 * 0.618f))))) * _e107), (0.18f + (0.64f * fract(((0.77f + (_e112 * 0.4142f)) + (0.2f * _e120))))));
                    let _e128 = c;
                    let _e129 = glt_ratio;
                    let _e132 = c;
                    far = max(_e128, (vec2<f32>(_e129, 1f) - _e132));
                    let _e136 = last;
                    if _e136 {
                        let _e137 = far;
                        local_2 = (length(_e137) * 1.08f);
                    } else {
                        let _e143 = k;
                        let _e148 = glt_hash11_(((_e143 * 5.7f) + 2f));
                        let _e152 = k;
                        let _e154 = n;
                        local_2 = ((0.13f + (0.1f * _e148)) + ((0.12f * _e152) / _e154));
                    }
                    let _e158 = local_2;
                    rmax = _e158;
                    let _e160 = rmax;
                    let _e161 = s;
                    r = (_e160 * _e161);
                    let _e164 = p_6;
                    let _e165 = c;
                    d = (_e164 - _e165);
                    let _e168 = d;
                    l = length(_e168);
                    let _e172 = r;
                    let _e175 = r;
                    let _e176 = l;
                    let _e180 = r;
                    a = ((1f - smoothstep((_e172 - 0.004f), _e175, _e176)) * step(0.0005f, _e180));
                    let _e184 = acc;
                    let _e185 = T;
                    let _e186 = a;
                    let _e188 = p_6;
                    let _e190 = glt_ratio;
                    let _e192 = p_6;
                    let _e195 = glt_getToColor(vec2<f32>((_e188.x / _e190), _e192.y));
                    acc = (_e184 + ((_e185 * _e186) * _e195));
                    let _e198 = T;
                    let _e200 = a;
                    T = (_e198 * (1f - _e200));
                    let _e203 = c;
                    let _e204 = d;
                    let _e207 = r;
                    let _e208 = r;
                    let _e210 = l;
                    let _e211 = l;
                    p_6 = (_e203 + (_e204 * sqrt(max(0f, (1f - ((_e207 * _e208) / max((_e210 * _e211), 0.000001f)))))));
                }
            }
        }
        continuing {
            let _e32 = i;
            i = (_e32 + 1i);
        }
    }
    let _e221 = acc;
    let _e222 = T;
    let _e223 = p_6;
    let _e225 = glt_ratio;
    let _e227 = p_6;
    let _e230 = glt_getFromColor(vec2<f32>((_e223.x / _e225), _e227.y));
    return (_e221 + (_e222 * _e230));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
