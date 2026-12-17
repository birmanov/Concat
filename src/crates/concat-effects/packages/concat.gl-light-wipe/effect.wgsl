// SPDX-License-Identifier: MIT
// LightWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: vec2<f32> = vec2<f32>(1f, -0.35f);

const glt_width: f32 = 0.04f;

const glt_intensity: f32 = 1.2f;

const glt_color: vec3<f32> = vec3<f32>(1f, 0.86f, 0.66f);

const glt_TAPS: i32 = 12i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e12 = v_1;
    let _e14 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e12 - (floor((_e12 / _e14)) * _e14)))));
}

fn glt_ease(t: f32) -> f32 {
    var t_1: f32;

    t_1 = t;
    let _e11 = t_1;
    let _e12 = t_1;
    let _e13 = t_1;
    let _e17 = t_1;
    return (0.5f * (_e11 + ((_e12 * _e13) * (3f - (2f * _e17)))));
}

fn glt_frame(st: vec2<f32>, m: f32) -> vec4<f32> {
    var st_1: vec2<f32>;
    var m_1: f32;

    st_1 = st;
    m_1 = m;
    let _e12 = st_1;
    let _e13 = glt_getFromColor(_e12);
    let _e14 = st_1;
    let _e15 = glt_getToColor(_e14);
    let _e16 = m_1;
    return mix(_e13, _e15, vec4(_e16));
}

fn glt_highlight(c: vec4<f32>) -> vec3<f32> {
    var c_1: vec4<f32>;
    var lum: f32;

    c_1 = c;
    let _e10 = c_1;
    lum = dot(_e10.xyz, vec3<f32>(0.2126f, 0.7152f, 0.0722f));
    let _e18 = c_1;
    let _e20 = c_1;
    let _e25 = lum;
    return ((_e18.xyz * _e20.w) * smoothstep(0.45f, 1f, _e25));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var local: vec2<f32>;
    var dir: vec2<f32>;
    var p_4: vec2<f32>;
    var e: f32;
    var w: f32 = 0.04f;
    var s: f32;
    var margin: f32;
    var pos: f32;
    var d: f32;
    var m_2: f32;
    var env: f32;
    var core: f32;
    var g: f32;
    var glint: f32;
    var halo: f32;
    var band: f32;
    var glow: f32;
    var c_2: vec4<f32>;
    var bloom: vec3<f32> = vec3(0f);
    var spread: f32;
    var i: i32 = 0i;
    var t_2: f32;
    var st_2: vec2<f32>;
    var dq: f32;
    var hue: vec3<f32>;
    var lum_1: f32;
    var light: vec3<f32>;
    var rgb: vec3<f32>;

    uv_1 = uv;
    if true {
        local = vec2<f32>(0.9438583f, -0.3303504f);
    } else {
        local = vec2<f32>(1f, 0f);
    }
    let _e28 = local;
    dir = _e28;
    let _e30 = uv_1;
    let _e34 = glt_ratio;
    p_4 = ((_e30 - vec2(0.5f)) * vec2<f32>(_e34, 1f));
    let _e40 = dir;
    let _e43 = glt_ratio;
    let _e45 = dir;
    e = (0.5f * ((abs(_e40.x) * _e43) + abs(_e45.y)));
    let _e56 = w;
    s = (0.35f * _e56);
    let _e59 = s;
    let _e61 = w;
    margin = (_e59 + (2f * _e61));
    let _e65 = e;
    let _e67 = margin;
    let _e70 = e;
    let _e71 = margin;
    let _e74 = glt_progress;
    let _e75 = glt_ease(_e74);
    pos = ((-(_e65) - _e67) + ((2f * (_e70 + _e71)) * _e75));
    let _e79 = p_4;
    let _e80 = dir;
    let _e82 = pos;
    d = (dot(_e79, _e80) - _e82);
    let _e86 = s;
    let _e88 = s;
    let _e89 = d;
    m_2 = (1f - smoothstep(-(_e86), _e88, _e89));
    let _e95 = glt_progress;
    let _e100 = glt_progress;
    env = (smoothstep(0f, 0.2f, _e95) * (1f - smoothstep(0.8f, 1f, _e100)));
    let _e105 = d;
    let _e107 = d;
    let _e109 = w;
    let _e110 = w;
    core = exp(((-(_e105) * _e107) / (_e109 * _e110)));
    let _e115 = d;
    let _e117 = w;
    let _e121 = w;
    g = ((_e115 + (2.2f * _e117)) / (0.3f * _e121));
    let _e126 = g;
    let _e128 = g;
    glint = (0.45f * exp((-(_e126) * _e128)));
    let _e134 = d;
    let _e138 = w;
    halo = (0.35f * exp((-(abs(_e134)) / (5f * _e138))));
    let _e144 = core;
    let _e145 = glint;
    let _e147 = halo;
    let _e149 = env;
    band = ((((_e144 + _e145) + _e147) * _e149) * glt_intensity);
    let _e153 = core;
    let _e154 = glint;
    let _e156 = env;
    glow = (((_e153 + _e154) * _e156) * glt_intensity);
    let _e160 = uv_1;
    let _e161 = m_2;
    let _e162 = glt_frame(_e160, _e161);
    c_2 = _e162;
    let _e168 = w;
    spread = min((3f * _e168), 0.12f);
    loop {
        let _e175 = i;
        if !((_e175 < glt_TAPS)) {
            break;
        }
        {
            let _e181 = i;
            t_2 = ((((f32(_e181) + 0.5f) / 12f) * 2f) - 1f);
            let _e193 = p_4;
            let _e194 = dir;
            let _e195 = t_2;
            let _e196 = spread;
            let _e200 = glt_ratio;
            let _e207 = glt_mirror((((_e193 + (_e194 * (_e195 * _e196))) / vec2<f32>(_e200, 1f)) + vec2(0.5f)));
            st_2 = _e207;
            let _e209 = st_2;
            let _e213 = glt_ratio;
            let _e217 = dir;
            let _e219 = pos;
            dq = (dot(((_e209 - vec2(0.5f)) * vec2<f32>(_e213, 1f)), _e217) - _e219);
            let _e222 = bloom;
            let _e224 = t_2;
            let _e227 = st_2;
            let _e229 = s;
            let _e231 = s;
            let _e232 = dq;
            let _e235 = glt_frame(_e227, (1f - smoothstep(-(_e229), _e231, _e232)));
            let _e236 = glt_highlight(_e235);
            bloom = (_e222 + ((1f - abs(_e224)) * _e236));
        }
        continuing {
            let _e178 = i;
            i = (_e178 + 1i);
        }
    }
    let _e239 = bloom;
    bloom = (_e239 / vec3(6f));
    let _e248 = core;
    let _e249 = core;
    hue = mix(glt_color, vec3(1f), vec3((_e248 * _e249)));
    let _e254 = c_2;
    lum_1 = dot(_e254.xyz, vec3<f32>(0.2126f, 0.7152f, 0.0722f));
    let _e262 = hue;
    let _e263 = band;
    let _e267 = lum_1;
    let _e271 = hue;
    let _e272 = bloom;
    let _e274 = glow;
    let _e279 = hue;
    let _e280 = core;
    let _e282 = env;
    light = ((((_e262 * _e263) * (0.3f + (0.9f * _e267))) + (((_e271 * _e272) * _e274) * 4f)) + ((((_e279 * _e280) * _e282) * glt_intensity) * 1.6f));
    let _e291 = c_2;
    let _e295 = light;
    rgb = (vec3(1f) - ((vec3(1f) - _e291.xyz) * exp(-(_e295))));
    let _e302 = rgb;
    let _e303 = c_2;
    return vec4<f32>(_e302.x, _e302.y, _e302.z, _e303.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
