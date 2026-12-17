// SPDX-License-Identifier: MIT
// SpiralWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_turns: f32 = 3f;

const glt_smoothness: f32 = 0.05f;

const glt_clockwise: bool = true;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_arm(s: f32, d: f32) -> f32 {
    var s_1: f32;
    var d_1: f32;
    var end: f32 = 5.333333f;
    var tip: f32;
    var width: f32;
    var e: f32 = 0.065f;

    s_1 = s;
    d_1 = d;
    let _e21 = end;
    let _e22 = glt_progress;
    tip = mix(-0.5f, _e21, _e22);
    let _e25 = s_1;
    s_1 = max(_e25, -0.5f);
    let _e29 = tip;
    let _e30 = s_1;
    let _e32 = end;
    let _e33 = s_1;
    width = sqrt(clamp(((_e29 - _e30) / max((_e32 - _e33), 0.001f)), 0f, 1f));
    let _e50 = e;
    let _e51 = width;
    let _e53 = e;
    let _e56 = d_1;
    return smoothstep(0f, _e50, ((_e51 * (0.5f + _e53)) - _e56));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var q: vec2<f32>;
    var local: f32;
    var a: f32;
    var local_1: f32;
    var w: f32;
    var n: f32;
    var f: f32;
    var m: f32;

    uv_1 = uv;
    let _e8 = uv_1;
    let _e12 = glt_ratio;
    let _e17 = glt_ratio;
    q = (((_e8 - vec2(0.5f)) * vec2<f32>(_e12, 1f)) / vec2((0.5f * length(vec2<f32>(_e17, 1f)))));
    let _e25 = q;
    let _e26 = q;
    if (dot(_e25, _e26) < 0.000000000001f) {
        local = 0f;
    } else {
        let _e31 = q;
        let _e33 = q;
        local = (atan2(_e31.x, _e33.y) / 6.2831855f);
    }
    let _e41 = local;
    a = _e41;
    if glt_clockwise {
        let _e43 = a;
        local_1 = _e43;
    } else {
        let _e44 = a;
        local_1 = -(_e44);
    }
    let _e47 = local_1;
    a = fract(_e47);
    let _e49 = q;
    let _e52 = a;
    w = ((length(_e49) * glt_turns) - _e52);
    let _e55 = w;
    n = floor(_e55);
    let _e58 = w;
    let _e59 = n;
    f = (_e58 - _e59);
    let _e62 = n;
    let _e63 = a;
    let _e65 = f;
    let _e69 = glt_arm((_e62 + _e63), abs((_e65 - 0.5f)));
    let _e70 = n;
    let _e73 = a;
    let _e76 = f;
    let _e78 = glt_arm(((_e70 + 1f) + _e73), (1.5f - _e76));
    let _e79 = n;
    let _e82 = a;
    let _e84 = f;
    let _e87 = glt_arm(((_e79 - 1f) + _e82), (_e84 + 0.5f));
    m = max(_e69, max(_e78, _e87));
    let _e91 = uv_1;
    let _e92 = glt_getFromColor(_e91);
    let _e93 = uv_1;
    let _e94 = glt_getToColor(_e93);
    let _e95 = m;
    return mix(_e92, _e94, vec4(_e95));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
