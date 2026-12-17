// SPDX-License-Identifier: MIT
// Tunnel from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_speed: f32 = 6f;

const glt_twist: f32 = 0.5f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_rotate(v: vec2<f32>, a: f32) -> vec2<f32> {
    var v_1: vec2<f32>;
    var a_1: f32;
    var c: f32;
    var s: f32;

    v_1 = v;
    a_1 = a;
    let _e9 = a_1;
    c = cos(_e9);
    let _e12 = a_1;
    s = sin(_e12);
    let _e15 = c;
    let _e16 = v_1;
    let _e19 = s;
    let _e20 = v_1;
    let _e24 = s;
    let _e25 = v_1;
    let _e28 = c;
    let _e29 = v_1;
    return vec2<f32>(((_e15 * _e16.x) - (_e19 * _e20.y)), ((_e24 * _e25.x) + (_e28 * _e29.y)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var aspect: vec2<f32>;
    var c_1: vec2<f32>;
    var r: f32;
    var R: f32;
    var far: f32 = 7f;
    var e: f32;
    var d: f32;
    var t: f32;
    var local: f32;
    var k: f32;
    var a_2: f32;
    var walls: vec4<f32>;
    var open: f32;
    var q: vec2<f32>;
    var inside: vec2<f32>;

    uv_1 = uv;
    let _e7 = glt_ratio;
    aspect = vec2<f32>(_e7, 1f);
    let _e11 = uv_1;
    let _e15 = aspect;
    c_1 = ((_e11 - vec2(0.5f)) * _e15);
    let _e18 = c_1;
    r = length(_e18);
    let _e22 = aspect;
    R = length((0.5f * _e22));
    let _e30 = glt_progress;
    let _e31 = glt_progress;
    let _e32 = glt_progress;
    let _e36 = glt_progress;
    e = mix(_e30, ((_e31 * _e32) * (3f - (2f * _e36))), 0.7f);
    let _e43 = far;
    let _e45 = e;
    d = pow(_e43, (1f - _e45));
    let _e49 = far;
    let _e50 = d;
    t = (_e49 - _e50);
    let _e53 = r;
    let _e54 = d;
    let _e56 = R;
    if ((_e53 * _e54) < _e56) {
        let _e58 = d;
        let _e59 = far;
        local = (_e58 / _e59);
    } else {
        let _e61 = R;
        let _e62 = R;
        let _e63 = t;
        let _e64 = r;
        local = (_e61 / (_e62 + (_e63 * _e64)));
    }
    let _e69 = local;
    k = _e69;
    let _e71 = t;
    let _e72 = r;
    let _e74 = R;
    let _e76 = t;
    let _e77 = d;
    a_2 = (glt_twist * min(((_e71 * _e72) / _e74), (_e76 / _e77)));
    let _e83 = c_1;
    let _e84 = k;
    let _e86 = a_2;
    let _e87 = glt_rotate((_e83 * _e84), _e86);
    let _e88 = aspect;
    let _e92 = glt_getFromColor((vec2(0.5f) + (_e87 / _e88)));
    walls = _e92;
    let _e94 = walls;
    let _e96 = walls;
    let _e100 = k;
    let _e104 = (_e96.xyz * (0.4f + (0.6f * sqrt(_e100))));
    walls.x = _e104.x;
    walls.y = _e104.y;
    walls.z = _e104.z;
    let _e113 = glt_progress;
    open = smoothstep(0f, 0.6f, _e113);
    let _e117 = uv_1;
    let _e121 = d;
    let _e123 = open;
    q = (vec2(0.5f) + (((_e117 - vec2(0.5f)) * _e121) / vec2(max(_e123, 0.0001f))));
    let _e132 = q;
    let _e135 = q;
    inside = (step(vec2(0f), _e132) * step(_e135, vec2(1f)));
    let _e141 = walls;
    let _e142 = q;
    let _e143 = glt_getToColor(_e142);
    let _e144 = inside;
    let _e146 = inside;
    let _e149 = r;
    let _e150 = d;
    let _e152 = R;
    return mix(_e141, _e143, vec4(((_e144.x * _e146.y) * step((_e149 * _e150), _e152))));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
