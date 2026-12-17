// SPDX-License-Identifier: MIT
// HeatHaze from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_strength: f32 = 0.04f;

const glt_scale: f32 = 6f;

const glt_speed: f32 = 2f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e10 = v_1;
    let _e12 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e10 - (floor((_e10 / _e12)) * _e12)))));
}

fn glt_hash12_(v_2: vec2<f32>) -> f32 {
    var v_3: vec2<f32>;
    var v3_: vec3<f32>;

    v_3 = v_2;
    let _e8 = v_3;
    v3_ = fract((vec3<f32>(_e8.xyx) * 0.1031f));
    let _e15 = v3_;
    let _e16 = v3_;
    let _e17 = v3_;
    v3_ = (_e15 + vec3(dot(_e16, (_e17.yzx + vec3(33.33f)))));
    let _e25 = v3_;
    let _e27 = v3_;
    let _e30 = v3_;
    return fract(((_e25.x + _e27.y) * _e30.z));
}

fn glt_vnoise(v_4: vec2<f32>) -> f32 {
    var v_5: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    v_5 = v_4;
    let _e8 = v_5;
    i = floor(_e8);
    let _e11 = v_5;
    f = fract(_e11);
    let _e14 = f;
    let _e15 = f;
    let _e19 = f;
    f = ((_e14 * _e15) * (vec2(3f) - (2f * _e19)));
    let _e24 = i;
    let _e25 = glt_hash12_(_e24);
    let _e26 = i;
    let _e31 = glt_hash12_((_e26 + vec2<f32>(1f, 0f)));
    let _e32 = f;
    let _e35 = i;
    let _e40 = glt_hash12_((_e35 + vec2<f32>(0f, 1f)));
    let _e41 = i;
    let _e46 = glt_hash12_((_e41 + vec2<f32>(1f, 1f)));
    let _e47 = f;
    let _e50 = f;
    return mix(mix(_e25, _e31, _e32.x), mix(_e40, _e46, _e47.x), _e50.y);
}

fn glt_fbm(v_6: vec2<f32>) -> f32 {
    var v_7: vec2<f32>;
    var sum: f32 = 0f;
    var amp: f32 = 0.5f;
    var i_1: i32 = 0i;

    v_7 = v_6;
    loop {
        let _e14 = i_1;
        if !((_e14 < 4i)) {
            break;
        }
        {
            let _e21 = sum;
            let _e22 = amp;
            let _e23 = v_7;
            let _e24 = glt_vnoise(_e23);
            sum = (_e21 + (_e22 * _e24));
            let _e35 = v_7;
            v_7 = ((mat2x2<f32>(vec2<f32>(1.6f, 1.2f), vec2<f32>(-1.2f, 1.6f)) * _e35) + vec2(5.3f));
            let _e40 = amp;
            amp = (_e40 * 0.5f);
        }
        continuing {
            let _e18 = i_1;
            i_1 = (_e18 + 1i);
        }
    }
    let _e43 = sum;
    return (((_e43 / 0.9375f) - 0.5f) * 3f);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var PI: f32 = 3.1415927f;
    var p_4: f32;
    var amount: f32;
    var t: f32;
    var q: vec2<f32>;
    var w: vec2<f32>;
    var offset: vec2<f32>;
    var ground: f32;
    var d: vec2<f32>;
    var m: f32;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var c: vec4<f32>;
    var local: vec4<f32>;

    uv_1 = uv;
    let _e10 = glt_progress;
    p_4 = _e10;
    let _e12 = PI;
    let _e13 = p_4;
    amount = sin((_e12 * _e13));
    let _e17 = p_4;
    t = (_e17 * glt_speed);
    let _e20 = uv_1;
    let _e22 = glt_ratio;
    let _e24 = uv_1;
    q = (vec2<f32>((_e20.x * _e22), (_e24.y * 2.5f)) * glt_scale);
    let _e32 = q;
    let _e34 = t;
    q.y = (_e32.y - (_e34 * glt_scale));
    let _e37 = q;
    let _e41 = t;
    let _e44 = glt_fbm(((_e37 * 0.35f) + vec2<f32>(0f, _e41)));
    let _e45 = q;
    let _e49 = t;
    let _e53 = glt_fbm(((_e45 * 0.35f) + vec2<f32>(7.1f, -(_e49))));
    w = vec2<f32>(_e44, _e53);
    let _e56 = q;
    let _e58 = w;
    q = (_e56 + (1.5f * _e58));
    let _e61 = q;
    let _e62 = glt_fbm(_e61);
    let _e64 = q;
    let _e69 = glt_fbm((_e64 + vec2<f32>(3.7f, 1.9f)));
    offset = vec2<f32>(_e62, (0.5f * _e69));
    let _e75 = uv_1;
    ground = mix(1f, 0.3f, _e75.y);
    let _e79 = offset;
    let _e80 = amount;
    let _e82 = ground;
    let _e85 = glt_ratio;
    offset = (_e79 * (((glt_strength * _e80) * _e82) * vec2<f32>((1f / _e85), 1f)));
    let _e91 = uv_1;
    let _e92 = offset;
    let _e94 = glt_mirror((_e91 + _e92));
    d = _e94;
    let _e98 = p_4;
    m = smoothstep(0.3f, 0.7f, _e98);
    let _e101 = m;
    if (_e101 <= 0f) {
        let _e104 = d;
        let _e105 = glt_getFromColor(_e104);
        return _e105;
    }
    let _e106 = m;
    if (_e106 >= 1f) {
        let _e109 = d;
        let _e110 = glt_getToColor(_e109);
        return _e110;
    }
    let _e111 = d;
    let _e112 = glt_getFromColor(_e111);
    a = _e112;
    let _e114 = d;
    let _e115 = glt_getToColor(_e114);
    b = _e115;
    let _e117 = a;
    let _e119 = a;
    let _e121 = (_e117.xyz * _e119.w);
    let _e122 = a;
    let _e128 = b;
    let _e130 = b;
    let _e132 = (_e128.xyz * _e130.w);
    let _e133 = b;
    let _e139 = m;
    c = mix(vec4<f32>(_e121.x, _e121.y, _e121.z, _e122.w), vec4<f32>(_e132.x, _e132.y, _e132.z, _e133.w), vec4(_e139));
    let _e143 = c;
    if (_e143.w > 0f) {
        let _e147 = c;
        let _e149 = c;
        let _e152 = (_e147.xyz / vec3(_e149.w));
        let _e153 = c;
        local = vec4<f32>(_e152.x, _e152.y, _e152.z, _e153.w);
    } else {
        local = vec4(0f);
    }
    let _e162 = local;
    return _e162;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
