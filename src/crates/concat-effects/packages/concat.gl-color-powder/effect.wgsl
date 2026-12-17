// SPDX-License-Identifier: MIT
// ColorPowder from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_density: f32 = 0.85f;

const glt_cloudSize: f32 = 1f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash12_(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e7 = p_5;
    p3_ = fract((vec3<f32>(_e7.xyx) * 0.1031f));
    let _e14 = p3_;
    let _e15 = p3_;
    let _e16 = p3_;
    p3_ = (_e14 + vec3(dot(_e15, (_e16.yzx + vec3(33.33f)))));
    let _e24 = p3_;
    let _e26 = p3_;
    let _e29 = p3_;
    return fract(((_e24.x + _e26.y) * _e29.z));
}

fn glt_vnoise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e7 = p_7;
    i = floor(_e7);
    let _e10 = p_7;
    f = fract(_e10);
    let _e13 = f;
    let _e14 = f;
    let _e18 = f;
    f = ((_e13 * _e14) * (vec2(3f) - (2f * _e18)));
    let _e23 = i;
    let _e24 = glt_hash12_(_e23);
    let _e25 = i;
    let _e30 = glt_hash12_((_e25 + vec2<f32>(1f, 0f)));
    let _e31 = f;
    let _e34 = i;
    let _e39 = glt_hash12_((_e34 + vec2<f32>(0f, 1f)));
    let _e40 = i;
    let _e45 = glt_hash12_((_e40 + vec2<f32>(1f, 1f)));
    let _e46 = f;
    let _e49 = f;
    return mix(mix(_e24, _e30, _e31.x), mix(_e39, _e45, _e46.x), _e49.y);
}

fn glt_pigment(i_1: f32) -> vec3<f32> {
    var i_2: f32;
    var c: vec3<f32> = vec3<f32>(1f, 0.1f, 0.55f);

    i_2 = i_1;
    let _e12 = i_2;
    if (_e12 > 0.5f) {
        c = vec3<f32>(1f, 0.82f, 0.05f);
    }
    let _e19 = i_2;
    if (_e19 > 1.5f) {
        c = vec3<f32>(0.1f, 0.75f, 0.3f);
    }
    let _e26 = i_2;
    if (_e26 > 2.5f) {
        c = vec3<f32>(0.15f, 0.45f, 1f);
    }
    let _e33 = i_2;
    if (_e33 > 3.5f) {
        c = vec3<f32>(1f, 0.45f, 0.05f);
    }
    let _e40 = i_2;
    if (_e40 > 4.5f) {
        c = vec3<f32>(0.6f, 0.2f, 0.95f);
    }
    let _e47 = c;
    return _e47;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var q: vec2<f32>;
    var n: f32;
    var cover: f32 = 0f;
    var dust: f32 = 0f;
    var dustCol: vec3<f32> = vec3(0f);
    var k: i32 = 0i;
    var i_3: f32;
    var tau: f32;
    var cell: vec2<f32>;
    var c_1: vec2<f32>;
    var dir: vec2<f32>;
    var grow: f32;
    var r: f32;
    var d: f32;
    var body: f32;
    var puff: f32;
    var base: vec4<f32>;
    var lum: f32;
    var powder: vec3<f32>;
    var grain: f32;
    var a: f32;

    uv_1 = uv;
    let _e7 = uv_1;
    let _e9 = glt_ratio;
    let _e11 = uv_1;
    q = vec2<f32>((_e7.x * _e9), _e11.y);
    let _e15 = q;
    let _e18 = glt_progress;
    let _e24 = glt_vnoise(((_e15 * 5f) + (_e18 * vec2<f32>(1.5f, 2.5f))));
    let _e27 = q;
    let _e30 = glt_progress;
    let _e35 = glt_vnoise(((_e27 * 11f) - vec2((_e30 * 3f))));
    n = ((_e24 * 0.65f) + (_e35 * 0.35f));
    loop {
        let _e49 = k;
        if !((_e49 < 6i)) {
            break;
        }
        {
            let _e56 = k;
            i_3 = f32(_e56);
            let _e59 = glt_progress;
            let _e62 = i_3;
            tau = (((_e59 - 0.02f) - (_e62 * 0.105f)) / 0.4f);
            let _e69 = i_3;
            let _e71 = (_e69 * 2f);
            let _e77 = i_3;
            cell = vec2<f32>((_e71 - (floor((_e71 / 3f)) * 3f)), (_e77 - (floor((_e77 / 2f)) * 2f)));
            let _e87 = cell;
            let _e92 = i_3;
            let _e95 = glt_hash12_(vec2<f32>(_e92, 3f));
            let _e100 = glt_ratio;
            let _e104 = cell;
            c_1 = vec2<f32>((((0.18f + (0.32f * _e87.x)) + (0.08f * (_e95 - 0.5f))) * _e100), (0.28f + (0.44f * _e104.y)));
            let _e110 = i_3;
            let _e113 = glt_hash12_(vec2<f32>(_e110, 7f));
            dir = normalize(vec2<f32>((_e113 - 0.5f), 0.35f));
            let _e123 = tau;
            grow = (1f - exp((-5f * max(_e123, 0f))));
            let _e132 = i_3;
            let _e135 = glt_hash12_(vec2<f32>(_e132, 9f));
            let _e139 = glt_ratio;
            let _e143 = grow;
            r = max((((glt_cloudSize * (0.32f + (0.1f * _e135))) * max(_e139, 1f)) * _e143), 0.0001f);
            let _e148 = q;
            let _e149 = c_1;
            let _e151 = dir;
            let _e154 = grow;
            let _e158 = n;
            let _e163 = r;
            d = (length(((_e148 - _e149) - ((_e151 * 0.12f) * _e154))) + (((_e158 - 0.5f) * 0.5f) * _e163));
            let _e168 = r;
            let _e171 = r;
            let _e172 = d;
            let _e176 = tau;
            body = ((1f - smoothstep((_e168 * 0.35f), _e171, _e172)) * step(0f, _e176));
            let _e180 = body;
            let _e183 = tau;
            let _e189 = tau;
            puff = ((_e180 * smoothstep(0f, 0.08f, _e183)) * (1f - smoothstep(0.35f, 1f, _e189)));
            let _e194 = dustCol;
            let _e195 = i_3;
            let _e196 = glt_pigment(_e195);
            let _e197 = puff;
            let _e198 = dust;
            let _e199 = puff;
            dustCol = mix(_e194, _e196, vec3((_e197 / max((_e198 + _e199), 0.001f))));
            let _e206 = dust;
            let _e207 = puff;
            dust = max(_e206, _e207);
            let _e209 = cover;
            let _e210 = body;
            let _e213 = tau;
            cover = max(_e209, (_e210 * smoothstep(0.3f, 0.6f, _e213)));
        }
        continuing {
            let _e53 = k;
            k = (_e53 + 1i);
        }
    }
    let _e217 = cover;
    let _e220 = glt_progress;
    cover = max(_e217, smoothstep(0.85f, 1f, _e220));
    let _e223 = uv_1;
    let _e224 = glt_getFromColor(_e223);
    let _e225 = uv_1;
    let _e226 = glt_getToColor(_e225);
    let _e227 = cover;
    base = mix(_e224, _e226, vec4(_e227));
    let _e231 = base;
    lum = dot(_e231.xyz, vec3<f32>(0.299f, 0.587f, 0.114f));
    let _e239 = dustCol;
    let _e242 = lum;
    let _e247 = n;
    powder = ((_e239 * (0.65f + (0.55f * _e242))) + vec3((0.12f * (_e247 - 0.5f))));
    let _e254 = uv_1;
    let _e255 = glt_ratio;
    let _e262 = glt_progress;
    let _e268 = glt_hash12_((floor(((_e254 * vec2<f32>(_e255, 1f)) * 420f)) + vec2(floor((_e262 * 40f)))));
    grain = _e268;
    let _e270 = dust;
    let _e274 = n;
    let _e280 = grain;
    a = clamp((((_e270 * glt_density) * (0.7f + (0.5f * _e274))) * (0.8f + (0.4f * _e280))), 0f, 1f);
    let _e288 = base;
    let _e290 = powder;
    let _e291 = a;
    let _e293 = mix(_e288.xyz, _e290, vec3(_e291));
    let _e294 = base;
    return vec4<f32>(_e293.x, _e293.y, _e293.z, _e294.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
