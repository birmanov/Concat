// SPDX-License-Identifier: MIT
// WaveTessellate from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_tiles: f32 = 6f;

const glt_waveAmp: f32 = 0.16f;

const glt_PI: f32 = 3.1415927f;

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
    var count: f32 = 6f;
    var gridScale: vec2<f32>;
    var env: f32;
    var amp: f32;
    var g: vec2<f32>;
    var wy: f32;
    var wx: f32;
    var cell: vec2<f32>;
    var local: vec2<f32>;
    var parity: f32;
    var normX: f32;
    var normY: f32;
    var delay: f32;
    var tileP: f32;
    var flipAngle: f32;
    var flipScale: f32;
    var showTo: f32;
    var tileEnv: f32;
    var lx: f32;
    var slide: f32;
    var wxSample: f32;
    var wySample: f32;
    var gxSample: f32;
    var gySample: f32;
    var sampleUv: vec2<f32>;
    var local_1: vec4<f32>;
    var col: vec4<f32>;
    var seam: f32;
    var bevelDark: f32;
    var tiltShade: f32;

    uv_1 = uv;
    let _e16 = count;
    let _e17 = glt_ratio;
    let _e19 = count;
    gridScale = vec2<f32>((_e16 * _e17), _e19);
    let _e23 = glt_progress;
    let _e26 = glt_progress;
    env = ((4f * _e23) * (1f - _e26));
    let _e30 = env;
    amp = (glt_waveAmp * _e30);
    let _e33 = uv_1;
    let _e34 = gridScale;
    g = (_e33 * _e34);
    let _e37 = g;
    let _e39 = amp;
    let _e40 = g;
    wy = (_e37.y + (_e39 * sin((_e40.x * glt_TWO_PI))));
    let _e47 = g;
    let _e49 = amp;
    let _e50 = wy;
    wx = (_e47.x + (_e49 * sin((_e50 * glt_TWO_PI))));
    let _e56 = wx;
    let _e57 = wy;
    cell = floor(vec2<f32>(_e56, _e57));
    let _e61 = wx;
    let _e62 = wy;
    local = fract(vec2<f32>(_e61, _e62));
    let _e66 = cell;
    let _e68 = cell;
    let _e70 = (_e66.x + _e68.y);
    parity = (_e70 - (floor((_e70 / 2f)) * 2f));
    let _e77 = cell;
    let _e79 = gridScale;
    normX = clamp((_e77.x / max(_e79.x, 1f)), 0f, 1f);
    let _e88 = cell;
    let _e90 = gridScale;
    normY = clamp((_e88.y / max(_e90.y, 1f)), 0f, 1f);
    let _e99 = normX;
    let _e102 = normY;
    let _e106 = parity;
    delay = clamp((((_e99 * 0.28f) + (_e102 * 0.2f)) + (_e106 * 0.14f)), 0f, 0.62f);
    let _e114 = delay;
    let _e115 = delay;
    let _e118 = glt_progress;
    tileP = smoothstep(_e114, (_e115 + 0.38f), _e118);
    let _e121 = tileP;
    flipAngle = (_e121 * glt_PI);
    let _e124 = flipAngle;
    flipScale = abs(cos(_e124));
    let _e129 = tileP;
    showTo = step(0.5f, _e129);
    let _e133 = tileP;
    let _e136 = tileP;
    tileEnv = ((4f * _e133) * (1f - _e136));
    let _e140 = local;
    let _e144 = flipScale;
    lx = (((_e140.x - 0.5f) / max(_e144, 0.001f)) + 0.5f);
    let _e151 = lx;
    let _e154 = lx;
    if ((_e151 < 0f) || (_e154 > 1f)) {
        {
            return vec4(0f);
        }
    }
    let _e160 = tileP;
    let _e163 = parity;
    slide = ((sin((_e160 * glt_PI)) * ((_e163 * 2f) - 1f)) * 0.1f);
    let _e172 = cell;
    let _e174 = lx;
    wxSample = (_e172.x + _e174);
    let _e177 = cell;
    let _e179 = local;
    let _e181 = slide;
    wySample = (_e177.y + clamp((_e179.y + _e181), 0f, 1f));
    let _e188 = wxSample;
    let _e189 = amp;
    let _e190 = wySample;
    gxSample = (_e188 - (_e189 * sin((_e190 * glt_TWO_PI))));
    let _e196 = wySample;
    let _e197 = amp;
    let _e198 = gxSample;
    gySample = (_e196 - (_e197 * sin((_e198 * glt_TWO_PI))));
    let _e204 = gxSample;
    let _e205 = gySample;
    let _e207 = gridScale;
    sampleUv = (vec2<f32>(_e204, _e205) / _e207);
    let _e210 = sampleUv;
    let _e214 = sampleUv;
    let _e219 = sampleUv;
    let _e224 = sampleUv;
    if ((((_e210.x < 0f) || (_e214.x > 1f)) || (_e219.y < 0f)) || (_e224.y > 1f)) {
        {
            return vec4(0f);
        }
    }
    let _e231 = showTo;
    if (_e231 < 0.5f) {
        let _e234 = sampleUv;
        let _e235 = glt_getFromColor(_e234);
        local_1 = _e235;
    } else {
        let _e236 = sampleUv;
        let _e237 = glt_getToColor(_e236);
        local_1 = _e237;
    }
    let _e239 = local_1;
    col = _e239;
    let _e241 = lx;
    let _e243 = lx;
    let _e246 = local;
    let _e249 = local;
    seam = min(min(_e241, (1f - _e243)), min(_e246.y, (1f - _e249.y)));
    let _e258 = seam;
    let _e263 = tileEnv;
    bevelDark = (((1f - smoothstep(0f, 0.06f, _e258)) * 0.28f) * _e263);
    let _e269 = flipScale;
    let _e272 = tileEnv;
    tiltShade = mix(1f, (0.68f + (0.32f * _e269)), _e272);
    let _e275 = col;
    let _e277 = col;
    let _e279 = tiltShade;
    let _e281 = bevelDark;
    let _e284 = (_e277.xyz * (_e279 * (1f - _e281)));
    col.x = _e284.x;
    col.y = _e284.y;
    col.z = _e284.z;
    let _e291 = col;
    return _e291;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
