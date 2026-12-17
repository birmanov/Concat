// SPDX-License-Identifier: MIT
// TvRoll from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_rolls: i32 = 3i;

const glt_barHeight: f32 = 0.12f;

const glt_barColor: vec4<f32> = vec4<f32>(0f, 0f, 0f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_picture(uv: vec2<f32>, y: f32, m: f32) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var y_1: f32;
    var m_1: f32;
    var period: f32 = 1.12f;
    var q: vec2<f32>;

    uv_1 = uv;
    y_1 = y;
    m_1 = m;
    let _e16 = y_1;
    let _e17 = period;
    y_1 = (_e16 - (floor((_e16 / _e17)) * _e17));
    let _e22 = y_1;
    if (_e22 > 1f) {
        return glt_barColor;
    }
    let _e25 = uv_1;
    let _e27 = y_1;
    q = vec2<f32>(_e25.x, _e27);
    let _e30 = q;
    let _e31 = glt_getFromColor(_e30);
    let _e32 = q;
    let _e33 = glt_getToColor(_e32);
    let _e34 = m_1;
    return mix(_e31, _e33, vec4(_e34));
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var period_1: f32 = 1.12f;
    var s: f32;
    var offset: f32;
    var speed: f32;
    var m_2: f32;
    var p_4: vec2<f32>;
    var c: vec4<f32> = vec4(0f);
    var i: i32 = 0i;
    var scan: f32;
    var flicker: f32;

    uv_3 = uv_2;
    let _e12 = glt_progress;
    let _e13 = glt_progress;
    let _e17 = glt_progress;
    s = ((_e12 * _e13) * (3f - (2f * _e17)));
    let _e22 = period_1;
    let _e25 = s;
    offset = (_e22 * fract((3f * _e25)));
    let _e31 = glt_progress;
    let _e34 = glt_progress;
    speed = ((4f * _e31) * (1f - _e34));
    let _e40 = glt_progress;
    m_2 = smoothstep(0.42f, 0.58f, _e40);
    let _e43 = uv_3;
    let _e45 = speed;
    let _e47 = uv_3;
    let _e51 = glt_progress;
    p_4 = (_e43 + vec2<f32>(((0.004f * _e45) * sin(((_e47.y * 9f) + (_e51 * 30f)))), 0f));
    loop {
        let _e66 = i;
        if !((_e66 < 5i)) {
            break;
        }
        {
            let _e73 = c;
            let _e74 = p_4;
            let _e75 = p_4;
            let _e77 = offset;
            let _e83 = speed;
            let _e85 = i;
            let _e89 = m_2;
            let _e90 = glt_picture(_e74, ((_e75.y + _e77) - ((0.0045f * _e83) * f32(_e85))), _e89);
            c = (_e73 + _e90);
        }
        continuing {
            let _e70 = i;
            i = (_e70 + 1i);
        }
    }
    let _e92 = c;
    c = (_e92 / vec4(5f));
    let _e98 = uv_3;
    scan = (0.5f + (0.5f * sin((_e98.y * 400f))));
    let _e109 = glt_progress;
    flicker = (0.08f * (0.5f + (0.5f * sin((_e109 * 97f)))));
    let _e117 = c;
    let _e119 = c;
    let _e122 = speed;
    let _e124 = scan;
    let _e126 = flicker;
    let _e130 = (_e119.xyz * (1f - (_e122 * ((0.08f * _e124) + _e126))));
    c.x = _e130.x;
    c.y = _e130.y;
    c.z = _e130.z;
    let _e137 = c;
    return _e137;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
