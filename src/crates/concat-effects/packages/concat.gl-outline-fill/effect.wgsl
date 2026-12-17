// SPDX-License-Identifier: MIT
// OutlineFill from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_reach: f32 = 0.25f;

const glt_threshold: f32 = 0.4f;

const glt_TAPS: i32 = 30i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_luma(c: vec4<f32>) -> f32 {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e8 = c_1;
    let _e15 = c_1;
    let _e20 = c_1;
    return ((dot(_e8.xyz, vec3<f32>(0.299f, 0.587f, 0.114f)) * _e15.w) + (0.3f * (1f - _e20.w)));
}

fn glt_hash(v: vec2<f32>) -> f32 {
    var v_1: vec2<f32>;
    var v3_: vec3<f32>;

    v_1 = v;
    let _e8 = v_1;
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

fn glt_vnoise(v_2: vec2<f32>) -> f32 {
    var v_3: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    v_3 = v_2;
    let _e8 = v_3;
    i = floor(_e8);
    let _e11 = v_3;
    f = fract(_e11);
    let _e14 = f;
    let _e15 = f;
    let _e19 = f;
    f = ((_e14 * _e15) * (vec2(3f) - (2f * _e19)));
    let _e24 = i;
    let _e25 = glt_hash(_e24);
    let _e26 = i;
    let _e31 = glt_hash((_e26 + vec2<f32>(1f, 0f)));
    let _e32 = f;
    let _e35 = i;
    let _e40 = glt_hash((_e35 + vec2<f32>(0f, 1f)));
    let _e41 = i;
    let _e46 = glt_hash((_e41 + vec2<f32>(1f, 1f)));
    let _e47 = f;
    let _e50 = f;
    return mix(mix(_e25, _e31, _e32.x), mix(_e40, _e46, _e47.x), _e50.y);
}

fn glt_fold(v_4: vec2<f32>) -> vec2<f32> {
    var v_5: vec2<f32>;

    v_5 = v_4;
    let _e10 = v_5;
    let _e12 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e10 - (floor((_e10 / _e12)) * _e12)))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var b: vec4<f32>;
    var l0_: f32;
    var th: f32;
    var e: f32;
    var front: f32;
    var m: f32;
    var wet: f32;
    var diff: f32 = 0f;
    var spin: f32;
    var dir: vec2<f32>;
    var turn: mat2x2<f32> = mat2x2<f32>(vec2<f32>(-0.73736f, 0.67549f), vec2<f32>(-0.67549f, -0.73736f));
    var i_1: i32 = 0i;
    var f_1: f32;
    var r: f32;
    var l: f32;
    var hit: f32;
    var rim: f32;

    uv_1 = uv;
    let _e8 = uv_1;
    let _e9 = glt_getToColor(_e8);
    b = _e9;
    let _e11 = b;
    let _e12 = glt_luma(_e11);
    l0_ = _e12;
    th = mix(0.02f, 0.24f, 0.4f);
    let _e22 = glt_progress;
    let _e23 = glt_progress;
    let _e24 = glt_progress;
    let _e28 = glt_progress;
    e = mix(_e22, ((_e23 * _e24) * (3f - (2f * _e28))), 0.5f);
    let _e38 = e;
    front = mix(-0.1f, 1.12f, _e38);
    let _e43 = front;
    m = smoothstep(0.88f, 1.12f, _e43);
    let _e48 = front;
    wet = smoothstep(0.88f, 1.12f, (_e48 - 0.12f));
    let _e56 = uv_1;
    let _e57 = glt_ratio;
    let _e63 = glt_vnoise(((_e56 * vec2<f32>(_e57, 1f)) * 6f));
    spin = (3.1416f * _e63);
    let _e66 = spin;
    let _e68 = spin;
    dir = vec2<f32>(cos(_e66), sin(_e68));
    loop {
        let _e85 = i_1;
        if !((_e85 < glt_TAPS)) {
            break;
        }
        {
            let _e91 = i_1;
            f_1 = ((f32(_e91) + 0.5f) / 30f);
            let _e101 = f_1;
            let _e103 = f_1;
            r = (0.01f + ((0.99f * _e101) * sqrt(_e103)));
            let _e108 = uv_1;
            let _e109 = r;
            let _e111 = dir;
            let _e113 = glt_ratio;
            let _e115 = dir;
            let _e120 = glt_fold((_e108 + ((glt_reach * _e109) * vec2<f32>((_e111.x / _e113), _e115.y))));
            let _e121 = glt_getToColor(_e120);
            let _e122 = glt_luma(_e121);
            l = _e122;
            let _e124 = turn;
            let _e125 = dir;
            dir = (_e124 * _e125);
            let _e127 = diff;
            let _e128 = l;
            let _e129 = l0_;
            diff = mix(_e127, abs((_e128 - _e129)), 0.2f);
            let _e134 = th;
            let _e137 = th;
            let _e138 = diff;
            hit = smoothstep((_e134 * 0.3f), _e137, _e138);
            let _e141 = m;
            let _e142 = hit;
            let _e143 = r;
            let _e146 = r;
            let _e149 = front;
            m = max(_e141, (_e142 * smoothstep((_e143 - 0.1f), (_e146 + 0.1f), _e149)));
            let _e153 = wet;
            let _e154 = hit;
            let _e155 = r;
            let _e158 = r;
            let _e161 = front;
            wet = max(_e153, (_e154 * smoothstep((_e155 - 0.1f), (_e158 + 0.1f), (_e161 - 0.12f))));
        }
        continuing {
            let _e88 = i_1;
            i_1 = (_e88 + 1i);
        }
    }
    let _e167 = m;
    let _e168 = wet;
    let _e175 = glt_progress;
    rim = (max((_e167 - _e168), 0f) * (1f - smoothstep(0.8f, 1f, _e175)));
    let _e180 = b;
    let _e182 = b;
    let _e186 = rim;
    let _e189 = (_e182.xyz * (1f - (0.25f * _e186)));
    b.x = _e189.x;
    b.y = _e189.y;
    b.z = _e189.z;
    let _e196 = uv_1;
    let _e197 = glt_getFromColor(_e196);
    let _e198 = b;
    let _e199 = m;
    return mix(_e197, _e198, vec4(_e199));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
