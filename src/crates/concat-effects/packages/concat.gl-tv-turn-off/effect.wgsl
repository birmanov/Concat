// SPDX-License-Identifier: MIT
// TvTurnOff from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_color: vec4<f32> = vec4<f32>(0f, 0f, 0f, 1f);

const glt_glow: f32 = 1f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getColor(uv: vec2<f32>, isFrom: bool) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var isFrom_1: bool;
    var local: vec4<f32>;

    uv_1 = uv;
    isFrom_1 = isFrom;
    let _e9 = isFrom_1;
    if _e9 {
        let _e10 = uv_1;
        let _e11 = glt_getFromColor(_e10);
        local = _e11;
    } else {
        let _e12 = uv_1;
        let _e13 = glt_getToColor(_e12);
        local = _e13;
    }
    let _e15 = local;
    return _e15;
}

fn glt_screen(uv_2: vec2<f32>, t: f32, isFrom_2: bool) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var t_1: f32;
    var isFrom_3: bool;
    var collapse: f32;
    var shrink: f32;
    var fade: f32;
    var radius: f32;
    var size: vec2<f32>;
    var p_4: vec2<f32>;
    var q: vec2<f32>;
    var c: vec4<f32>;
    var white: f32;
    var light: vec4<f32>;
    var d: vec2<f32>;
    var dist: f32;
    var inside: f32;
    var mid: vec4<f32>;
    var halo: vec4<f32>;
    var h: f32;
    var col: vec4<f32>;

    uv_3 = uv_2;
    t_1 = t;
    isFrom_3 = isFrom_2;
    let _e13 = t_1;
    collapse = smoothstep(0f, 0.4f, _e13);
    let _e18 = t_1;
    shrink = smoothstep(0.3f, 0.65f, _e18);
    let _e24 = t_1;
    fade = (0.4f * smoothstep(0.75f, 1f, _e24));
    let _e30 = fade;
    radius = (0.01f * (1f - _e30));
    let _e35 = glt_ratio;
    let _e37 = radius;
    let _e38 = shrink;
    let _e41 = radius;
    let _e42 = collapse;
    size = vec2<f32>(mix((0.5f * _e35), _e37, _e38), mix(0.5f, _e41, _e42));
    let _e46 = uv_3;
    let _e50 = glt_ratio;
    p_4 = ((_e46 - vec2(0.5f)) * vec2<f32>(_e50, 1f));
    let _e57 = p_4;
    let _e59 = size;
    q = clamp((vec2(0.5f) + ((0.5f * _e57) / _e59)), vec2(0f), vec2(1f));
    let _e69 = q;
    let _e70 = isFrom_3;
    let _e71 = glt_getColor(_e69, _e70);
    c = _e71;
    let _e75 = collapse;
    white = smoothstep(0.4f, 1f, _e75);
    let _e78 = c;
    let _e82 = collapse;
    let _e91 = white;
    let _e93 = mix(min((_e78.xyz * (1f + (2f * _e82))), vec3(1f)), vec3(1f), vec3(_e91));
    let _e94 = c;
    light = vec4<f32>(_e93.x, _e93.y, _e93.z, _e94.w);
    let _e101 = p_4;
    let _e103 = size;
    d = (abs(_e101) - _e103);
    let _e106 = d;
    let _e111 = d;
    let _e113 = d;
    dist = (length(max(_e106, vec2(0f))) + min(max(_e111.x, _e113.y), 0f));
    let _e121 = dist;
    inside = clamp((1f - (_e121 / 0.004f)), 0f, 1f);
    let _e131 = isFrom_3;
    let _e132 = glt_getColor(vec2(0.5f), _e131);
    mid = _e132;
    let _e134 = mid;
    let _e145 = shrink;
    let _e147 = mix(mix(_e134.xyz, vec3(1f), vec3(0.7f)), vec3<f32>(1f, 0.92f, 0.8f), vec3(_e145));
    let _e148 = mid;
    halo = vec4<f32>(_e147.x, _e147.y, _e147.z, _e148.w);
    let _e160 = white;
    let _e162 = dist;
    let _e168 = shrink;
    h = (1f - exp(((-2f * _e160) * exp((-(max(_e162, 0f)) / (0.02f + (0.04f * _e168)))))));
    let _e177 = halo;
    let _e178 = h;
    let _e180 = fade;
    col = mix(glt_color, _e177, vec4((_e178 * (1f - _e180))));
    let _e186 = col;
    let _e187 = light;
    let _e188 = inside;
    let _e190 = fade;
    return mix(_e186, _e187, vec4((_e188 * (1f - _e190))));
}

fn glt_transition(uv_4: vec2<f32>) -> vec4<f32> {
    var uv_5: vec2<f32>;

    uv_5 = uv_4;
    let _e7 = glt_progress;
    if (_e7 < 0.5f) {
        {
            let _e10 = uv_5;
            let _e12 = glt_progress;
            let _e15 = glt_screen(_e10, (2f * _e12), true);
            return _e15;
        }
    }
    let _e16 = uv_5;
    let _e19 = glt_progress;
    let _e23 = glt_screen(_e16, (2f - (2f * _e19)), false);
    return _e23;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
