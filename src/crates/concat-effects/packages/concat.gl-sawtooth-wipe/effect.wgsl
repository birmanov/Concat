// SPDX-License-Identifier: MIT
// SawtoothWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: vec2<f32> = vec2<f32>(1f, 0f);

const glt_teeth: i32 = 8i;

const glt_depth: f32 = 1f;

const glt_jaws: bool = false;

const glt_smoothness: f32 = 0.004f;

const glt_AA: f32 = 0.0015f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_zigzag(q: vec2<f32>, w: f32, h: f32) -> f32 {
    var q_1: vec2<f32>;
    var w_1: f32;
    var h_1: f32;
    var x: f32;
    var a: vec2<f32>;
    var ab: vec2<f32>;
    var aq: vec2<f32>;
    var d: f32;
    var local: f32;

    q_1 = q;
    w_1 = w;
    h_1 = h;
    let _e15 = q_1;
    let _e17 = w_1;
    let _e23 = w_1;
    x = (abs((fract((_e15.x / _e17)) - 0.5f)) * _e23);
    let _e29 = h_1;
    a = vec2<f32>(0f, (-0.5f * _e29));
    let _e34 = w_1;
    let _e36 = h_1;
    ab = vec2<f32>((0.5f * _e34), _e36);
    let _e39 = x;
    let _e40 = q_1;
    let _e43 = a;
    aq = (vec2<f32>(_e39, _e40.y) - _e43);
    let _e46 = aq;
    let _e47 = ab;
    let _e48 = aq;
    let _e49 = ab;
    let _e51 = ab;
    let _e52 = ab;
    d = length((_e46 - (_e47 * clamp((dot(_e48, _e49) / dot(_e51, _e52)), 0f, 1f))));
    let _e62 = q_1;
    let _e64 = h_1;
    let _e66 = x;
    let _e68 = w_1;
    if (_e62.y > (_e64 * (((2f * _e66) / _e68) - 0.5f))) {
        let _e74 = d;
        local = _e74;
    } else {
        let _e75 = d;
        local = -(_e75);
    }
    let _e78 = local;
    return _e78;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a_1: vec4<f32>;
    var b: vec4<f32>;
    var local_1: vec2<f32>;
    var dir: vec2<f32>;
    var p_4: vec2<f32>;
    var e: f32;
    var w_2: f32;
    var local_2: i32;
    var period: f32;
    var q_2: vec2<f32>;
    var h_2: f32;
    var s: f32;
    var t: f32;
    var d_1: f32;
    var overlap: f32;
    var o: f32;
    var c: f32;
    var m: f32;
    var c_1: vec4<f32>;
    var local_3: vec4<f32>;

    uv_1 = uv;
    let _e11 = uv_1;
    let _e12 = glt_getFromColor(_e11);
    a_1 = _e12;
    let _e14 = uv_1;
    let _e15 = glt_getToColor(_e14);
    b = _e15;
    if true {
        local_1 = vec2<f32>(1f, 0f);
    } else {
        local_1 = vec2<f32>(1f, 0f);
    }
    let _e35 = local_1;
    dir = _e35;
    let _e37 = uv_1;
    let _e41 = glt_ratio;
    p_4 = ((_e37 - vec2(0.5f)) * vec2<f32>(_e41, 1f));
    let _e47 = dir;
    let _e50 = glt_ratio;
    let _e52 = dir;
    e = (0.5f * ((abs(_e47.x) * _e50) + abs(_e52.y)));
    let _e59 = dir;
    let _e62 = glt_ratio;
    let _e64 = dir;
    w_2 = (0.5f * ((abs(_e59.y) * _e62) + abs(_e64.x)));
    let _e71 = w_2;
    if false {
        local_2 = 1i;
    } else {
        local_2 = glt_teeth;
    }
    let _e78 = local_2;
    period = ((2f * _e71) / f32(_e78));
    let _e82 = p_4;
    let _e83 = dir;
    let _e86 = dir;
    let _e90 = w_2;
    let _e93 = period;
    let _e96 = p_4;
    let _e97 = dir;
    q_2 = vec2<f32>(((dot(_e82, vec2<f32>(-(_e83.y), _e86.x)) + _e90) + (0.5f * _e93)), dot(_e96, _e97));
    let _e104 = period;
    h_2 = (1f * _e104);
    let _e108 = period;
    s = max(min(glt_smoothness, (0.25f * _e108)), glt_AA);
    let _e113 = glt_progress;
    let _e114 = glt_progress;
    let _e115 = glt_progress;
    let _e119 = glt_progress;
    t = mix(_e113, ((_e114 * _e115) * (3f - (2f * _e119))), 0.35f);
    if glt_jaws {
        {
            let _e127 = s;
            let _e130 = h_2;
            let _e132 = h_2;
            let _e134 = period;
            let _e135 = period;
            overlap = (_e127 * sqrt((1f + (((4f * _e130) * _e132) / (_e134 * _e135)))));
            let _e142 = overlap;
            let _e144 = e;
            let _e146 = h_2;
            let _e149 = s;
            let _e151 = t;
            o = mix(-(_e142), ((_e144 + (0.5f * _e146)) + _e149), _e151);
            let _e154 = q_2;
            let _e156 = o;
            let _e159 = period;
            let _e160 = h_2;
            let _e161 = glt_zigzag((_e154 - vec2<f32>(0f, _e156)), _e159, _e160);
            let _e162 = q_2;
            let _e164 = o;
            let _e167 = period;
            let _e168 = h_2;
            let _e169 = glt_zigzag((_e162 + vec2<f32>(0f, _e164)), _e167, _e168);
            d_1 = max(_e161, -(_e169));
        }
    } else {
        {
            let _e172 = e;
            let _e175 = h_2;
            let _e178 = s;
            let _e180 = e;
            let _e182 = h_2;
            let _e185 = s;
            let _e187 = t;
            c = mix(((-(_e172) - (0.5f * _e175)) - _e178), ((_e180 + (0.5f * _e182)) + _e185), _e187);
            let _e190 = q_2;
            let _e192 = c;
            let _e195 = period;
            let _e196 = h_2;
            let _e197 = glt_zigzag((_e190 - vec2<f32>(0f, _e192)), _e195, _e196);
            d_1 = _e197;
        }
    }
    let _e199 = s;
    let _e201 = s;
    let _e202 = d_1;
    m = (1f - smoothstep(-(_e199), _e201, _e202));
    let _e206 = a_1;
    let _e208 = a_1;
    let _e210 = (_e206.xyz * _e208.w);
    let _e211 = a_1;
    let _e217 = b;
    let _e219 = b;
    let _e221 = (_e217.xyz * _e219.w);
    let _e222 = b;
    let _e228 = m;
    c_1 = mix(vec4<f32>(_e210.x, _e210.y, _e210.z, _e211.w), vec4<f32>(_e221.x, _e221.y, _e221.z, _e222.w), vec4(_e228));
    let _e232 = c_1;
    if (_e232.w > 0f) {
        let _e236 = c_1;
        let _e238 = c_1;
        let _e241 = (_e236.xyz / vec3(_e238.w));
        let _e242 = c_1;
        local_3 = vec4<f32>(_e241.x, _e241.y, _e241.z, _e242.w);
    } else {
        local_3 = vec4(0f);
    }
    let _e251 = local_3;
    return _e251;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
