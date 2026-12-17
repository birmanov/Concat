// SPDX-License-Identifier: MIT
// Nightfall from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: vec2<f32> = vec2<f32>(1f, 0.2f);

const glt_night: f32 = 0.7f;

const glt_darkness: f32 = 0.8f;

const glt_bow: f32 = 0.5f;

const glt_dusk: vec3<f32> = vec3<f32>(1f, 0.52f, 0.24f);

const glt_dawn: vec3<f32> = vec3<f32>(1f, 0.66f, 0.62f);

const glt_moon: vec3<f32> = vec3<f32>(0.42f, 0.56f, 1f);

const glt_TW: f32 = 0.16f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_bent(q: vec2<f32>, dir: vec2<f32>) -> f32 {
    var q_1: vec2<f32>;
    var dir_1: vec2<f32>;
    var y: f32;

    q_1 = q;
    dir_1 = dir;
    let _e15 = q_1;
    let _e16 = dir_1;
    let _e19 = dir_1;
    y = dot(_e15, vec2<f32>(-(_e16.y), _e19.x));
    let _e24 = q_1;
    let _e25 = dir_1;
    let _e27 = y;
    let _e29 = y;
    return (dot(_e24, _e25) - ((glt_bow * _e27) * _e29));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var local: vec2<f32>;
    var dir_2: vec2<f32>;
    var a: vec2<f32>;
    var b: vec2<f32>;
    var x: f32;
    var e: f32;
    var n: f32 = 0.7f;
    var lo: f32;
    var hi: f32;
    var t: f32;
    var d: f32;
    var mid: f32;
    var ahead: f32;
    var c: vec4<f32>;
    var l: f32;
    var into: f32;
    var dark: f32;
    var gi: f32;
    var rim: f32;
    var env: f32;
    var wide: f32;
    var sun: vec3<f32>;
    var lit: vec3<f32>;
    var col: vec3<f32>;

    uv_1 = uv;
    if true {
        local = vec2<f32>(0.9805807f, 0.19611615f);
    } else {
        local = vec2<f32>(1f, 0f);
    }
    let _e31 = local;
    dir_2 = _e31;
    let _e34 = glt_ratio;
    a = vec2<f32>((0.5f * _e34), 0.5f);
    let _e39 = a;
    let _e41 = a;
    b = vec2<f32>(_e39.x, -(_e41.y));
    let _e46 = uv_1;
    let _e50 = glt_ratio;
    let _e54 = dir_2;
    let _e55 = glt_bent(((_e46 - vec2(0.5f)) * vec2<f32>(_e50, 1f)), _e54);
    x = _e55;
    let _e57 = a;
    let _e59 = dir_2;
    let _e63 = a;
    let _e65 = dir_2;
    e = ((_e57.x * abs(_e59.x)) + (_e63.y * abs(_e65.y)));
    let _e75 = e;
    let _e77 = a;
    let _e78 = dir_2;
    let _e79 = glt_bent(_e77, _e78);
    let _e80 = a;
    let _e82 = dir_2;
    let _e83 = glt_bent(-(_e80), _e82);
    let _e85 = b;
    let _e86 = dir_2;
    let _e87 = glt_bent(_e85, _e86);
    let _e88 = b;
    let _e90 = dir_2;
    let _e91 = glt_bent(-(_e88), _e90);
    lo = (min(-(_e75), min(min(_e79, _e83), min(_e87, _e91))) - 0.09f);
    let _e98 = e;
    let _e99 = a;
    let _e100 = dir_2;
    let _e101 = glt_bent(_e99, _e100);
    let _e102 = a;
    let _e104 = dir_2;
    let _e105 = glt_bent(-(_e102), _e104);
    let _e107 = b;
    let _e108 = dir_2;
    let _e109 = glt_bent(_e107, _e108);
    let _e110 = b;
    let _e112 = dir_2;
    let _e113 = glt_bent(-(_e110), _e112);
    hi = (max(_e98, max(max(_e101, _e105), max(_e109, _e113))) + 0.09f);
    let _e120 = glt_progress;
    let _e123 = glt_progress;
    t = mix(_e120, smoothstep(0f, 1f, _e123), 0.25f);
    let _e128 = lo;
    let _e129 = hi;
    let _e130 = n;
    let _e132 = t;
    d = mix(_e128, (_e129 + _e130), _e132);
    let _e135 = d;
    let _e137 = n;
    mid = (_e135 - (0.5f * _e137));
    let _e141 = mid;
    let _e143 = n;
    let _e146 = mid;
    let _e148 = n;
    let _e151 = x;
    ahead = smoothstep((_e141 - (0.12f * _e143)), (_e146 + (0.12f * _e148)), _e151);
    let _e154 = uv_1;
    let _e155 = glt_getToColor(_e154);
    let _e156 = uv_1;
    let _e157 = glt_getFromColor(_e156);
    let _e158 = ahead;
    c = mix(_e155, _e157, vec4(_e158));
    let _e162 = c;
    l = dot(_e162.xyz, vec3<f32>(0.299f, 0.587f, 0.114f));
    let _e170 = d;
    let _e171 = x;
    let _e173 = x;
    let _e174 = d;
    let _e176 = n;
    let _e180 = l;
    into = (min((_e170 - _e171), ((_e173 - _e174) + _e176)) - (0.06f * _e180));
    let _e188 = into;
    let _e194 = n;
    let _e196 = into;
    dark = (smoothstep(-0.04f, glt_TW, _e188) * mix(0.75f, 1f, smoothstep(0f, (0.5f * _e194), _e196)));
    let _e201 = into;
    gi = ((_e201 - 0.016f) / 0.096f);
    let _e212 = gi;
    let _e213 = gi;
    rim = max((1f - (_e212 * _e213)), 0f);
    let _e221 = glt_progress;
    let _e226 = glt_progress;
    env = (smoothstep(0f, 0.2f, _e221) * (1f - smoothstep(0.8f, 1f, _e226)));
    let _e231 = env;
    let _e232 = into;
    let _e242 = dark;
    wide = ((_e231 * exp((-(max(-(_e232), 0f)) / 0.3f))) * (1f - _e242));
    let _e246 = ahead;
    sun = mix(glt_dawn, glt_dusk, vec3(_e246));
    let _e250 = c;
    let _e252 = l;
    let _e262 = l;
    let _e264 = l;
    lit = (((mix(_e250.xyz, vec3(_e252), vec3(0.7f)) * glt_moon) * 1.2f) * (0.12f + ((0.6f * _e262) * _e264)));
    let _e269 = c;
    let _e271 = lit;
    let _e272 = dark;
    col = mix(_e269.xyz, _e271, vec3((_e272 * glt_darkness)));
    let _e277 = col;
    let _e278 = col;
    let _e279 = sun;
    let _e284 = rim;
    let _e286 = rim;
    let _e289 = wide;
    col = mix(_e277, ((_e278 * _e279) * 1.25f), vec3(clamp((((0.6f * _e284) * _e286) + (0.35f * _e289)), 0f, 1f)));
    let _e297 = col;
    let _e298 = c;
    return vec4<f32>(_e297.x, _e297.y, _e297.z, _e298.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
