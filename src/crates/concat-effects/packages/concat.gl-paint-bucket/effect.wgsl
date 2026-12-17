// SPDX-License-Identifier: MIT
// PaintBucket from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_seedA: vec2<f32> = vec2<f32>(0.3f, 0.7f);

const glt_seedB: vec2<f32> = vec2<f32>(0.75f, 0.25f);

const glt_hold: f32 = 0.8f;

const glt_W: f32 = 0.025f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_smoothTo(uv: vec2<f32>) -> vec3<f32> {
    var uv_1: vec2<f32>;
    var px: vec2<f32>;
    var c: vec3<f32>;
    var g: vec2<f32> = vec2<f32>(1f, 0f);
    var turn: mat2x2<f32> = mat2x2<f32>(vec2<f32>(0.5f, 0.8660254f), vec2<f32>(-0.8660254f, 0.5f));
    var i: i32 = 0i;

    uv_1 = uv;
    let _e10 = glt_ratio;
    px = vec2<f32>((0.008f / _e10), 0.008f);
    let _e15 = uv_1;
    let _e21 = glt_getToColor(clamp(_e15, vec2(0f), vec2(1f)));
    c = _e21.xyz;
    loop {
        let _e39 = i;
        if !((_e39 < 6i)) {
            break;
        }
        {
            let _e46 = c;
            let _e47 = uv_1;
            let _e48 = g;
            let _e49 = px;
            let _e57 = glt_getToColor(clamp((_e47 + (_e48 * _e49)), vec2(0f), vec2(1f)));
            c = (_e46 + _e57.xyz);
            let _e60 = turn;
            let _e61 = g;
            g = (_e60 * _e61);
        }
        continuing {
            let _e43 = i;
            i = (_e43 + 1i);
        }
    }
    let _e63 = c;
    return (_e63 / vec3(7f));
}

fn glt_dist(p_4: vec2<f32>, seed: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var seed_1: vec2<f32>;

    p_5 = p_4;
    seed_1 = seed;
    let _e11 = p_5;
    let _e12 = seed_1;
    let _e14 = glt_ratio;
    return length(((_e11 - _e12) * vec2<f32>(_e14, 1f)));
}

fn glt_gap(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;

    p_7 = p_6;
    let _e9 = p_7;
    let _e10 = glt_dist(_e9, glt_seedA);
    let _e11 = p_7;
    let _e12 = glt_dist(_e11, glt_seedB);
    return min(_e10, _e12);
}

fn glt_reach(d: f32, here: vec3<f32>, paint: vec3<f32>) -> f32 {
    var d_1: f32;
    var here_1: vec3<f32>;
    var paint_1: vec3<f32>;
    var lh: f32;
    var lp: f32;
    var t: f32;
    var c_1: f32;
    var a: f32;

    d_1 = d;
    here_1 = here;
    paint_1 = paint;
    let _e13 = here_1;
    lh = dot(_e13, vec3(1f));
    let _e18 = paint_1;
    lp = dot(_e18, vec3(1f));
    let _e24 = here_1;
    let _e25 = lh;
    let _e30 = paint_1;
    let _e31 = lp;
    let _e40 = lh;
    let _e41 = lp;
    t = ((2.5f * length(((_e24 / vec3((_e25 + 0.15f))) - (_e30 / vec3((_e31 + 0.15f)))))) + (0.2f * abs((_e40 - _e41))));
    let _e47 = t;
    t = max((_e47 - 0.05f), 0f);
    let _e53 = t;
    let _e55 = t;
    c_1 = min(((1.3f * _e53) / (_e55 + 0.3f)), 1f);
    let _e64 = d_1;
    let _e66 = c_1;
    let _e68 = d_1;
    let _e77 = d_1;
    a = ((0.85f * ((0.4f * _e64) + (glt_hold * max((_e66 - (0.4f * _e68)), 0f)))) + (0.15f * _e77));
    let _e81 = a;
    return (_e81 / 0.898f);
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var a_1: vec4<f32>;
    var b: vec4<f32>;
    var here_2: vec3<f32>;
    var far: f32;
    var dA: f32;
    var dB: f32;
    var arrive: f32;
    var d_2: f32;
    var front: f32;
    var m: f32;
    var rim: f32;

    uv_3 = uv_2;
    let _e9 = uv_3;
    let _e10 = glt_getFromColor(_e9);
    a_1 = _e10;
    let _e12 = uv_3;
    let _e13 = glt_getToColor(_e12);
    b = _e13;
    let _e15 = uv_3;
    let _e16 = glt_smoothTo(_e15);
    here_2 = _e16;
    let _e20 = glt_gap(vec2(0f));
    let _e23 = glt_gap(vec2(1f));
    let _e28 = glt_gap(vec2<f32>(0f, 1f));
    let _e32 = glt_gap(vec2<f32>(1f, 0f));
    far = max(max(_e20, _e23), max(_e28, _e32));
    let _e36 = uv_3;
    let _e37 = glt_dist(_e36, glt_seedA);
    let _e38 = far;
    dA = (_e37 / _e38);
    let _e41 = uv_3;
    let _e42 = glt_dist(_e41, glt_seedB);
    let _e43 = far;
    dB = (_e42 / _e43);
    let _e46 = dA;
    let _e47 = here_2;
    let _e48 = glt_smoothTo(glt_seedA);
    let _e49 = glt_reach(_e46, _e47, _e48);
    let _e50 = dB;
    let _e51 = here_2;
    let _e52 = glt_smoothTo(glt_seedB);
    let _e53 = glt_reach(_e50, _e51, _e52);
    arrive = min(_e49, _e53);
    let _e56 = dA;
    let _e57 = dB;
    d_2 = min(min(_e56, _e57), 1f);
    let _e62 = arrive;
    let _e63 = d_2;
    let _e66 = d_2;
    arrive = min(_e62, mix(_e63, (0.5f + (0.5f * _e66)), glt_hold));
    let _e76 = glt_progress;
    let _e79 = glt_progress;
    front = mix(-0.025f, 1.025f, (_e76 + (0.07f * sin((6.2831855f * _e79)))));
    let _e87 = front;
    let _e89 = front;
    let _e90 = arrive;
    m = (1f - smoothstep((_e87 - glt_W), _e89, _e90));
    let _e94 = m;
    let _e98 = front;
    let _e99 = arrive;
    let _e105 = glt_progress;
    rim = ((_e94 * (1f - smoothstep(0f, 0.04f, (_e98 - _e99)))) * (1f - _e105));
    let _e109 = a_1;
    let _e110 = b;
    let _e115 = rim;
    let _e118 = mix(_e110.xyz, vec3(1f), vec3((0.4f * _e115)));
    let _e119 = b;
    let _e125 = m;
    return mix(_e109, vec4<f32>(_e118.x, _e118.y, _e118.z, _e119.w), vec4(_e125));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
