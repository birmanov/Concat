// SPDX-License-Identifier: MIT
// Revolve from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by bread; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_center: vec2<f32> = vec2<f32>(0.46f, 0.52f);

const glt_direction: f32 = -1f;

const glt_maxRotation: f32 = 1.95f;

const glt_peakZoom: f32 = 2.22f;

const glt_swirl: f32 = 2.85f;

const glt_barrel: f32 = 0.38f;

const glt_motionBlur: f32 = 1f;

const glt_switchStart: f32 = 0.3f;

const glt_switchEnd: f32 = 0.5f;

const glt_shadow: f32 = 0.16f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_sat(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e15 = x_1;
    return clamp(_e15, 0f, 1f);
}

fn glt_ease(x_2: f32) -> f32 {
    var x_3: f32;

    x_3 = x_2;
    let _e15 = x_3;
    let _e16 = glt_sat(_e15);
    x_3 = _e16;
    let _e17 = x_3;
    let _e18 = x_3;
    let _e22 = x_3;
    return ((_e17 * _e18) * (3f - (2f * _e22)));
}

fn glt_revolveEnvelope(t: f32) -> f32 {
    var t_1: f32;
    var rise: f32;
    var fall: f32;

    t_1 = t;
    let _e15 = t_1;
    let _e20 = glt_ease(((_e15 - 0.1f) / 0.33f));
    rise = _e20;
    let _e23 = t_1;
    let _e28 = glt_ease(((_e23 - 0.43f) / 0.29f));
    fall = (1f - _e28);
    let _e31 = rise;
    let _e32 = fall;
    return (_e31 * _e32);
}

fn glt_rotate2_(p_4: vec2<f32>, a: f32) -> vec2<f32> {
    var p_5: vec2<f32>;
    var a_1: f32;
    var s: f32;
    var c: f32;

    p_5 = p_4;
    a_1 = a;
    let _e17 = a_1;
    s = sin(_e17);
    let _e20 = a_1;
    c = cos(_e20);
    let _e23 = c;
    let _e24 = p_5;
    let _e27 = s;
    let _e28 = p_5;
    let _e32 = s;
    let _e33 = p_5;
    let _e36 = c;
    let _e37 = p_5;
    return vec2<f32>(((_e23 * _e24.x) - (_e27 * _e28.y)), ((_e32 * _e33.x) + (_e36 * _e37.y)));
}

fn glt_warpUv(uv: vec2<f32>, t_2: f32) -> vec2<f32> {
    var uv_1: vec2<f32>;
    var t_3: f32;
    var e: f32;
    var p_6: vec2<f32>;
    var r: f32;
    var edgeSpin: f32;
    var coreSpin: f32;
    var visibleAngle: f32;
    var sc: f32;
    var rr: f32;

    uv_1 = uv;
    t_3 = t_2;
    let _e17 = t_3;
    let _e18 = glt_revolveEnvelope(_e17);
    e = _e18;
    let _e20 = uv_1;
    p_6 = (_e20 - glt_center);
    let _e24 = p_6;
    let _e26 = glt_ratio;
    p_6.x = (_e24.x * _e26);
    let _e28 = p_6;
    r = length(_e28);
    let _e31 = e;
    edgeSpin = (glt_maxRotation * _e31);
    let _e34 = e;
    let _e37 = r;
    let _e40 = glt_sat((_e37 / 0.96f));
    coreSpin = ((glt_swirl * _e34) * pow((1f - _e40), 1.55f));
    let _e46 = edgeSpin;
    let _e47 = coreSpin;
    visibleAngle = (glt_direction * (_e46 + _e47));
    let _e51 = p_6;
    let _e52 = visibleAngle;
    let _e54 = glt_rotate2_(_e51, -(_e52));
    p_6 = _e54;
    let _e59 = e;
    sc = (1f + (1.22f * pow(_e59, 0.85f)));
    let _e65 = p_6;
    let _e66 = sc;
    p_6 = (_e65 / vec2(_e66));
    let _e69 = p_6;
    rr = length(_e69);
    let _e72 = p_6;
    let _e74 = e;
    let _e76 = rr;
    let _e78 = rr;
    p_6 = (_e72 * (1f + ((((glt_barrel * _e74) * _e76) * _e78) * 2.8f)));
    let _e85 = p_6;
    let _e87 = glt_ratio;
    p_6.x = (_e85.x / _e87);
    let _e89 = p_6;
    return clamp((_e89 + glt_center), vec2(0.001f), vec2(0.999f));
}

fn glt_sampleRevolve(uv_2: vec2<f32>, t_4: f32) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var t_5: f32;
    var p_7: vec2<f32>;
    var reveal: f32;

    uv_3 = uv_2;
    t_5 = t_4;
    let _e17 = uv_3;
    let _e18 = t_5;
    let _e19 = glt_warpUv(_e17, _e18);
    p_7 = _e19;
    let _e21 = t_5;
    reveal = smoothstep(glt_switchStart, glt_switchEnd, _e21);
    let _e24 = p_7;
    let _e25 = glt_getFromColor(_e24);
    let _e26 = p_7;
    let _e27 = glt_getToColor(_e26);
    let _e28 = reveal;
    return mix(_e25, _e27, vec4(_e28));
}

fn glt_transition(uv_4: vec2<f32>) -> vec4<f32> {
    var uv_5: vec2<f32>;
    var e_1: f32;
    var span: f32;
    var color: vec4<f32> = vec4(0f);
    var total: f32 = 0f;
    var i: i32 = -8i;
    var x_4: f32;
    var w: f32;
    var t_6: f32;
    var q: vec2<f32>;
    var vignette: f32;

    uv_5 = uv_4;
    let _e15 = glt_progress;
    let _e16 = glt_revolveEnvelope(_e15);
    e_1 = _e16;
    let _e21 = e_1;
    span = (0.06f * _e21);
    loop {
        let _e32 = i;
        if !((_e32 <= 8i)) {
            break;
        }
        {
            let _e39 = i;
            x_4 = (f32(_e39) / 8f);
            let _e45 = x_4;
            w = (1f - abs(_e45));
            let _e49 = w;
            let _e50 = w;
            w = ((_e49 * _e50) + 0.01f);
            let _e54 = glt_progress;
            let _e55 = x_4;
            let _e56 = span;
            let _e59 = glt_sat((_e54 + (_e55 * _e56)));
            t_6 = _e59;
            let _e61 = color;
            let _e62 = uv_5;
            let _e63 = t_6;
            let _e64 = glt_sampleRevolve(_e62, _e63);
            let _e65 = w;
            color = (_e61 + (_e64 * _e65));
            let _e68 = total;
            let _e69 = w;
            total = (_e68 + _e69);
        }
        continuing {
            let _e36 = i;
            i = (_e36 + 1i);
        }
    }
    let _e71 = color;
    let _e72 = total;
    color = (_e71 / vec4(_e72));
    let _e75 = uv_5;
    q = (_e75 - vec2(0.5f));
    let _e81 = q;
    let _e83 = glt_ratio;
    q.x = (_e81.x * _e83);
    let _e86 = e_1;
    let _e90 = q;
    vignette = (1f - ((glt_shadow * _e86) * smoothstep(0.35f, 0.95f, length(_e90))));
    let _e96 = color;
    let _e98 = color;
    let _e100 = vignette;
    let _e101 = (_e98.xyz * _e100);
    color.x = _e101.x;
    color.y = _e101.y;
    color.z = _e101.z;
    let _e108 = color;
    return _e108;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
