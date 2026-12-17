// SPDX-License-Identifier: MIT
// CurvedWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: vec2<f32> = vec2<f32>(0f, 1f);

const glt_curvature: f32 = 0.6f;

const glt_smoothness: f32 = 0.02f;

const glt_shadow: vec4<f32> = vec4<f32>(0f, 0f, 0f, 0.4f);

const glt_PI: f32 = 3.1415927f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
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

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var local: vec2<f32>;
    var dir: vec2<f32>;
    var p_4: vec2<f32>;
    var e: f32;
    var w: f32;
    var across: vec2<f32>;
    var d: f32;
    var x: f32;
    var s: f32 = 0.02f;
    var k: f32;
    var t_2: f32;
    var travel: f32;
    var edge: f32;
    var side: f32;
    var m: f32;
    var lift: f32;
    var spread: f32;
    var to: vec4<f32>;
    var caster: vec2<f32>;
    var sh: f32;

    uv_1 = uv;
    if true {
        local = vec2<f32>(0f, 1f);
    } else {
        local = vec2<f32>(0f, 1f);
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
    let _e52 = dir;
    let _e55 = glt_ratio;
    let _e57 = dir;
    w = (0.5f * ((abs(_e52.y) * _e55) + abs(_e57.x)));
    let _e63 = dir;
    let _e66 = dir;
    across = vec2<f32>(-(_e63.y), _e66.x);
    let _e70 = p_4;
    let _e71 = dir;
    d = dot(_e70, _e71);
    let _e74 = p_4;
    let _e75 = across;
    let _e77 = w;
    x = clamp((dot(_e74, _e75) / _e77), -1f, 1f);
    let _e93 = w;
    let _e94 = e;
    let _e99 = x;
    let _e100 = x;
    k = ((0.6f * min(1f, (_e93 / _e94))) * (1f - (_e99 * _e100)));
    let _e105 = glt_progress;
    let _e106 = k;
    let _e107 = glt_progress;
    let _e110 = glt_progress;
    t_2 = (_e105 + ((_e106 * _e107) * (1f - _e110)));
    let _e116 = e;
    let _e117 = s;
    travel = (2f * (_e116 + _e117));
    let _e121 = e;
    let _e123 = s;
    let _e125 = travel;
    let _e126 = t_2;
    let _e127 = glt_ease(_e126);
    edge = ((-(_e121) - _e123) + (_e125 * _e127));
    let _e131 = e;
    let _e133 = s;
    let _e135 = travel;
    let _e136 = glt_progress;
    let _e137 = glt_ease(_e136);
    side = ((-(_e131) - _e133) + (_e135 * _e137));
    let _e142 = s;
    let _e144 = s;
    let _e145 = d;
    let _e146 = edge;
    m = (1f - smoothstep(-(_e142), _e144, (_e145 - _e146)));
    let _e151 = edge;
    let _e152 = side;
    lift = (_e151 - _e152);
    let _e157 = lift;
    spread = (0.012f + (0.25f * _e157));
    let _e161 = uv_1;
    let _e162 = glt_getToColor(_e161);
    to = _e162;
    let _e164 = p_4;
    let _e165 = edge;
    let _e166 = d;
    let _e168 = dir;
    let _e171 = glt_ratio;
    caster = clamp((((_e164 + ((_e165 - _e166) * _e168)) / vec2<f32>(_e171, 1f)) + vec2(0.5f)), vec2(0f), vec2(1f));
    let _e189 = glt_progress;
    let _e193 = edge;
    let _e194 = d;
    let _e199 = spread;
    let _e203 = m;
    let _e205 = caster;
    let _e206 = glt_getFromColor(_e205);
    let _e209 = to;
    sh = (((((0.4f * sin((glt_PI * _e189))) * exp((-(max((_e193 - _e194), 0f)) / _e199))) * _e203) * _e206.w) * _e209.w);
    let _e213 = to;
    let _e215 = to;
    let _e223 = sh;
    let _e225 = mix(_e215.xyz, vec3<f32>(0f, 0f, 0f), vec3(_e223));
    to.x = _e225.x;
    to.y = _e225.y;
    to.z = _e225.z;
    let _e232 = uv_1;
    let _e233 = glt_getFromColor(_e232);
    let _e234 = to;
    let _e235 = m;
    return mix(_e233, _e234, vec4(_e235));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
