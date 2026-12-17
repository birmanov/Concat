// SPDX-License-Identifier: MIT
// WhipPan from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: vec2<f32> = vec2<f32>(-1f, 0f);

const glt_blur: f32 = 0.4f;

const glt_SAMPLES: i32 = 24i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_strip(q: vec2<f32>, d: vec2<f32>) -> vec4<f32> {
    var q_1: vec2<f32>;
    var d_1: vec2<f32>;
    var qt: vec2<f32>;

    q_1 = q;
    d_1 = d;
    let _e10 = q_1;
    let _e11 = d_1;
    qt = (_e10 + _e11);
    let _e14 = q_1;
    let _e18 = d_1;
    let _e22 = d_1;
    let _e23 = d_1;
    if (dot((_e14 - vec2(0.5f)), -(_e18)) < (0.5f * dot(_e22, _e23))) {
        {
            let _e27 = q_1;
            let _e33 = glt_getFromColor(clamp(_e27, vec2(0f), vec2(1f)));
            return _e33;
        }
    }
    let _e34 = qt;
    let _e40 = glt_getToColor(clamp(_e34, vec2(0f), vec2(1f)));
    return _e40;
}

fn glt_rand(co: vec2<f32>) -> f32 {
    var co_1: vec2<f32>;

    co_1 = co;
    let _e8 = co_1;
    return fract((sin(dot(_e8, vec2<f32>(12.9898f, 78.233f))) * 43758.547f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var d_2: vec2<f32> = vec2<f32>(-1f, 0f);
    var p_4: f32;
    var h: f32;
    var e: f32;
    var local: f32;
    var pos: f32;
    var len: f32;
    var q_2: vec2<f32>;
    var jitter: f32;
    var color: vec3<f32> = vec3(0f);
    var alpha: f32 = 0f;
    var i: i32 = 0i;
    var t: f32;
    var c: vec4<f32>;

    uv_1 = uv;
    let _e16 = glt_progress;
    p_4 = _e16;
    let _e20 = p_4;
    h = (1f - abs(((2f * _e20) - 1f)));
    let _e28 = h;
    let _e32 = h;
    let _e34 = h;
    e = ((0.5f * _e28) * (0.1f + ((0.9f * _e32) * _e34)));
    let _e39 = p_4;
    if (_e39 < 0.5f) {
        let _e42 = e;
        local = _e42;
    } else {
        let _e44 = e;
        local = (1f - _e44);
    }
    let _e47 = local;
    pos = _e47;
    let _e49 = h;
    let _e53 = h;
    let _e55 = h;
    len = (((glt_blur * _e49) * (0.1f + ((2.7f * _e53) * _e55))) / 2.8f);
    let _e62 = uv_1;
    let _e63 = d_2;
    let _e64 = pos;
    q_2 = (_e62 - (_e63 * _e64));
    let _e68 = uv_1;
    let _e69 = glt_rand(_e68);
    jitter = _e69;
    loop {
        let _e78 = i;
        if !((_e78 < glt_SAMPLES)) {
            break;
        }
        {
            let _e84 = i;
            let _e86 = jitter;
            t = (((f32(_e84) + _e86) / 24f) - 0.5f);
            let _e94 = q_2;
            let _e95 = d_2;
            let _e96 = t;
            let _e98 = len;
            let _e101 = d_2;
            let _e102 = glt_strip((_e94 + ((_e95 * _e96) * _e98)), _e101);
            c = _e102;
            let _e104 = color;
            let _e105 = c;
            let _e107 = c;
            color = (_e104 + (_e105.xyz * _e107.w));
            let _e111 = alpha;
            let _e112 = c;
            alpha = (_e111 + _e112.w);
        }
        continuing {
            let _e81 = i;
            i = (_e81 + 1i);
        }
    }
    let _e115 = color;
    let _e116 = alpha;
    let _e120 = (_e115 / vec3(max(_e116, 0.00001f)));
    let _e121 = alpha;
    return vec4<f32>(_e120.x, _e120.y, _e120.z, (_e121 / 24f));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
