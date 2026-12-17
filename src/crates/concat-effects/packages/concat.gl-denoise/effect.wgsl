// SPDX-License-Identifier: MIT
// Denoise from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_steps: f32 = 28f;

const glt_grain: f32 = 150f;

const glt_strength: f32 = 0.8f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash3_(p_4: vec3<f32>) -> vec3<f32> {
    var p_5: vec3<f32>;

    p_5 = p_4;
    let _e8 = p_5;
    p_5 = fract((_e8 * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e15 = p_5;
    let _e16 = p_5;
    let _e17 = p_5;
    p_5 = (_e15 + vec3(dot(_e16, (_e17.yxz + vec3(33.33f)))));
    let _e25 = p_5;
    let _e27 = p_5;
    let _e30 = p_5;
    return fract(((_e25.xxy + _e27.yxx) * _e30.zyx));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e10 = v_1;
    let _e12 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e10 - (floor((_e10 / _e12)) * _e12)))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var sigma: f32;
    var signal: f32;
    var m: f32;
    var r: f32;
    var cell: vec2<f32>;
    var spin: f32;
    var a0_: vec4<f32>;
    var b0_: vec4<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var i: i32 = 1i;
    var fi: f32;
    var t: f32;
    var s: vec2<f32>;
    var x0_: vec4<f32>;
    var k: f32;
    var n: vec3<f32>;
    var x: vec3<f32>;

    uv_1 = uv;
    let _e9 = glt_progress;
    sigma = (glt_strength * sin((3.1415927f * _e9)));
    let _e15 = sigma;
    let _e16 = sigma;
    signal = sqrt(max((1f - (_e15 * _e16)), 0f));
    let _e25 = glt_progress;
    m = smoothstep(0.18f, 0.74f, _e25);
    let _e29 = sigma;
    let _e31 = sigma;
    r = ((0.12f * _e29) * _e31);
    let _e34 = uv_1;
    let _e35 = glt_ratio;
    cell = floor(((_e34 * vec2<f32>(_e35, 1f)) * glt_grain));
    let _e43 = cell;
    let _e49 = glt_hash3_(vec3<f32>(_e43.x, _e43.y, -5f));
    spin = (6.2831855f * _e49.x);
    let _e53 = uv_1;
    let _e54 = glt_getFromColor(_e53);
    a0_ = _e54;
    let _e56 = uv_1;
    let _e57 = glt_getToColor(_e56);
    b0_ = _e57;
    let _e59 = a0_;
    a = _e59;
    let _e61 = b0_;
    b = _e61;
    loop {
        let _e65 = i;
        if !((_e65 < 13i)) {
            break;
        }
        {
            let _e72 = i;
            fi = f32(_e72);
            let _e75 = fi;
            let _e78 = spin;
            t = ((_e75 * 2.39996f) + _e78);
            let _e81 = uv_1;
            let _e82 = r;
            let _e83 = fi;
            let _e88 = t;
            let _e90 = glt_ratio;
            let _e92 = t;
            let _e97 = glt_mirror((_e81 + ((_e82 * sqrt((_e83 / 12f))) * vec2<f32>((cos(_e88) / _e90), sin(_e92)))));
            s = _e97;
            let _e99 = a;
            let _e100 = s;
            let _e101 = glt_getFromColor(_e100);
            a = (_e99 + _e101);
            let _e103 = b;
            let _e104 = s;
            let _e105 = glt_getToColor(_e104);
            b = (_e103 + _e105);
        }
        continuing {
            let _e69 = i;
            i = (_e69 + 1i);
        }
    }
    let _e107 = a;
    let _e108 = b;
    let _e109 = m;
    x0_ = (mix(_e107, _e108, vec4(_e109)) / vec4(13f));
    let _e116 = glt_progress;
    k = floor((_e116 * glt_steps));
    let _e120 = cell;
    let _e121 = k;
    let _e125 = glt_hash3_(vec3<f32>(_e120.x, _e120.y, _e121));
    let _e126 = cell;
    let _e129 = (_e126 + vec2(17f));
    let _e130 = k;
    let _e136 = glt_hash3_(vec3<f32>(_e129.x, _e129.y, (_e130 + 3.1f)));
    let _e138 = cell;
    let _e141 = (_e138 - vec2(9f));
    let _e142 = k;
    let _e148 = glt_hash3_(vec3<f32>(_e141.x, _e141.y, (_e142 + 7.7f)));
    n = (((_e125 + _e136) + _e148) - vec3(1.5f));
    let _e154 = signal;
    let _e155 = x0_;
    let _e163 = sigma;
    let _e166 = n;
    x = ((_e154 * ((_e155.xyz * 2f) - vec3(1f))) + ((_e163 * 1.1f) * _e166));
    let _e170 = x;
    let _e180 = clamp(((_e170 * 0.5f) + vec3(0.5f)), vec3(0f), vec3(1f));
    let _e181 = x0_;
    return vec4<f32>(_e180.x, _e180.y, _e180.z, _e181.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
