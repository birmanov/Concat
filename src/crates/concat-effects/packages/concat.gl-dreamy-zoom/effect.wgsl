// SPDX-License-Identifier: MIT
// DreamyZoom from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Zeh Fernando; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_rotation: f32 = 6f;

const glt_scale: f32 = 1.2f;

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
    var local: f32;
    var phase: f32;
    var local_1: f32;
    var angleOffset: f32;
    var local_2: f32;
    var newScale: f32;
    var center: vec2<f32> = vec2<f32>(0f, 0f);
    var assumedCenter: vec2<f32> = vec2<f32>(0.5f, 0.5f);
    var p_4: vec2<f32>;
    var angle: f32;
    var dist: f32;
    var local_3: vec4<f32>;
    var c: vec4<f32>;
    var local_4: f32;

    uv_1 = uv;
    let _e7 = glt_progress;
    if (_e7 < 0.5f) {
        let _e10 = glt_progress;
        local = (_e10 * 2f);
    } else {
        let _e13 = glt_progress;
        local = ((_e13 - 0.5f) * 2f);
    }
    let _e19 = local;
    phase = _e19;
    let _e21 = glt_progress;
    if (_e21 < 0.5f) {
        let _e28 = phase;
        local_1 = mix(0f, 0.23561946f, _e28);
    } else {
        let _e35 = phase;
        local_1 = mix(-0.23561946f, 0f, _e35);
    }
    let _e38 = local_1;
    angleOffset = _e38;
    let _e40 = glt_progress;
    if (_e40 < 0.5f) {
        let _e44 = phase;
        local_2 = mix(1f, glt_scale, _e44);
    } else {
        let _e47 = phase;
        local_2 = mix(glt_scale, 1f, _e47);
    }
    let _e50 = local_2;
    newScale = _e50;
    let _e62 = uv_1;
    let _e68 = newScale;
    let _e71 = glt_ratio;
    p_4 = (((_e62.xy - vec2<f32>(0.5f, 0.5f)) / vec2(_e68)) * vec2<f32>(_e71, 1f));
    let _e76 = p_4;
    let _e78 = p_4;
    let _e81 = angleOffset;
    angle = (atan2(_e76.y, _e78.x) + _e81);
    let _e84 = center;
    let _e85 = p_4;
    dist = distance(_e84, _e85);
    let _e89 = angle;
    let _e91 = dist;
    let _e93 = glt_ratio;
    p_4.x = (((cos(_e89) * _e91) / _e93) + 0.5f);
    let _e98 = angle;
    let _e100 = dist;
    p_4.y = ((sin(_e98) * _e100) + 0.5f);
    let _e104 = glt_progress;
    if (_e104 < 0.5f) {
        let _e107 = p_4;
        let _e108 = glt_getFromColor(_e107);
        local_3 = _e108;
    } else {
        let _e109 = p_4;
        let _e110 = glt_getToColor(_e109);
        local_3 = _e110;
    }
    let _e112 = local_3;
    c = _e112;
    let _e114 = c;
    let _e116 = glt_progress;
    if (_e116 < 0.5f) {
        let _e121 = phase;
        local_4 = mix(0f, 1f, _e121);
    } else {
        let _e125 = phase;
        local_4 = mix(1f, 0f, _e125);
    }
    let _e128 = local_4;
    let _e130 = (_e114.xyz + vec3(_e128));
    let _e131 = c;
    return vec4<f32>(_e130.x, _e130.y, _e130.z, _e131.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
