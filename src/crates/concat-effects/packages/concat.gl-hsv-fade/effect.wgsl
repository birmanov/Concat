// SPDX-License-Identifier: MIT
// HsvFade from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by nwoeanhinnogaehr; license: MIT. Translated from GLSL to WGSL for Concat.

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hsv2rgb(c: vec3<f32>) -> vec3<f32> {
    var c_1: vec3<f32>;
    var K: vec4<f32> = vec4<f32>(1f, 0.6666667f, 0.33333334f, 3f);
    var p_4: vec3<f32>;

    c_1 = c;
    let _e15 = c_1;
    let _e17 = K;
    let _e23 = K;
    p_4 = abs(((fract((_e15.xxx + _e17.xyz)) * 6f) - _e23.www));
    let _e28 = c_1;
    let _e30 = K;
    let _e32 = p_4;
    let _e33 = K;
    let _e41 = c_1;
    return (_e28.z * mix(_e30.xxx, clamp((_e32 - _e33.xxx), vec3(0f), vec3(1f)), vec3(_e41.y)));
}

fn glt_rgb2hsv(c_2: vec3<f32>) -> vec3<f32> {
    var c_3: vec3<f32>;
    var K_1: vec4<f32> = vec4<f32>(0f, -0.33333334f, 0.6666667f, -1f);
    var p_5: vec4<f32>;
    var q: vec4<f32>;
    var d: f32;

    c_3 = c_2;
    let _e17 = c_3;
    let _e18 = _e17.zy;
    let _e19 = K_1;
    let _e20 = _e19.wz;
    let _e26 = c_3;
    let _e27 = _e26.yz;
    let _e28 = K_1;
    let _e29 = _e28.xy;
    let _e35 = c_3;
    let _e37 = c_3;
    p_5 = mix(vec4<f32>(_e18.x, _e18.y, _e20.x, _e20.y), vec4<f32>(_e27.x, _e27.y, _e29.x, _e29.y), vec4(step(_e35.z, _e37.y)));
    let _e43 = p_5;
    let _e44 = _e43.xyw;
    let _e45 = c_3;
    let _e51 = c_3;
    let _e53 = p_5;
    let _e54 = _e53.yzx;
    let _e59 = p_5;
    let _e61 = c_3;
    q = mix(vec4<f32>(_e44.x, _e44.y, _e44.z, _e45.x), vec4<f32>(_e51.x, _e54.x, _e54.y, _e54.z), vec4(step(_e59.x, _e61.x)));
    let _e67 = q;
    let _e69 = q;
    let _e71 = q;
    d = (_e67.x - min(_e69.w, _e71.y));
    let _e76 = q;
    let _e78 = q;
    let _e80 = q;
    let _e84 = d;
    let _e91 = d;
    let _e92 = q;
    let _e97 = q;
    return vec3<f32>(abs((_e76.z + ((_e78.w - _e80.y) / ((6f * _e84) + 0.001f)))), (_e91 / (_e92.x + 0.001f)), _e97.x);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var from_: vec4<f32>;
    var to: vec4<f32>;
    var m: vec3<f32>;

    uv_1 = uv;
    let _e5 = uv_1;
    let _e6 = glt_getFromColor(_e5);
    from_ = _e6;
    let _e8 = uv_1;
    let _e9 = glt_getToColor(_e8);
    to = _e9;
    let _e11 = from_;
    let _e13 = glt_rgb2hsv(_e11.xyz);
    let _e14 = to;
    let _e16 = glt_rgb2hsv(_e14.xyz);
    let _e17 = glt_progress;
    m = mix(_e13, _e16, vec3(_e17));
    let _e21 = m;
    let _e22 = glt_hsv2rgb(_e21);
    let _e23 = from_;
    let _e25 = to;
    let _e27 = glt_progress;
    return vec4<f32>(_e22.x, _e22.y, _e22.z, mix(_e23.w, _e25.w, _e27));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
