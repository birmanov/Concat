// SPDX-License-Identifier: MIT
// Choppy from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_waves: f32 = 1f;

const glt_size: f32 = 1f;

const glt_TAPS: i32 = 4i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e8 = p_5;
    p3_ = fract((vec3<f32>(_e8.xyx) * 0.1031f));
    let _e15 = p3_;
    let _e16 = p3_;
    let _e17 = p3_;
    p3_ = (_e15 + vec3(dot(_e16, (_e17.yzx + vec3(33.33f)))));
    let _e25 = p3_;
    let _e27 = p3_;
    let _e30 = p3_;
    return fract(((_e25.x + _e27.y) * _e30.z));
}

fn glt_noiseSlope(p_6: vec2<f32>) -> vec2<f32> {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;
    var u: vec2<f32>;
    var du: vec2<f32>;
    var a: f32;
    var b: f32;
    var c: f32;
    var d: f32;

    p_7 = p_6;
    let _e8 = p_7;
    i = floor(_e8);
    let _e11 = p_7;
    let _e12 = i;
    f = (_e11 - _e12);
    let _e15 = f;
    let _e16 = f;
    let _e18 = f;
    let _e20 = f;
    let _e21 = f;
    u = (((_e15 * _e16) * _e18) * ((_e20 * ((_e21 * 6f) - vec2(15f))) + vec2(10f)));
    let _e34 = f;
    let _e36 = f;
    let _e39 = f;
    let _e44 = f;
    du = ((((24f * _e34) * _e36) * (vec2(1f) - _e39)) * (vec2(1f) - _e44));
    let _e49 = i;
    let _e50 = glt_hash(_e49);
    a = _e50;
    let _e52 = i;
    let _e57 = glt_hash((_e52 + vec2<f32>(1f, 0f)));
    b = _e57;
    let _e59 = i;
    let _e64 = glt_hash((_e59 + vec2<f32>(0f, 1f)));
    c = _e64;
    let _e66 = i;
    let _e70 = glt_hash((_e66 + vec2(1f)));
    d = _e70;
    let _e72 = du;
    let _e73 = b;
    let _e74 = a;
    let _e76 = d;
    let _e77 = c;
    let _e79 = u;
    let _e82 = c;
    let _e83 = a;
    let _e85 = d;
    let _e86 = b;
    let _e88 = u;
    return (_e72 * vec2<f32>(mix((_e73 - _e74), (_e76 - _e77), _e79.y), mix((_e82 - _e83), (_e85 - _e86), _e88.x)));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e10 = v_1;
    let _e12 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e10 - (floor((_e10 / _e12)) * _e12)))));
}

fn glt_pm(c_1: vec4<f32>) -> vec4<f32> {
    var c_2: vec4<f32>;

    c_2 = c_1;
    let _e8 = c_2;
    let _e10 = c_2;
    let _e12 = (_e8.xyz * _e10.w);
    let _e13 = c_2;
    return vec4<f32>(_e12.x, _e12.y, _e12.z, _e13.w);
}

fn glt_swell(w: vec2<f32>, chop: f32) -> vec2<f32> {
    var w_1: vec2<f32>;
    var chop_1: f32;

    w_1 = w;
    chop_1 = chop;
    let _e10 = w_1;
    let _e14 = w_1;
    let _e18 = glt_noiseSlope((_e10 + (vec2<f32>(0.35f, 0.08f) * _e14.yx)));
    let _e19 = chop_1;
    let _e20 = w_1;
    let _e26 = w_1;
    let _e35 = glt_noiseSlope((((_e20 + (vec2<f32>(-0.4f, -0.1f) * _e26.yx)) * 2.1f) + vec2(5f)));
    return (_e18 + (_e19 * _e35));
}

fn glt_look(uv: vec2<f32>, e: f32) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var e_1: f32;
    var p_8: f32;
    var z: f32;
    var w_2: vec2<f32>;
    var chop_2: f32;
    var t: f32;
    var g: vec2<f32>;
    var s: f32;
    var o: vec2<f32>;
    var h: f32;
    var h2_: f32;
    var m: f32;
    var c_3: vec4<f32>;

    uv_1 = uv;
    e_1 = e;
    let _e10 = glt_progress;
    p_8 = _e10;
    let _e13 = uv_1;
    z = (1.35f - _e13.y);
    let _e17 = uv_1;
    let _e21 = glt_ratio;
    let _e23 = z;
    let _e31 = z;
    w_2 = (vec2<f32>(((((_e17.x - 0.5f) * _e21) / (_e23 + 0.1f)) * 3.2f), (-11f * log((_e31 + 0.4f)))) / vec2(1f));
    let _e46 = z;
    chop_2 = (0.95f * smoothstep(0.2f, 0.7f, _e46));
    let _e50 = p_8;
    t = (_e50 * 3.5f);
    let _e54 = w_2;
    let _e56 = t;
    let _e58 = t;
    let _e62 = chop_2;
    let _e63 = glt_swell((_e54 + vec2<f32>((0.4f * _e56), -(_e58))), _e62);
    g = _e63;
    let _e65 = g;
    let _e67 = w_2;
    let _e72 = t;
    let _e76 = t;
    let _e83 = chop_2;
    let _e84 = glt_swell((((_e67 * 1.17f) + vec2<f32>((-0.5f * _e72), (-0.6f * _e76))) + vec2(11f)), _e83);
    s = (_e65.y + _e84.y);
    let _e88 = e_1;
    let _e91 = g;
    let _e95 = s;
    let _e99 = z;
    o = ((glt_waves * _e88) * vec2<f32>((0.012f * _e91.x), ((0.075f * _e95) * (0.6f + (0.5f * _e99)))));
    let _e106 = p_8;
    h = (_e106 - 0.5f);
    let _e110 = h;
    let _e111 = h;
    h2_ = (_e110 * _e111);
    let _e117 = s;
    let _e119 = h;
    let _e123 = h;
    let _e125 = h2_;
    let _e127 = h2_;
    m = smoothstep(-0.1f, 0.1f, ((_e117 + (8.6f * _e119)) + (((60f * _e123) * _e125) * _e127)));
    let _e132 = uv_1;
    let _e133 = o;
    let _e135 = glt_mirror((_e132 + _e133));
    let _e136 = glt_getFromColor(_e135);
    let _e137 = glt_pm(_e136);
    let _e138 = uv_1;
    let _e139 = o;
    let _e143 = e_1;
    let _e147 = glt_mirror(((_e138 + _e139) + vec2<f32>(0f, (0.04f * _e143))));
    let _e148 = glt_getToColor(_e147);
    let _e149 = glt_pm(_e148);
    let _e150 = m;
    c_3 = mix(_e137, _e149, vec4(_e150));
    let _e154 = c_3;
    let _e156 = c_3;
    let _e160 = e_1;
    let _e162 = s;
    let _e169 = (_e156.xyz * (1f + ((0.1f * _e160) * clamp(_e162, -2f, 2f))));
    c_3.x = _e169.x;
    c_3.y = _e169.y;
    c_3.z = _e169.z;
    let _e176 = c_3;
    return _e176;
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var e_2: f32;
    var c_4: vec4<f32> = vec4(0f);
    var i_1: i32 = 0i;
    var k: f32;
    var local: vec4<f32>;

    uv_3 = uv_2;
    let _e10 = glt_progress;
    let _e15 = glt_progress;
    e_2 = (smoothstep(0f, 0.4f, _e10) * (1f - smoothstep(0.55f, 1f, _e15)));
    loop {
        let _e25 = i_1;
        if !((_e25 < glt_TAPS)) {
            break;
        }
        {
            let _e31 = i_1;
            k = (((f32(_e31) + 0.5f) / 4f) - 0.5f);
            let _e41 = c_4;
            let _e42 = uv_3;
            let _e45 = e_2;
            let _e51 = k;
            let _e53 = glt_ratio;
            let _e55 = k;
            let _e59 = e_2;
            let _e60 = glt_look((_e42 + ((0.0018f * min((6f * _e45), 1f)) * vec2<f32>(((0.4f * _e51) / _e53), _e55))), _e59);
            c_4 = (_e41 + _e60);
        }
        continuing {
            let _e28 = i_1;
            i_1 = (_e28 + 1i);
        }
    }
    let _e62 = c_4;
    if (_e62.w > 0f) {
        let _e66 = c_4;
        let _e68 = c_4;
        let _e74 = min((_e66.xyz / vec3(_e68.w)), vec3(1f));
        let _e75 = c_4;
        local = vec4<f32>(_e74.x, _e74.y, _e74.z, (_e75.w / 4f));
    } else {
        local = vec4(0f);
    }
    let _e87 = local;
    return _e87;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
