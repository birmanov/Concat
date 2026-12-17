// SPDX-License-Identifier: MIT
// Squeeze from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_colorSeparation: f32 = 0.04f;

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
    var y: f32;
    var fp: vec2<f32>;
    var off: vec2<f32>;
    var c: vec4<f32>;
    var cn: vec4<f32>;
    var cp: vec4<f32>;

    uv_1 = uv;
    let _e7 = uv_1;
    let _e12 = glt_progress;
    y = (0.5f + ((_e7.y - 0.5f) / (1f - _e12)));
    let _e17 = y;
    let _e20 = y;
    if ((_e17 < 0f) || (_e20 > 1f)) {
        {
            let _e24 = uv_1;
            let _e25 = glt_getToColor(_e24);
            return _e25;
        }
    } else {
        {
            let _e26 = uv_1;
            let _e28 = y;
            fp = vec2<f32>(_e26.x, _e28);
            let _e31 = glt_progress;
            off = (_e31 * vec2<f32>(0f, 0.04f));
            let _e37 = fp;
            let _e38 = glt_getFromColor(_e37);
            c = _e38;
            let _e40 = fp;
            let _e41 = off;
            let _e43 = glt_getFromColor((_e40 - _e41));
            cn = _e43;
            let _e45 = fp;
            let _e46 = off;
            let _e48 = glt_getFromColor((_e45 + _e46));
            cp = _e48;
            let _e50 = cn;
            let _e52 = c;
            let _e54 = cp;
            let _e56 = c;
            return vec4<f32>(_e50.x, _e52.y, _e54.z, _e56.w);
        }
    }
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
