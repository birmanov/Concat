// SPDX-License-Identifier: MIT
// ShadowPlay from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_softness: f32 = 1f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_luma(c: vec3<f32>) -> f32 {
    var c_1: vec3<f32>;

    c_1 = c;
    let _e6 = c_1;
    return dot(_e6, vec3<f32>(0.299f, 0.587f, 0.114f));
}

fn glt_occlusion(q: vec2<f32>) -> f32 {
    var q_1: vec2<f32>;
    var inside: vec2<f32>;

    q_1 = q;
    let _e8 = q_1;
    let _e10 = q_1;
    inside = (step(vec2(0f), _e8) * step(_e10, vec2(1f)));
    let _e19 = q_1;
    let _e20 = glt_getToColor(_e19);
    let _e22 = glt_luma(_e20.xyz);
    let _e25 = inside;
    let _e28 = inside;
    return ((smoothstep(0.2f, 0.85f, (1f - _e22)) * _e25.x) * _e28.y);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var d: f32;
    var m: f32;
    var r: f32;
    var asp: vec2<f32>;
    var sh: vec3<f32> = vec3(0f);
    var k: i32 = 0i;
    var a: f32;
    var o: vec2<f32>;
    var q_2: vec2<f32>;
    var s: f32;
    var i: i32;
    var b: f32;
    var lamp: vec3<f32>;
    var strength: f32;
    var a_1: vec4<f32>;
    var b_1: vec4<f32>;
    var screen: vec3<f32>;
    var f: f32;
    var w: f32;

    uv_1 = uv;
    let _e6 = glt_progress;
    p_4 = _e6;
    let _e11 = p_4;
    d = (1f - smoothstep(0f, 0.62f, _e11));
    let _e17 = d;
    let _e19 = d;
    m = (1f + ((0.9f * _e17) * _e19));
    let _e24 = d;
    r = ((0.04f * _e24) * glt_softness);
    let _e29 = glt_ratio;
    asp = vec2<f32>((1f / _e29), 1f);
    loop {
        let _e39 = k;
        if !((_e39 < 3i)) {
            break;
        }
        {
            let _e47 = k;
            let _e53 = d;
            a = (((6.2832f * f32(_e47)) / 3f) + (1.2f * _e53));
            let _e57 = a;
            let _e59 = a;
            let _e64 = d;
            let _e66 = asp;
            o = (((vec2<f32>(cos(_e57), sin(_e59)) * 0.09f) * _e64) * _e66);
            let _e69 = uv_1;
            let _e73 = o;
            let _e75 = m;
            q_2 = ((((_e69 - vec2(0.5f)) - _e73) / vec2(_e75)) + vec2(0.5f));
            s = 0f;
            i = 0i;
            loop {
                let _e86 = i;
                if !((_e86 < 5i)) {
                    break;
                }
                {
                    let _e94 = i;
                    let _e97 = k;
                    b = ((2.4f * f32(_e94)) + f32(_e97));
                    let _e101 = s;
                    let _e102 = q_2;
                    let _e103 = b;
                    let _e105 = b;
                    let _e108 = r;
                    let _e110 = i;
                    let _e116 = asp;
                    let _e119 = glt_occlusion((_e102 + (((vec2<f32>(cos(_e103), sin(_e105)) * _e108) * sqrt((f32(_e110) / 4f))) * _e116)));
                    s = (_e101 + _e119);
                }
                continuing {
                    let _e90 = i;
                    i = (_e90 + 1i);
                }
            }
            let _e121 = k;
            let _e127 = k;
            let _e133 = k;
            lamp = vec3<f32>(select(0f, 1f, (_e121 == 0i)), select(0f, 1f, (_e127 == 1i)), select(0f, 1f, (_e133 == 2i)));
            let _e141 = sh;
            let _e142 = lamp;
            let _e143 = s;
            sh = (_e141 + ((_e142 * _e143) / vec3(5f)));
        }
        continuing {
            let _e43 = k;
            k = (_e43 + 1i);
        }
    }
    let _e151 = p_4;
    let _e155 = d;
    strength = (smoothstep(0f, 0.3f, _e151) * (0.85f - (0.25f * _e155)));
    let _e160 = uv_1;
    let _e161 = glt_getFromColor(_e160);
    a_1 = _e161;
    let _e163 = uv_1;
    let _e164 = glt_getToColor(_e163);
    b_1 = _e164;
    let _e166 = a_1;
    let _e169 = strength;
    let _e170 = sh;
    screen = (_e166.xyz * (vec3(1f) - (_e169 * _e170)));
    let _e178 = p_4;
    f = smoothstep(0.55f, 0.95f, _e178);
    let _e181 = f;
    let _e185 = b_1;
    let _e187 = glt_luma(_e185.xyz);
    let _e192 = f;
    w = clamp(((_e181 * 1.6f) - (((1f - _e187) * 0.6f) * (1f - _e192))), 0f, 1f);
    let _e200 = screen;
    let _e201 = b_1;
    let _e203 = w;
    let _e205 = mix(_e200, _e201.xyz, vec3(_e203));
    let _e206 = a_1;
    let _e208 = b_1;
    let _e210 = w;
    return vec4<f32>(_e205.x, _e205.y, _e205.z, mix(_e206.w, _e208.w, _e210));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
