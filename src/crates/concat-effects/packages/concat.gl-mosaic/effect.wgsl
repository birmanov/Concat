// SPDX-License-Identifier: MIT
// Mosaic from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Xaychru; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_endx: i32 = 2i;

const glt_endy: i32 = -1i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_Rand(v: vec2<f32>) -> f32 {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e7 = v_1;
    return fract((sin(dot(_e7.xy, vec2<f32>(12.9898f, 78.233f))) * 43758.547f));
}

fn glt_Rotate(v_2: vec2<f32>, a: f32) -> vec2<f32> {
    var v_3: vec2<f32>;
    var a_1: f32;
    var rm: mat2x2<f32>;

    v_3 = v_2;
    a_1 = a;
    let _e9 = a_1;
    let _e11 = a_1;
    let _e14 = a_1;
    let _e16 = a_1;
    rm = mat2x2<f32>(vec2<f32>(cos(_e9), -(sin(_e11))), vec2<f32>(sin(_e14), cos(_e16)));
    let _e22 = rm;
    let _e23 = v_3;
    return (_e22 * _e23);
}

fn glt_CosInterpolation(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e7 = x_1;
    return ((-(cos((_e7 * 3.1415927f))) / 2f) + 0.5f);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: vec2<f32>;
    var rp: vec2<f32>;
    var rpr: f32;
    var z: f32;
    var az: f32;
    var mrp: vec2<f32>;
    var crp: vec2<f32>;
    var onEnd: bool;
    var ang: f32;

    uv_1 = uv;
    let _e7 = uv_1;
    p_4 = ((_e7.xy / vec2(1f)) - vec2(0.5f));
    let _e17 = p_4;
    rp = _e17;
    let _e19 = glt_progress;
    rpr = ((_e19 * 2f) - 1f);
    let _e25 = rpr;
    let _e26 = rpr;
    z = (-(((_e25 * _e26) * 2f)) + 3f);
    let _e34 = z;
    az = abs(_e34);
    let _e37 = rp;
    let _e38 = az;
    rp = (_e37 * _e38);
    let _e40 = rp;
    let _e53 = glt_progress;
    let _e54 = glt_CosInterpolation(_e53);
    let _e55 = glt_progress;
    let _e56 = glt_CosInterpolation(_e55);
    rp = (_e40 + mix(vec2<f32>(0.5f, 0.5f), vec2<f32>(2.5f, -0.5f), vec2((_e54 * _e56))));
    let _e61 = rp;
    let _e63 = vec2(1f);
    mrp = (_e61 - (floor((_e61 / _e63)) * _e63));
    let _e69 = rp;
    crp = _e69;
    let _e71 = crp;
    let _e76 = crp;
    onEnd = ((i32(floor(_e71.x)) == glt_endx) && (i32(floor(_e76.y)) == glt_endy));
    let _e83 = onEnd;
    if !(_e83) {
        {
            let _e85 = crp;
            let _e87 = glt_Rand(floor(_e85));
            ang = ((f32(i32((_e87 * 4f))) * 0.5f) * 3.1415927f);
            let _e99 = mrp;
            let _e103 = ang;
            let _e104 = glt_Rotate((_e99 - vec2(0.5f)), _e103);
            mrp = (vec2(0.5f) + _e104);
        }
    }
    let _e106 = onEnd;
    let _e107 = crp;
    let _e109 = glt_Rand(floor(_e107));
    if (_e106 || (_e109 > 0.5f)) {
        {
            let _e113 = mrp;
            let _e114 = glt_getToColor(_e113);
            return _e114;
        }
    } else {
        {
            let _e115 = mrp;
            let _e116 = glt_getFromColor(_e115);
            return _e116;
        }
    }
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
