// SPDX-License-Identifier: MIT
// EdgeGlow from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Woohyun Kim; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_edge_thickness: f32 = 0.001f;

const glt_edge_brightness: f32 = 8f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_detectEdgeColor(c: array<vec3<f32>, 9>) -> vec3<f32> {
    var c_1: array<vec3<f32>, 9>;
    var dx: vec3<f32>;
    var dy: vec3<f32>;
    var delta: f32;

    c_1 = c;
    let _e10 = c_1[7];
    let _e13 = c_1[1];
    let _e19 = c_1[2];
    let _e22 = c_1[6];
    let _e28 = c_1[8];
    let _e31 = c_1[0];
    dx = (((2f * abs((_e10 - _e13))) + abs((_e19 - _e22))) + abs((_e28 - _e31)));
    let _e39 = c_1[3];
    let _e42 = c_1[5];
    let _e48 = c_1[6];
    let _e51 = c_1[8];
    let _e57 = c_1[0];
    let _e60 = c_1[2];
    dy = (((2f * abs((_e39 - _e42))) + abs((_e48 - _e51))) + abs((_e57 - _e60)));
    let _e66 = dx;
    let _e67 = dy;
    delta = length(((0.25f * (_e66 + _e67)) * 0.5f));
    let _e74 = delta;
    let _e81 = c_1[4];
    return (clamp((glt_edge_brightness * _e74), 0f, 1f) * _e81);
}

fn glt_getFromEdgeColor(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var c_2: array<vec3<f32>, 9>;
    var alpha: f32 = 0f;
    var i: i32 = 0i;
    var j: i32;
    var color: vec4<f32>;

    uv_1 = uv;
    loop {
        let _e12 = i;
        if !((_e12 < 3i)) {
            break;
        }
        j = 0i;
        loop {
            let _e21 = j;
            if !((_e21 < 3i)) {
                break;
            }
            {
                let _e28 = uv_1;
                let _e29 = i;
                let _e32 = j;
                let _e40 = glt_getFromColor((_e28 + (glt_edge_thickness * vec2<f32>(f32((_e29 - 1i)), f32((_e32 - 1i))))));
                color = _e40;
                let _e43 = i;
                let _e45 = j;
                let _e48 = color;
                c_2[((3i * _e43) + _e45)] = _e48.xyz;
                let _e50 = i;
                let _e53 = j;
                if ((_e50 == 1i) && (_e53 == 1i)) {
                    let _e57 = color;
                    alpha = _e57.w;
                }
            }
            continuing {
                let _e25 = j;
                j = (_e25 + 1i);
            }
        }
        continuing {
            let _e16 = i;
            i = (_e16 + 1i);
        }
    }
    let _e59 = c_2;
    let _e60 = glt_detectEdgeColor(_e59);
    let _e61 = alpha;
    return vec4<f32>(_e60.x, _e60.y, _e60.z, _e61);
}

fn glt_getToEdgeColor(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var c_3: array<vec3<f32>, 9>;
    var alpha_1: f32 = 0f;
    var i_1: i32 = 0i;
    var j_1: i32;
    var color_1: vec4<f32>;

    uv_3 = uv_2;
    loop {
        let _e12 = i_1;
        if !((_e12 < 3i)) {
            break;
        }
        j_1 = 0i;
        loop {
            let _e21 = j_1;
            if !((_e21 < 3i)) {
                break;
            }
            {
                let _e28 = uv_3;
                let _e29 = i_1;
                let _e32 = j_1;
                let _e40 = glt_getToColor((_e28 + (glt_edge_thickness * vec2<f32>(f32((_e29 - 1i)), f32((_e32 - 1i))))));
                color_1 = _e40;
                let _e43 = i_1;
                let _e45 = j_1;
                let _e48 = color_1;
                c_3[((3i * _e43) + _e45)] = _e48.xyz;
                let _e50 = i_1;
                let _e53 = j_1;
                if ((_e50 == 1i) && (_e53 == 1i)) {
                    let _e57 = color_1;
                    alpha_1 = _e57.w;
                }
            }
            continuing {
                let _e25 = j_1;
                j_1 = (_e25 + 1i);
            }
        }
        continuing {
            let _e16 = i_1;
            i_1 = (_e16 + 1i);
        }
    }
    let _e59 = c_3;
    let _e60 = glt_detectEdgeColor(_e59);
    let _e61 = alpha_1;
    return vec4<f32>(_e60.x, _e60.y, _e60.z, _e61);
}

fn glt_transition(uv_4: vec2<f32>) -> vec4<f32> {
    var uv_5: vec2<f32>;
    var start: vec4<f32>;
    var end: vec4<f32>;

    uv_5 = uv_4;
    let _e7 = uv_5;
    let _e8 = glt_getFromColor(_e7);
    let _e9 = uv_5;
    let _e10 = glt_getFromEdgeColor(_e9);
    let _e12 = glt_progress;
    start = mix(_e8, _e10, vec4(clamp((2f * _e12), 0f, 1f)));
    let _e20 = uv_5;
    let _e21 = glt_getToEdgeColor(_e20);
    let _e22 = uv_5;
    let _e23 = glt_getToColor(_e22);
    let _e25 = glt_progress;
    end = mix(_e21, _e23, vec4(clamp((2f * (_e25 - 0.5f)), 0f, 1f)));
    let _e35 = start;
    let _e36 = end;
    let _e37 = glt_progress;
    return mix(_e35, _e36, vec4(_e37));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
