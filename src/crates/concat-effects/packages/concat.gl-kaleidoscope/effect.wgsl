// SPDX-License-Identifier: MIT
// Kaleidoscope from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by nwoeanhinnogaehr; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_speed: f32 = 1f;

const glt_angle: f32 = 1f;

const glt_power: f32 = 1.5f;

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
    var q: vec2<f32>;
    var t: f32;
    var i: i32 = 0i;

    uv_1 = uv;
    let _e8 = uv_1;
    p_4 = (_e8.xy / vec2(1f));
    let _e15 = p_4;
    q = _e15;
    let _e17 = glt_progress;
    t = (pow(_e17, glt_power) * glt_speed);
    let _e21 = p_4;
    p_4 = (_e21 - vec2(0.5f));
    loop {
        let _e27 = i;
        if !((_e27 < 7i)) {
            break;
        }
        {
            let _e34 = t;
            let _e36 = p_4;
            let _e39 = t;
            let _e41 = p_4;
            let _e45 = t;
            let _e47 = p_4;
            let _e50 = t;
            let _e52 = p_4;
            p_4 = vec2<f32>(((sin(_e34) * _e36.x) + (cos(_e39) * _e41.y)), ((sin(_e45) * _e47.y) - (cos(_e50) * _e52.x)));
            let _e57 = t;
            t = (_e57 + glt_angle);
            let _e59 = p_4;
            let _e61 = vec2(2f);
            p_4 = abs(((_e59 - (floor((_e59 / _e61)) * _e61)) - vec2(1f)));
        }
        continuing {
            let _e31 = i;
            i = (_e31 + 1i);
        }
    }
    let _e70 = p_4;
    let _e72 = vec2(1f);
    let _e78 = q;
    let _e79 = glt_getFromColor(_e78);
    let _e80 = q;
    let _e81 = glt_getToColor(_e80);
    let _e82 = glt_progress;
    let _e85 = p_4;
    let _e86 = glt_getFromColor(_e85);
    let _e87 = p_4;
    let _e88 = glt_getToColor(_e87);
    let _e89 = glt_progress;
    let _e94 = glt_progress;
    return mix(mix(_e79, _e81, vec4(_e82)), mix(_e86, _e88, vec4(_e89)), vec4((1f - (2f * abs((_e94 - 0.5f))))));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
