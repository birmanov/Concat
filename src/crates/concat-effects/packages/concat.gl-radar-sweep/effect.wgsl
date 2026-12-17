// SPDX-License-Identifier: MIT
// RadarSweep from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_phosphorColor: vec4<f32> = vec4<f32>(0.12f, 0.95f, 0.42f, 1f);

const glt_rings: f32 = 4f;

const glt_trailLength: f32 = 0.35f;

const glt_TWO_PI: f32 = 6.2831855f;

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
    let _e9 = p_5;
    p_5 = fract((_e9 * vec2<f32>(123.34f, 456.21f)));
    let _e15 = p_5;
    let _e16 = p_5;
    let _e17 = p_5;
    p_5 = (_e15 + vec2(dot(_e16, (_e17 + vec2(45.32f)))));
    let _e24 = p_5;
    let _e26 = p_5;
    return fract((_e24.x * _e26.y));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var env: f32;
    var p_6: vec2<f32>;
    var r: f32;
    var local: vec2<f32>;
    var dir: vec2<f32>;
    var normAngle: f32;
    var sweep: f32;
    var angleDist: f32;
    var revealed: f32;
    var trail: f32;
    var beamArm: f32;
    var maxR: f32;
    var ringPhase: f32;
    var ringLine: f32;
    var crossLine: f32;
    var reticle: f32;
    var polarCell: vec2<f32>;
    var polarLocal: vec2<f32>;
    var rnd: f32;
    var blipPos: vec2<f32>;
    var blipDot: f32;
    var blipGlow: f32;
    var fromCol: vec4<f32>;
    var toCol: vec4<f32>;
    var base: vec4<f32>;
    var toLuma: f32;
    var phosphorImage: vec3<f32>;
    var rgb: vec3<f32>;
    var overlay: vec3<f32>;

    uv_1 = uv;
    let _e11 = glt_progress;
    let _e15 = glt_progress;
    env = (smoothstep(0f, 0.12f, _e11) * smoothstep(1f, 0.88f, _e15));
    let _e19 = uv_1;
    let _e23 = glt_ratio;
    p_6 = ((_e19 - vec2(0.5f)) * vec2<f32>(_e23, 1f));
    let _e28 = p_6;
    r = length(_e28);
    let _e31 = r;
    if (_e31 > 0.0001f) {
        let _e34 = p_6;
        local = _e34;
    } else {
        local = vec2<f32>(0f, 1f);
    }
    let _e39 = local;
    dir = _e39;
    let _e41 = dir;
    let _e43 = dir;
    let _e48 = ((atan2(_e41.x, _e43.y) / glt_TWO_PI) + 1f);
    normAngle = (_e48 - (floor((_e48 / 1f)) * 1f));
    let _e58 = glt_progress;
    sweep = mix(-0.04f, 1.04f, _e58);
    let _e61 = sweep;
    let _e62 = normAngle;
    angleDist = (_e61 - _e62);
    let _e68 = angleDist;
    revealed = smoothstep(-0.015f, 0.015f, _e68);
    let _e71 = angleDist;
    let _e83 = angleDist;
    trail = (exp((-(max(_e71, 0f)) / 0.122499995f)) * smoothstep(-0.008f, 0.004f, _e83));
    let _e87 = angleDist;
    beamArm = exp((-(abs(_e87)) * 140f));
    let _e95 = glt_ratio;
    maxR = length(vec2<f32>((0.5f * _e95), 0.5f));
    let _e101 = r;
    let _e102 = maxR;
    ringPhase = fract((_e101 / (_e102 / glt_rings)));
    let _e109 = ringPhase;
    let _e111 = ringPhase;
    ringLine = smoothstep(0.032f, 0f, min(_e109, (1f - _e111)));
    let _e118 = p_6;
    let _e124 = p_6;
    crossLine = (smoothstep(0.0045f, 0f, abs(_e118.x)) + smoothstep(0.0045f, 0f, abs(_e124.y)));
    let _e130 = ringLine;
    let _e133 = crossLine;
    reticle = clamp(((_e130 * 0.55f) + (_e133 * 0.35f)), 0f, 1f);
    let _e141 = r;
    let _e144 = normAngle;
    polarCell = floor(vec2<f32>((_e141 * 7.5f), (_e144 * 18f)));
    let _e150 = r;
    let _e153 = normAngle;
    polarLocal = fract(vec2<f32>((_e150 * 7.5f), (_e153 * 18f)));
    let _e159 = polarCell;
    let _e160 = glt_hash21_(_e159);
    rnd = _e160;
    let _e164 = rnd;
    let _e172 = rnd;
    blipPos = vec2<f32>((0.3f + (0.4f * fract((_e164 * 13.7f)))), (0.3f + (0.4f * fract((_e172 * 29.3f)))));
    let _e182 = polarLocal;
    let _e183 = blipPos;
    let _e188 = rnd;
    blipDot = (smoothstep(0.22f, 0.04f, length((_e182 - _e183))) * step(0.76f, _e188));
    let _e192 = blipDot;
    let _e193 = trail;
    blipGlow = ((_e192 * _e193) * 1.4f);
    let _e198 = uv_1;
    let _e199 = glt_getFromColor(_e198);
    fromCol = _e199;
    let _e201 = uv_1;
    let _e202 = glt_getToColor(_e201);
    toCol = _e202;
    let _e204 = fromCol;
    let _e205 = toCol;
    let _e206 = revealed;
    base = mix(_e204, _e205, vec4(_e206));
    let _e210 = toCol;
    toLuma = dot(_e210.xyz, vec3<f32>(0.299f, 0.587f, 0.114f));
    let _e225 = toLuma;
    phosphorImage = (vec3<f32>(0.12f, 0.95f, 0.42f) * (0.28f + (_e225 * 1.15f)));
    let _e231 = base;
    let _e233 = phosphorImage;
    let _e234 = trail;
    let _e237 = env;
    rgb = mix(_e231.xyz, _e233, vec3(((_e234 * 0.52f) * _e237)));
    let _e248 = trail;
    let _e251 = beamArm;
    let _e255 = reticle;
    let _e259 = blipGlow;
    overlay = (vec3<f32>(0.12f, 0.95f, 0.42f) * ((((_e248 * 0.42f) + (_e251 * 1.1f)) + (_e255 * 0.24f)) + _e259));
    let _e263 = rgb;
    let _e264 = overlay;
    let _e265 = env;
    let _e267 = base;
    rgb = (_e263 + ((_e264 * _e265) * _e267.w));
    let _e271 = rgb;
    let _e272 = base;
    return vec4<f32>(_e271.x, _e271.y, _e271.z, _e272.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
