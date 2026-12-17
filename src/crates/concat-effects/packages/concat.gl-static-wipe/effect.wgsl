// SPDX-License-Identifier: MIT
// StaticWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Ben Lucas; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_u_transitionUpToDown: bool = true;

const glt_u_max_static_span: f32 = 0.5f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_rnd(st: vec2<f32>) -> f32 {
    var st_1: vec2<f32>;

    st_1 = st;
    let _e5 = st_1;
    return fract((sin(dot(_e5.xy, vec2<f32>(10f, 70f))) * 12345.545f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var span: f32;
    var local: f32;
    var transitionEdge: f32;
    var mixRatio: f32;
    var transitionMix: vec4<f32>;
    var noiseEnvelope: f32;
    var noise: vec4<f32>;

    uv_1 = uv;
    let _e8 = glt_progress;
    span = (glt_u_max_static_span * pow(sin((3.1415927f * _e8)), 0.5f));
    if glt_u_transitionUpToDown {
        let _e16 = uv_1;
        local = (1f - _e16.y);
    } else {
        let _e19 = uv_1;
        local = _e19.y;
    }
    let _e22 = local;
    transitionEdge = _e22;
    let _e25 = glt_progress;
    let _e26 = transitionEdge;
    mixRatio = (1f - step(_e25, _e26));
    let _e30 = uv_1;
    let _e31 = glt_getFromColor(_e30);
    let _e32 = uv_1;
    let _e33 = glt_getToColor(_e32);
    let _e34 = mixRatio;
    transitionMix = mix(_e31, _e33, vec4(_e34));
    let _e38 = glt_progress;
    let _e39 = span;
    let _e41 = glt_progress;
    let _e42 = transitionEdge;
    let _e45 = glt_progress;
    let _e46 = glt_progress;
    let _e47 = span;
    let _e49 = transitionEdge;
    noiseEnvelope = (smoothstep((_e38 - _e39), _e41, _e42) * (1f - smoothstep(_e45, (_e46 + _e47), _e49)));
    let _e54 = uv_1;
    let _e56 = glt_progress;
    let _e59 = glt_rnd((_e54 * (1f + _e56)));
    let _e60 = vec3(_e59);
    let _e61 = transitionMix;
    noise = vec4<f32>(_e60.x, _e60.y, _e60.z, _e61.w);
    let _e68 = transitionMix;
    let _e69 = noise;
    let _e70 = noiseEnvelope;
    return mix(_e68, _e69, vec4(_e70));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
