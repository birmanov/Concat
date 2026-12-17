// SPDX-License-Identifier: MIT
// MotionDrift from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_rows: f32 = 26f;

const glt_drift: f32 = 0.6f;

const glt_STEPS: i32 = 12i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var q: vec3<f32>;

    p_5 = p_4;
    let _e8 = p_5;
    q = fract((vec3<f32>(_e8.xyx) * 0.1031f));
    let _e15 = q;
    let _e16 = q;
    let _e17 = q;
    q = (_e15 + vec3(dot(_e16, (_e17.yzx + vec3(33.33f)))));
    let _e25 = q;
    let _e27 = q;
    let _e30 = q;
    return fract(((_e25.x + _e27.y) * _e30.z));
}

fn glt_light(q_1: vec2<f32>) -> f32 {
    var q_2: vec2<f32>;

    q_2 = q_1;
    let _e8 = q_2;
    let _e14 = glt_getToColor(clamp(_e8, vec2(0f), vec2(1f)));
    return dot(_e14.xyz, vec3<f32>(0.299f, 0.587f, 0.114f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a: vec2<f32>;
    var n: vec2<f32>;
    var e: f32;
    var q_3: vec2<f32>;
    var hx: vec2<f32>;
    var hy: vec2<f32> = vec2<f32>(0f, 0.03f);
    var b: vec2<f32>;
    var l: f32;
    var busy: f32 = 0f;
    var left: f32 = 7f;
    var at: vec2<f32> = vec2(-1f);
    var g: vec2<f32> = vec2(0f);
    var i: i32 = 0i;
    var k: vec2<f32>;
    var c: vec2<f32>;
    var m: vec4<f32>;
    var w: vec2<f32>;
    var pan: vec2<f32>;
    var t: f32;

    uv_1 = uv;
    let _e8 = glt_ratio;
    a = vec2<f32>(_e8, 1f);
    let _e12 = glt_ratio;
    n = floor(vec2<f32>((glt_rows * _e12), glt_rows));
    let _e17 = glt_progress;
    let _e18 = glt_progress;
    let _e22 = glt_progress;
    e = ((_e17 * _e18) * (3f - (2f * _e22)));
    let _e27 = uv_1;
    q_3 = _e27;
    let _e30 = glt_ratio;
    hx = vec2<f32>((0.03f / _e30), 0f);
    let _e39 = uv_1;
    let _e40 = n;
    b = floor((_e39 * _e40));
    let _e44 = b;
    let _e48 = n;
    let _e50 = glt_light(((_e44 + vec2(0.5f)) / _e48));
    l = _e50;
    loop {
        let _e65 = i;
        if !((_e65 < glt_STEPS)) {
            break;
        }
        {
            let _e71 = q_3;
            let _e72 = n;
            k = floor((_e71 * _e72));
            let _e76 = k;
            let _e80 = n;
            c = ((_e76 + vec2(0.5f)) / _e80);
            let _e83 = left;
            let _e86 = k;
            let _e87 = at;
            if ((_e83 > 0.5f) && any((_e86 != _e87))) {
                {
                    let _e91 = c;
                    let _e92 = hx;
                    let _e94 = glt_light((_e91 + _e92));
                    let _e95 = c;
                    let _e96 = hx;
                    let _e98 = glt_light((_e95 - _e96));
                    let _e99 = c;
                    let _e100 = hy;
                    let _e102 = glt_light((_e99 + _e100));
                    let _e103 = c;
                    let _e104 = hy;
                    let _e106 = glt_light((_e103 - _e104));
                    m = vec4<f32>(_e94, _e98, _e102, _e106);
                    let _e109 = i;
                    if (_e109 == 0i) {
                        let _e112 = m;
                        let _e113 = l;
                        busy = dot(abs((_e112 - vec4(_e113))), vec4(1f));
                    }
                    let _e120 = m;
                    let _e122 = m;
                    g = (_e120.xz - _e122.yw);
                    let _e125 = k;
                    at = _e125;
                    let _e126 = left;
                    left = (_e126 - 1f);
                }
            }
            let _e129 = c;
            let _e130 = a;
            w = (_e129 * _e130);
            let _e134 = w;
            let _e142 = w;
            let _e150 = w;
            let _e159 = w;
            pan = vec2<f32>((sin(((3.1f * _e134.y) + 1f)) + (0.6f * sin((5f * _e142.x)))), ((0.8f * cos(((3.7f * _e150.x) + 0.4f))) + (0.5f * sin((6f * _e159.y)))));
            let _e167 = q_3;
            let _e169 = pan;
            let _e172 = g;
            let _e175 = g;
            let _e181 = g;
            let _e184 = a;
            let _e187 = e;
            q_3 = clamp((_e167 - (((((((0.6f * _e169) + (1.8f * vec2<f32>(-(_e172.y), _e175.x))) - (1.2f * _e181)) / _e184) * glt_drift) * _e187) / vec2(12f))), vec2(0f), vec2(1f));
        }
        continuing {
            let _e68 = i;
            i = (_e68 + 1i);
        }
    }
    let _e203 = busy;
    let _e207 = b;
    let _e208 = glt_hash(_e207);
    t = (mix(0.66f, 0.36f, smoothstep(0.02f, 0.5f, _e203)) + (0.16f * _e208));
    let _e212 = q_3;
    let _e213 = glt_getFromColor(_e212);
    let _e214 = uv_1;
    let _e215 = glt_getToColor(_e214);
    let _e218 = glt_progress;
    let _e219 = t;
    return mix(_e213, _e215, vec4(smoothstep(0f, 0.16f, (_e218 - _e219))));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
