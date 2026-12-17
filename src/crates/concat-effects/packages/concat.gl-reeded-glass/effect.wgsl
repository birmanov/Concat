// SPDX-License-Identifier: MIT
// ReededGlass from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_paneWidth: f32 = 0.55f;

const glt_ribs: f32 = 20f;

const glt_strength: f32 = 1f;

const glt_shine: f32 = 0.6f;

const glt_AA: f32 = 0.002f;

const glt_SHADOW: f32 = 0.03f;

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
    let _e13 = v_1;
    let _e15 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e13 - (floor((_e13 / _e15)) * _e15)))));
}

fn glt_behind(x: f32, y: f32, cut: f32, soft: f32) -> vec4<f32> {
    var x_1: f32;
    var y_1: f32;
    var cut_1: f32;
    var soft_1: f32;
    var p_4: vec2<f32>;

    x_1 = x;
    y_1 = y;
    cut_1 = cut;
    soft_1 = soft;
    let _e17 = x_1;
    let _e18 = y_1;
    let _e20 = glt_mirror(vec2<f32>(_e17, _e18));
    p_4 = _e20;
    let _e22 = p_4;
    let _e23 = glt_getToColor(_e22);
    let _e24 = p_4;
    let _e25 = glt_getFromColor(_e24);
    let _e26 = cut_1;
    let _e27 = soft_1;
    let _e29 = cut_1;
    let _e30 = soft_1;
    let _e32 = x_1;
    return mix(_e23, _e25, vec4(smoothstep((_e26 - _e27), (_e29 + _e30), _e32)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var pw: f32 = 0.55f;
    var t: f32;
    var margin: f32;
    var left: f32;
    var right: f32;
    var cut_2: f32;
    var x_2: f32;
    var rw: f32;
    var r: f32;
    var u: f32;
    var bend: f32;
    var soft_2: f32;
    var disp: f32 = 0.05f;
    var g: vec4<f32>;
    var c: vec4<f32>;
    var seam: f32;
    var hl: f32;
    var rim: f32;
    var lit: vec3<f32>;
    var inside: f32;
    var local: vec4<f32>;
    var clear: vec4<f32>;
    var shadow: f32;

    uv_1 = uv;
    let _e16 = glt_progress;
    let _e17 = glt_progress;
    let _e18 = glt_progress;
    let _e22 = glt_progress;
    t = mix(_e16, ((_e17 * _e18) * (3f - (2f * _e22))), 0.6f);
    let _e29 = glt_ratio;
    margin = ((glt_SHADOW / _e29) + 0.005f);
    let _e34 = pw;
    let _e36 = margin;
    let _e39 = margin;
    let _e41 = t;
    left = mix((-(_e34) - _e36), (1f + _e39), _e41);
    let _e44 = left;
    let _e45 = pw;
    right = (_e44 + _e45);
    let _e48 = left;
    let _e50 = pw;
    cut_2 = (_e48 + (0.5f * _e50));
    let _e54 = uv_1;
    x_2 = _e54.x;
    let _e57 = pw;
    let _e58 = pw;
    rw = (_e57 / max(floor(((_e58 * glt_ribs) + 0.5f)), 1f));
    let _e67 = x_2;
    let _e68 = left;
    let _e70 = rw;
    r = ((_e67 - _e68) / _e70);
    let _e74 = r;
    u = ((2f * fract(_e74)) - 1f);
    let _e80 = rw;
    let _e83 = u;
    let _e86 = u;
    let _e90 = u;
    let _e92 = u;
    bend = ((_e80 * glt_strength) * ((0.5f * _e83) + ((1.6f * _e86) * sqrt((1f - ((0.6f * _e90) * _e92))))));
    let _e101 = rw;
    soft_2 = (0.5f * _e101);
    let _e108 = x_2;
    let _e109 = bend;
    let _e111 = uv_1;
    let _e113 = cut_2;
    let _e114 = soft_2;
    let _e115 = glt_behind((_e108 - _e109), _e111.y, _e113, _e114);
    g = _e115;
    let _e117 = x_2;
    let _e118 = bend;
    let _e120 = disp;
    let _e124 = uv_1;
    let _e126 = cut_2;
    let _e127 = soft_2;
    let _e128 = glt_behind((_e117 - (_e118 * (1f + _e120))), _e124.y, _e126, _e127);
    let _e130 = g;
    let _e132 = x_2;
    let _e133 = bend;
    let _e135 = disp;
    let _e139 = uv_1;
    let _e141 = cut_2;
    let _e142 = soft_2;
    let _e143 = glt_behind((_e132 - (_e133 * (1f - _e135))), _e139.y, _e141, _e142);
    let _e145 = g;
    c = vec4<f32>(_e128.x, _e130.y, _e143.z, _e145.w);
    let _e151 = u;
    seam = smoothstep(0.82f, 1f, abs(_e151));
    let _e155 = u;
    hl = ((_e155 + 0.45f) / 0.16f);
    let _e164 = x_2;
    let _e165 = left;
    let _e167 = right;
    let _e168 = x_2;
    let _e171 = glt_ratio;
    rim = (1f - smoothstep(0f, 0.006f, (min((_e164 - _e165), (_e167 - _e168)) * _e171)));
    let _e176 = c;
    let _e180 = u;
    let _e183 = seam;
    let _e187 = rim;
    lit = (_e176.xyz * (1f - (glt_shine * (((0.08f * _e180) + (0.45f * _e183)) + (0.4f * _e187)))));
    let _e194 = lit;
    let _e196 = hl;
    let _e198 = hl;
    let _e205 = c;
    lit = (_e194 + vec3(((glt_shine * ((0.22f * exp((-(_e196) * _e198))) + 0.05f)) * _e205.w)));
    let _e210 = c;
    let _e212 = lit;
    let _e217 = c;
    let _e224 = mix(_e212, (vec3<f32>(0.93f, 0.96f, 0.97f) * _e217.w), vec3(0.030000001f));
    c.x = _e224.x;
    c.y = _e224.y;
    c.z = _e224.z;
    let _e231 = left;
    let _e233 = left;
    let _e235 = x_2;
    let _e238 = right;
    let _e240 = right;
    let _e242 = x_2;
    inside = (smoothstep((_e231 - glt_AA), (_e233 + glt_AA), _e235) * (1f - smoothstep((_e238 - glt_AA), (_e240 + glt_AA), _e242)));
    let _e247 = x_2;
    let _e248 = cut_2;
    if (_e247 < _e248) {
        let _e250 = uv_1;
        let _e251 = glt_getToColor(_e250);
        local = _e251;
    } else {
        let _e252 = uv_1;
        let _e253 = glt_getFromColor(_e252);
        local = _e253;
    }
    let _e255 = local;
    clear = _e255;
    let _e260 = right;
    let _e262 = right;
    let _e264 = x_2;
    let _e269 = x_2;
    let _e270 = right;
    let _e272 = glt_ratio;
    shadow = ((0.120000005f * smoothstep((_e260 - glt_AA), (_e262 + glt_AA), _e264)) * (1f - smoothstep(0f, glt_SHADOW, ((_e269 - _e270) * _e272))));
    let _e278 = clear;
    let _e280 = clear;
    let _e283 = shadow;
    let _e285 = (_e280.xyz * (1f - _e283));
    clear.x = _e285.x;
    clear.y = _e285.y;
    clear.z = _e285.z;
    let _e292 = clear;
    let _e293 = c;
    let _e294 = inside;
    return mix(_e292, _e293, vec4(_e294));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
