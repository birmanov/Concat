// SPDX-License-Identifier: MIT
// TangentMotionBlur from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by chenkai; license: MIT. Translated from GLSL to WGSL for Concat.

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_rand(co: vec2<f32>) -> f32 {
    var co_1: vec2<f32>;

    co_1 = co;
    let _e5 = co_1;
    return fract((sin(dot(_e5.xy, vec2<f32>(12.9898f, 78.233f))) * 43758.547f));
}

fn glt_motionBlurFrom(_st: vec2<f32>, speed: vec2<f32>) -> vec4<f32> {
    var _st_1: vec2<f32>;
    var speed_1: vec2<f32>;
    var texCoord: vec2<f32>;
    var color: vec3<f32> = vec3(0f);
    var alpha: f32 = 0f;
    var total: f32 = 0f;
    var offset: f32;
    var t: f32 = 0f;
    var percent: f32;
    var weight: f32;
    var newuv: vec2<f32>;
    var c: vec4<f32>;

    _st_1 = _st;
    speed_1 = speed;
    let _e7 = _st_1;
    texCoord = (_e7.xy / vec2(1f));
    let _e21 = _st_1;
    let _e22 = glt_rand(_e21);
    offset = _e22;
    loop {
        let _e26 = t;
        if !((_e26 <= 20f)) {
            break;
        }
        {
            let _e33 = t;
            let _e34 = offset;
            percent = ((_e33 + _e34) / 20f);
            let _e40 = percent;
            let _e41 = percent;
            let _e42 = percent;
            weight = (4f * (_e40 - (_e41 * _e42)));
            let _e47 = texCoord;
            let _e48 = speed_1;
            let _e49 = percent;
            newuv = (_e47 + (_e48 * _e49));
            let _e53 = newuv;
            newuv = fract(_e53);
            let _e55 = newuv;
            let _e56 = glt_getFromColor(_e55);
            c = _e56;
            let _e58 = color;
            let _e59 = c;
            let _e61 = c;
            let _e64 = weight;
            color = (_e58 + ((_e59.xyz * _e61.w) * _e64));
            let _e67 = alpha;
            let _e68 = c;
            let _e70 = weight;
            alpha = (_e67 + (_e68.w * _e70));
            let _e73 = total;
            let _e74 = weight;
            total = (_e73 + _e74);
        }
        continuing {
            let _e30 = t;
            t = (_e30 + 1f);
        }
    }
    let _e76 = color;
    let _e77 = alpha;
    let _e81 = (_e76 / vec3(max(_e77, 0.00001f)));
    let _e82 = alpha;
    let _e83 = total;
    return vec4<f32>(_e81.x, _e81.y, _e81.z, (_e82 / _e83));
}

fn glt_motionBlurTo(_st_2: vec2<f32>, speed_2: vec2<f32>) -> vec4<f32> {
    var _st_3: vec2<f32>;
    var speed_3: vec2<f32>;
    var texCoord_1: vec2<f32>;
    var color_1: vec3<f32> = vec3(0f);
    var alpha_1: f32 = 0f;
    var total_1: f32 = 0f;
    var offset_1: f32;
    var t_1: f32 = 0f;
    var percent_1: f32;
    var weight_1: f32;
    var newuv_1: vec2<f32>;
    var c_1: vec4<f32>;

    _st_3 = _st_2;
    speed_3 = speed_2;
    let _e7 = _st_3;
    texCoord_1 = (_e7.xy / vec2(1f));
    let _e21 = _st_3;
    let _e22 = glt_rand(_e21);
    offset_1 = _e22;
    loop {
        let _e26 = t_1;
        if !((_e26 <= 20f)) {
            break;
        }
        {
            let _e33 = t_1;
            let _e34 = offset_1;
            percent_1 = ((_e33 + _e34) / 20f);
            let _e40 = percent_1;
            let _e41 = percent_1;
            let _e42 = percent_1;
            weight_1 = (4f * (_e40 - (_e41 * _e42)));
            let _e47 = texCoord_1;
            let _e48 = speed_3;
            let _e49 = percent_1;
            newuv_1 = (_e47 + (_e48 * _e49));
            let _e53 = newuv_1;
            newuv_1 = fract(_e53);
            let _e55 = newuv_1;
            let _e56 = glt_getToColor(_e55);
            c_1 = _e56;
            let _e58 = color_1;
            let _e59 = c_1;
            let _e61 = c_1;
            let _e64 = weight_1;
            color_1 = (_e58 + ((_e59.xyz * _e61.w) * _e64));
            let _e67 = alpha_1;
            let _e68 = c_1;
            let _e70 = weight_1;
            alpha_1 = (_e67 + (_e68.w * _e70));
            let _e73 = total_1;
            let _e74 = weight_1;
            total_1 = (_e73 + _e74);
        }
        continuing {
            let _e30 = t_1;
            t_1 = (_e30 + 1f);
        }
    }
    let _e76 = color_1;
    let _e77 = alpha_1;
    let _e81 = (_e76 / vec3(max(_e77, 0.00001f)));
    let _e82 = alpha_1;
    let _e83 = total_1;
    return vec4<f32>(_e81.x, _e81.y, _e81.z, (_e82 / _e83));
}

fn glt_A(aA1_: f32, aA2_: f32) -> f32 {
    var aA1_1: f32;
    var aA2_1: f32;

    aA1_1 = aA1_;
    aA2_1 = aA2_;
    let _e9 = aA2_1;
    let _e13 = aA1_1;
    return ((1f - (3f * _e9)) + (3f * _e13));
}

fn glt_B(aA1_2: f32, aA2_2: f32) -> f32 {
    var aA1_3: f32;
    var aA2_3: f32;

    aA1_3 = aA1_2;
    aA2_3 = aA2_2;
    let _e8 = aA2_3;
    let _e11 = aA1_3;
    return ((3f * _e8) - (6f * _e11));
}

fn glt_C(aA1_4: f32) -> f32 {
    var aA1_5: f32;

    aA1_5 = aA1_4;
    let _e6 = aA1_5;
    return (3f * _e6);
}

fn glt_GetSlope(aT: f32, aA1_6: f32, aA2_4: f32) -> f32 {
    var aT_1: f32;
    var aA1_7: f32;
    var aA2_5: f32;

    aT_1 = aT;
    aA1_7 = aA1_6;
    aA2_5 = aA2_4;
    let _e10 = aA1_7;
    let _e11 = aA2_5;
    let _e12 = glt_A(_e10, _e11);
    let _e14 = aT_1;
    let _e16 = aT_1;
    let _e19 = aA1_7;
    let _e20 = aA2_5;
    let _e21 = glt_B(_e19, _e20);
    let _e23 = aT_1;
    let _e26 = aA1_7;
    let _e27 = glt_C(_e26);
    return (((((3f * _e12) * _e14) * _e16) + ((2f * _e21) * _e23)) + _e27);
}

fn glt_CalcBezier(aT_2: f32, aA1_8: f32, aA2_6: f32) -> f32 {
    var aT_3: f32;
    var aA1_9: f32;
    var aA2_7: f32;

    aT_3 = aT_2;
    aA1_9 = aA1_8;
    aA2_7 = aA2_6;
    let _e9 = aA1_9;
    let _e10 = aA2_7;
    let _e11 = glt_A(_e9, _e10);
    let _e12 = aT_3;
    let _e14 = aA1_9;
    let _e15 = aA2_7;
    let _e16 = glt_B(_e14, _e15);
    let _e18 = aT_3;
    let _e20 = aA1_9;
    let _e21 = glt_C(_e20);
    let _e23 = aT_3;
    return (((((_e11 * _e12) + _e16) * _e18) + _e21) * _e23);
}

fn glt_GetTForX(aX: f32, mX1_: f32, mX2_: f32) -> f32 {
    var aX_1: f32;
    var mX1_1: f32;
    var mX2_1: f32;
    var aGuessT: f32;
    var i: i32 = 0i;
    var currentSlope: f32;
    var currentX: f32;

    aX_1 = aX;
    mX1_1 = mX1_;
    mX2_1 = mX2_;
    let _e9 = aX_1;
    aGuessT = _e9;
    loop {
        let _e13 = i;
        if !((_e13 < 4i)) {
            break;
        }
        {
            let _e20 = aGuessT;
            let _e21 = mX1_1;
            let _e22 = mX2_1;
            let _e23 = glt_GetSlope(_e20, _e21, _e22);
            currentSlope = _e23;
            let _e25 = currentSlope;
            if (_e25 == 0f) {
                let _e28 = aGuessT;
                return _e28;
            }
            let _e29 = aGuessT;
            let _e30 = mX1_1;
            let _e31 = mX2_1;
            let _e32 = glt_CalcBezier(_e29, _e30, _e31);
            let _e33 = aX_1;
            currentX = (_e32 - _e33);
            let _e36 = aGuessT;
            let _e37 = currentX;
            let _e38 = currentSlope;
            aGuessT = (_e36 - (_e37 / _e38));
        }
        continuing {
            let _e17 = i;
            i = (_e17 + 1i);
        }
    }
    let _e41 = aGuessT;
    return _e41;
}

fn glt_KeySpline(aX_2: f32, mX1_2: f32, mY1_: f32, mX2_2: f32, mY2_: f32) -> f32 {
    var aX_3: f32;
    var mX1_3: f32;
    var mY1_1: f32;
    var mX2_3: f32;
    var mY2_1: f32;

    aX_3 = aX_2;
    mX1_3 = mX1_2;
    mY1_1 = mY1_;
    mX2_3 = mX2_2;
    mY2_1 = mY2_;
    let _e13 = mX1_3;
    let _e14 = mY1_1;
    let _e16 = mX2_3;
    let _e17 = mY2_1;
    if ((_e13 == _e14) && (_e16 == _e17)) {
        let _e20 = aX_3;
        return _e20;
    }
    let _e21 = aX_3;
    let _e22 = mX1_3;
    let _e23 = mX2_3;
    let _e24 = glt_GetTForX(_e21, _e22, _e23);
    let _e25 = mY1_1;
    let _e26 = mY2_1;
    let _e27 = glt_CalcBezier(_e24, _e25, _e26);
    return _e27;
}

fn glt_normpdf(x: f32) -> f32 {
    var x_1: f32;
    var d: f32;

    x_1 = x;
    let _e5 = x_1;
    d = (_e5 - 0.5f);
    let _e11 = d;
    let _e13 = d;
    return exp(((-20f * _e11) * _e13));
}

fn glt_rotateUv(uv: vec2<f32>, angle: f32, anchor: vec2<f32>, zDirection: f32) -> vec2<f32> {
    var uv_1: vec2<f32>;
    var angle_1: f32;
    var anchor_1: vec2<f32>;
    var zDirection_1: f32;
    var s: f32;
    var c_2: f32;
    var m: mat2x2<f32>;

    uv_1 = uv;
    angle_1 = angle;
    anchor_1 = anchor;
    zDirection_1 = zDirection;
    let _e11 = uv_1;
    let _e12 = anchor_1;
    uv_1 = (_e11 - _e12);
    let _e14 = angle_1;
    s = sin(_e14);
    let _e17 = angle_1;
    c_2 = cos(_e17);
    let _e20 = c_2;
    let _e21 = s;
    let _e23 = s;
    let _e24 = c_2;
    m = mat2x2<f32>(vec2<f32>(_e20, -(_e21)), vec2<f32>(_e23, _e24));
    let _e29 = m;
    let _e30 = uv_1;
    uv_1 = (_e29 * _e30);
    let _e32 = uv_1;
    let _e33 = anchor_1;
    uv_1 = (_e32 + _e33);
    let _e35 = uv_1;
    return _e35;
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var myst: vec2<f32>;
    var animationTime: f32;
    var easingTime: f32;
    var blur: f32;
    var r: f32 = 0f;
    var rotation: f32 = 3.14159f;
    var mystCurrent: vec2<f32>;
    var timeInterval: f32 = 0.0334f;
    var mystNext: vec2<f32>;
    var speed_4: vec2<f32>;

    uv_3 = uv_2;
    let _e5 = uv_3;
    myst = _e5;
    let _e7 = glt_progress;
    animationTime = _e7;
    let _e9 = animationTime;
    let _e14 = glt_KeySpline(_e9, 0.68f, 0.01f, 0.17f, 0.98f);
    easingTime = _e14;
    let _e16 = easingTime;
    let _e17 = glt_normpdf(_e16);
    blur = (max((_e17 - 0.006737947f), 0f) / 0.99326205f);
    let _e39 = easingTime;
    if (_e39 <= 0.5f) {
        {
            let _e42 = rotation;
            let _e43 = easingTime;
            r = (_e42 * _e43);
        }
    } else {
        {
            let _e45 = rotation;
            let _e47 = rotation;
            let _e48 = easingTime;
            r = (-(_e45) + (_e47 * _e48));
        }
    }
    let _e51 = myst;
    mystCurrent = _e51;
    let _e54 = mystCurrent;
    let _e57 = glt_ratio;
    mystCurrent.y = (_e54.y * (1f / _e57));
    let _e60 = mystCurrent;
    let _e61 = r;
    let _e67 = glt_rotateUv(_e60, _e61, vec2<f32>(1f, 0f), -1f);
    mystCurrent = _e67;
    let _e69 = mystCurrent;
    let _e71 = glt_ratio;
    mystCurrent.y = (_e69.y * _e71);
    let _e77 = easingTime;
    if (_e77 <= 0.5f) {
        {
            let _e80 = rotation;
            let _e81 = easingTime;
            let _e82 = timeInterval;
            r = (_e80 * (_e81 + _e82));
        }
    } else {
        {
            let _e85 = rotation;
            let _e87 = rotation;
            let _e88 = easingTime;
            let _e89 = timeInterval;
            r = (-(_e85) + (_e87 * (_e88 + _e89)));
        }
    }
    let _e93 = myst;
    mystNext = _e93;
    let _e96 = mystNext;
    let _e99 = glt_ratio;
    mystNext.y = (_e96.y * (1f / _e99));
    let _e102 = mystNext;
    let _e103 = r;
    let _e109 = glt_rotateUv(_e102, _e103, vec2<f32>(1f, 0f), -1f);
    mystNext = _e109;
    let _e111 = mystNext;
    let _e113 = glt_ratio;
    mystNext.y = (_e111.y * _e113);
    let _e115 = mystNext;
    let _e116 = mystCurrent;
    let _e118 = timeInterval;
    let _e121 = blur;
    speed_4 = ((((_e115 - _e116) / vec2(_e118)) * _e121) * 0.5f);
    let _e126 = easingTime;
    if (_e126 <= 0.5f) {
        {
            let _e129 = mystCurrent;
            let _e130 = speed_4;
            let _e131 = glt_motionBlurFrom(_e129, _e130);
            return _e131;
        }
    } else {
        {
            let _e132 = mystCurrent;
            let _e133 = speed_4;
            let _e134 = glt_motionBlurTo(_e132, _e133);
            return _e134;
        }
    }
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
