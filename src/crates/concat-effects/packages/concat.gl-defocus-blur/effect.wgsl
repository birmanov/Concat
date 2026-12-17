// SPDX-License-Identifier: MIT
// DefocusBlur from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Sergey Kosarevsky; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_blurSize: f32 = 0.02f;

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
    var T: f32;
    var half: f32 = 0.5f;
    var local: f32;
    var D: f32;
    var C0_: vec4<f32>;
    var C1_: vec4<f32>;

    uv_1 = uv;
    let _e6 = glt_progress;
    T = _e6;
    let _e10 = T;
    let _e11 = half;
    if (_e10 < _e11) {
        let _e14 = T;
        let _e15 = half;
        local = mix(0f, glt_blurSize, (_e14 / _e15));
    } else {
        let _e19 = T;
        let _e20 = half;
        let _e22 = half;
        local = mix(glt_blurSize, 0f, ((_e19 - _e20) / _e22));
    }
    let _e26 = local;
    D = _e26;
    let _e28 = uv_1;
    let _e29 = glt_getFromColor(_e28);
    C0_ = _e29;
    let _e31 = uv_1;
    let _e32 = glt_getToColor(_e31);
    C1_ = _e32;
    let _e34 = C0_;
    let _e40 = D;
    let _e42 = uv_1;
    let _e44 = glt_getFromColor(((vec2<f32>(-0.326f, -0.406f) * _e40) + _e42));
    C0_ = (_e34 + _e44);
    let _e46 = C1_;
    let _e52 = D;
    let _e54 = uv_1;
    let _e56 = glt_getToColor(((vec2<f32>(-0.326f, -0.406f) * _e52) + _e54));
    C1_ = (_e46 + _e56);
    let _e58 = C0_;
    let _e64 = D;
    let _e66 = uv_1;
    let _e68 = glt_getFromColor(((vec2<f32>(-0.84f, -0.074f) * _e64) + _e66));
    C0_ = (_e58 + _e68);
    let _e70 = C1_;
    let _e76 = D;
    let _e78 = uv_1;
    let _e80 = glt_getToColor(((vec2<f32>(-0.84f, -0.074f) * _e76) + _e78));
    C1_ = (_e70 + _e80);
    let _e82 = C0_;
    let _e87 = D;
    let _e89 = uv_1;
    let _e91 = glt_getFromColor(((vec2<f32>(-0.696f, 0.457f) * _e87) + _e89));
    C0_ = (_e82 + _e91);
    let _e93 = C1_;
    let _e98 = D;
    let _e100 = uv_1;
    let _e102 = glt_getToColor(((vec2<f32>(-0.696f, 0.457f) * _e98) + _e100));
    C1_ = (_e93 + _e102);
    let _e104 = C0_;
    let _e109 = D;
    let _e111 = uv_1;
    let _e113 = glt_getFromColor(((vec2<f32>(-0.203f, 0.621f) * _e109) + _e111));
    C0_ = (_e104 + _e113);
    let _e115 = C1_;
    let _e120 = D;
    let _e122 = uv_1;
    let _e124 = glt_getToColor(((vec2<f32>(-0.203f, 0.621f) * _e120) + _e122));
    C1_ = (_e115 + _e124);
    let _e126 = C0_;
    let _e131 = D;
    let _e133 = uv_1;
    let _e135 = glt_getFromColor(((vec2<f32>(0.962f, -0.195f) * _e131) + _e133));
    C0_ = (_e126 + _e135);
    let _e137 = C1_;
    let _e142 = D;
    let _e144 = uv_1;
    let _e146 = glt_getToColor(((vec2<f32>(0.962f, -0.195f) * _e142) + _e144));
    C1_ = (_e137 + _e146);
    let _e148 = C0_;
    let _e153 = D;
    let _e155 = uv_1;
    let _e157 = glt_getFromColor(((vec2<f32>(0.473f, -0.48f) * _e153) + _e155));
    C0_ = (_e148 + _e157);
    let _e159 = C1_;
    let _e164 = D;
    let _e166 = uv_1;
    let _e168 = glt_getToColor(((vec2<f32>(0.473f, -0.48f) * _e164) + _e166));
    C1_ = (_e159 + _e168);
    let _e170 = C0_;
    let _e174 = D;
    let _e176 = uv_1;
    let _e178 = glt_getFromColor(((vec2<f32>(0.519f, 0.767f) * _e174) + _e176));
    C0_ = (_e170 + _e178);
    let _e180 = C1_;
    let _e184 = D;
    let _e186 = uv_1;
    let _e188 = glt_getToColor(((vec2<f32>(0.519f, 0.767f) * _e184) + _e186));
    C1_ = (_e180 + _e188);
    let _e190 = C0_;
    let _e195 = D;
    let _e197 = uv_1;
    let _e199 = glt_getFromColor(((vec2<f32>(0.185f, -0.893f) * _e195) + _e197));
    C0_ = (_e190 + _e199);
    let _e201 = C1_;
    let _e206 = D;
    let _e208 = uv_1;
    let _e210 = glt_getToColor(((vec2<f32>(0.185f, -0.893f) * _e206) + _e208));
    C1_ = (_e201 + _e210);
    let _e212 = C0_;
    let _e216 = D;
    let _e218 = uv_1;
    let _e220 = glt_getFromColor(((vec2<f32>(0.507f, 0.064f) * _e216) + _e218));
    C0_ = (_e212 + _e220);
    let _e222 = C1_;
    let _e226 = D;
    let _e228 = uv_1;
    let _e230 = glt_getToColor(((vec2<f32>(0.507f, 0.064f) * _e226) + _e228));
    C1_ = (_e222 + _e230);
    let _e232 = C0_;
    let _e236 = D;
    let _e238 = uv_1;
    let _e240 = glt_getFromColor(((vec2<f32>(0.896f, 0.412f) * _e236) + _e238));
    C0_ = (_e232 + _e240);
    let _e242 = C1_;
    let _e246 = D;
    let _e248 = uv_1;
    let _e250 = glt_getToColor(((vec2<f32>(0.896f, 0.412f) * _e246) + _e248));
    C1_ = (_e242 + _e250);
    let _e252 = C0_;
    let _e258 = D;
    let _e260 = uv_1;
    let _e262 = glt_getFromColor(((vec2<f32>(-0.322f, -0.933f) * _e258) + _e260));
    C0_ = (_e252 + _e262);
    let _e264 = C1_;
    let _e270 = D;
    let _e272 = uv_1;
    let _e274 = glt_getToColor(((vec2<f32>(-0.322f, -0.933f) * _e270) + _e272));
    C1_ = (_e264 + _e274);
    let _e276 = C0_;
    let _e282 = D;
    let _e284 = uv_1;
    let _e286 = glt_getFromColor(((vec2<f32>(-0.792f, -0.598f) * _e282) + _e284));
    C0_ = (_e276 + _e286);
    let _e288 = C1_;
    let _e294 = D;
    let _e296 = uv_1;
    let _e298 = glt_getToColor(((vec2<f32>(-0.792f, -0.598f) * _e294) + _e296));
    C1_ = (_e288 + _e298);
    let _e300 = C0_;
    C0_ = (_e300 / vec4(13f));
    let _e304 = C1_;
    C1_ = (_e304 / vec4(13f));
    let _e308 = C0_;
    let _e309 = C1_;
    let _e310 = T;
    return mix(_e308, _e309, vec4(_e310));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
