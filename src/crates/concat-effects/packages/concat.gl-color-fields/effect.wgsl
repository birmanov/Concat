// SPDX-License-Identifier: MIT
// ColorFields from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_crispness: f32 = 70f;

const glt_travel: f32 = 0.2f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var asp: vec2<f32>;
    var p_4: vec2<f32>;
    var k: f32;
    var sum: vec2<f32> = vec2(0f);
    var total: f32 = 0f;
    var late: f32 = 0f;
    var i: i32 = 0i;
    var f: f32;
    var h: vec2<f32>;
    var a: f32;
    var d: vec2<f32>;
    var w: f32;
    var q: vec2<f32>;

    uv_1 = uv;
    let _e7 = glt_ratio;
    asp = vec2<f32>(_e7, 1f);
    let _e11 = uv_1;
    let _e15 = asp;
    p_4 = ((_e11 - vec2(0.5f)) * _e15);
    let _e20 = glt_progress;
    let _e25 = glt_progress;
    k = (smoothstep(0f, 0.42f, _e20) * (1f - smoothstep(0.58f, 1f, _e25)));
    loop {
        let _e39 = i;
        if !((_e39 < 14i)) {
            break;
        }
        {
            let _e46 = i;
            f = f32(_e46);
            let _e52 = f;
            let _e61 = asp;
            h = (((fract(((vec2<f32>(0.754878f, 0.56984f) * _e52) + vec2(0.3f))) - vec2(0.5f)) * _e61) * 1.02f);
            let _e67 = glt_progress;
            let _e71 = f;
            let _e82 = f;
            a = (((6f * (_e67 - 0.5f)) * (((_e71 - (floor((_e71 / 2f)) * 2f)) * 2f) - 1f)) + (_e82 * 2f));
            let _e87 = p_4;
            let _e88 = h;
            let _e90 = a;
            let _e92 = a;
            d = abs(((_e87 - _e88) - (glt_travel * vec2<f32>(cos(_e90), sin(_e92)))));
            let _e101 = k;
            let _e103 = d;
            let _e105 = d;
            let _e111 = d;
            w = exp(((-70f * _e101) * ((max(_e103.x, _e105.y) * 0.6f) + (0.4f * length(_e111)))));
            let _e118 = sum;
            let _e119 = h;
            let _e120 = w;
            sum = (_e118 + (_e119 * _e120));
            let _e123 = late;
            let _e124 = w;
            let _e127 = glt_progress;
            let _e131 = f;
            late = (_e123 + (_e124 * smoothstep(0f, 0.16f, ((_e127 - 0.32f) - (0.2f * fract((_e131 * 0.618f)))))));
            let _e140 = total;
            let _e141 = w;
            total = (_e140 + _e141);
        }
        continuing {
            let _e43 = i;
            i = (_e43 + 1i);
        }
    }
    let _e143 = p_4;
    let _e144 = sum;
    let _e145 = total;
    let _e148 = k;
    let _e151 = asp;
    q = ((mix(_e143, (_e144 / vec2(_e145)), vec2(_e148)) / _e151) + vec2(0.5f));
    let _e159 = q;
    let _e161 = vec2(2f);
    q = (vec2(1f) - abs((vec2(1f) - (_e159 - (floor((_e159 / _e161)) * _e161)))));
    let _e171 = q;
    let _e172 = glt_getFromColor(_e171);
    let _e173 = q;
    let _e174 = glt_getToColor(_e173);
    let _e177 = late;
    let _e178 = total;
    return mix(_e172, _e174, vec4(smoothstep(0f, 1f, (_e177 / _e178))));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
