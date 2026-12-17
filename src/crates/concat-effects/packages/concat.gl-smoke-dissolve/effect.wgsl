// SPDX-License-Identifier: MIT
// SmokeDissolve from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: vec2<f32> = vec2<f32>(0.5f, 0.1f);

const glt_scale: f32 = 2.5f;

const glt_spread: f32 = 0.4f;

const glt_softness: f32 = 0.5f;

const glt_color: vec4<f32> = vec4<f32>(0.86f, 0.86f, 0.88f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash12_(v: vec2<f32>) -> f32 {
    var v_1: vec2<f32>;
    var v3_: vec3<f32>;

    v_1 = v;
    let _e10 = v_1;
    v3_ = fract((vec3<f32>(_e10.xyx) * 0.1031f));
    let _e17 = v3_;
    let _e18 = v3_;
    let _e19 = v3_;
    v3_ = (_e17 + vec3(dot(_e18, (_e19.yzx + vec3(33.33f)))));
    let _e27 = v3_;
    let _e29 = v3_;
    let _e32 = v3_;
    return fract(((_e27.x + _e29.y) * _e32.z));
}

fn glt_vnoise(v_2: vec2<f32>) -> f32 {
    var v_3: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    v_3 = v_2;
    let _e10 = v_3;
    i = floor(_e10);
    let _e13 = v_3;
    f = fract(_e13);
    let _e16 = f;
    let _e17 = f;
    let _e21 = f;
    f = ((_e16 * _e17) * (vec2(3f) - (2f * _e21)));
    let _e26 = i;
    let _e27 = glt_hash12_(_e26);
    let _e28 = i;
    let _e33 = glt_hash12_((_e28 + vec2<f32>(1f, 0f)));
    let _e34 = f;
    let _e37 = i;
    let _e42 = glt_hash12_((_e37 + vec2<f32>(0f, 1f)));
    let _e43 = i;
    let _e48 = glt_hash12_((_e43 + vec2<f32>(1f, 1f)));
    let _e49 = f;
    let _e52 = f;
    return mix(mix(_e27, _e33, _e34.x), mix(_e42, _e48, _e49.x), _e52.y);
}

fn glt_fbm(v_4: vec2<f32>) -> f32 {
    var v_5: vec2<f32>;
    var sum: f32 = 0f;
    var amp: f32 = 0.5f;
    var i_1: i32 = 0i;

    v_5 = v_4;
    loop {
        let _e16 = i_1;
        if !((_e16 < 4i)) {
            break;
        }
        {
            let _e23 = sum;
            let _e24 = amp;
            let _e25 = v_5;
            let _e26 = glt_vnoise(_e25);
            sum = (_e23 + (_e24 * _e26));
            let _e37 = v_5;
            v_5 = ((mat2x2<f32>(vec2<f32>(1.6f, 1.2f), vec2<f32>(-1.2f, 1.6f)) * _e37) + vec2(5.3f));
            let _e42 = amp;
            amp = (_e42 * 0.5f);
        }
        continuing {
            let _e20 = i_1;
            i_1 = (_e20 + 1i);
        }
    }
    let _e45 = sum;
    return (_e45 / 0.9375f);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var pos: vec2<f32>;
    var len: f32 = 0.50990194f;
    var local: vec2<f32>;
    var dir: vec2<f32>;
    var ext: f32;
    var local_1: f32;
    var along: f32;
    var arrive: f32;
    var leave: f32;
    var body: f32;
    var m: f32;
    var local_2: vec4<f32>;
    var q: vec2<f32>;
    var churn: vec2<f32>;
    var warp: vec2<f32>;
    var w: vec2<f32>;
    var n: f32;
    var lit: f32;
    var wisp: f32;
    var edge: f32;
    var d: f32;
    var base: vec4<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var local_3: vec4<f32>;
    var shade: f32;
    var smoke: vec3<f32>;

    uv_1 = uv;
    let _e10 = glt_progress;
    p_4 = _e10;
    let _e12 = uv_1;
    let _e16 = glt_ratio;
    pos = ((_e12 - vec2(0.5f)) * vec2<f32>(_e16, 1f));
    let _e27 = len;
    if (_e27 > 0.0001f) {
        let _e30 = len;
        local = (glt_direction / vec2(_e30));
    } else {
        local = vec2(0f);
    }
    let _e36 = local;
    dir = _e36;
    let _e39 = dir;
    let _e42 = glt_ratio;
    let _e44 = dir;
    ext = ((0.5f * ((abs(_e39.x) * _e42) + abs(_e44.y))) + 0.0001f);
    let _e52 = len;
    if (_e52 > 0.0001f) {
        let _e57 = pos;
        let _e58 = dir;
        let _e61 = ext;
        local_1 = (0.5f + ((0.5f * dot(_e57, _e58)) / _e61));
    } else {
        local_1 = 0.5f;
    }
    let _e66 = local_1;
    along = _e66;
    let _e68 = p_4;
    let _e75 = along;
    arrive = (((_e68 / 0.45f) * 1.4f) - (glt_spread * _e75));
    let _e79 = p_4;
    let _e88 = along;
    leave = ((((_e79 - 0.55f) / 0.45f) * 1.4f) - (glt_spread * _e88));
    let _e94 = arrive;
    let _e99 = leave;
    body = (smoothstep(0f, 1f, _e94) * (1f - smoothstep(0f, 1f, _e99)));
    let _e106 = p_4;
    m = smoothstep(0.48f, 0.52f, _e106);
    let _e109 = body;
    if (_e109 <= 0f) {
        let _e112 = m;
        if (_e112 < 0.5f) {
            let _e115 = uv_1;
            let _e116 = glt_getFromColor(_e115);
            local_2 = _e116;
        } else {
            let _e117 = uv_1;
            let _e118 = glt_getToColor(_e117);
            local_2 = _e118;
        }
        let _e120 = local_2;
        return _e120;
    }
    let _e121 = pos;
    let _e122 = p_4;
    q = ((_e121 - (glt_direction * (_e122 - 0.5f))) * glt_scale);
    let _e130 = p_4;
    let _e134 = p_4;
    churn = vec2<f32>((0.5f * _e130), (-0.35f * _e134));
    let _e138 = q;
    let _e143 = churn;
    let _e145 = glt_fbm(((_e138 + vec2<f32>(3.1f, 1.7f)) + _e143));
    let _e146 = q;
    let _e151 = churn;
    let _e153 = glt_fbm(((_e146 + vec2<f32>(8.3f, 2.8f)) - _e151));
    warp = vec2<f32>(_e145, _e153);
    let _e156 = q;
    let _e158 = warp;
    w = (_e156 + (1.1f * (_e158 - vec2(0.5f))));
    let _e165 = w;
    let _e166 = glt_fbm(_e165);
    n = _e166;
    let _e169 = w;
    let _e170 = glt_vnoise(_e169);
    let _e171 = w;
    let _e176 = glt_vnoise((_e171 + vec2<f32>(0f, 0.2f)));
    lit = (0.53f * (_e170 - _e176));
    let _e180 = w;
    let _e184 = churn;
    let _e187 = glt_vnoise(((_e180 * 3.3f) - (2f * _e184)));
    wisp = (_e187 - 0.5f);
    let _e192 = body;
    let _e197 = n;
    let _e202 = body;
    let _e205 = body;
    let _e208 = wisp;
    edge = (((2f * _e192) - (1f - smoothstep(0.1f, 0.6f, _e197))) + (((1.6f * _e202) * (1f - _e205)) * _e208));
    let _e213 = edge;
    let _e219 = body;
    d = (smoothstep(0f, glt_softness, _e213) * mix(0.5f, 1f, smoothstep(0.2f, 0.9f, _e219)));
    let _e225 = m;
    if (_e225 <= 0f) {
        let _e228 = uv_1;
        let _e229 = glt_getFromColor(_e228);
        base = _e229;
    } else {
        let _e230 = m;
        if (_e230 >= 1f) {
            let _e233 = uv_1;
            let _e234 = glt_getToColor(_e233);
            base = _e234;
        } else {
            {
                let _e235 = uv_1;
                let _e236 = glt_getFromColor(_e235);
                a = _e236;
                let _e238 = uv_1;
                let _e239 = glt_getToColor(_e238);
                b = _e239;
                let _e241 = a;
                let _e243 = a;
                let _e245 = (_e241.xyz * _e243.w);
                let _e246 = a;
                let _e252 = b;
                let _e254 = b;
                let _e256 = (_e252.xyz * _e254.w);
                let _e257 = b;
                let _e263 = m;
                base = mix(vec4<f32>(_e245.x, _e245.y, _e245.z, _e246.w), vec4<f32>(_e256.x, _e256.y, _e256.z, _e257.w), vec4(_e263));
                let _e266 = base;
                if (_e266.w > 0f) {
                    let _e270 = base;
                    let _e272 = base;
                    let _e275 = (_e270.xyz / vec3(_e272.w));
                    let _e276 = base;
                    local_3 = vec4<f32>(_e275.x, _e275.y, _e275.z, _e276.w);
                } else {
                    local_3 = vec4(0f);
                }
                let _e285 = local_3;
                base = _e285;
            }
        }
    }
    let _e286 = d;
    if (_e286 <= 0f) {
        let _e289 = base;
        return _e289;
    }
    let _e292 = lit;
    shade = (0.92f + (1.3f * _e292));
    let _e296 = shade;
    let _e301 = n;
    shade = (_e296 * mix(0.76f, 1.04f, smoothstep(0.25f, 0.75f, _e301)));
    let _e306 = shade;
    let _e309 = d;
    shade = mix(1f, _e306, (0.3f + (0.7f * _e309)));
    let _e319 = shade;
    smoke = clamp((vec3<f32>(0.86f, 0.86f, 0.88f) * _e319), vec3(0f), vec3(1f));
    let _e327 = base;
    let _e328 = smoke;
    let _e338 = d;
    return mix(_e327, vec4<f32>(_e328.x, _e328.y, _e328.z, 1f), vec4(_e338));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
