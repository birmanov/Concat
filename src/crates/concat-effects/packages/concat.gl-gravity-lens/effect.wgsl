// SPDX-License-Identifier: MIT
// GravityLens from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_center: vec2<f32> = vec2<f32>(0.5f, 0.5f);

const glt_strength: f32 = 0.6f;

const glt_glow: f32 = 0.6f;

const glt_hole: vec4<f32> = vec4<f32>(0f, 0f, 0f, 1f);

const glt_OVERSHOOT: f32 = 0.12f;

const glt_PEAK: f32 = 0.55f;

const glt_AA: f32 = 0.002f;

const glt_WARM: vec3<f32> = vec3<f32>(1f, 0.86f, 0.68f);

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
    let _e13 = v_1;
    let _e15 = vec2(2f);
    m = (_e13 - (floor((_e13 / _e15)) * _e15));
    let _e21 = m;
    let _e23 = m;
    let _e27 = m;
    return mix(_e21, (vec2(2f) - _e23), step(vec2(1f), _e27));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var swallowing: bool;
    var local: f32;
    var u: f32;
    var u2_: f32;
    var k: f32;
    var aspect: vec2<f32>;
    var far: vec2<f32>;
    var rh: f32;
    var re: f32;
    var d: vec2<f32>;
    var r: f32;
    var q: vec2<f32>;
    var local_1: vec4<f32>;
    var c: vec4<f32>;
    var amount: f32;
    var inner: f32;
    var g: f32;
    var einstein: f32;
    var photon: f32;
    var light: f32;
    var cov: f32;

    uv_1 = uv;
    let _e13 = glt_progress;
    swallowing = (_e13 < glt_PEAK);
    let _e16 = swallowing;
    if _e16 {
        let _e17 = glt_progress;
        local = (_e17 / glt_PEAK);
    } else {
        let _e20 = glt_progress;
        local = ((1f - _e20) / 0.45f);
    }
    let _e27 = local;
    u = _e27;
    let _e29 = u;
    let _e30 = u;
    u2_ = (_e29 * _e30);
    let _e33 = u2_;
    let _e36 = u2_;
    k = (_e33 * (0.6f + (0.4f * _e36)));
    let _e41 = glt_ratio;
    aspect = vec2<f32>(_e41, 1f);
    let _e63 = aspect;
    far = (vec2<f32>(0.5f, 0.5f) * _e63);
    let _e66 = far;
    let _e72 = k;
    rh = ((length(_e66) * 1.12f) * _e72);
    let _e75 = rh;
    re = (_e75 * 1.6f);
    let _e83 = uv_1;
    let _e85 = aspect;
    d = ((_e83 - glt_center) * _e85);
    let _e88 = d;
    r = max(length(_e88), 0.00001f);
    let _e93 = d;
    let _e95 = re;
    let _e96 = re;
    let _e98 = r;
    let _e99 = r;
    let _e104 = aspect;
    let _e107 = glt_mirrored((glt_center + ((_e93 * (1f - ((_e95 * _e96) / (_e98 * _e99)))) / _e104)));
    q = _e107;
    let _e109 = swallowing;
    if _e109 {
        let _e110 = q;
        let _e111 = glt_getFromColor(_e110);
        local_1 = _e111;
    } else {
        let _e112 = q;
        let _e113 = glt_getToColor(_e112);
        local_1 = _e113;
    }
    let _e115 = local_1;
    c = _e115;
    let _e119 = rh;
    amount = smoothstep(0f, 0.04f, _e119);
    let _e122 = r;
    let _e123 = rh;
    let _e125 = re;
    let _e126 = rh;
    inner = clamp(((_e122 - _e123) / ((_e125 - _e126) + 0.0001f)), 0f, 1f);
    let _e135 = c;
    let _e137 = c;
    let _e141 = amount;
    let _e144 = inner;
    let _e145 = inner;
    let _e149 = inner;
    let _e156 = (_e137.xyz * (1f - ((0.7f * _e141) * (1f - ((_e144 * _e145) * (3f - (2f * _e149)))))));
    c.x = _e156.x;
    c.y = _e156.y;
    c.z = _e156.z;
    let _e166 = amount;
    g = (0.6f * _e166);
    let _e169 = r;
    let _e170 = re;
    let _e173 = re;
    let _e174 = rh;
    einstein = ((_e169 - _e170) / ((0.3f * (_e173 - _e174)) + 0.01f));
    let _e181 = r;
    let _e182 = rh;
    let _e188 = rh;
    photon = (max((_e181 - _e182), 0f) / (0.006f + (0.012f * _e188)));
    let _e193 = g;
    let _e195 = einstein;
    let _e197 = einstein;
    let _e202 = photon;
    let _e204 = photon;
    light = (_e193 * ((0.7f * exp((-(_e195) * _e197))) + (1.6f * exp((-(_e202) * _e204)))));
    let _e211 = c;
    let _e213 = c;
    let _e216 = light;
    let _e220 = light;
    let _e222 = c;
    let _e229 = min(((_e213.xyz * (1f + _e216)) + (glt_WARM * ((0.35f * _e220) * _e222.w))), vec3(1f));
    c.x = _e229.x;
    c.y = _e229.y;
    c.z = _e229.z;
    let _e236 = rh;
    let _e237 = r;
    cov = clamp(((_e236 - _e237) / 0.004f), 0f, 1f);
    let _e247 = c;
    let _e248 = cov;
    return mix(_e247, glt_hole, vec4(_e248));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
