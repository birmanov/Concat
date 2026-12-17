// SPDX-License-Identifier: MIT
// SplitDiopter from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_blurStrength: f32 = 0.026f;

const glt_seamWidth: f32 = 0.06f;

const glt_angle: f32 = 0.12f;

const glt_PI: f32 = 3.1415927f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_bokehFrom(uv: vec2<f32>, radius: f32) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var radius_1: f32;
    var acc: vec4<f32>;
    var aspect: vec2<f32>;
    var i: i32 = 0i;
    var a: f32;
    var r: f32;
    var offset: vec2<f32>;

    uv_1 = uv;
    radius_1 = radius;
    let _e11 = uv_1;
    let _e12 = glt_getFromColor(_e11);
    acc = _e12;
    let _e15 = glt_ratio;
    aspect = vec2<f32>((1f / _e15), 1f);
    loop {
        let _e22 = i;
        if !((_e22 < 8i)) {
            break;
        }
        {
            let _e29 = i;
            a = (f32(_e29) * 2.3999631f);
            let _e34 = i;
            let _e41 = radius_1;
            r = (sqrt(((f32(_e34) + 1f) / 8f)) * _e41);
            let _e44 = a;
            let _e46 = a;
            let _e49 = r;
            let _e51 = aspect;
            offset = ((vec2<f32>(cos(_e44), sin(_e46)) * _e49) * _e51);
            let _e54 = acc;
            let _e55 = uv_1;
            let _e56 = offset;
            let _e63 = glt_getFromColor(clamp((_e55 + _e56), vec2(0f), vec2(1f)));
            acc = (_e54 + _e63);
        }
        continuing {
            let _e26 = i;
            i = (_e26 + 1i);
        }
    }
    let _e65 = acc;
    return (_e65 / vec4(9f));
}

fn glt_bokehTo(uv_2: vec2<f32>, radius_2: f32) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var radius_3: f32;
    var acc_1: vec4<f32>;
    var aspect_1: vec2<f32>;
    var i_1: i32 = 0i;
    var a_1: f32;
    var r_1: f32;
    var offset_1: vec2<f32>;

    uv_3 = uv_2;
    radius_3 = radius_2;
    let _e11 = uv_3;
    let _e12 = glt_getToColor(_e11);
    acc_1 = _e12;
    let _e15 = glt_ratio;
    aspect_1 = vec2<f32>((1f / _e15), 1f);
    loop {
        let _e22 = i_1;
        if !((_e22 < 8i)) {
            break;
        }
        {
            let _e29 = i_1;
            a_1 = (f32(_e29) * 2.3999631f);
            let _e34 = i_1;
            let _e41 = radius_3;
            r_1 = (sqrt(((f32(_e34) + 1f) / 8f)) * _e41);
            let _e44 = a_1;
            let _e46 = a_1;
            let _e49 = r_1;
            let _e51 = aspect_1;
            offset_1 = ((vec2<f32>(cos(_e44), sin(_e46)) * _e49) * _e51);
            let _e54 = acc_1;
            let _e55 = uv_3;
            let _e56 = offset_1;
            let _e63 = glt_getToColor(clamp((_e55 + _e56), vec2(0f), vec2(1f)));
            acc_1 = (_e54 + _e63);
        }
        continuing {
            let _e26 = i_1;
            i_1 = (_e26 + 1i);
        }
    }
    let _e65 = acc_1;
    return (_e65 / vec4(9f));
}

fn glt_transition(uv_4: vec2<f32>) -> vec4<f32> {
    var uv_5: vec2<f32>;
    var env: f32;
    var dir: vec2<f32> = vec2<f32>(0.99280864f, 0.119712204f);
    var proj: f32;
    var margin: f32 = 0.31f;
    var seamPos: f32;
    var d: f32;
    var sNorm: f32;
    var seamBand: f32;
    var refractShift: vec2<f32>;
    var refractedUV: vec2<f32>;
    var fromBlur: f32;
    var toBlur: f32;
    var fromCol: vec4<f32>;
    var toCol: vec4<f32>;
    var chromaOffset: vec2<f32>;
    var toR: f32;
    var toB: f32;
    var sideMix: f32;
    var result: vec4<f32>;
    var hNorm: f32;
    var shNorm: f32;
    var glassHighlight: f32;
    var glassShadow: f32;

    uv_5 = uv_4;
    let _e9 = glt_progress;
    env = sin((_e9 * glt_PI));
    let _e19 = uv_5;
    let _e23 = dir;
    proj = (dot((_e19 - vec2(0.5f)), _e23) + 0.5f);
    let _e32 = margin;
    let _e35 = margin;
    let _e37 = glt_progress;
    seamPos = mix(-(_e32), (1f + _e35), _e37);
    let _e40 = proj;
    let _e41 = seamPos;
    d = (_e40 - _e41);
    let _e44 = d;
    sNorm = (_e44 / 0.044999998f);
    let _e52 = sNorm;
    let _e54 = sNorm;
    seamBand = exp((-(_e52) * _e54));
    let _e58 = dir;
    let _e59 = d;
    let _e65 = seamBand;
    let _e69 = env;
    refractShift = ((((_e58 * (_e59 / 0.06f)) * _e65) * 0.018f) * _e69);
    let _e72 = uv_5;
    let _e73 = refractShift;
    refractedUV = clamp((_e72 + _e73), vec2(0f), vec2(1f));
    let _e83 = glt_progress;
    let _e93 = d;
    fromBlur = ((glt_blurStrength * smoothstep(0f, 0.28f, _e83)) * (0.45f + (0.55f * smoothstep(-0.06f, 0.14999999f, _e93))));
    let _e102 = env;
    let _e104 = seamBand;
    toBlur = ((0.0169f * _e102) * _e104);
    let _e107 = refractedUV;
    let _e108 = fromBlur;
    let _e109 = glt_bokehFrom(_e107, _e108);
    fromCol = _e109;
    let _e111 = refractedUV;
    let _e112 = toBlur;
    let _e113 = glt_bokehTo(_e111, _e112);
    toCol = _e113;
    let _e115 = dir;
    let _e116 = seamBand;
    let _e120 = env;
    chromaOffset = (((_e115 * _e116) * 0.005f) * _e120);
    let _e123 = refractedUV;
    let _e124 = chromaOffset;
    let _e131 = glt_getToColor(clamp((_e123 + _e124), vec2(0f), vec2(1f)));
    toR = _e131.x;
    let _e134 = refractedUV;
    let _e135 = chromaOffset;
    let _e142 = glt_getToColor(clamp((_e134 - _e135), vec2(0f), vec2(1f)));
    toB = _e142.z;
    let _e146 = toCol;
    let _e148 = toR;
    let _e149 = seamBand;
    let _e152 = env;
    toCol.x = mix(_e146.x, _e148, ((_e149 * 0.55f) * _e152));
    let _e156 = toCol;
    let _e158 = toB;
    let _e159 = seamBand;
    let _e162 = env;
    toCol.z = mix(_e156.z, _e158, ((_e159 * 0.55f) * _e162));
    let _e167 = d;
    sideMix = smoothstep(glt_seamWidth, -0.06f, _e167);
    let _e170 = fromCol;
    let _e171 = toCol;
    let _e172 = sideMix;
    result = mix(_e170, _e171, vec4(_e172));
    let _e176 = d;
    hNorm = ((_e176 - 0.0072f) / 0.0168f);
    let _e188 = d;
    shNorm = ((_e188 + 0.0108f) / 0.021f);
    let _e200 = hNorm;
    let _e202 = hNorm;
    let _e207 = env;
    glassHighlight = ((exp((-(_e200) * _e202)) * 0.16f) * _e207);
    let _e210 = shNorm;
    let _e212 = shNorm;
    let _e217 = env;
    glassShadow = ((exp((-(_e210) * _e212)) * 0.1f) * _e217);
    let _e220 = result;
    let _e222 = result;
    let _e225 = glassShadow;
    let _e232 = glassHighlight;
    let _e234 = result;
    let _e237 = ((_e222.xyz * (1f - _e225)) + ((vec3<f32>(0.96f, 0.98f, 1f) * _e232) * _e234.w));
    result.x = _e237.x;
    result.y = _e237.y;
    result.z = _e237.z;
    let _e244 = result;
    return _e244;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
