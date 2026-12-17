// SPDX-License-Identifier: MIT
// GoldenHour from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_reach: f32 = 0.3f;

const glt_dusk: f32 = 0.85f;

const glt_goldColor: vec4<f32> = vec4<f32>(1f, 0.76f, 0.48f, 1f);

const glt_sunsetColor: vec4<f32> = vec4<f32>(1f, 0.42f, 0.21f, 1f);

const glt_skyColor: vec4<f32> = vec4<f32>(0.55f, 0.6f, 0.9f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_lum(q: vec2<f32>, to: bool) -> f32 {
    var q_1: vec2<f32>;
    var to_1: bool;
    var local: vec3<f32>;
    var c: vec3<f32>;

    q_1 = q;
    to_1 = to;
    let _e14 = q_1;
    q_1 = (vec2(1f) - abs((vec2(1f) - abs(_e14))));
    let _e21 = to_1;
    if _e21 {
        let _e22 = q_1;
        let _e23 = glt_getToColor(_e22);
        local = _e23.xyz;
    } else {
        let _e25 = q_1;
        let _e26 = glt_getFromColor(_e25);
        local = _e26.xyz;
    }
    let _e29 = local;
    c = _e29;
    let _e31 = c;
    return dot(_e31, vec3<f32>(0.299f, 0.587f, 0.114f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var to_2: bool;
    var local_1: f32;
    var low: f32;
    var sunUp: f32;
    var slope: f32;
    var local_2: f32;
    var dir: vec2<f32>;
    var h0_: f32;
    var occ: f32 = 0f;
    var i: i32 = 1i;
    var t: f32;
    var shade: f32;
    var c_1: vec4<f32>;
    var sun: vec3<f32>;
    var sky: vec3<f32>;
    var light: vec3<f32>;

    uv_1 = uv;
    let _e10 = glt_progress;
    p_4 = _e10;
    let _e12 = p_4;
    to_2 = (_e12 > 0.5f);
    let _e16 = to_2;
    if _e16 {
        let _e19 = p_4;
        local_1 = (2f - (2f * _e19));
    } else {
        let _e23 = p_4;
        local_1 = (2f * _e23);
    }
    let _e26 = local_1;
    low = _e26;
    let _e31 = low;
    sunUp = (1f - smoothstep(0.8f, 0.98f, _e31));
    let _e37 = low;
    let _e41 = low;
    slope = (((5f * (1f - _e37)) * (1f - _e41)) + 0.03f);
    let _e47 = to_2;
    if _e47 {
        local_2 = -1f;
    } else {
        local_2 = 1f;
    }
    let _e52 = local_2;
    let _e57 = glt_ratio;
    dir = (normalize(vec2<f32>(_e52, 0.35f)) * vec2<f32>((1f / _e57), 1f));
    let _e63 = uv_1;
    let _e64 = to_2;
    let _e65 = glt_lum(_e63, _e64);
    h0_ = _e65;
    loop {
        let _e71 = i;
        if !((_e71 <= 14i)) {
            break;
        }
        {
            let _e78 = i;
            t = ((glt_reach * f32(_e78)) / 14f);
            let _e84 = occ;
            let _e85 = uv_1;
            let _e86 = dir;
            let _e87 = t;
            let _e90 = to_2;
            let _e91 = glt_lum((_e85 + (_e86 * _e87)), _e90);
            let _e92 = h0_;
            let _e96 = t;
            let _e97 = slope;
            let _e102 = t;
            occ = max(_e84, ((((_e91 - _e92) - 0.1f) - (_e96 * _e97)) / (0.3f + (4f * _e102))));
        }
        continuing {
            let _e75 = i;
            i = (_e75 + 1i);
        }
    }
    let _e109 = occ;
    let _e113 = low;
    shade = (smoothstep(0f, 0.12f, _e109) * smoothstep(0f, 0.25f, _e113));
    let _e117 = uv_1;
    let _e118 = glt_getFromColor(_e117);
    let _e119 = uv_1;
    let _e120 = glt_getToColor(_e119);
    let _e123 = p_4;
    c_1 = mix(_e118, _e120, vec4(smoothstep(0.44f, 0.56f, _e123)));
    let _e156 = low;
    let _e162 = low;
    sun = mix(vec3(1f), mix(vec3<f32>(1.25f, 0.95f, 0.59999996f), vec3<f32>(1.2f, 0.504f, 0.252f), vec3(smoothstep(0.55f, 0.95f, _e156))), vec3(smoothstep(0f, 0.5f, _e162)));
    let _e177 = low;
    sky = mix(vec3(1f), vec3<f32>(0.55f, 0.6f, 0.9f), vec3(smoothstep(0.1f, 0.9f, _e177)));
    let _e182 = sky;
    let _e187 = low;
    let _e191 = sun;
    let _e193 = shade;
    let _e195 = sunUp;
    light = mix((_e182 * mix(1f, 0.6f, smoothstep(0f, 0.5f, _e187))), _e191, vec3(((1f - _e193) * _e195)));
    let _e200 = light;
    let _e207 = low;
    light = (_e200 * (1f - (0.34f * smoothstep(0.85f, 1f, _e207))));
    let _e212 = c_1;
    let _e214 = light;
    let _e218 = min((_e212.xyz * _e214), vec3(1f));
    let _e219 = c_1;
    return vec4<f32>(_e218.x, _e218.y, _e218.z, _e219.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
