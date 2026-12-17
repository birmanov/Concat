// SPDX-License-Identifier: MIT
// GlassRelief from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_refraction: f32 = 1f;

const glt_shine: f32 = 1f;

const glt_light: vec2<f32> = vec2<f32>(-0.6f, 0.8f);

const glt_TAPS: i32 = 24i;

const glt_RADIUS: f32 = 0.05f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_luma(c: vec4<f32>) -> f32 {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e10 = c_1;
    let _e17 = c_1;
    let _e22 = c_1;
    return ((dot(_e10.xyz, vec3<f32>(0.299f, 0.587f, 0.114f)) * _e17.w) + (0.3f * (1f - _e22.w)));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e12 = v_1;
    let _e14 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e12 - (floor((_e12 / _e14)) * _e14)))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var rise: f32;
    var melt: f32;
    var relief: f32;
    var turn: mat2x2<f32> = mat2x2<f32>(vec2<f32>(-0.73736f, 0.67549f), vec2<f32>(-0.67549f, -0.73736f));
    var dir: vec2<f32> = vec2<f32>(1f, 0f);
    var sw: f32 = 0f;
    var sl: f32 = 0f;
    var sdd: f32 = 0f;
    var sd: vec2<f32> = vec2(0f);
    var sld: vec2<f32> = vec2(0f);
    var i: i32 = 0i;
    var f: f32;
    var d: vec2<f32>;
    var w: f32;
    var l: f32;
    var h: f32;
    var g: vec2<f32>;
    var off: vec2<f32>;
    var behind: vec4<f32>;
    var fringe: f32;
    var cr: vec4<f32>;
    var cb: vec4<f32>;
    var n: vec3<f32>;
    var a: f32;
    var ld: vec2<f32>;
    var lt: vec3<f32>;
    var diff: f32;
    var spec: f32;
    var rim: f32;
    var glass: vec3<f32>;
    var to: vec4<f32>;
    var lag: f32;
    var fill: f32;

    uv_1 = uv;
    let _e12 = glt_progress;
    rise = smoothstep(0f, 0.4f, _e12);
    let _e17 = glt_progress;
    melt = smoothstep(0.35f, 1f, _e17);
    let _e20 = rise;
    let _e22 = melt;
    relief = (_e20 * (1f - _e22));
    loop {
        let _e55 = i;
        if !((_e55 < glt_TAPS)) {
            break;
        }
        {
            let _e61 = i;
            f = ((f32(_e61) + 0.5f) / 24f);
            let _e69 = f;
            let _e72 = dir;
            d = ((glt_RADIUS * sqrt(_e69)) * _e72);
            let _e77 = f;
            w = exp((-4f * _e77));
            let _e81 = uv_1;
            let _e82 = d;
            let _e84 = glt_ratio;
            let _e86 = d;
            let _e90 = glt_mirror((_e81 + vec2<f32>((_e82.x / _e84), _e86.y)));
            let _e91 = glt_getToColor(_e90);
            let _e92 = glt_luma(_e91);
            l = _e92;
            let _e94 = sw;
            let _e95 = w;
            sw = (_e94 + _e95);
            let _e97 = sl;
            let _e98 = w;
            let _e99 = l;
            sl = (_e97 + (_e98 * _e99));
            let _e102 = sd;
            let _e103 = w;
            let _e104 = d;
            sd = (_e102 + (_e103 * _e104));
            let _e107 = sld;
            let _e108 = w;
            let _e109 = l;
            let _e111 = d;
            sld = (_e107 + ((_e108 * _e109) * _e111));
            let _e114 = sdd;
            let _e115 = w;
            let _e116 = d;
            let _e117 = d;
            sdd = (_e114 + (_e115 * dot(_e116, _e117)));
            let _e121 = turn;
            let _e122 = dir;
            dir = (_e121 * _e122);
        }
        continuing {
            let _e58 = i;
            i = (_e58 + 1i);
        }
    }
    let _e124 = sl;
    let _e125 = sw;
    h = (_e124 / _e125);
    let _e129 = sld;
    let _e130 = h;
    let _e131 = sd;
    let _e135 = sdd;
    let _e136 = sd;
    let _e137 = sd;
    let _e139 = sw;
    g = ((0.08f * (_e129 - (_e130 * _e131))) / vec2((_e135 - (dot(_e136, _e137) / _e139))));
    let _e145 = g;
    let _e148 = g;
    g = (_e145 / vec2((1f + (1.5f * length(_e148)))));
    let _e154 = g;
    let _e159 = relief;
    let _e161 = glt_ratio;
    off = ((((-(_e154) * 0.2f) * glt_refraction) * _e159) / vec2<f32>(_e161, 1f));
    let _e166 = uv_1;
    let _e167 = off;
    let _e169 = glt_mirror((_e166 + _e167));
    let _e170 = glt_getFromColor(_e169);
    behind = _e170;
    let _e175 = relief;
    fringe = (0.08f * _e175);
    let _e178 = uv_1;
    let _e179 = off;
    let _e181 = fringe;
    let _e185 = glt_mirror((_e178 + (_e179 * (1f + _e181))));
    let _e186 = glt_getFromColor(_e185);
    cr = _e186;
    let _e188 = uv_1;
    let _e189 = off;
    let _e191 = fringe;
    let _e195 = glt_mirror((_e188 + (_e189 * (1f - _e191))));
    let _e196 = glt_getFromColor(_e195);
    cb = _e196;
    let _e199 = behind;
    let _e201 = cr;
    let _e203 = cr;
    behind.x = mix(_e199.x, _e201.x, _e203.w);
    let _e207 = behind;
    let _e209 = cb;
    let _e211 = cb;
    behind.z = mix(_e207.z, _e209.z, _e211.w);
    let _e214 = g;
    let _e218 = relief;
    let _e219 = ((-(_e214) * 4f) * _e218);
    n = normalize(vec3<f32>(_e219.x, _e219.y, 1f));
    let _e227 = glt_progress;
    a = (2f * (_e227 - 0.4f));
    let _e232 = a;
    let _e234 = a;
    let _e236 = a;
    let _e239 = a;
    ld = (mat2x2<f32>(vec2<f32>(cos(_e232), sin(_e234)), vec2<f32>(-(sin(_e236)), cos(_e239))) * glt_light);
    let _e246 = ld;
    lt = normalize(vec3<f32>(_e246.x, _e246.y, 0.9f));
    let _e253 = n;
    let _e254 = lt;
    let _e256 = lt;
    diff = (dot(_e253, _e254) - _e256.z);
    let _e260 = lt;
    let _e262 = n;
    spec = pow(max(dot(reflect(-(_e260), _e262), vec3<f32>(0f, 0f, 1f)), 0f), 40f);
    let _e275 = n;
    rim = (1f - _e275.z);
    let _e279 = behind;
    let _e285 = diff;
    let _e290 = spec;
    let _e292 = relief;
    let _e294 = g;
    let _e302 = diff;
    let _e308 = rim;
    glass = ((_e279.xyz * (1f + (0.6f * _e285))) + vec3((glt_shine * (((((0.9f * _e290) * _e292) * min((length(_e294) * 6f), 1f)) + (0.4f * max(_e302, 0f))) + (0.4f * _e308)))));
    let _e315 = uv_1;
    let _e316 = glt_getToColor(_e315);
    to = _e316;
    let _e320 = h;
    let _e321 = to;
    let _e322 = glt_luma(_e321);
    lag = (0.7f * (1f - clamp(mix(_e320, _e322, 0.3f), 0f, 1f)));
    let _e331 = lag;
    let _e332 = lag;
    let _e335 = melt;
    fill = smoothstep(_e331, (_e332 + 0.3f), _e335);
    let _e338 = glass;
    let _e339 = to;
    let _e341 = fill;
    let _e348 = clamp(mix(_e338, _e339.xyz, vec3(_e341)), vec3(0f), vec3(1f));
    let _e349 = behind;
    let _e351 = to;
    let _e353 = fill;
    return vec4<f32>(_e348.x, _e348.y, _e348.z, mix(_e349.w, _e351.w, _e353));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
