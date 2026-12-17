// SPDX-License-Identifier: MIT
// TvStatic from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Brandon Anzaldi; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_offset: f32 = 0.05f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_noise(co: vec2<f32>) -> f32 {
    var co_1: vec2<f32>;
    var a: f32 = 12.9898f;
    var b: f32 = 78.233f;
    var c: f32 = 43758.547f;
    var dt: f32;
    var sn: f32;

    co_1 = co;
    let _e12 = co_1;
    let _e14 = glt_progress;
    let _e16 = a;
    let _e17 = b;
    dt = dot((_e12.xy * _e14), vec2<f32>(_e16, _e17));
    let _e21 = dt;
    sn = (_e21 - (floor((_e21 / 3.14f)) * 3.14f));
    let _e28 = sn;
    let _e30 = c;
    return fract((sin(_e28) * _e30));
}

fn glt_transition(p_4: vec2<f32>) -> vec4<f32> {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e6 = glt_progress;
    if (_e6 < glt_offset) {
        {
            let _e8 = p_5;
            let _e9 = glt_getFromColor(_e8);
            return _e9;
        }
    } else {
        let _e10 = glt_progress;
        if (_e10 > 0.95f) {
            {
                let _e15 = p_5;
                let _e16 = glt_getToColor(_e15);
                return _e16;
            }
        } else {
            {
                let _e17 = p_5;
                let _e18 = glt_noise(_e17);
                let _e19 = vec3(_e18);
                let _e20 = p_5;
                let _e21 = glt_getFromColor(_e20);
                let _e23 = p_5;
                let _e24 = glt_getToColor(_e23);
                return vec4<f32>(_e19.x, _e19.y, _e19.z, max(_e21.w, _e24.w));
            }
        }
    }
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
