// SPDX-License-Identifier: MIT
// PenroseWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_scale: f32 = 6f;

const glt_bevel: f32 = 0.35f;

const glt_TWO_PI: f32 = 6.2831855f;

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
    var p_4: vec2<f32>;
    var maxR: f32;
    var qp: vec2<f32>;
    var minEdge: f32 = 1f;
    var tileCenter: vec2<f32> = vec2(0f);
    var hashAcc: f32 = 0f;
    var k: i32 = 0i;
    var fk: f32;
    var ang: f32;
    var axis: vec2<f32>;
    var gamma: f32;
    var proj: f32;
    var idx: f32;
    var frac: f32;
    var edgeDist: f32;
    var tileHash: f32;
    var tileRad: f32;
    var delay: f32;
    var tileP: f32;
    var openThresh: f32;
    var aa: f32 = 0.025f;
    var openMask: f32;
    var tileEnv: f32;
    var globalEnv: f32;
    var centerUv: vec2<f32>;
    var toUv: vec2<f32>;
    var fromUv: vec2<f32>;
    var fromCol: vec4<f32>;
    var toCol: vec4<f32>;
    var baseCol: vec4<f32>;
    var seamLine: f32;
    var openBorder: f32;
    var bevelShade: f32;
    var highlight: vec3<f32>;
    var shadedRgb: vec3<f32>;

    uv_1 = uv;
    let _e8 = uv_1;
    let _e12 = glt_ratio;
    p_4 = ((_e8 - vec2(0.5f)) * vec2<f32>(_e12, 1f));
    let _e18 = glt_ratio;
    maxR = length(vec2<f32>((0.5f * _e18), 0.5f));
    let _e24 = p_4;
    qp = (_e24 * glt_scale);
    loop {
        let _e36 = k;
        if !((_e36 < 5i)) {
            break;
        }
        {
            let _e43 = k;
            fk = f32(_e43);
            let _e46 = fk;
            ang = ((_e46 * 1.2566371f) + 0.31415927f);
            let _e54 = ang;
            let _e56 = ang;
            axis = vec2<f32>(cos(_e54), sin(_e56));
            gamma = 0.2f;
            let _e62 = qp;
            let _e63 = axis;
            let _e65 = gamma;
            proj = (dot(_e62, _e63) + _e65);
            let _e68 = proj;
            idx = floor(_e68);
            let _e71 = proj;
            frac = fract(_e71);
            let _e74 = frac;
            let _e76 = frac;
            edgeDist = min(_e74, (1f - _e76));
            let _e80 = minEdge;
            let _e81 = edgeDist;
            minEdge = min(_e80, _e81);
            let _e83 = tileCenter;
            let _e84 = idx;
            let _e87 = gamma;
            let _e89 = axis;
            tileCenter = (_e83 + ((((_e84 + 0.5f) - _e87) * _e89) * 0.4f));
            let _e94 = hashAcc;
            let _e95 = idx;
            let _e97 = fk;
            hashAcc = (_e94 + (_e95 * (7.13f + (_e97 * 5.71f))));
        }
        continuing {
            let _e40 = k;
            k = (_e40 + 1i);
        }
    }
    let _e103 = hashAcc;
    tileHash = fract((sin((_e103 * 12.9898f)) * 43758.547f));
    let _e111 = tileCenter;
    let _e118 = maxR;
    tileRad = clamp((length((_e111 / vec2(6f))) / _e118), 0f, 1f);
    let _e124 = tileRad;
    let _e127 = tileHash;
    delay = clamp(((_e124 * 0.52f) + (_e127 * 0.14f)), 0f, 0.66f);
    let _e135 = delay;
    let _e136 = delay;
    let _e139 = glt_progress;
    tileP = smoothstep(_e135, (_e136 + 0.34f), _e139);
    let _e143 = tileP;
    openThresh = (0.54f - (_e143 * 0.58f));
    let _e150 = openThresh;
    let _e151 = aa;
    let _e153 = openThresh;
    let _e154 = aa;
    let _e156 = minEdge;
    openMask = smoothstep((_e150 - _e151), (_e153 + _e154), _e156);
    let _e160 = tileP;
    let _e163 = tileP;
    tileEnv = ((4f * _e160) * (1f - _e163));
    let _e168 = glt_progress;
    let _e171 = glt_progress;
    globalEnv = ((4f * _e168) * (1f - _e171));
    let _e175 = tileCenter;
    let _e179 = glt_ratio;
    centerUv = ((_e175 / (6f * vec2<f32>(_e179, 1f))) + vec2(0.5f));
    let _e188 = uv_1;
    let _e189 = centerUv;
    let _e191 = tileP;
    let _e195 = tileEnv;
    toUv = clamp(mix(_e188, _e189, vec2((((1f - _e191) * 0.12f) * _e195))), vec2(0f), vec2(1f));
    let _e205 = uv_1;
    let _e206 = centerUv;
    let _e207 = tileP;
    let _e210 = tileEnv;
    fromUv = clamp(mix(_e205, _e206, vec2(((_e207 * 0.12f) * _e210))), vec2(0f), vec2(1f));
    let _e220 = fromUv;
    let _e221 = glt_getFromColor(_e220);
    fromCol = _e221;
    let _e223 = toUv;
    let _e224 = glt_getToColor(_e223);
    toCol = _e224;
    let _e226 = fromCol;
    let _e227 = toCol;
    let _e228 = openMask;
    baseCol = mix(_e226, _e227, vec4(_e228));
    let _e235 = minEdge;
    seamLine = (1f - smoothstep(0f, 0.065f, _e235));
    let _e242 = minEdge;
    let _e243 = openThresh;
    openBorder = (1f - smoothstep(0f, 0.045f, abs((_e242 - _e243))));
    let _e249 = seamLine;
    let _e252 = globalEnv;
    let _e254 = openBorder;
    let _e257 = tileEnv;
    bevelShade = ((((_e249 * 0.38f) * _e252) + ((_e254 * 0.65f) * _e257)) * glt_bevel);
    let _e266 = openBorder;
    let _e268 = tileEnv;
    highlight = ((((vec3<f32>(0.92f, 0.96f, 1f) * _e266) * _e268) * glt_bevel) * 0.55f);
    let _e274 = baseCol;
    let _e277 = seamLine;
    let _e280 = globalEnv;
    let _e285 = highlight;
    let _e289 = bevelShade;
    shadedRgb = (((_e274.xyz * (1f - (((_e277 * 0.32f) * _e280) * glt_bevel))) + _e285) + (vec3(0.12f) * _e289));
    let _e293 = baseCol;
    let _e295 = shadedRgb;
    let _e296 = baseCol;
    let _e299 = mix(_e293.xyz, _e295, vec3(_e296.w));
    let _e300 = baseCol;
    return vec4<f32>(_e299.x, _e299.y, _e299.z, _e300.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
