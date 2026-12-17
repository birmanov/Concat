// SPDX-License-Identifier: MIT
// Halftone from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_dots: f32 = 28f;

const glt_angle: f32 = 45f;

const glt_paper: vec4<f32> = vec4<f32>(1f, 1f, 1f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_dotRadius(c: vec4<f32>) -> f32 {
    var c_1: vec4<f32>;
    var shade: f32;

    c_1 = c;
    let _e9 = c_1;
    shade = (1f - dot(_e9.xyz, vec3<f32>(0.299f, 0.587f, 0.114f)));
    let _e20 = shade;
    let _e26 = c_1;
    return (mix(0.1f, 0.74f, sqrt(clamp(_e20, 0f, 1f))) * _e26.w);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var h: f32;
    var t: f32;
    var a: f32 = 0.7853982f;
    var rot: mat2x2<f32>;
    var scale: vec2<f32>;
    var g: vec2<f32>;
    var base: vec2<f32>;
    var local: vec4<f32>;
    var pixel: vec4<f32>;
    var best: f32 = 1000f;
    var ink: vec4<f32>;
    var i: i32 = 0i;
    var center: vec2<f32>;
    var cuv: vec2<f32>;
    var cf: vec4<f32>;
    var ct: vec4<f32>;
    var m: f32;
    var r: f32;
    var sd: f32;

    uv_1 = uv;
    let _e10 = glt_progress;
    let _e15 = glt_progress;
    h = (smoothstep(0f, 0.3f, _e10) * (1f - smoothstep(0.7f, 1f, _e15)));
    let _e20 = glt_progress;
    t = ((_e20 - 0.3f) / 0.4f);
    let _e29 = a;
    let _e31 = a;
    let _e33 = a;
    let _e36 = a;
    rot = mat2x2<f32>(vec2<f32>(cos(_e29), sin(_e31)), vec2<f32>(-(sin(_e33)), cos(_e36)));
    let _e42 = glt_ratio;
    let _e46 = glt_ratio;
    scale = ((vec2<f32>(_e42, 1f) * glt_dots) / vec2(min(_e46, 1f)));
    let _e52 = rot;
    let _e53 = uv_1;
    let _e57 = scale;
    g = (_e52 * ((_e53 - vec2(0.5f)) * _e57));
    let _e61 = g;
    base = (floor((_e61 - vec2(0.5f))) + vec2(0.5f));
    let _e70 = glt_progress;
    if (_e70 < 0.5f) {
        let _e73 = uv_1;
        let _e74 = glt_getFromColor(_e73);
        local = _e74;
    } else {
        let _e75 = uv_1;
        let _e76 = glt_getToColor(_e75);
        local = _e76;
    }
    let _e78 = local;
    pixel = _e78;
    let _e82 = pixel;
    ink = _e82;
    loop {
        let _e86 = i;
        if !((_e86 < 4i)) {
            break;
        }
        {
            let _e93 = base;
            let _e94 = i;
            let _e95 = f32(_e94);
            let _e101 = i;
            center = (_e93 + vec2<f32>((_e95 - (floor((_e95 / 2f)) * 2f)), floor((f32(_e101) / 2f))));
            let _e109 = center;
            let _e110 = rot;
            let _e112 = scale;
            cuv = (((_e109 * _e110) / _e112) + vec2(0.5f));
            let _e118 = cuv;
            let _e119 = glt_getFromColor(_e118);
            cf = _e119;
            let _e121 = cuv;
            let _e122 = glt_getToColor(_e121);
            ct = _e122;
            let _e127 = t;
            let _e130 = cuv;
            m = smoothstep(0f, 1f, clamp(((2.5f * _e127) - (1.5f * _e130.x)), 0f, 1f));
            let _e140 = cf;
            let _e141 = glt_dotRadius(_e140);
            let _e142 = ct;
            let _e143 = glt_dotRadius(_e142);
            let _e144 = m;
            let _e146 = h;
            r = mix(0.78f, mix(_e141, _e143, _e144), _e146);
            let _e149 = g;
            let _e150 = center;
            let _e153 = r;
            sd = (length((_e149 - _e150)) - _e153);
            let _e156 = sd;
            let _e157 = best;
            if (_e156 < _e157) {
                {
                    let _e159 = sd;
                    best = _e159;
                    let _e160 = pixel;
                    let _e161 = cf;
                    let _e162 = ct;
                    let _e163 = m;
                    let _e166 = h;
                    ink = mix(_e160, mix(_e161, _e162, vec4(_e163)), vec4(_e166));
                }
            }
        }
        continuing {
            let _e90 = i;
            i = (_e90 + 1i);
        }
    }
    let _e169 = ink;
    let _e174 = best;
    return mix(glt_paper, _e169, vec4((1f - smoothstep(-0.06f, 0.06f, _e174))));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
