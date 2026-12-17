// SPDX-License-Identifier: MIT
// TvLostSignal from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by mernking (gitlab.com/Godswork); license: MIT. Translated from GLSL to WGSL for Concat.

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e5 = p_5;
    return fract((sin(dot(_e5, vec2<f32>(127.1f, 311.7f))) * 43758.547f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_6: f32;
    var strength: f32;
    var tv: vec2<f32>;
    var fromColor: vec4<f32>;
    var toColor: vec4<f32>;
    var color: vec4<f32>;
    var lineY: f32;
    var noise: f32;
    var line: f32;
    var drift: f32;
    var shiftedFrom: vec4<f32>;
    var shiftedTo: vec4<f32>;
    var lineColor: vec4<f32>;
    var scan: f32;

    uv_1 = uv;
    let _e5 = glt_progress;
    p_6 = _e5;
    let _e7 = p_6;
    strength = sin((_e7 * 3.1415927f));
    let _e12 = uv_1;
    tv = _e12;
    let _e14 = tv;
    let _e15 = glt_getFromColor(_e14);
    fromColor = _e15;
    let _e17 = tv;
    let _e18 = glt_getToColor(_e17);
    toColor = _e18;
    let _e20 = fromColor;
    let _e21 = toColor;
    let _e22 = p_6;
    color = mix(_e20, _e21, vec4(_e22));
    let _e26 = tv;
    lineY = floor((_e26.y * 120f));
    let _e32 = lineY;
    let _e33 = p_6;
    let _e37 = glt_hash(vec2<f32>(_e32, (_e33 * 20f)));
    noise = _e37;
    let _e40 = noise;
    line = step(0.92f, _e40);
    let _e43 = tv;
    let _e47 = p_6;
    let _e54 = strength;
    drift = ((sin(((_e43.y * 30f) + (_e47 * 10f))) * 0.02f) * _e54);
    let _e57 = tv;
    let _e58 = drift;
    let _e62 = glt_getFromColor((_e57 + vec2<f32>(_e58, 0f)));
    shiftedFrom = _e62;
    let _e64 = tv;
    let _e65 = drift;
    let _e69 = glt_getToColor((_e64 + vec2<f32>(_e65, 0f)));
    shiftedTo = _e69;
    let _e71 = shiftedFrom;
    let _e72 = shiftedTo;
    let _e73 = p_6;
    lineColor = mix(_e71, _e72, vec4(_e73));
    let _e77 = color;
    let _e78 = lineColor;
    let _e79 = line;
    let _e80 = strength;
    color = mix(_e77, _e78, vec4((_e79 * _e80)));
    let _e84 = tv;
    scan = (sin((_e84.y * 900f)) * 0.03f);
    let _e92 = color;
    let _e94 = color;
    let _e96 = scan;
    let _e97 = strength;
    let _e100 = (_e94.xyz - vec3((_e96 * _e97)));
    color.x = _e100.x;
    color.y = _e100.y;
    color.z = _e100.z;
    let _e107 = color;
    return _e107;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
