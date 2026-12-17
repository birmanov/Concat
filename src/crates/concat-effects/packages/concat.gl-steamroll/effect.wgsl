// SPDX-License-Identifier: MIT
// Steamroll from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_radius: f32 = 0.15f;

const glt_press: f32 = 0.7f;

const glt_PI: f32 = 3.1415927f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_mirrored(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;
    var m: vec2<f32>;

    v_1 = v;
    let _e8 = v_1;
    let _e10 = vec2(2f);
    m = (_e8 - (floor((_e8 / _e10)) * _e10));
    let _e16 = m;
    let _e18 = m;
    let _e22 = m;
    return mix(_e16, (vec2(2f) - _e18), step(vec2(1f), _e22));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t: f32;
    var r: f32;
    var X: f32;
    var xc: f32;
    var A: f32;
    var L: f32;
    var u: f32;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var local: vec4<f32>;
    var col: vec4<f32>;
    var ph: f32;
    var row: f32;
    var zoom: f32;
    var c: vec4<f32>;

    uv_1 = uv;
    let _e8 = glt_progress;
    let _e9 = glt_progress;
    let _e13 = glt_progress;
    t = ((_e8 * _e9) * (3f - (2f * _e13)));
    let _e18 = glt_ratio;
    r = (glt_radius * min(_e18, 1f));
    let _e23 = uv_1;
    let _e25 = glt_ratio;
    X = (_e23.x * _e25);
    let _e28 = r;
    let _e32 = glt_ratio;
    let _e33 = r;
    let _e37 = t;
    xc = mix((-(_e28) - 0.02f), ((_e32 + _e33) + 0.02f), _e37);
    let _e41 = r;
    let _e42 = xc;
    let _e43 = r;
    let _e50 = glt_progress;
    A = ((glt_press * smoothstep(0f, _e41, (_e42 + _e43))) * (1f - smoothstep(0.94f, 1f, _e50)));
    let _e56 = r;
    L = (0.7f * _e56);
    let _e59 = X;
    let _e60 = xc;
    let _e62 = r;
    let _e66 = L;
    u = (max(((_e59 - _e60) - _e62), 0f) / _e66);
    let _e69 = uv_1;
    let _e72 = L;
    let _e74 = A;
    let _e76 = u;
    let _e80 = glt_ratio;
    let _e83 = uv_1;
    let _e86 = glt_mirrored(vec2<f32>((_e69.x - ((((1.6f * _e72) * _e74) * exp(-(_e76))) / _e80)), _e83.y));
    let _e87 = glt_getFromColor(_e86);
    a = _e87;
    let _e89 = a;
    let _e91 = a;
    let _e94 = A;
    let _e96 = u;
    let _e103 = u;
    let _e112 = (_e91.xyz * (1f - (_e94 * ((0.45f * exp((-(_e96) / 0.35f))) + (0.35f * exp((-(_e103) / 1.2f)))))));
    a.x = _e112.x;
    a.y = _e112.y;
    a.z = _e112.z;
    let _e119 = uv_1;
    let _e120 = glt_getToColor(_e119);
    b = _e120;
    let _e122 = b;
    let _e124 = b;
    let _e128 = A;
    let _e133 = r;
    let _e135 = xc;
    let _e136 = r;
    let _e138 = X;
    let _e144 = (_e124.xyz * (1f - ((0.4f * _e128) * (1f - smoothstep(0f, (0.4f * _e133), ((_e135 - _e136) - _e138))))));
    b.x = _e144.x;
    b.y = _e144.y;
    b.z = _e144.z;
    let _e151 = X;
    let _e152 = xc;
    if (_e151 < _e152) {
        let _e154 = b;
        local = _e154;
    } else {
        let _e155 = a;
        local = _e155;
    }
    let _e157 = local;
    col = _e157;
    let _e159 = X;
    let _e160 = xc;
    let _e162 = r;
    ph = asin(clamp(((_e159 - _e160) / _e162), -1f, 1f));
    let _e170 = xc;
    let _e171 = r;
    let _e172 = ph;
    row = (_e170 + (_e171 * (glt_PI - _e172)));
    let _e179 = r;
    let _e182 = ph;
    zoom = (1f + ((0.3f * _e179) * (1f + cos(_e182))));
    let _e188 = row;
    let _e189 = glt_ratio;
    let _e192 = uv_1;
    let _e196 = zoom;
    let _e200 = glt_mirrored(vec2<f32>((_e188 / _e189), (0.5f + ((_e192.y - 0.5f) / _e196))));
    let _e201 = glt_getToColor(_e200);
    c = _e201;
    let _e203 = c;
    let _e205 = c;
    let _e209 = ph;
    let _e219 = c;
    let _e222 = ph;
    let _e232 = ((_e205.xyz * (0.4f + (0.65f * max(cos((_e209 + 0.5f)), 0f)))) + vec3(((0.3f * _e219.w) * pow(max(cos((_e222 + 0.6f)), 0f), 40f))));
    c.x = _e232.x;
    c.y = _e232.y;
    c.z = _e232.z;
    let _e239 = col;
    let _e240 = c;
    let _e243 = r;
    let _e244 = X;
    let _e245 = xc;
    return mix(_e239, _e240, vec4(smoothstep(0f, 0.004f, (_e243 - abs((_e244 - _e245))))));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
