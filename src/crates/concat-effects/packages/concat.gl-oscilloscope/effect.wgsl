// SPDX-License-Identifier: MIT
// Oscilloscope from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_traces: f32 = 28f;

const glt_amplitude: f32 = 0.75f;

const glt_traceColor: vec4<f32> = vec4<f32>(0.15f, 1f, 0.45f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var env: f32;
    var morph: f32;
    var fromBase: vec4<f32>;
    var toBase: vec4<f32>;
    var baseCol: vec4<f32>;
    var yScaled: f32;
    var centerRow: f32;
    var traceEnergy: f32 = 0f;
    var k: i32 = -1i;
    var rIdx: f32;
    var sampleY: f32;
    var cFrom: vec4<f32>;
    var cTo: vec4<f32>;
    var cMix: vec4<f32>;
    var luma: f32;
    var carrier: f32;
    var waveY: f32;
    var dy: f32;
    var core: f32;
    var halo: f32;
    var gUv: vec2<f32>;
    var graticule: f32;
    var scopeBg: vec3<f32>;
    var clampedE: f32;
    var hotCore: vec3<f32>;
    var scopeRgb: vec3<f32>;
    var finalRgb: vec3<f32>;

    uv_1 = uv;
    let _e10 = glt_progress;
    let _e14 = glt_progress;
    env = (smoothstep(0f, 0.3f, _e10) * smoothstep(1f, 0.7f, _e14));
    let _e20 = glt_progress;
    morph = smoothstep(0.2f, 0.8f, _e20);
    let _e23 = uv_1;
    let _e24 = glt_getFromColor(_e23);
    fromBase = _e24;
    let _e26 = uv_1;
    let _e27 = glt_getToColor(_e26);
    toBase = _e27;
    let _e29 = fromBase;
    let _e30 = toBase;
    let _e31 = morph;
    baseCol = mix(_e29, _e30, vec4(_e31));
    let _e35 = uv_1;
    yScaled = (_e35.y * glt_traces);
    let _e39 = yScaled;
    centerRow = floor(_e39);
    loop {
        let _e47 = k;
        if !((_e47 <= 1i)) {
            break;
        }
        {
            let _e54 = centerRow;
            let _e55 = k;
            rIdx = (_e54 + f32(_e55));
            let _e59 = rIdx;
            sampleY = clamp(((_e59 + 0.5f) / glt_traces), 0f, 1f);
            let _e67 = uv_1;
            let _e69 = sampleY;
            let _e71 = glt_getFromColor(vec2<f32>(_e67.x, _e69));
            cFrom = _e71;
            let _e73 = uv_1;
            let _e75 = sampleY;
            let _e77 = glt_getToColor(vec2<f32>(_e73.x, _e75));
            cTo = _e77;
            let _e79 = cFrom;
            let _e80 = cTo;
            let _e81 = morph;
            cMix = mix(_e79, _e80, vec4(_e81));
            let _e85 = cMix;
            luma = dot(_e85.xyz, vec3<f32>(0.299f, 0.587f, 0.114f));
            let _e93 = uv_1;
            let _e97 = rIdx;
            let _e101 = glt_progress;
            let _e108 = luma;
            carrier = ((sin((((_e93.x * 44f) + (_e97 * 2.1f)) + (_e101 * 16f))) * 0.08f) * _e108);
            let _e111 = rIdx;
            let _e114 = luma;
            let _e119 = carrier;
            waveY = (((_e111 + 0.5f) + ((_e114 - 0.5f) * glt_amplitude)) + _e119);
            let _e122 = yScaled;
            let _e123 = waveY;
            dy = abs((_e122 - _e123));
            let _e127 = dy;
            let _e134 = luma;
            core = (exp((-(_e127) * 14f)) * (0.35f + (0.85f * _e134)));
            let _e139 = dy;
            let _e146 = luma;
            halo = ((exp((-(_e139) * 3.8f)) * 0.28f) * _e146);
            let _e149 = traceEnergy;
            let _e150 = core;
            let _e151 = halo;
            let _e153 = cMix;
            traceEnergy = (_e149 + ((_e150 + _e151) * _e153.w));
        }
        continuing {
            let _e51 = k;
            k = (_e51 + 1i);
        }
    }
    let _e157 = uv_1;
    gUv = fract((_e157 * vec2<f32>(10f, 8f)));
    let _e166 = gUv;
    let _e169 = gUv;
    let _e176 = gUv;
    let _e179 = gUv;
    graticule = (smoothstep(0.03f, 0f, min(_e166.x, (1f - _e169.x))) + smoothstep(0.03f, 0f, min(_e176.y, (1f - _e179.y))));
    let _e196 = graticule;
    scopeBg = (vec3<f32>(0.01f, 0.035f, 0.02f) + ((vec3<f32>(0.15f, 1f, 0.45f) * _e196) * 0.07f));
    let _e202 = traceEnergy;
    clampedE = clamp(_e202, 0f, 1.4f);
    let _e211 = clampedE;
    let _e212 = clampedE;
    let _e214 = clampedE;
    hotCore = ((vec3<f32>(0.75f, 1f, 0.85f) * ((_e211 * _e212) * _e214)) * 0.42f);
    let _e220 = scopeBg;
    let _e227 = traceEnergy;
    let _e230 = hotCore;
    scopeRgb = ((_e220 + (vec3<f32>(0.15f, 1f, 0.45f) * _e227)) + _e230);
    let _e233 = baseCol;
    let _e235 = scopeRgb;
    let _e236 = env;
    finalRgb = mix(_e233.xyz, _e235, vec3(_e236));
    let _e240 = finalRgb;
    let _e241 = baseCol;
    return vec4<f32>(_e240.x, _e240.y, _e240.z, _e241.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
