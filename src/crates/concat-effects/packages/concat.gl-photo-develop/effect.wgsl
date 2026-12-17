// SPDX-License-Identifier: MIT
// PhotoDevelop from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_card: vec4<f32> = vec4<f32>(0.93f, 0.91f, 0.85f, 1f);

const glt_wash: f32 = 0.35f;

const glt_tint: f32 = 0.8f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_saturation(c: vec3<f32>, s: f32) -> vec3<f32> {
    var c_1: vec3<f32>;
    var s_1: f32;
    var lum: f32;

    c_1 = c;
    s_1 = s;
    let _e10 = c_1;
    lum = dot(_e10, vec3<f32>(0.2126f, 0.7152f, 0.0722f));
    let _e17 = lum;
    let _e19 = c_1;
    let _e20 = s_1;
    return mix(vec3(_e17), _e19, vec3(_e20));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var p_4: f32;
    var split: f32;
    var cardAlpha: f32;
    var cardColor: vec3<f32>;
    var w: f32;
    var fromLum: f32;
    var wl: f32;
    var washed: vec3<f32>;
    var outgoing: vec3<f32>;
    var outAlpha: f32;
    var x: f32;
    var d: f32;
    var lum_1: f32;
    var dev: f32;
    var early: f32;
    var tinted: vec3<f32>;
    var tone: vec3<f32>;
    var incoming: vec3<f32>;
    var inAlpha: f32;
    var local: vec3<f32>;
    var color: vec3<f32>;
    var local_1: f32;
    var alpha: f32;

    uv_1 = uv;
    let _e8 = uv_1;
    let _e9 = glt_getFromColor(_e8);
    a = _e9;
    let _e11 = uv_1;
    let _e12 = glt_getToColor(_e11);
    b = _e12;
    let _e14 = glt_progress;
    p_4 = _e14;
    split = mix(0.1f, 0.7f, 0.35f);
    let _e29 = a;
    let _e31 = b;
    let _e34 = split;
    let _e36 = split;
    let _e39 = p_4;
    cardAlpha = (1f * mix(_e29.w, _e31.w, smoothstep((0.6f * _e34), (_e36 + 0.1f), _e39)));
    let _e50 = cardAlpha;
    cardColor = (vec3<f32>(0.93f, 0.91f, 0.85f) * _e50);
    let _e54 = split;
    let _e55 = p_4;
    w = smoothstep(0f, _e54, _e55);
    let _e58 = a;
    fromLum = dot(_e58.xyz, vec3<f32>(0.2126f, 0.7152f, 0.0722f));
    let _e66 = w;
    let _e69 = fromLum;
    wl = clamp((_e66 * (1f + (0.5f * _e69))), 0f, 1f);
    let _e77 = a;
    let _e79 = fromLum;
    let _e81 = a;
    let _e86 = w;
    let _e89 = a;
    washed = (mix(_e77.xyz, mix(vec3(_e79), _e81.xyz, vec3(0.4f)), vec3(_e86)) * _e89.w);
    let _e93 = washed;
    let _e94 = cardColor;
    let _e95 = wl;
    outgoing = mix(_e93, _e94, vec3(_e95));
    let _e99 = a;
    let _e101 = cardAlpha;
    let _e102 = wl;
    outAlpha = mix(_e99.w, _e101, _e102);
    let _e105 = p_4;
    let _e106 = split;
    let _e109 = split;
    x = clamp(((_e105 - _e106) / max((1f - _e109), 0.001f)), 0f, 1f);
    let _e120 = x;
    d = (1f - pow((1f - _e120), 1.5f));
    let _e126 = b;
    lum_1 = dot(_e126.xyz, vec3<f32>(0.2126f, 0.7152f, 0.0722f));
    let _e134 = d;
    let _e136 = lum_1;
    dev = clamp(((_e134 - (0.45f * _e136)) / 0.55f), 0f, 1f);
    let _e145 = dev;
    let _e146 = dev;
    let _e150 = dev;
    dev = ((_e145 * _e146) * (3f - (2f * _e150)));
    let _e157 = d;
    early = (1f - smoothstep(0.2f, 0.95f, _e157));
    let _e161 = b;
    let _e165 = d;
    let _e167 = glt_saturation(_e161.xyz, smoothstep(0.3f, 1f, _e165));
    tinted = _e167;
    let _e171 = tinted;
    let _e174 = d;
    tinted = mix(vec3(0.6f), _e171, vec3(mix(0.55f, 1f, _e174)));
    let _e190 = lum_1;
    tone = mix(vec3<f32>(-0.2f, 0.06f, 0.1f), vec3<f32>(0.12f, -0.1f, 0.06f), vec3(smoothstep(0.15f, 0.6f, _e190)));
    let _e195 = tinted;
    let _e196 = tone;
    let _e198 = early;
    tinted = (_e195 + ((_e196 * glt_tint) * _e198));
    let _e201 = cardColor;
    let _e202 = tinted;
    let _e208 = b;
    let _e211 = dev;
    incoming = mix(_e201, (clamp(_e202, vec3(0f), vec3(1f)) * _e208.w), vec3(_e211));
    let _e215 = cardAlpha;
    let _e216 = b;
    let _e218 = dev;
    inAlpha = mix(_e215, _e216.w, _e218);
    let _e221 = p_4;
    let _e222 = split;
    if (_e221 < _e222) {
        let _e224 = outgoing;
        local = _e224;
    } else {
        let _e225 = incoming;
        local = _e225;
    }
    let _e227 = local;
    color = _e227;
    let _e229 = p_4;
    let _e230 = split;
    if (_e229 < _e230) {
        let _e232 = outAlpha;
        local_1 = _e232;
    } else {
        let _e233 = inAlpha;
        local_1 = _e233;
    }
    let _e235 = local_1;
    alpha = _e235;
    let _e237 = alpha;
    if (_e237 <= 0f) {
        return vec4(0f);
    }
    let _e242 = color;
    let _e243 = alpha;
    let _e250 = clamp((_e242 / vec3(_e243)), vec3(0f), vec3(1f));
    let _e251 = alpha;
    return vec4<f32>(_e250.x, _e250.y, _e250.z, _e251);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
