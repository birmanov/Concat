// SPDX-License-Identifier: MIT
// BurnThrough from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by liubailin2020@gmail.com; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_burnColor: vec3<f32> = vec3<f32>(1f, 0.5f, 0f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_random(st: vec2<f32>) -> f32 {
    var st_1: vec2<f32>;

    st_1 = st;
    let _e6 = st_1;
    return fract((sin(dot(_e6.xy, vec2<f32>(12.9898f, 78.233f))) * 43758.547f));
}

fn glt_noise(st_2: vec2<f32>) -> f32 {
    var st_3: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;
    var a: f32;
    var b: f32;
    var c: f32;
    var d: f32;
    var u: vec2<f32>;

    st_3 = st_2;
    let _e6 = st_3;
    i = floor(_e6);
    let _e9 = st_3;
    f = fract(_e9);
    let _e12 = i;
    let _e13 = glt_random(_e12);
    a = _e13;
    let _e15 = i;
    let _e20 = glt_random((_e15 + vec2<f32>(1f, 0f)));
    b = _e20;
    let _e22 = i;
    let _e27 = glt_random((_e22 + vec2<f32>(0f, 1f)));
    c = _e27;
    let _e29 = i;
    let _e34 = glt_random((_e29 + vec2<f32>(1f, 1f)));
    d = _e34;
    let _e36 = f;
    let _e37 = f;
    let _e41 = f;
    u = ((_e36 * _e37) * (vec2(3f) - (2f * _e41)));
    let _e47 = a;
    let _e48 = b;
    let _e49 = u;
    let _e52 = c;
    let _e53 = a;
    let _e55 = u;
    let _e59 = u;
    let _e64 = d;
    let _e65 = b;
    let _e67 = u;
    let _e70 = u;
    return ((mix(_e47, _e48, _e49.x) + (((_e52 - _e53) * _e55.y) * (1f - _e59.x))) + (((_e64 - _e65) * _e67.x) * _e70.y));
}

fn glt_fbm(st_4: vec2<f32>) -> f32 {
    var st_5: vec2<f32>;
    var value: f32 = 0f;
    var amplitude: f32 = 0.5f;
    var i_1: i32 = 0i;

    st_5 = st_4;
    loop {
        let _e12 = i_1;
        if !((_e12 < 4i)) {
            break;
        }
        {
            let _e19 = value;
            let _e20 = amplitude;
            let _e21 = st_5;
            let _e22 = glt_noise(_e21);
            value = (_e19 + (_e20 * _e22));
            let _e25 = st_5;
            st_5 = (_e25 * 2f);
            let _e28 = amplitude;
            amplitude = (_e28 * 0.5f);
        }
        continuing {
            let _e16 = i_1;
            i_1 = (_e16 + 1i);
        }
    }
    let _e31 = value;
    return _e31;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var from_: vec4<f32>;
    var to: vec4<f32>;
    var n: f32;
    var e: f32;
    var l: f32;
    var edge: f32;

    uv_1 = uv;
    let _e6 = uv_1;
    let _e7 = glt_getFromColor(_e6);
    from_ = _e7;
    let _e9 = uv_1;
    let _e10 = glt_getToColor(_e9);
    to = _e10;
    let _e12 = uv_1;
    let _e15 = glt_fbm((_e12 * 4f));
    n = _e15;
    let _e17 = glt_progress;
    e = ((_e17 * 1.05f) - 0.05f);
    let _e23 = e;
    let _e24 = e;
    let _e27 = n;
    l = smoothstep(_e23, (_e24 + 0.05f), _e27);
    let _e31 = l;
    let _e33 = l;
    edge = (((1f - _e31) * _e33) * 5f);
    let _e38 = to;
    let _e39 = from_;
    let _e40 = l;
    let _e57 = edge;
    return (mix(_e38, _e39, vec4(_e40)) + (vec4<f32>(1f, 0.5f, 0f, 0f) * _e57));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
