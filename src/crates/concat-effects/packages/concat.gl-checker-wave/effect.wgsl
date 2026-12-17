// SPDX-License-Identifier: MIT
// CheckerWave from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_squares: f32 = 8f;

const glt_waveAmplitude: f32 = 0.12f;

const glt_PI: f32 = 3.1415927f;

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
    var p1_: f32;
    var p2_: f32;
    var wave: f32;
    var dwdx: f32;
    var dwdy: f32;
    var waveUV: vec2<f32>;
    var grid: vec2<f32>;
    var cell: vec2<f32>;
    var f: vec2<f32>;
    var isLight: f32;
    var cheb: f32;
    var field: f32;
    var aa: f32 = 0.022f;
    var thresh: f32;
    var mask: f32;
    var fromCol: vec4<f32>;
    var toCol: vec4<f32>;
    var result: vec4<f32>;
    var normal: vec3<f32>;
    var lightDir: vec3<f32> = vec3<f32>(-0.43863317f, 0.58484423f, 0.6823183f);
    var diffuse: f32;
    var neutralDiffuse: f32;
    var shade: f32;

    uv_1 = uv;
    let _e8 = glt_progress;
    env = sin((_e8 * glt_PI));
    let _e12 = uv_1;
    let _e16 = uv_1;
    let _e21 = glt_progress;
    p1_ = (((_e12.x * 7f) + (_e16.y * 3.2f)) - (_e21 * 7.5f));
    let _e26 = uv_1;
    let _e30 = uv_1;
    let _e35 = glt_progress;
    p2_ = (((_e26.y * 6f) - (_e30.x * 2.4f)) + (_e35 * 4.8f));
    let _e40 = p1_;
    let _e44 = p2_;
    let _e50 = env;
    wave = ((((sin(_e40) * 0.65f) + (sin(_e44) * 0.35f)) * glt_waveAmplitude) * _e50);
    let _e53 = p1_;
    let _e59 = p2_;
    let _e67 = env;
    dwdx = (((((cos(_e53) * 7f) * 0.65f) - ((cos(_e59) * 2.4f) * 0.35f)) * glt_waveAmplitude) * _e67);
    let _e70 = p1_;
    let _e76 = p2_;
    let _e84 = env;
    dwdy = (((((cos(_e70) * 3.2f) * 0.65f) + ((cos(_e76) * 6f) * 0.35f)) * glt_waveAmplitude) * _e84);
    let _e87 = uv_1;
    let _e88 = dwdx;
    let _e89 = dwdy;
    waveUV = clamp((_e87 + (vec2<f32>(_e88, _e89) * 0.022f)), vec2(0f), vec2(1f));
    let _e100 = waveUV;
    let _e102 = glt_ratio;
    let _e104 = waveUV;
    grid = (vec2<f32>((_e100.x * _e102), _e104.y) * glt_squares);
    let _e109 = grid;
    cell = floor(_e109);
    let _e112 = grid;
    f = (fract(_e112) - vec2(0.5f));
    let _e118 = cell;
    let _e120 = cell;
    let _e122 = (_e118.x + _e120.y);
    isLight = (_e122 - (floor((_e122 / 2f)) * 2f));
    let _e129 = f;
    let _e132 = f;
    cheb = max(abs(_e129.x), abs(_e132.y));
    let _e138 = cheb;
    let _e140 = cheb;
    let _e141 = isLight;
    field = mix((1f - _e138), _e140, _e141);
    let _e149 = glt_progress;
    let _e151 = wave;
    thresh = (mix(-0.04f, 1.04f, _e149) + (_e151 * 1.4f));
    let _e156 = thresh;
    let _e157 = aa;
    let _e159 = thresh;
    let _e160 = aa;
    let _e162 = field;
    mask = smoothstep((_e156 + _e157), (_e159 - _e160), _e162);
    let _e165 = waveUV;
    let _e166 = glt_getFromColor(_e165);
    fromCol = _e166;
    let _e168 = waveUV;
    let _e169 = glt_getToColor(_e168);
    toCol = _e169;
    let _e171 = fromCol;
    let _e172 = toCol;
    let _e173 = mask;
    result = mix(_e171, _e172, vec4(_e173));
    let _e177 = dwdx;
    let _e181 = dwdy;
    normal = normalize(vec3<f32>((-(_e177) * 0.8f), (-(_e181) * 0.8f), 1f));
    let _e200 = normal;
    let _e201 = lightDir;
    diffuse = dot(_e200, _e201);
    let _e204 = lightDir;
    neutralDiffuse = _e204.z;
    let _e208 = diffuse;
    let _e209 = neutralDiffuse;
    let _e213 = env;
    shade = (1f + (((_e208 - _e209) * 0.55f) * _e213));
    let _e217 = result;
    let _e219 = result;
    let _e221 = shade;
    let _e222 = (_e219.xyz * _e221);
    result.x = _e222.x;
    result.y = _e222.y;
    result.z = _e222.z;
    let _e229 = result;
    return _e229;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
