// SPDX-License-Identifier: MIT
// Multitude from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_tint: f32 = 1f;

const glt_bounce: f32 = 0.9f;

const glt_punch: f32 = 0.05f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_fromPre(p_4: vec2<f32>) -> vec4<f32> {
    var p_5: vec2<f32>;
    var c: vec4<f32>;

    p_5 = p_4;
    let _e8 = p_5;
    let _e9 = glt_getFromColor(_e8);
    c = _e9;
    let _e11 = c;
    let _e13 = c;
    let _e15 = (_e11.xyz * _e13.w);
    let _e16 = c;
    return vec4<f32>(_e15.x, _e15.y, _e15.z, _e16.w);
}

fn glt_toPre(p_6: vec2<f32>) -> vec4<f32> {
    var p_7: vec2<f32>;
    var c_1: vec4<f32>;

    p_7 = p_6;
    let _e10 = p_7;
    let _e17 = glt_getToColor((vec2(1f) - abs((vec2(1f) - abs(_e10)))));
    c_1 = _e17;
    let _e19 = c_1;
    let _e21 = c_1;
    let _e23 = (_e19.xyz * _e21.w);
    let _e24 = c_1;
    return vec4<f32>(_e23.x, _e23.y, _e23.z, _e24.w);
}

fn glt_hit(t0_: f32, d: f32) -> f32 {
    var t0_1: f32;
    var d_1: f32;
    var x: f32;

    t0_1 = t0_;
    d_1 = d;
    let _e10 = glt_progress;
    let _e11 = t0_1;
    let _e13 = d_1;
    x = (clamp(((_e10 - _e11) / _e13), 0f, 1f) - 1f);
    let _e22 = x;
    let _e23 = x;
    let _e28 = x;
    return (1f + ((_e22 * _e23) * ((1.9f * _e28) + glt_bounce)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var e: f32;
    var settle: f32;
    var p_8: vec2<f32>;
    var s: f32;
    var g: vec2<f32>;
    var n: vec2<f32>;
    var w: vec2<f32>;
    var a: vec4<f32> = vec4(0f);
    var j: i32 = 0i;
    var i: i32;
    var b: vec4<f32> = vec4(0f);
    var j_1: i32 = 0i;
    var i_1: i32;
    var o: vec2<f32>;
    var q: vec2<f32>;
    var m: vec4<f32> = vec4(0f);
    var j_2: i32 = 0i;
    var i_2: i32;
    var d_2: vec4<f32>;
    var c_2: vec4<f32>;
    var alpha: f32;

    uv_1 = uv;
    let _e10 = glt_hit(0.04f, 0.17f);
    let _e13 = glt_hit(0.22f, 0.17f);
    let _e17 = glt_hit(0.42f, 0.17f);
    let _e21 = glt_hit(0.62f, 0.16f);
    e = (((_e10 + _e13) + _e17) + _e21);
    let _e25 = glt_progress;
    settle = clamp(((1f - _e25) / 0.17f), 0f, 1f);
    let _e33 = uv_1;
    let _e40 = glt_progress;
    let _e43 = settle;
    let _e45 = settle;
    let _e47 = settle;
    p_8 = (((_e33 - vec2(0.5f)) * (1f - ((((glt_punch * smoothstep(0.77f, 0.83f, _e40)) * _e43) * _e45) * _e47))) + vec2(0.5f));
    let _e55 = e;
    s = exp((_e55 * 1.0986123f));
    let _e61 = p_8;
    let _e65 = s;
    g = (((_e61 - vec2(0.5f)) * _e65) + vec2(0.5f));
    let _e71 = g;
    n = floor((_e71 - vec2(0.5f)));
    let _e77 = g;
    let _e81 = n;
    w = ((_e77 - vec2(0.5f)) - _e81);
    let _e86 = w;
    let _e90 = w;
    let _e93 = e;
    w = mix(smoothstep(vec2(0.1f), vec2(0.9f), _e86), _e90, vec2(smoothstep(2f, 4f, _e93)));
    loop {
        let _e102 = j;
        if !((_e102 < 3i)) {
            break;
        }
        {
            i = 0i;
            loop {
                let _e111 = i;
                if !((_e111 < 3i)) {
                    break;
                }
                let _e118 = a;
                let _e119 = g;
                let _e120 = i;
                let _e122 = j;
                let _e130 = s;
                let _e136 = glt_fromPre(fract((_e119 + (((vec2<f32>(f32(_e120), f32(_e122)) - vec2(1f)) * 0.00055f) * (_e130 - 1f)))));
                a = (_e118 + (_e136 / vec4(9f)));
                continuing {
                    let _e115 = i;
                    i = (_e115 + 1i);
                }
            }
        }
        continuing {
            let _e106 = j;
            j = (_e106 + 1i);
        }
    }
    loop {
        let _e146 = j_1;
        if !((_e146 < 4i)) {
            break;
        }
        {
            i_1 = 0i;
            loop {
                let _e155 = i_1;
                if !((_e155 < 4i)) {
                    break;
                }
                {
                    let _e162 = i_1;
                    let _e164 = j_1;
                    o = vec2<f32>(f32(_e162), f32(_e164));
                    let _e170 = w;
                    let _e173 = w;
                    let _e175 = o;
                    q = (0.5f * mix((vec2(1f) - _e170), _e173, step(vec2(1.5f), _e175)));
                    let _e181 = b;
                    let _e182 = q;
                    let _e184 = q;
                    let _e187 = n;
                    let _e192 = o;
                    let _e195 = s;
                    let _e201 = glt_toPre(((((_e187 - vec2(0.25f)) + (0.5f * _e192)) / vec2(_e195)) + vec2(0.5f)));
                    b = (_e181 + ((_e182.x * _e184.y) * _e201));
                }
                continuing {
                    let _e159 = i_1;
                    i_1 = (_e159 + 1i);
                }
            }
        }
        continuing {
            let _e150 = j_1;
            j_1 = (_e150 + 1i);
        }
    }
    loop {
        let _e209 = j_2;
        if !((_e209 < 2i)) {
            break;
        }
        {
            i_2 = 0i;
            loop {
                let _e218 = i_2;
                if !((_e218 < 2i)) {
                    break;
                }
                let _e225 = m;
                let _e229 = i_2;
                let _e231 = j_2;
                let _e237 = glt_fromPre((vec2(0.25f) + (0.5f * vec2<f32>(f32(_e229), f32(_e231)))));
                m = (_e225 + (0.25f * _e237));
                continuing {
                    let _e222 = i_2;
                    i_2 = (_e222 + 1i);
                }
            }
        }
        continuing {
            let _e213 = j_2;
            j_2 = (_e213 + 1i);
        }
    }
    let _e240 = a;
    let _e241 = m;
    let _e247 = e;
    d_2 = ((_e240 - _e241) * mix(1f, 0.35f, smoothstep(2f, 4f, _e247)));
    let _e252 = d_2;
    let _e254 = d_2;
    let _e256 = d_2;
    let _e266 = mix(_e254.xyz, vec3(dot(_e256.xyz, vec3<f32>(0.299f, 0.587f, 0.114f))), vec3(0.4f));
    d_2.x = _e266.x;
    d_2.y = _e266.y;
    d_2.z = _e266.z;
    let _e273 = a;
    let _e274 = b;
    let _e275 = d_2;
    let _e279 = e;
    c_2 = mix(_e273, (_e274 + _e275), vec4((glt_tint * smoothstep(0.3f, 2f, _e279))));
    let _e285 = c_2;
    let _e286 = p_8;
    let _e287 = glt_toPre(_e286);
    let _e290 = glt_progress;
    c_2 = mix(_e285, _e287, vec4(smoothstep(0.78f, 0.86f, _e290)));
    let _e294 = c_2;
    alpha = clamp(_e294.w, 0f, 1f);
    let _e300 = c_2;
    let _e302 = alpha;
    let _e313 = alpha;
    let _e315 = (clamp((_e300.xyz / vec3(max(_e302, 0.0001f))), vec3(0f), vec3(1f)) * step(0.0001f, _e313));
    let _e316 = alpha;
    return vec4<f32>(_e315.x, _e315.y, _e315.z, _e316);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
