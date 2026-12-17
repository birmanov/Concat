// SPDX-License-Identifier: MIT
// DoomMelt from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Zeh Fernando; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_bars: i32 = 30i;

const glt_amplitude: f32 = 2f;

const glt_noise: f32 = 0.1f;

const glt_frequency: f32 = 0.5f;

const glt_dripScale: f32 = 0.5f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_rand(num: i32) -> f32 {
    var num_1: i32;

    num_1 = num;
    let _e10 = num_1;
    let _e13 = (f32(_e10) * 67123.31f);
    let _e19 = num_1;
    let _e25 = num_1;
    return fract((((_e13 - (floor((_e13 / 12f)) * 12f)) * sin((f32(_e19) * 10.3f))) * cos(f32(_e25))));
}

fn glt_wave(num_2: i32) -> f32 {
    var num_3: i32;
    var fn_: f32;

    num_3 = num_2;
    let _e10 = num_3;
    fn_ = (((f32(_e10) * glt_frequency) * 0.1f) * 30f);
    let _e19 = fn_;
    let _e23 = fn_;
    let _e28 = fn_;
    return ((((cos((_e19 * 0.5f)) * cos((_e23 * 0.13f))) * sin(((_e28 + 10f) * 0.3f))) / 2f) + 0.5f);
}

fn glt_drip(num_4: i32) -> f32 {
    var num_5: i32;

    num_5 = num_4;
    let _e10 = num_5;
    return (sin(((f32(_e10) / 29f) * 3.141592f)) * glt_dripScale);
}

fn glt_pos(num_6: i32) -> f32 {
    var num_7: i32;
    var local: f32;
    var local_1: f32;

    num_7 = num_6;
    if false {
        let _e13 = num_7;
        let _e14 = glt_wave(_e13);
        local = _e14;
    } else {
        let _e15 = num_7;
        let _e16 = glt_wave(_e15);
        let _e17 = num_7;
        let _e18 = glt_rand(_e17);
        local = mix(_e16, _e18, glt_noise);
    }
    let _e21 = local;
    if false {
        local_1 = 0f;
    } else {
        let _e26 = num_7;
        let _e27 = glt_drip(_e26);
        local_1 = _e27;
    }
    let _e29 = local_1;
    return (_e21 + _e29);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var bar: i32;
    var scale: f32;
    var phase: f32;
    var posY: f32;
    var p_4: vec2<f32>;
    var c: vec4<f32>;

    uv_1 = uv;
    let _e10 = uv_1;
    bar = i32((_e10.x * 30f));
    let _e18 = bar;
    let _e19 = glt_pos(_e18);
    scale = (1f + (_e19 * glt_amplitude));
    let _e23 = glt_progress;
    let _e24 = scale;
    phase = (_e23 * _e24);
    let _e27 = uv_1;
    posY = (_e27.y / 1f);
    let _e35 = phase;
    let _e36 = posY;
    if ((_e35 + _e36) < 1f) {
        {
            let _e40 = uv_1;
            let _e42 = uv_1;
            let _e47 = phase;
            p_4 = (vec2<f32>(_e40.x, (_e42.y + mix(0f, 1f, _e47))) / vec2(1f));
            let _e55 = p_4;
            let _e56 = glt_getFromColor(_e55);
            c = _e56;
        }
    } else {
        {
            let _e57 = uv_1;
            p_4 = (_e57.xy / vec2(1f));
            let _e63 = p_4;
            let _e64 = glt_getToColor(_e63);
            c = _e64;
        }
    }
    let _e65 = c;
    return _e65;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
