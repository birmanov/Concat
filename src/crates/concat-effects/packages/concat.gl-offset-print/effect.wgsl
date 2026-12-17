// SPDX-License-Identifier: MIT
// OffsetPrint from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_misregister: f32 = 0.045f;

const glt_grain: f32 = 0.22f;

const glt_paperColor: vec4<f32> = vec4<f32>(0.97f, 0.95f, 0.9f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash21_(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e8 = p_5;
    p_5 = fract((_e8 * vec2<f32>(234.34f, 435.345f)));
    let _e14 = p_5;
    let _e15 = p_5;
    let _e16 = p_5;
    p_5 = (_e14 + vec2(dot(_e15, (_e16 + vec2(34.23f)))));
    let _e23 = p_5;
    let _e25 = p_5;
    return fract((_e23.x * _e25.y));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var bell: f32;
    var env: f32;
    var baseCol: vec4<f32>;
    var swapP: f32;
    var swapT: f32;
    var swapY: f32;
    var aspect: vec2<f32>;
    var offP: vec2<f32>;
    var offT: vec2<f32>;
    var offY: vec2<f32>;
    var uvP: vec2<f32>;
    var uvT: vec2<f32>;
    var uvY: vec2<f32>;
    var cP: vec4<f32>;
    var cT: vec4<f32>;
    var cY: vec4<f32>;
    var gP: f32;
    var gT: f32;
    var gY: f32;
    var dP: f32;
    var dT: f32;
    var dY: f32;
    var printRgb: vec3<f32> = vec3<f32>(0.97f, 0.95f, 0.9f);
    var finalRgb: vec3<f32>;
    var finalAlpha: f32;

    uv_1 = uv;
    let _e9 = glt_progress;
    let _e12 = glt_progress;
    bell = ((4f * _e9) * (1f - _e12));
    let _e16 = bell;
    let _e19 = bell;
    env = (_e16 * (0.75f + (0.25f * _e19)));
    let _e24 = uv_1;
    let _e25 = glt_getFromColor(_e24);
    let _e26 = uv_1;
    let _e27 = glt_getToColor(_e26);
    let _e30 = glt_progress;
    baseCol = mix(_e25, _e27, vec4(smoothstep(0.34f, 0.66f, _e30)));
    let _e37 = glt_progress;
    swapP = smoothstep(0.24f, 0.58f, _e37);
    let _e42 = glt_progress;
    swapT = smoothstep(0.34f, 0.68f, _e42);
    let _e47 = glt_progress;
    swapY = smoothstep(0.44f, 0.78f, _e47);
    let _e51 = glt_ratio;
    aspect = vec2<f32>((1f / _e51), 1f);
    let _e64 = env;
    let _e66 = aspect;
    offP = ((vec2<f32>(0.041400004f, 0.01755f) * _e64) * _e66);
    let _e78 = env;
    let _e80 = aspect;
    offT = ((vec2<f32>(-0.036000002f, 0.027000003f) * _e78) * _e80);
    let _e93 = env;
    let _e95 = aspect;
    offY = ((vec2<f32>(-0.0054f, -0.04455f) * _e93) * _e95);
    let _e98 = uv_1;
    let _e99 = offP;
    uvP = clamp((_e98 + _e99), vec2(0f), vec2(1f));
    let _e107 = uv_1;
    let _e108 = offT;
    uvT = clamp((_e107 + _e108), vec2(0f), vec2(1f));
    let _e116 = uv_1;
    let _e117 = offY;
    uvY = clamp((_e116 + _e117), vec2(0f), vec2(1f));
    let _e125 = uvP;
    let _e126 = glt_getFromColor(_e125);
    let _e127 = uvP;
    let _e128 = glt_getToColor(_e127);
    let _e129 = swapP;
    cP = mix(_e126, _e128, vec4(_e129));
    let _e133 = uvT;
    let _e134 = glt_getFromColor(_e133);
    let _e135 = uvT;
    let _e136 = glt_getToColor(_e135);
    let _e137 = swapT;
    cT = mix(_e134, _e136, vec4(_e137));
    let _e141 = uvY;
    let _e142 = glt_getFromColor(_e141);
    let _e143 = uvY;
    let _e144 = glt_getToColor(_e143);
    let _e145 = swapY;
    cY = mix(_e142, _e144, vec4(_e145));
    let _e149 = uvP;
    let _e153 = glt_hash21_(floor((_e149 * 320f)));
    gP = _e153;
    let _e155 = uvT;
    let _e162 = glt_hash21_(floor(((_e155 * 320f) + vec2(19.7f))));
    gT = _e162;
    let _e164 = uvY;
    let _e171 = glt_hash21_(floor(((_e164 * 320f) + vec2(53.3f))));
    gY = _e171;
    let _e174 = cP;
    let _e177 = gP;
    dP = clamp(((1f - _e174.y) + ((_e177 - 0.5f) * glt_grain)), 0f, 1f);
    let _e187 = cT;
    let _e190 = gT;
    dT = clamp(((1f - _e187.x) + ((_e190 - 0.5f) * glt_grain)), 0f, 1f);
    let _e200 = cY;
    let _e203 = gY;
    dY = clamp(((1f - _e200.z) + ((_e203 - 0.5f) * glt_grain)), 0f, 1f);
    let _e219 = printRgb;
    let _e226 = dP;
    printRgb = (_e219 * mix(vec3(1f), vec3<f32>(1f, 0.16f, 0.56f), vec3((_e226 * 0.92f))));
    let _e232 = printRgb;
    let _e239 = dT;
    printRgb = (_e232 * mix(vec3(1f), vec3<f32>(0f, 0.72f, 0.68f), vec3((_e239 * 0.92f))));
    let _e245 = printRgb;
    let _e252 = dY;
    printRgb = (_e245 * mix(vec3(1f), vec3<f32>(1f, 0.88f, 0.08f), vec3((_e252 * 0.88f))));
    let _e258 = baseCol;
    let _e260 = printRgb;
    let _e261 = env;
    finalRgb = mix(_e258.xyz, _e260, vec3(_e261));
    let _e265 = baseCol;
    let _e267 = cP;
    let _e269 = cT;
    let _e272 = cY;
    let _e277 = env;
    finalAlpha = mix(_e265.w, (((_e267.w + _e269.w) + _e272.w) / 3f), _e277);
    let _e280 = finalRgb;
    let _e281 = finalAlpha;
    return vec4<f32>(_e280.x, _e280.y, _e280.z, _e281);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
