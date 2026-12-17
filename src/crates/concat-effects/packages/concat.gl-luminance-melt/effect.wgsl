// SPDX-License-Identifier: MIT
// LuminanceMelt from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by 0gust1; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: bool = true;

const glt_l_threshold: f32 = 0.8f;

const glt_above: bool = false;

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
    let _e8 = co_1;
    return fract((sin(dot(_e8.xy, vec2<f32>(12.9898f, 78.233f))) * 43758.547f));
}

fn glt_mod289_(x: vec3<f32>) -> vec3<f32> {
    var x_1: vec3<f32>;

    x_1 = x;
    let _e8 = x_1;
    let _e9 = x_1;
    return (_e8 - (floor((_e9 * 0.0034602077f)) * 289f));
}

fn glt_mod289_1(x_2: vec2<f32>) -> vec2<f32> {
    var x_3: vec2<f32>;

    x_3 = x_2;
    let _e8 = x_3;
    let _e9 = x_3;
    return (_e8 - (floor((_e9 * 0.0034602077f)) * 289f));
}

fn glt_permute(x_4: vec3<f32>) -> vec3<f32> {
    var x_5: vec3<f32>;

    x_5 = x_4;
    let _e8 = x_5;
    let _e14 = x_5;
    let _e16 = glt_mod289_((((_e8 * 34f) + vec3(1f)) * _e14));
    return _e16;
}

fn glt_snoise(v: vec2<f32>) -> f32 {
    var v_1: vec2<f32>;
    var C: vec4<f32> = vec4<f32>(0.21132487f, 0.36602542f, -0.57735026f, 0.024390243f);
    var i: vec2<f32>;
    var x0_: vec2<f32>;
    var i1_: vec2<f32>;
    var local: vec2<f32>;
    var x12_: vec4<f32>;
    var p_4: vec3<f32>;
    var m: vec3<f32>;
    var x_6: vec3<f32>;
    var h: vec3<f32>;
    var ox: vec3<f32>;
    var a0_: vec3<f32>;
    var g: vec3<f32>;

    v_1 = v;
    let _e15 = v_1;
    let _e16 = v_1;
    let _e17 = C;
    i = floor((_e15 + vec2(dot(_e16, _e17.yy))));
    let _e24 = v_1;
    let _e25 = i;
    let _e27 = i;
    let _e28 = C;
    x0_ = ((_e24 - _e25) + vec2(dot(_e27, _e28.xx)));
    let _e35 = x0_;
    let _e37 = x0_;
    if (_e35.x > _e37.y) {
        local = vec2<f32>(1f, 0f);
    } else {
        local = vec2<f32>(0f, 1f);
    }
    let _e47 = local;
    i1_ = _e47;
    let _e48 = x0_;
    let _e50 = C;
    x12_ = (_e48.xyxy + _e50.xxzz);
    let _e54 = x12_;
    let _e56 = x12_;
    let _e58 = i1_;
    let _e59 = (_e56.xy - _e58);
    x12_.x = _e59.x;
    x12_.y = _e59.y;
    let _e64 = i;
    let _e65 = glt_mod289_1(_e64);
    i = _e65;
    let _e66 = i;
    let _e69 = i1_;
    let _e75 = glt_permute((vec3(_e66.y) + vec3<f32>(0f, _e69.y, 1f)));
    let _e76 = i;
    let _e81 = i1_;
    let _e86 = glt_permute(((_e75 + vec3(_e76.x)) + vec3<f32>(0f, _e81.x, 1f)));
    p_4 = _e86;
    let _e89 = x0_;
    let _e90 = x0_;
    let _e92 = x12_;
    let _e94 = x12_;
    let _e97 = x12_;
    let _e99 = x12_;
    m = max((vec3(0.5f) - vec3<f32>(dot(_e89, _e90), dot(_e92.xy, _e94.xy), dot(_e97.zw, _e99.zw))), vec3(0f));
    let _e109 = m;
    let _e110 = m;
    m = (_e109 * _e110);
    let _e112 = m;
    let _e113 = m;
    m = (_e112 * _e113);
    let _e116 = p_4;
    let _e117 = C;
    x_6 = ((2f * fract((_e116 * _e117.www))) - vec3(1f));
    let _e126 = x_6;
    h = (abs(_e126) - vec3(0.5f));
    let _e132 = x_6;
    ox = floor((_e132 + vec3(0.5f)));
    let _e138 = x_6;
    let _e139 = ox;
    a0_ = (_e138 - _e139);
    let _e142 = m;
    let _e145 = a0_;
    let _e146 = a0_;
    let _e148 = h;
    let _e149 = h;
    m = (_e142 * (vec3(1.7928429f) - (0.85373473f * ((_e145 * _e146) + (_e148 * _e149)))));
    let _e158 = a0_;
    let _e160 = x0_;
    let _e163 = h;
    let _e165 = x0_;
    g.x = ((_e158.x * _e160.x) + (_e163.x * _e165.y));
    let _e169 = g;
    let _e171 = a0_;
    let _e173 = x12_;
    let _e176 = h;
    let _e178 = x12_;
    let _e181 = ((_e171.yz * _e173.xz) + (_e176.yz * _e178.yw));
    g.y = _e181.x;
    g.z = _e181.y;
    let _e187 = m;
    let _e188 = g;
    return (130f * dot(_e187, _e188));
}

fn glt_luminance(color: vec4<f32>) -> f32 {
    var color_1: vec4<f32>;

    color_1 = color;
    let _e8 = color_1;
    let _e12 = color_1;
    let _e17 = color_1;
    return (((_e8.x * 0.299f) + (_e12.y * 0.587f)) + (_e17.z * 0.114f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var center: vec2<f32> = vec2<f32>(1f, 1f);
    var p_5: vec2<f32>;
    var x_7: f32;
    var dist: f32;
    var r: f32;
    var m_1: f32;
    var local_1: f32;
    var local_2: f32;

    uv_1 = uv;
    let _e13 = uv_1;
    p_5 = (_e13.xy / vec2(1f));
    {
        let _e20 = glt_progress;
        x_7 = _e20;
        let _e22 = center;
        let _e23 = p_5;
        let _e25 = glt_progress;
        let _e26 = p_5;
        let _e30 = glt_snoise(vec2<f32>(_e26.x, 0f));
        dist = (distance(_e22, _e23) - (_e25 * exp(_e30)));
        let _e35 = x_7;
        let _e36 = p_5;
        let _e40 = glt_rand(vec2<f32>(_e36.x, 0.1f));
        r = (_e35 - _e40);
        if glt_above {
            {
                let _e44 = dist;
                let _e45 = r;
                let _e47 = p_5;
                let _e48 = glt_getFromColor(_e47);
                let _e49 = glt_luminance(_e48);
                if ((_e44 <= _e45) && (_e49 > glt_l_threshold)) {
                    local_1 = 1f;
                } else {
                    let _e53 = glt_progress;
                    let _e54 = glt_progress;
                    let _e56 = glt_progress;
                    local_1 = ((_e53 * _e54) * _e56);
                }
                let _e59 = local_1;
                m_1 = _e59;
            }
        } else {
            {
                let _e60 = dist;
                let _e61 = r;
                let _e63 = p_5;
                let _e64 = glt_getFromColor(_e63);
                let _e65 = glt_luminance(_e64);
                if ((_e60 <= _e61) && (_e65 < glt_l_threshold)) {
                    local_2 = 1f;
                } else {
                    let _e69 = glt_progress;
                    let _e70 = glt_progress;
                    let _e72 = glt_progress;
                    local_2 = ((_e69 * _e70) * _e72);
                }
                let _e75 = local_2;
                m_1 = _e75;
            }
        }
        let _e76 = p_5;
        let _e77 = glt_getFromColor(_e76);
        let _e78 = p_5;
        let _e79 = glt_getToColor(_e78);
        let _e80 = m_1;
        return mix(_e77, _e79, vec4(_e80));
    }
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
