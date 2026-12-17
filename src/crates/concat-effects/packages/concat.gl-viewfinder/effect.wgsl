// SPDX-License-Identifier: MIT
// Viewfinder from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_prismRadius: f32 = 0.14f;

const glt_prismShift: f32 = 0.042f;

const glt_hudColor: vec4<f32> = vec4<f32>(0.95f, 0.97f, 0.92f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_softSample(uv: vec2<f32>, radius: f32, cutMix: f32) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var radius_1: f32;
    var cutMix_1: f32;
    var acc: vec4<f32>;
    var aspect: vec2<f32>;
    var i: i32 = 0i;
    var a: f32;
    var off: vec2<f32>;
    var suv: vec2<f32>;

    uv_1 = uv;
    radius_1 = radius;
    cutMix_1 = cutMix;
    let _e12 = uv_1;
    let _e13 = glt_getFromColor(_e12);
    let _e14 = uv_1;
    let _e15 = glt_getToColor(_e14);
    let _e16 = cutMix_1;
    acc = mix(_e13, _e15, vec4(_e16));
    let _e21 = glt_ratio;
    aspect = vec2<f32>((1f / _e21), 1f);
    loop {
        let _e28 = i;
        if !((_e28 < 6i)) {
            break;
        }
        {
            let _e35 = i;
            a = (f32(_e35) * 1.0471976f);
            let _e40 = a;
            let _e42 = a;
            let _e45 = radius_1;
            let _e47 = aspect;
            off = ((vec2<f32>(cos(_e40), sin(_e42)) * _e45) * _e47);
            let _e50 = uv_1;
            let _e51 = off;
            suv = clamp((_e50 + _e51), vec2(0f), vec2(1f));
            let _e59 = acc;
            let _e60 = suv;
            let _e61 = glt_getFromColor(_e60);
            let _e62 = suv;
            let _e63 = glt_getToColor(_e62);
            let _e64 = cutMix_1;
            acc = (_e59 + mix(_e61, _e63, vec4(_e64)));
        }
        continuing {
            let _e32 = i;
            i = (_e32 + 1i);
        }
    }
    let _e68 = acc;
    return (_e68 / vec4(7f));
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var hudEnv: f32;
    var misalign: f32;
    var focusLock: f32;
    var centered: vec2<f32>;
    var r: f32;
    var collarOuter: f32 = 0.1988f;
    var inPrism: f32;
    var inCollar: f32;
    var local: f32;
    var halfSign: f32;
    var prismOffset: vec2<f32>;
    var sampleUV: vec2<f32>;
    var cutMix_2: f32;
    var outerBlur: f32;
    var base: vec4<f32>;
    var microCell: vec2<f32>;
    var microDiamond: f32;
    var microShimmer: f32;
    var col: vec3<f32>;
    var vig: f32;
    var thirdsX: f32;
    var thirdsY: f32;
    var gridMask: f32;
    var corner: vec2<f32>;
    var bracketBox: f32;
    var bracketArmH: f32;
    var bracketArmV: f32;
    var cornerBrackets: f32;
    var innerRing: f32;
    var outerRing: f32;
    var splitLine: f32;
    var hudMask: f32;
    var lockDot: f32;

    uv_3 = uv_2;
    let _e10 = glt_progress;
    let _e14 = glt_progress;
    hudEnv = (smoothstep(0f, 0.14f, _e10) * smoothstep(1f, 0.86f, _e14));
    let _e20 = glt_progress;
    let _e25 = glt_progress;
    misalign = (smoothstep(0f, 0.38f, _e20) * (1f - smoothstep(0.56f, 0.74f, _e25)));
    let _e32 = glt_progress;
    let _e36 = glt_progress;
    focusLock = (smoothstep(0.68f, 0.76f, _e32) * smoothstep(0.95f, 0.82f, _e36));
    let _e40 = uv_3;
    let _e44 = glt_ratio;
    centered = ((_e40 - vec2(0.5f)) * vec2<f32>(_e44, 1f));
    let _e49 = centered;
    r = length(_e49);
    let _e62 = r;
    inPrism = smoothstep(0.143f, 0.137f, _e62);
    let _e65 = collarOuter;
    let _e68 = collarOuter;
    let _e71 = r;
    let _e74 = inPrism;
    inCollar = (smoothstep((_e65 + 0.003f), (_e68 - 0.003f), _e71) * (1f - _e74));
    let _e78 = uv_3;
    if (_e78.y >= 0.5f) {
        local = 1f;
    } else {
        local = -1f;
    }
    let _e86 = local;
    halfSign = _e86;
    let _e88 = halfSign;
    let _e90 = misalign;
    let _e92 = inPrism;
    prismOffset = vec2<f32>((((_e88 * glt_prismShift) * _e90) * _e92), 0f);
    let _e97 = uv_3;
    let _e98 = prismOffset;
    sampleUV = clamp((_e97 + _e98), vec2(0f), vec2(1f));
    let _e108 = glt_progress;
    cutMix_2 = smoothstep(0.42f, 0.54f, _e108);
    let _e112 = misalign;
    let _e115 = inPrism;
    outerBlur = ((0.014f * _e112) * (1f - (_e115 * 0.7f)));
    let _e121 = sampleUV;
    let _e122 = outerBlur;
    let _e123 = cutMix_2;
    let _e124 = glt_softSample(_e121, _e122, _e123);
    base = _e124;
    let _e126 = centered;
    microCell = (fract((_e126 * 85f)) - vec2(0.5f));
    let _e136 = microCell;
    let _e139 = microCell;
    microDiamond = smoothstep(0.32f, 0.18f, (abs(_e136.x) + abs(_e139.y)));
    let _e145 = inCollar;
    let _e146 = misalign;
    let _e148 = microDiamond;
    microShimmer = (((_e145 * _e146) * (_e148 - 0.5f)) * 0.22f);
    let _e155 = base;
    let _e158 = microShimmer;
    col = (_e155.xyz * (1f + _e158));
    let _e164 = uv_3;
    let _e168 = uv_3;
    let _e176 = hudEnv;
    vig = (1f - (((0.26f * dot((_e164 - vec2(0.5f)), (_e168 - vec2(0.5f)))) * 2.2f) * _e176));
    let _e180 = col;
    let _e181 = vig;
    col = (_e180 * _e181);
    let _e185 = uv_3;
    let _e190 = uv_3;
    thirdsX = smoothstep(0.0022f, 0.0005f, min(abs((_e185.x - 0.3333f)), abs((_e190.x - 0.6667f))));
    let _e200 = uv_3;
    let _e205 = uv_3;
    thirdsY = smoothstep(0.0022f, 0.0005f, min(abs((_e200.y - 0.3333f)), abs((_e205.y - 0.6667f))));
    let _e213 = thirdsX;
    let _e214 = thirdsY;
    gridMask = (max(_e213, _e214) * 0.22f);
    let _e219 = uv_3;
    corner = abs((_e219 - vec2(0.5f)));
    let _e226 = corner;
    let _e228 = corner;
    let _e232 = corner;
    let _e234 = corner;
    bracketBox = (step(0.32f, max(_e226.x, _e228.y)) * step(max(_e232.x, _e234.y), 0.43f));
    let _e243 = corner;
    let _e250 = corner;
    let _e254 = corner;
    bracketArmH = ((smoothstep(0.0035f, 0.001f, abs((_e243.y - 0.42f))) * step(0.34f, _e250.x)) * step(_e254.x, 0.42f));
    let _e262 = corner;
    let _e269 = corner;
    let _e273 = corner;
    bracketArmV = ((smoothstep(0.0035f, 0.001f, abs((_e262.x - 0.42f))) * step(0.34f, _e269.y)) * step(_e273.y, 0.42f));
    let _e279 = bracketArmH;
    let _e280 = bracketArmV;
    let _e282 = bracketBox;
    cornerBrackets = ((max(_e279, _e280) * _e282) * 0.85f);
    let _e289 = r;
    innerRing = (smoothstep(0.0032f, 0.001f, abs((_e289 - glt_prismRadius))) * 0.85f);
    let _e298 = r;
    let _e299 = collarOuter;
    outerRing = (smoothstep(0.0028f, 0.0008f, abs((_e298 - _e299))) * 0.55f);
    let _e308 = centered;
    let _e312 = inPrism;
    splitLine = ((smoothstep(0.0022f, 0.0006f, abs(_e308.y)) * _e312) * 0.65f);
    let _e317 = gridMask;
    let _e318 = cornerBrackets;
    let _e320 = innerRing;
    let _e321 = outerRing;
    let _e323 = splitLine;
    hudMask = clamp(max(max(_e317, _e318), max(max(_e320, _e321), _e323)), 0f, 1f);
    let _e330 = col;
    let _e337 = hudMask;
    let _e338 = hudEnv;
    let _e340 = base;
    col = mix(_e330, vec3<f32>(0.95f, 0.97f, 0.92f), vec3(((_e337 * _e338) * _e340.w)));
    let _e347 = uv_3;
    let _e352 = glt_ratio;
    lockDot = smoothstep(0.014f, 0.009f, length(((_e347 - vec2<f32>(0.86f, 0.12f)) * vec2<f32>(_e352, 1f))));
    let _e359 = col;
    let _e364 = lockDot;
    let _e365 = focusLock;
    let _e367 = base;
    col = mix(_e359, vec3<f32>(0.25f, 0.95f, 0.45f), vec3(((_e364 * _e365) * _e367.w)));
    let _e372 = col;
    let _e373 = base;
    return vec4<f32>(_e372.x, _e372.y, _e372.z, _e373.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
