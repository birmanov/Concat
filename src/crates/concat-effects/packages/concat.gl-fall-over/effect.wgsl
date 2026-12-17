// SPDX-License-Identifier: MIT
// FallOver from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_perspective: f32 = 0.8f;

const glt_shading: f32 = 0.7f;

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
    var fall: f32;
    var angle: f32;
    var c: f32;
    var s: f32;
    var dist: f32 = 1.25f;
    var eye: vec3<f32>;
    var dir: vec3<f32>;
    var den: f32;
    var t: f32;
    var hit: vec3<f32>;
    var puv: vec2<f32>;
    var col: vec4<f32>;

    uv_1 = uv;
    let _e8 = glt_progress;
    let _e11 = glt_progress;
    fall = (_e8 * (0.25f + (0.75f * _e11)));
    let _e19 = fall;
    angle = (1.5707964f * _e19);
    let _e22 = angle;
    c = cos(_e22);
    let _e25 = angle;
    s = sin(_e25);
    let _e35 = glt_ratio;
    let _e38 = c;
    let _e40 = dist;
    eye = vec3<f32>((0.5f * _e35), (0.5f * _e38), -(_e40));
    let _e44 = uv_1;
    let _e46 = glt_ratio;
    let _e48 = uv_1;
    let _e52 = eye;
    dir = (vec3<f32>((_e44.x * _e46), _e48.y, 0f) - _e52);
    let _e55 = dir;
    let _e57 = c;
    let _e59 = dir;
    let _e61 = s;
    den = ((_e55.z * _e57) - (_e59.y * _e61));
    let _e65 = den;
    if (_e65 > 0f) {
        {
            let _e68 = eye;
            let _e70 = s;
            let _e72 = eye;
            let _e74 = c;
            let _e77 = den;
            t = (((_e68.y * _e70) - (_e72.z * _e74)) / _e77);
            let _e80 = eye;
            let _e81 = t;
            let _e82 = dir;
            hit = (_e80 + (_e81 * _e82));
            let _e86 = hit;
            let _e88 = glt_ratio;
            let _e90 = hit;
            let _e92 = c;
            let _e94 = hit;
            let _e96 = s;
            puv = vec2<f32>((_e86.x / _e88), ((_e90.y * _e92) + (_e94.z * _e96)));
            let _e101 = t;
            let _e104 = puv;
            let _e109 = puv;
            let _e114 = puv;
            let _e119 = puv;
            if (((((_e101 > 0f) && (_e104.y > 0f)) && (_e109.y <= 1f)) && (_e114.x >= 0f)) && (_e119.x <= 1f)) {
                {
                    let _e124 = puv;
                    let _e125 = glt_getFromColor(_e124);
                    col = _e125;
                    let _e127 = col;
                    let _e130 = s;
                    let _e133 = (_e127.xyz * (1f - (glt_shading * _e130)));
                    let _e134 = col;
                    return vec4<f32>(_e133.x, _e133.y, _e133.z, _e134.w);
                }
            }
        }
    }
    let _e140 = uv_1;
    let _e141 = glt_getToColor(_e140);
    return _e141;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
