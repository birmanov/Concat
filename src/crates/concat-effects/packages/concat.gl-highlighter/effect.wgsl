// SPDX-License-Identifier: MIT
// Highlighter from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_lines: f32 = 5f;

const glt_transparency: f32 = 0.55f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_h1_(n: f32) -> f32 {
    var n_1: f32;
    var p_4: f32;

    n_1 = n;
    let _e7 = n_1;
    p_4 = fract((_e7 * 0.1031f));
    let _e12 = p_4;
    let _e13 = p_4;
    p_4 = (_e12 * (_e13 + 33.33f));
    let _e17 = p_4;
    let _e18 = p_4;
    let _e19 = p_4;
    p_4 = (_e17 * (_e18 + _e19));
    let _e22 = p_4;
    return fract(_e22);
}

fn glt_stroke(q: vec2<f32>, i: f32, t: f32) -> vec2<f32> {
    var q_1: vec2<f32>;
    var i_1: f32;
    var t_1: f32;
    var h: f32 = 0.2f;
    var yc: f32;
    var tilt: f32;
    var y: f32;
    var half: f32;
    var edge: f32;
    var aa: f32 = 0.0025f;
    var band: f32;
    var x0_: f32;
    var front: f32;
    var start: f32;
    var along: f32;
    var rim: f32;

    q_1 = q;
    i_1 = i;
    t_1 = t;
    let _e15 = i_1;
    let _e18 = h;
    let _e20 = i_1;
    let _e23 = glt_h1_((_e20 + 3f));
    let _e28 = h;
    yc = (((_e15 + 0.5f) * _e18) + (((_e23 - 0.5f) * 0.12f) * _e28));
    let _e32 = i_1;
    let _e35 = glt_h1_((_e32 + 7f));
    tilt = ((_e35 - 0.5f) * 0.03f);
    let _e41 = q_1;
    let _e43 = yc;
    let _e45 = tilt;
    let _e46 = q_1;
    let _e49 = glt_ratio;
    let _e55 = q_1;
    let _e59 = i_1;
    y = (((_e41.y - _e43) - (_e45 * (_e46.x - (0.5f * _e49)))) - (0.008f * sin(((_e55.x * 3f) + (_e59 * 2f)))));
    let _e68 = h;
    half = (0.57f * _e68);
    let _e71 = y;
    let _e73 = half;
    edge = (abs(_e71) - _e73);
    let _e79 = aa;
    let _e81 = aa;
    let _e82 = edge;
    band = (1f - smoothstep(-(_e79), _e81, _e82));
    let _e88 = i_1;
    let _e91 = glt_h1_((_e88 + 11f));
    x0_ = (-0.08f + ((_e91 - 0.5f) * 0.06f));
    let _e98 = x0_;
    let _e100 = aa;
    let _e103 = glt_ratio;
    let _e106 = t_1;
    let _e109 = y;
    front = (mix((_e98 - (2f * _e100)), (_e103 + 0.12f), _e106) + (0.35f * _e109));
    let _e113 = x0_;
    let _e115 = y;
    start = (_e113 + (0.35f * _e115));
    let _e119 = start;
    let _e120 = aa;
    let _e122 = start;
    let _e123 = aa;
    let _e125 = q_1;
    let _e129 = front;
    let _e130 = aa;
    let _e132 = front;
    let _e133 = aa;
    let _e135 = q_1;
    along = (smoothstep((_e119 - _e120), (_e122 + _e123), _e125.x) * (1f - smoothstep((_e129 - _e130), (_e132 + _e133), _e135.x)));
    let _e144 = edge;
    let _e150 = front;
    let _e151 = q_1;
    rim = (smoothstep(-0.012f, 0f, _e144) + (0.6f * (1f - smoothstep(0f, 0.02f, (_e150 - _e151.x)))));
    let _e159 = band;
    let _e160 = along;
    let _e162 = rim;
    let _e166 = band;
    let _e168 = along;
    return vec2<f32>((_e159 * _e160), ((clamp(_e162, 0f, 1f) * _e166) * _e168));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var q_2: vec2<f32>;
    var n_2: f32 = glt_lines;
    var draw: f32;
    var cover: f32 = 0f;
    var rim_1: f32 = 0f;
    var k: i32 = 0i;
    var i_2: f32;
    var t_2: f32;
    var s: vec2<f32>;
    var dry: f32;
    var streak: f32;
    var l: f32;
    var glow: vec3<f32>;
    var ink: vec3<f32>;
    var base: vec3<f32>;
    var m: f32;
    var local: vec3<f32>;
    var tint: vec3<f32>;

    uv_1 = uv;
    let _e7 = uv_1;
    let _e8 = glt_getFromColor(_e7);
    a = _e8;
    let _e10 = uv_1;
    let _e11 = glt_getToColor(_e10);
    b = _e11;
    let _e13 = uv_1;
    let _e15 = glt_ratio;
    let _e18 = uv_1;
    q_2 = vec2<f32>((_e13.x * _e15), (1f - _e18.y));
    let _e24 = glt_progress;
    draw = (_e24 / 0.72f);
    loop {
        let _e34 = k;
        if !((_e34 < 9i)) {
            break;
        }
        {
            let _e41 = k;
            i_2 = f32(_e41);
            let _e44 = i_2;
            let _e45 = n_2;
            if (_e44 >= _e45) {
                break;
            }
            let _e47 = draw;
            let _e48 = n_2;
            let _e50 = i_2;
            t_2 = clamp(((_e47 * _e48) - (_e50 * 0.92f)), 0f, 1f);
            let _e58 = t_2;
            let _e59 = t_2;
            let _e63 = t_2;
            t_2 = ((_e58 * _e59) * (3f - (2f * _e63)));
            let _e67 = q_2;
            let _e68 = i_2;
            let _e69 = t_2;
            let _e70 = glt_stroke(_e67, _e68, _e69);
            s = _e70;
            let _e72 = cover;
            let _e73 = s;
            cover = (_e72 + _e73.x);
            let _e76 = rim_1;
            let _e77 = s;
            rim_1 = max(_e76, _e77.y);
        }
        continuing {
            let _e38 = k;
            k = (_e38 + 1i);
        }
    }
    let _e82 = glt_progress;
    dry = smoothstep(0.7f, 1f, _e82);
    let _e89 = q_2;
    let _e96 = glt_h1_((floor((_e89.y * 260f)) + 0.37f));
    streak = (0.94f + (0.06f * smoothstep(0.2f, 0.8f, _e96)));
    let _e101 = b;
    l = dot(_e101.xyz, vec3<f32>(0.299f, 0.587f, 0.114f));
    let _e109 = l;
    let _e110 = b;
    let _e112 = l;
    glow = clamp((((vec3(_e109) + ((_e110.xyz - vec3(_e112)) * 1.6f)) * 1.2f) + vec3(0.1f)), vec3(0f), vec3(1f));
    let _e130 = glow;
    let _e132 = streak;
    let _e133 = cover;
    let _e140 = rim_1;
    let _e144 = b;
    let _e146 = dry;
    ink = mix(((_e130 * mix(1f, _e132, min(_e133, 1f))) * (1f - (0.15f * _e140))), _e144.xyz, vec3(_e146));
    let _e150 = a;
    let _e159 = cover;
    base = mix(_e150.xyz, vec3(1f), vec3((0.66999996f * min(_e159, 1f))));
    let _e166 = base;
    let _e169 = dry;
    base = mix(_e166, vec3(1f), vec3(_e169));
    let _e172 = cover;
    let _e174 = dry;
    m = mix(_e172, 1f, _e174);
    let _e177 = m;
    if (_e177 <= 1f) {
        let _e182 = ink;
        let _e183 = m;
        local = mix(vec3(1f), _e182, vec3(_e183));
    } else {
        let _e186 = ink;
        let _e189 = ink;
        let _e190 = m;
        local = (_e186 * mix(vec3(1f), _e189, vec3((_e190 - 1f))));
    }
    let _e197 = local;
    tint = _e197;
    let _e199 = base;
    let _e200 = tint;
    let _e206 = clamp((_e199 * _e200), vec3(0f), vec3(1f));
    let _e207 = a;
    let _e209 = b;
    let _e211 = cover;
    let _e215 = dry;
    return vec4<f32>(_e206.x, _e206.y, _e206.z, mix(_e207.w, _e209.w, mix(min(_e211, 1f), 1f, _e215)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
