// SPDX-License-Identifier: MIT
// UndulatingBurnOut from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by pthrasher; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_smoothness: f32 = 0.03f;

const glt_center: vec2<f32> = vec2(0.5f);

const glt_color: vec4<f32> = vec4<f32>(0f, 0f, 0f, 1f);

const glt_M_PI: f32 = 3.1415927f;

var<private> glt_progress: f32;

var<private> glt_ratio_1: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_quadraticInOut(t: f32) -> f32 {
    var t_1: f32;
    var p_4: f32;
    var local: f32;

    t_1 = t;
    let _e10 = t_1;
    let _e12 = t_1;
    p_4 = ((2f * _e10) * _e12);
    let _e15 = t_1;
    if (_e15 < 0.5f) {
        let _e18 = p_4;
        local = _e18;
    } else {
        let _e19 = p_4;
        let _e22 = t_1;
        local = ((-(_e19) + (4f * _e22)) - 1f);
    }
    let _e28 = local;
    return _e28;
}

fn glt_getGradient(r: f32, dist: f32) -> f32 {
    var r_1: f32;
    var dist_1: f32;
    var d: f32;

    r_1 = r;
    dist_1 = dist;
    let _e11 = r_1;
    let _e12 = dist_1;
    d = (_e11 - _e12);
    let _e18 = r_1;
    let _e19 = dist_1;
    let _e29 = d;
    let _e34 = d;
    let _e36 = d;
    return mix(smoothstep(-0.03f, 0f, (_e18 - (_e19 * 1.03f))), (-1f - step(0.005f, _e29)), (step(-0.005f, _e34) * step(_e36, 0.01f)));
}

fn glt_getWave(p_5: vec2<f32>) -> f32 {
    var p_6: vec2<f32>;
    var _p: vec2<f32>;
    var rads: f32;
    var degs: f32;
    var range: vec2<f32> = vec2<f32>(0f, 94.24778f);
    var domain: vec2<f32> = vec2<f32>(0f, 360f);
    var ratio: f32 = 0.2617994f;
    var x: f32;
    var magnitude: f32;
    var offset: f32;
    var ease_degs: f32;
    var deg_wave_pos: f32;

    p_6 = p_5;
    let _e9 = p_6;
    _p = (_e9 - glt_center);
    let _e12 = _p;
    let _e14 = _p;
    rads = atan2(_e12.y, _e14.x);
    let _e18 = rads;
    degs = (degrees(_e18) + 180f);
    let _e39 = degs;
    let _e40 = ratio;
    degs = (_e39 * _e40);
    let _e42 = glt_progress;
    x = _e42;
    let _e48 = x;
    magnitude = mix(0.02f, 0.09f, smoothstep(0f, 1f, _e48));
    let _e56 = x;
    offset = mix(40f, 30f, smoothstep(0f, 1f, _e56));
    let _e60 = degs;
    let _e62 = glt_quadraticInOut(sin(_e60));
    ease_degs = _e62;
    let _e64 = ease_degs;
    let _e65 = magnitude;
    let _e67 = x;
    let _e68 = offset;
    deg_wave_pos = ((_e64 * _e65) * sin((_e67 * _e68)));
    let _e73 = x;
    let _e80 = x;
    let _e85 = deg_wave_pos;
    return ((_e73 - (0.03f * (1f - smoothstep(0f, 0.1f, _e80)))) + _e85);
}

fn glt_transition(p_7: vec2<f32>) -> vec4<f32> {
    var p_8: vec2<f32>;
    var dist_2: f32;
    var m: f32;
    var cfrom: vec4<f32>;
    var cto: vec4<f32>;

    p_8 = p_7;
    let _e9 = p_8;
    dist_2 = distance(glt_center, _e9);
    let _e12 = p_8;
    let _e13 = glt_getWave(_e12);
    let _e14 = dist_2;
    let _e15 = glt_getGradient(_e13, _e14);
    m = _e15;
    let _e17 = p_8;
    let _e18 = glt_getFromColor(_e17);
    cfrom = _e18;
    let _e20 = p_8;
    let _e21 = glt_getToColor(_e20);
    cto = _e21;
    let _e23 = cfrom;
    let _e24 = cto;
    let _e25 = m;
    let _e28 = cfrom;
    let _e32 = m;
    return mix(mix(_e23, _e24, vec4(_e25)), mix(_e28, glt_color, vec4(0.75f)), vec4(step(_e32, -2f)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
