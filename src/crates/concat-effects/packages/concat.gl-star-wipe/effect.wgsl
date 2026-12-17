// SPDX-License-Identifier: MIT
// StarWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Ben Lucas; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_border_thickness: f32 = 0.01f;

const glt_star_rotation: f32 = 0.75f;

const glt_border_color: vec4<f32> = vec4(1f);

const glt_star_center: vec2<f32> = vec2(0.5f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_rotate(v: vec2<f32>, theta: f32) -> vec2<f32> {
    var v_1: vec2<f32>;
    var theta_1: f32;
    var cosTheta: f32;
    var sinTheta: f32;

    v_1 = v;
    theta_1 = theta;
    let _e11 = theta_1;
    cosTheta = cos(_e11);
    let _e14 = theta_1;
    sinTheta = sin(_e14);
    let _e17 = cosTheta;
    let _e18 = v_1;
    let _e21 = sinTheta;
    let _e22 = v_1;
    let _e26 = sinTheta;
    let _e27 = v_1;
    let _e30 = cosTheta;
    let _e31 = v_1;
    return vec2<f32>(((_e17 * _e18.x) - (_e21 * _e22.y)), ((_e26 * _e27.x) + (_e30 * _e31.y)));
}

fn glt_inStar(uv: vec2<f32>, center: vec2<f32>, radius: f32) -> bool {
    var uv_1: vec2<f32>;
    var center_1: vec2<f32>;
    var radius_1: f32;
    var uv_centered: vec2<f32>;
    var theta_2: f32;
    var uv_rotated: vec2<f32>;
    var slope: f32 = 0.3f;

    uv_1 = uv;
    center_1 = center;
    radius_1 = radius;
    let _e13 = uv_1;
    let _e14 = center_1;
    uv_centered = (_e13 - _e14);
    let _e17 = uv_centered;
    let _e21 = glt_rotate(_e17, 0.9424778f);
    uv_centered = _e21;
    let _e22 = uv_centered;
    let _e24 = uv_centered;
    theta_2 = (atan2(_e22.y, _e24.x) + 3.1415927f);
    let _e30 = uv_centered;
    let _e33 = theta_2;
    let _e40 = glt_rotate(_e30, (-1.2566371f * (floor((_e33 / 1.2566371f)) + 0.5f)));
    uv_rotated = _e40;
    let _e44 = uv_rotated;
    if (_e44.y > 0f) {
        {
            let _e48 = radius_1;
            let _e49 = uv_rotated;
            let _e51 = slope;
            let _e54 = uv_rotated;
            return ((_e48 + (_e49.x * _e51)) > _e54.y);
        }
    } else {
        {
            let _e57 = radius_1;
            let _e59 = uv_rotated;
            let _e61 = slope;
            let _e64 = uv_rotated;
            return ((-(_e57) - (_e59.x * _e61)) < _e64.y);
        }
    }
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var progressScaled: f32;

    uv_3 = uv_2;
    let _e14 = glt_progress;
    progressScaled = ((1.02f * _e14) - glt_border_thickness);
    let _e18 = uv_3;
    let _e19 = progressScaled;
    let _e20 = glt_inStar(_e18, glt_star_center, _e19);
    if _e20 {
        {
            let _e21 = uv_3;
            let _e22 = glt_getToColor(_e21);
            return _e22;
        }
    } else {
        let _e23 = uv_3;
        let _e24 = progressScaled;
        let _e26 = glt_inStar(_e23, glt_star_center, (_e24 + glt_border_thickness));
        if _e26 {
            {
                return glt_border_color;
            }
        } else {
            {
                let _e27 = uv_3;
                let _e28 = glt_getFromColor(_e27);
                return _e28;
            }
        }
    }
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
