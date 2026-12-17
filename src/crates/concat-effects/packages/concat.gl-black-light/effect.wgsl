// SPDX-License-Identifier: MIT
// BlackLight from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_glow: f32 = 1f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_fluorescence(c: vec3<f32>) -> vec3<f32> {
    var c_1: vec3<f32>;
    var mx: f32;
    var mn: f32;
    var s: f32;
    var hue: vec3<f32>;
    var neon: vec3<f32>;
    var white: vec3<f32>;

    c_1 = c;
    let _e6 = c_1;
    let _e8 = c_1;
    let _e10 = c_1;
    mx = max(_e6.x, max(_e8.y, _e10.z));
    let _e15 = c_1;
    let _e17 = c_1;
    let _e19 = c_1;
    mn = min(_e15.x, min(_e17.y, _e19.z));
    let _e24 = mx;
    let _e25 = mn;
    s = (_e24 - _e25);
    let _e28 = c_1;
    let _e29 = mn;
    let _e32 = s;
    hue = ((_e28 - vec3(_e29)) / vec3((_e32 + 0.001f)));
    let _e38 = hue;
    let _e39 = hue;
    let _e41 = s;
    let _e45 = s;
    let _e48 = mx;
    neon = (((((_e38 * _e39) * _e41) * smoothstep(0.1f, 0.7f, _e45)) * _e48) * 1.6f);
    let _e59 = mn;
    white = (vec3<f32>(0.62f, 0.5f, 1f) * smoothstep(0.55f, 0.95f, _e59));
    let _e68 = mx;
    let _e71 = neon;
    let _e73 = white;
    return (((vec3<f32>(0.07f, 0.02f, 0.14f) * (0.3f + _e68)) + _e71) + _e73);
}

fn glt_halo(uv: vec2<f32>, incoming: bool, asp: vec2<f32>) -> vec3<f32> {
    var uv_1: vec2<f32>;
    var incoming_1: bool;
    var asp_1: vec2<f32>;
    var s_1: vec3<f32> = vec3(0f);
    var i: i32 = 0i;
    var an: f32;
    var o: vec2<f32>;
    var local: vec4<f32>;
    var c_2: vec4<f32>;

    uv_1 = uv;
    incoming_1 = incoming;
    asp_1 = asp;
    loop {
        let _e15 = i;
        if !((_e15 < 6i)) {
            break;
        }
        {
            let _e23 = i;
            an = ((1.047f * f32(_e23)) + 0.5f);
            let _e29 = an;
            let _e31 = an;
            let _e36 = asp_1;
            o = ((vec2<f32>(cos(_e29), sin(_e31)) * 0.022f) * _e36);
            let _e39 = incoming_1;
            if _e39 {
                let _e40 = uv_1;
                let _e41 = o;
                let _e43 = glt_getToColor((_e40 + _e41));
                local = _e43;
            } else {
                let _e44 = uv_1;
                let _e45 = o;
                let _e47 = glt_getFromColor((_e44 + _e45));
                local = _e47;
            }
            let _e49 = local;
            c_2 = _e49;
            let _e51 = s_1;
            let _e52 = c_2;
            let _e54 = glt_fluorescence(_e52.xyz);
            s_1 = (_e51 + _e54);
        }
        continuing {
            let _e19 = i;
            i = (_e19 + 1i);
        }
    }
    let _e56 = s_1;
    return (_e56 / vec3(6f));
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var p_4: f32;
    var asp_2: vec2<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var k: f32;
    var ua: vec3<f32>;
    var ub: vec3<f32>;
    var gb: f32;
    var s_2: f32;
    var h: vec3<f32>;
    var dark: vec3<f32>;
    var day: vec3<f32>;

    uv_3 = uv_2;
    let _e6 = glt_progress;
    p_4 = _e6;
    let _e9 = glt_ratio;
    asp_2 = vec2<f32>((1f / _e9), 1f);
    let _e14 = uv_3;
    let _e15 = glt_getFromColor(_e14);
    a = _e15;
    let _e17 = uv_3;
    let _e18 = glt_getToColor(_e17);
    b = _e18;
    let _e22 = p_4;
    let _e27 = p_4;
    k = (smoothstep(0.05f, 0.3f, _e22) * (1f - smoothstep(0.7f, 0.95f, _e27)));
    let _e32 = a;
    let _e34 = glt_fluorescence(_e32.xyz);
    ua = _e34;
    let _e36 = b;
    let _e38 = glt_fluorescence(_e36.xyz);
    ub = _e38;
    let _e40 = ub;
    gb = dot(_e40, vec3(0.33f));
    let _e45 = p_4;
    let _e50 = gb;
    s_2 = clamp((((_e45 - 0.32f) * 4f) + ((_e50 - 0.3f) * 1.5f)), 0f, 1f);
    let _e60 = s_2;
    let _e63 = p_4;
    let _e66 = k;
    s_2 = mix(_e60, smoothstep(0.35f, 0.65f, _e63), (1f - _e66));
    let _e69 = uv_3;
    let _e71 = asp_2;
    let _e72 = glt_halo(_e69, false, _e71);
    let _e73 = uv_3;
    let _e75 = asp_2;
    let _e76 = glt_halo(_e73, true, _e75);
    let _e77 = s_2;
    h = mix(_e72, _e76, vec3(_e77));
    let _e81 = ua;
    let _e82 = ub;
    let _e83 = s_2;
    let _e89 = h;
    dark = (mix(_e81, _e82, vec3(_e83)) + (0.5f * _e89));
    let _e93 = a;
    let _e95 = b;
    let _e97 = s_2;
    day = mix(_e93.xyz, _e95.xyz, vec3(_e97));
    let _e101 = day;
    let _e102 = dark;
    let _e103 = k;
    let _e108 = min(mix(_e101, _e102, vec3(_e103)), vec3(1f));
    let _e109 = a;
    let _e111 = b;
    let _e113 = s_2;
    return vec4<f32>(_e108.x, _e108.y, _e108.z, mix(_e109.w, _e111.w, _e113));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
