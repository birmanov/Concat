// SPDX-License-Identifier: MIT
// CrossZoom from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by rectalogic; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_strength_1: f32 = 0.4f;

const glt_PI: f32 = 3.1415927f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_Linear_ease(begin: f32, change: f32, duration: f32, time: f32) -> f32 {
    var begin_1: f32;
    var change_1: f32;
    var duration_1: f32;
    var time_1: f32;

    begin_1 = begin;
    change_1 = change;
    duration_1 = duration;
    time_1 = time;
    let _e13 = change_1;
    let _e14 = time_1;
    let _e16 = duration_1;
    let _e18 = begin_1;
    return (((_e13 * _e14) / _e16) + _e18);
}

fn glt_Exponential_easeInOut(begin_2: f32, change_2: f32, duration_2: f32, time_2: f32) -> f32 {
    var begin_3: f32;
    var change_3: f32;
    var duration_3: f32;
    var time_3: f32;

    begin_3 = begin_2;
    change_3 = change_2;
    duration_3 = duration_2;
    time_3 = time_2;
    let _e13 = time_3;
    if (_e13 == 0f) {
        let _e16 = begin_3;
        return _e16;
    } else {
        let _e17 = time_3;
        let _e18 = duration_3;
        if (_e17 == _e18) {
            let _e20 = begin_3;
            let _e21 = change_3;
            return (_e20 + _e21);
        }
    }
    let _e23 = time_3;
    let _e24 = duration_3;
    time_3 = (_e23 / (_e24 / 2f));
    let _e28 = time_3;
    if (_e28 < 1f) {
        let _e31 = change_3;
        let _e36 = time_3;
        let _e42 = begin_3;
        return (((_e31 / 2f) * pow(2f, (10f * (_e36 - 1f)))) + _e42);
    }
    let _e44 = change_3;
    let _e50 = time_3;
    let _e59 = begin_3;
    return (((_e44 / 2f) * (-(pow(2f, (-10f * (_e50 - 1f)))) + 2f)) + _e59);
}

fn glt_Sinusoidal_easeInOut(begin_4: f32, change_4: f32, duration_4: f32, time_4: f32) -> f32 {
    var begin_5: f32;
    var change_5: f32;
    var duration_5: f32;
    var time_5: f32;

    begin_5 = begin_4;
    change_5 = change_4;
    duration_5 = duration_4;
    time_5 = time_4;
    let _e13 = change_5;
    let _e17 = time_5;
    let _e19 = duration_5;
    let _e25 = begin_5;
    return (((-(_e13) / 2f) * (cos(((glt_PI * _e17) / _e19)) - 1f)) + _e25);
}

fn glt_rand(co: vec2<f32>) -> f32 {
    var co_1: vec2<f32>;

    co_1 = co;
    let _e7 = co_1;
    return fract((sin(dot(_e7.xy, vec2<f32>(12.9898f, 78.233f))) * 43758.547f));
}

fn glt_crossFade(uv: vec2<f32>, dissolve: f32) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var dissolve_1: f32;

    uv_1 = uv;
    dissolve_1 = dissolve;
    let _e9 = uv_1;
    let _e10 = glt_getFromColor(_e9);
    let _e11 = uv_1;
    let _e12 = glt_getToColor(_e11);
    let _e13 = dissolve_1;
    return mix(_e10, _e12, vec4(_e13));
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var texCoord: vec2<f32>;
    var center: vec2<f32>;
    var dissolve_2: f32;
    var strength: f32;
    var color: vec4<f32> = vec4(0f);
    var total: f32 = 0f;
    var toCenter: vec2<f32>;
    var offset: f32;
    var t: f32 = 0f;
    var percent: f32;
    var weight: f32;

    uv_3 = uv_2;
    let _e7 = uv_3;
    texCoord = (_e7.xy / vec2(1f));
    let _e17 = glt_progress;
    let _e18 = glt_Linear_ease(0.25f, 0.5f, 1f, _e17);
    center = vec2<f32>(_e18, 0.5f);
    let _e25 = glt_progress;
    let _e26 = glt_Exponential_easeInOut(0f, 1f, 1f, _e25);
    dissolve_2 = _e26;
    let _e30 = glt_progress;
    let _e31 = glt_Sinusoidal_easeInOut(0f, glt_strength_1, 0.5f, _e30);
    strength = _e31;
    let _e38 = center;
    let _e39 = texCoord;
    toCenter = (_e38 - _e39);
    let _e42 = uv_3;
    let _e43 = glt_rand(_e42);
    offset = _e43;
    loop {
        let _e47 = t;
        if !((_e47 <= 40f)) {
            break;
        }
        {
            let _e54 = t;
            let _e55 = offset;
            percent = ((_e54 + _e55) / 40f);
            let _e61 = percent;
            let _e62 = percent;
            let _e63 = percent;
            weight = (4f * (_e61 - (_e62 * _e63)));
            let _e68 = color;
            let _e69 = texCoord;
            let _e70 = toCenter;
            let _e71 = percent;
            let _e73 = strength;
            let _e76 = dissolve_2;
            let _e77 = glt_crossFade((_e69 + ((_e70 * _e71) * _e73)), _e76);
            let _e78 = weight;
            color = (_e68 + (_e77 * _e78));
            let _e81 = total;
            let _e82 = weight;
            total = (_e81 + _e82);
        }
        continuing {
            let _e51 = t;
            t = (_e51 + 1f);
        }
    }
    let _e84 = color;
    let _e85 = total;
    return (_e84 / vec4(_e85));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
