// SPDX-License-Identifier: MIT
// DiffuseDissolve from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_radius: f32 = 0.06f;

const glt_grainSize: f32 = 0.004f;

const glt_shimmer: f32 = 0.5f;

const glt_PI: f32 = 3.1415927f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash42_(p_4: vec2<f32>) -> vec4<f32> {
    var p_5: vec2<f32>;
    var p4_: vec4<f32>;

    p_5 = p_4;
    let _e9 = p_5;
    p4_ = fract((vec4<f32>(_e9.xyxy) * vec4<f32>(0.1031f, 0.103f, 0.0973f, 0.1099f)));
    let _e20 = p4_;
    let _e21 = p4_;
    let _e22 = p4_;
    p4_ = (_e20 + vec4(dot(_e21, (_e22.wzxy + vec4(33.33f)))));
    let _e30 = p4_;
    let _e32 = p4_;
    let _e35 = p4_;
    return fract(((_e30.xxyz + _e32.yzzw) * _e35.zywx));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e11 = v_1;
    let _e13 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e11 - (floor((_e11 / _e13)) * _e13)))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a: f32;
    var amount: f32;
    var cell: vec2<f32>;
    var h: vec4<f32>;
    var angle: f32;
    var dist: f32;
    var offset: vec2<f32>;
    var suv: vec2<f32>;
    var when: f32;
    var m: f32;

    uv_1 = uv;
    let _e11 = glt_progress;
    a = (1f - abs(((2f * _e11) - 1f)));
    let _e18 = a;
    let _e19 = a;
    let _e23 = a;
    amount = ((_e18 * _e19) * (3f - (2f * _e23)));
    let _e28 = uv_1;
    let _e29 = glt_ratio;
    cell = floor(((_e28 * vec2<f32>(_e29, 1f)) / vec2(0.004f)));
    let _e40 = cell;
    let _e41 = glt_hash42_(_e40);
    h = _e41;
    let _e46 = h;
    let _e49 = h;
    let _e55 = glt_progress;
    angle = (6.2831855f * (_e46.x + ((glt_shimmer * ((2f * _e49.w) - 1f)) * _e55)));
    let _e60 = amount;
    let _e64 = h;
    let _e66 = h;
    dist = (((glt_radius * _e60) * 0.5f) * (_e64.y + _e66.z));
    let _e71 = dist;
    let _e72 = angle;
    let _e74 = glt_ratio;
    let _e76 = angle;
    offset = (_e71 * vec2<f32>((cos(_e72) / _e74), sin(_e76)));
    let _e81 = uv_1;
    let _e82 = offset;
    let _e84 = glt_mirror((_e81 + _e82));
    suv = _e84;
    let _e88 = cell;
    let _e93 = glt_hash42_((_e88 + vec2<f32>(0.5f, 0.25f)));
    when = (0.3f + (0.4f * _e93.x));
    let _e98 = when;
    let _e101 = when;
    let _e104 = glt_progress;
    m = smoothstep((_e98 - 0.1f), (_e101 + 0.1f), _e104);
    let _e107 = m;
    if (_e107 <= 0f) {
        let _e110 = suv;
        let _e111 = glt_getFromColor(_e110);
        return _e111;
    }
    let _e112 = m;
    if (_e112 >= 1f) {
        let _e115 = suv;
        let _e116 = glt_getToColor(_e115);
        return _e116;
    }
    let _e117 = suv;
    let _e118 = glt_getFromColor(_e117);
    let _e119 = suv;
    let _e120 = glt_getToColor(_e119);
    let _e121 = m;
    return mix(_e118, _e120, vec4(_e121));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
