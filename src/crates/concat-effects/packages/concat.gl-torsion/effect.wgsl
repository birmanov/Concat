// SPDX-License-Identifier: MIT
// Torsion from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_rings: f32 = 5f;

const glt_turn: f32 = 0.7f;

const glt_TAU: f32 = 6.2831855f;

const glt_TAPS: i32 = 8i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_fold(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e11 = p_5;
    let _e13 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e11 - (floor((_e11 / _e13)) * _e13)))));
}

fn glt_premultiply(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e9 = c_1;
    let _e11 = c_1;
    let _e13 = (_e9.xyz * _e11.w);
    let _e14 = c_1;
    return vec4<f32>(_e13.x, _e13.y, _e13.z, _e14.w);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var asp: vec2<f32>;
    var env: f32;
    var level: f32;
    var sum: vec4<f32> = vec4(0f);
    var i: i32 = 0i;
    var o: vec2<f32>;
    var x: vec2<f32>;
    var ph: f32;
    var a: f32;
    var c_2: f32;
    var s: f32;
    var q: vec2<f32>;

    uv_1 = uv;
    let _e9 = glt_ratio;
    asp = vec2<f32>(_e9, 1f);
    let _e15 = glt_progress;
    let _e20 = glt_progress;
    env = (smoothstep(0f, 0.4f, _e15) * (1f - smoothstep(0.6f, 1f, _e20)));
    let _e28 = glt_progress;
    level = ((2.6f * smoothstep(0.1f, 0.9f, _e28)) - 1.3f);
    loop {
        let _e39 = i;
        if !((_e39 < glt_TAPS)) {
            break;
        }
        {
            let _e48 = i;
            o = (fract((vec2<f32>(0.754878f, 0.56984f) * (f32(_e48) + 0.5f))) - vec2(0.5f));
            let _e58 = uv_1;
            let _e62 = asp;
            let _e64 = o;
            let _e65 = env;
            x = (((_e58 - vec2(0.5f)) * _e62) + ((_e64 * _e65) / vec2(450f)));
            let _e72 = x;
            let _e76 = glt_progress;
            ph = (glt_TAU * ((glt_rings * length(_e72)) - (2.5f * _e76)));
            let _e81 = env;
            let _e83 = ph;
            a = ((glt_turn * _e81) * sin(_e83));
            let _e87 = a;
            c_2 = cos(_e87);
            let _e90 = a;
            s = sin(_e90);
            let _e93 = c_2;
            let _e94 = x;
            let _e97 = s;
            let _e98 = x;
            let _e102 = s;
            let _e103 = x;
            let _e106 = c_2;
            let _e107 = x;
            let _e112 = asp;
            let _e117 = glt_fold(((vec2<f32>(((_e93 * _e94.x) - (_e97 * _e98.y)), ((_e102 * _e103.x) + (_e106 * _e107.y))) / _e112) + vec2(0.5f)));
            q = _e117;
            let _e119 = sum;
            let _e120 = q;
            let _e121 = glt_getFromColor(_e120);
            let _e122 = glt_premultiply(_e121);
            let _e123 = q;
            let _e124 = glt_getToColor(_e123);
            let _e125 = glt_premultiply(_e124);
            let _e129 = level;
            let _e130 = ph;
            sum = (_e119 + mix(_e122, _e125, vec4(smoothstep(-0.06f, 0.06f, (_e129 + cos(_e130))))));
        }
        continuing {
            let _e42 = i;
            i = (_e42 + 1i);
        }
    }
    let _e137 = sum;
    let _e139 = sum;
    let _e144 = (_e137.xyz / vec3(max(_e139.w, 0.00001f)));
    let _e145 = sum;
    return vec4<f32>(_e144.x, _e144.y, _e144.z, (_e145.w / 8f));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
