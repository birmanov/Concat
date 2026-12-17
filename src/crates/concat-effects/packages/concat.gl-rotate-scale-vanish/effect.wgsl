// SPDX-License-Identifier: MIT
// RotateScaleVanish from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Mark Craig; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_FadeInSecond: bool = true;

const glt_ReverseEffect: bool = false;

const glt_ReverseRotation: bool = false;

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
    var iResolution: vec2<f32>;
    var local: f32;
    var t: f32;
    var local_1: f32;
    var theta: f32;
    var c1_: f32;
    var s1_: f32;
    var rad: f32;
    var xc1_: f32;
    var yc1_: f32;
    var xc2_: f32;
    var yc2_: f32;
    var uv2_: vec2<f32>;
    var col3_: vec4<f32>;
    var local_2: vec4<f32>;
    var ColorTo: vec4<f32>;
    var local_3: vec4<f32>;
    var local_4: vec4<f32>;

    uv_1 = uv;
    let _e8 = glt_ratio;
    iResolution = vec2<f32>(_e8, 1f);
    if glt_ReverseEffect {
        let _e13 = glt_progress;
        local = (1f - _e13);
    } else {
        let _e15 = glt_progress;
        local = _e15;
    }
    let _e17 = local;
    t = _e17;
    if glt_ReverseRotation {
        let _e20 = t;
        local_1 = (6.2831855f * _e20);
    } else {
        let _e24 = t;
        local_1 = (-6.2831855f * _e24);
    }
    let _e27 = local_1;
    theta = _e27;
    let _e29 = theta;
    c1_ = cos(_e29);
    let _e32 = theta;
    s1_ = sin(_e32);
    let _e37 = t;
    rad = max(0.00001f, (1f - _e37));
    let _e41 = uv_1;
    let _e45 = iResolution;
    xc1_ = ((_e41.x - 0.5f) * _e45.x);
    let _e49 = uv_1;
    let _e53 = iResolution;
    yc1_ = ((_e49.y - 0.5f) * _e53.y);
    let _e57 = xc1_;
    let _e58 = c1_;
    let _e60 = yc1_;
    let _e61 = s1_;
    let _e64 = rad;
    xc2_ = (((_e57 * _e58) - (_e60 * _e61)) / _e64);
    let _e67 = xc1_;
    let _e68 = s1_;
    let _e70 = yc1_;
    let _e71 = c1_;
    let _e74 = rad;
    yc2_ = (((_e67 * _e68) + (_e70 * _e71)) / _e74);
    let _e77 = xc2_;
    let _e78 = iResolution;
    let _e83 = yc2_;
    let _e84 = iResolution;
    uv2_ = vec2<f32>((_e77 + (_e78.x / 2f)), (_e83 + (_e84.y / 2f)));
    if glt_ReverseEffect {
        let _e92 = uv_1;
        let _e93 = glt_getFromColor(_e92);
        local_2 = _e93;
    } else {
        let _e94 = uv_1;
        let _e95 = glt_getToColor(_e94);
        local_2 = _e95;
    }
    let _e97 = local_2;
    ColorTo = _e97;
    let _e99 = uv2_;
    let _e103 = uv2_;
    let _e105 = iResolution;
    let _e109 = uv2_;
    let _e114 = uv2_;
    let _e116 = iResolution;
    if ((((_e99.x >= 0f) && (_e103.x <= _e105.x)) && (_e109.y >= 0f)) && (_e114.y <= _e116.y)) {
        {
            let _e120 = uv2_;
            let _e121 = iResolution;
            uv2_ = (_e120 / _e121);
            if glt_ReverseEffect {
                let _e123 = uv2_;
                let _e124 = glt_getToColor(_e123);
                local_3 = _e124;
            } else {
                let _e125 = uv2_;
                let _e126 = glt_getFromColor(_e125);
                local_3 = _e126;
            }
            let _e128 = local_3;
            col3_ = _e128;
        }
    } else {
        {
            if glt_FadeInSecond {
                local_4 = vec4(0f);
            } else {
                let _e131 = ColorTo;
                local_4 = _e131;
            }
            let _e133 = local_4;
            col3_ = _e133;
        }
    }
    let _e135 = t;
    let _e137 = col3_;
    let _e139 = t;
    let _e140 = ColorTo;
    return (((1f - _e135) * _e137) + (_e139 * _e140));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
