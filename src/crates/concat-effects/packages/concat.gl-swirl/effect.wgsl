// SPDX-License-Identifier: MIT
// Swirl from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Sergey Kosarevsky; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_strength: f32 = 1f;

const glt_radius: f32 = 0.9f;

const glt_center: vec2<f32> = vec2<f32>(0.5f, 0.5f);

const glt_PI: f32 = 3.1415927f;

const glt_TAU: f32 = 6.2831855f;

const glt_ZOOM: f32 = 0.12f;

const glt_BLUR: f32 = 0.05f;

const glt_TAPS: i32 = 12i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_mirrored(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;
    var m: vec2<f32>;

    v_1 = v;
    let _e13 = v_1;
    let _e15 = vec2(2f);
    m = (_e13 - (floor((_e13 / _e15)) * _e15));
    let _e21 = m;
    let _e23 = m;
    let _e27 = m;
    return mix(_e21, (vec2(2f) - _e23), step(vec2(1f), _e27));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var s: f32;
    var amount: f32;
    var speed: f32;
    var reveal: f32;
    var aspect: vec2<f32>;
    var d: vec2<f32>;
    var x: f32;
    var falloff: f32;
    var twist: f32;
    var angle: f32;
    var spread: f32;
    var col: vec4<f32> = vec4(0f);
    var total: f32 = 0f;
    var i: i32 = 0i;
    var k: f32;
    var w: f32;
    var a: f32;
    var c: f32;
    var sn: f32;
    var q: vec2<f32>;

    uv_1 = uv;
    let _e13 = glt_progress;
    s = sin((glt_PI * _e13));
    let _e17 = s;
    let _e18 = s;
    amount = (_e17 * _e18);
    let _e21 = glt_progress;
    speed = (glt_PI * sin((glt_TAU * _e21)));
    let _e28 = glt_progress;
    reveal = smoothstep(0.3f, 0.7f, _e28);
    let _e31 = glt_ratio;
    aspect = vec2<f32>(_e31, 1f);
    let _e35 = uv_1;
    let _e37 = aspect;
    d = ((_e35 - glt_center) * _e37);
    let _e40 = d;
    x = clamp((length(_e40) / 0.9f), 0f, 1f);
    let _e51 = x;
    let _e54 = x;
    falloff = ((1f - _e51) * (1f - _e54));
    let _e61 = falloff;
    twist = (6.2831855f * _e61);
    let _e64 = twist;
    let _e65 = amount;
    angle = (_e64 * _e65);
    let _e68 = twist;
    let _e69 = speed;
    spread = clamp(((_e68 * _e69) * glt_BLUR), -1.2f, 1.2f);
    let _e77 = d;
    let _e79 = amount;
    let _e81 = falloff;
    d = (_e77 * (1f - ((glt_ZOOM * _e79) * _e81)));
    loop {
        let _e92 = i;
        if !((_e92 < glt_TAPS)) {
            break;
        }
        {
            let _e98 = i;
            k = ((f32(_e98) / 11f) - 0.5f);
            let _e109 = k;
            w = (1f - abs(_e109));
            let _e113 = angle;
            let _e114 = spread;
            let _e115 = k;
            a = (_e113 + (_e114 * _e115));
            let _e119 = a;
            c = cos(_e119);
            let _e122 = a;
            sn = sin(_e122);
            let _e125 = c;
            let _e126 = d;
            let _e129 = sn;
            let _e130 = d;
            let _e134 = sn;
            let _e135 = d;
            let _e138 = c;
            let _e139 = d;
            let _e144 = aspect;
            let _e147 = glt_mirrored((glt_center + (vec2<f32>(((_e125 * _e126.x) - (_e129 * _e130.y)), ((_e134 * _e135.x) + (_e138 * _e139.y))) / _e144)));
            q = _e147;
            let _e149 = col;
            let _e150 = q;
            let _e151 = glt_getFromColor(_e150);
            let _e152 = q;
            let _e153 = glt_getToColor(_e152);
            let _e154 = reveal;
            let _e157 = w;
            col = (_e149 + (mix(_e151, _e153, vec4(_e154)) * _e157));
            let _e160 = total;
            let _e161 = w;
            total = (_e160 + _e161);
        }
        continuing {
            let _e95 = i;
            i = (_e95 + 1i);
        }
    }
    let _e163 = col;
    let _e164 = total;
    return (_e163 / vec4(_e164));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
