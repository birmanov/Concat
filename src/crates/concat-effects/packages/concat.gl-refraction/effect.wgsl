// SPDX-License-Identifier: MIT
// Refraction from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_strength: f32 = 0.15f;

const glt_scale: f32 = 2.5f;

const glt_dispersion: f32 = 0.5f;

const glt_brightness: f32 = 1f;

const glt_TAPS: i32 = 7i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_surface(q: vec2<f32>, t: f32) -> f32 {
    var q_1: vec2<f32>;
    var t_1: f32;
    var h: f32;

    q_1 = q;
    t_1 = t;
    let _e12 = q_1;
    let _e15 = q_1;
    let _e19 = t_1;
    let _e24 = q_1;
    let _e28 = t_1;
    q_1 = (_e12 + (0.45f * vec2<f32>(sin(((1.3f * _e15.y) + (0.9f * _e19))), sin(((1.1f * _e24.x) - (1.2f * _e28))))));
    let _e35 = q_1;
    let _e38 = t_1;
    let _e43 = q_1;
    let _e47 = t_1;
    h = (sin((_e35.x + (0.6f * _e38))) * sin(((1.2f * _e43.y) - (0.8f * _e47))));
    let _e53 = h;
    let _e55 = q_1;
    let _e62 = t_1;
    h = (_e53 + (0.5f * sin((dot(_e55, vec2<f32>(1.6f, -1.2f)) + (1.4f * _e62)))));
    let _e68 = h;
    let _e70 = q_1;
    let _e77 = t_1;
    let _e82 = q_1;
    h = (_e68 + (0.3f * sin(((dot(_e70, vec2<f32>(-1.1f, 2.9f)) - (1.9f * _e77)) + (1.7f * sin((0.9f * _e82.x)))))));
    let _e91 = h;
    let _e93 = q_1;
    let _e99 = t_1;
    h = (_e91 + (0.15f * sin((dot(_e93, vec2<f32>(4.3f, 3.1f)) + (2.6f * _e99)))));
    let _e105 = h;
    return _e105;
}

fn glt_hash12_(v: vec2<f32>) -> f32 {
    var v_1: vec2<f32>;
    var v3_: vec3<f32>;

    v_1 = v;
    let _e10 = v_1;
    v3_ = fract((vec3<f32>(_e10.xyx) * 0.1031f));
    let _e17 = v3_;
    let _e18 = v3_;
    let _e19 = v3_;
    v3_ = (_e17 + vec3(dot(_e18, (_e19.yzx + vec3(33.33f)))));
    let _e27 = v3_;
    let _e29 = v3_;
    let _e32 = v3_;
    return fract(((_e27.x + _e29.y) * _e32.z));
}

fn glt_mirror(v_2: vec2<f32>) -> vec2<f32> {
    var v_3: vec2<f32>;

    v_3 = v_2;
    let _e12 = v_3;
    let _e14 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e12 - (floor((_e12 / _e14)) * _e14)))));
}

fn glt_spectrum(w: f32) -> vec3<f32> {
    var w_1: f32;
    var c: vec3<f32>;

    w_1 = w;
    let _e13 = w_1;
    let _e19 = w_1;
    let _e25 = w_1;
    let _e35 = w_1;
    c = vec3<f32>(((1f - smoothstep(0f, 0.55f, _e13)) + (0.35f * smoothstep(0.75f, 1f, _e19))), (1f - (abs(((2f * _e25) - 1f)) * 1.2f)), smoothstep(0.45f, 1f, _e35));
    let _e39 = c;
    return clamp(_e39, vec3(0f), vec3(1f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var h_1: f32;
    var amount: f32;
    var q_2: vec2<f32>;
    var t_2: f32;
    var e: f32 = 0.01f;
    var slope: vec2<f32>;
    var offset: vec2<f32>;
    var wave: f32;
    var m: f32;
    var color: vec3<f32> = vec3(0f);
    var weights: vec3<f32> = vec3(0f);
    var alpha: f32 = 0f;
    var jitter: f32;
    var i: i32 = 0i;
    var w_2: f32;
    var wj: f32;
    var st: vec2<f32>;
    var c_1: vec4<f32>;
    var s: vec3<f32>;
    var flare: f32;

    uv_1 = uv;
    let _e10 = glt_progress;
    p_4 = _e10;
    let _e14 = p_4;
    h_1 = (1f - abs(((2f * _e14) - 1f)));
    let _e21 = h_1;
    let _e22 = h_1;
    let _e25 = h_1;
    amount = ((_e21 * _e22) * (2f - _e25));
    let _e29 = uv_1;
    let _e33 = glt_ratio;
    q_2 = (((_e29 - vec2(0.5f)) * vec2<f32>(_e33, 1f)) * glt_scale);
    let _e40 = p_4;
    t_2 = (3f * _e40);
    let _e45 = q_2;
    let _e46 = e;
    let _e50 = t_2;
    let _e51 = glt_surface((_e45 + vec2<f32>(_e46, 0f)), _e50);
    let _e52 = q_2;
    let _e53 = e;
    let _e57 = t_2;
    let _e58 = glt_surface((_e52 - vec2<f32>(_e53, 0f)), _e57);
    let _e60 = q_2;
    let _e62 = e;
    let _e65 = t_2;
    let _e66 = glt_surface((_e60 + vec2<f32>(0f, _e62)), _e65);
    let _e67 = q_2;
    let _e69 = e;
    let _e72 = t_2;
    let _e73 = glt_surface((_e67 - vec2<f32>(0f, _e69)), _e72);
    let _e77 = e;
    slope = (vec2<f32>((_e51 - _e58), (_e66 - _e73)) / vec2((2f * _e77)));
    let _e82 = slope;
    let _e84 = amount;
    offset = (((_e82 * glt_strength) * _e84) / vec2(2.5f));
    let _e91 = q_2;
    let _e92 = t_2;
    let _e93 = glt_surface(_e91, _e92);
    wave = clamp((0.5f * _e93), -1f, 1f);
    let _e103 = p_4;
    let _e107 = wave;
    m = smoothstep(-0.015f, 0.015f, ((_e103 - 0.5f) + (0.1f * _e107)));
    let _e120 = uv_1;
    let _e121 = glt_ratio;
    let _e127 = glt_hash12_(((_e120 * vec2<f32>(_e121, 1f)) * 1000f));
    jitter = (_e127 - 0.5f);
    loop {
        let _e133 = i;
        if !((_e133 < glt_TAPS)) {
            break;
        }
        {
            let _e139 = i;
            w_2 = (f32(_e139) / 6f);
            let _e147 = i;
            let _e149 = jitter;
            wj = ((f32(_e147) + _e149) / 6f);
            let _e157 = uv_1;
            let _e158 = offset;
            let _e160 = wj;
            let _e169 = glt_mirror((_e157 + (_e158 * (1f + ((glt_dispersion * (_e160 - 0.5f)) * 1.6f)))));
            st = _e169;
            let _e171 = st;
            let _e172 = glt_getFromColor(_e171);
            let _e173 = st;
            let _e174 = glt_getToColor(_e173);
            let _e175 = m;
            c_1 = mix(_e172, _e174, vec4(_e175));
            let _e179 = w_2;
            let _e180 = glt_spectrum(_e179);
            s = _e180;
            let _e182 = color;
            let _e183 = s;
            let _e184 = c_1;
            let _e187 = c_1;
            color = (_e182 + ((_e183 * _e184.xyz) * _e187.w));
            let _e191 = weights;
            let _e192 = s;
            weights = (_e191 + _e192);
            let _e194 = alpha;
            let _e195 = c_1;
            alpha = (_e194 + _e195.w);
        }
        continuing {
            let _e136 = i;
            i = (_e136 + 1i);
        }
    }
    let _e198 = alpha;
    alpha = (_e198 / 7f);
    let _e202 = color;
    let _e203 = weights;
    let _e205 = alpha;
    color = ((_e202 / _e203) / vec3(max(_e205, 0.00001f)));
    let _e213 = h_1;
    flare = (2f * pow(_e213, 8f));
    let _e218 = color;
    let _e220 = flare;
    let _e224 = flare;
    let _e225 = color;
    color = ((_e218 * (1f + _e220)) / (vec3(1f) + (_e224 * _e225)));
    let _e230 = color;
    let _e232 = flare;
    let _e234 = color;
    color = (_e230 + vec3(((0.1f * _e232) * dot(_e234, vec3(0.3333f)))));
    let _e241 = color;
    let _e246 = clamp(_e241, vec3(0f), vec3(1f));
    let _e247 = alpha;
    return vec4<f32>(_e246.x, _e246.y, _e246.z, _e247);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
