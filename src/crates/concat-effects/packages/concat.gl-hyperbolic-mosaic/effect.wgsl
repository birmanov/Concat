// SPDX-License-Identifier: MIT
// HyperbolicMosaic from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_joints: f32 = 0.6f;

const glt_C: f32 = 0.57735f;

const glt_PK: f32 = 0.36603f;

const glt_A: f32 = 0.65848f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_ease(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e9 = x_1;
    x_1 = clamp(_e9, 0f, 1f);
    let _e13 = x_1;
    let _e14 = x_1;
    let _e18 = x_1;
    return ((_e13 * _e14) * (3f - (2f * _e18)));
}

fn glt_boost(v: vec3<f32>, r: f32) -> vec3<f32> {
    var v_1: vec3<f32>;
    var r_1: f32;
    var e: f32;
    var ch: f32;
    var sh: f32;

    v_1 = v;
    r_1 = r;
    let _e11 = r_1;
    e = exp(_e11);
    let _e15 = e;
    let _e17 = e;
    ch = (0.5f * (_e15 + (1f / _e17)));
    let _e23 = e;
    let _e25 = e;
    sh = (0.5f * (_e23 - (1f / _e25)));
    let _e30 = v_1;
    let _e32 = ch;
    let _e34 = v_1;
    let _e36 = sh;
    let _e39 = v_1;
    let _e41 = v_1;
    let _e43 = sh;
    let _e45 = v_1;
    let _e47 = ch;
    return vec3<f32>(((_e30.x * _e32) + (_e34.z * _e36)), _e39.y, ((_e41.x * _e43) + (_e45.z * _e47)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t: f32;
    var w: f32;
    var g: f32;
    var s: vec2<f32>;
    var p_4: vec2<f32>;
    var k0_: vec2<f32>;
    var pz: vec2<f32>;
    var past: bool;
    var local: f32;
    var v_2: vec3<f32>;
    var P: mat3x3<f32> = mat3x3<f32>(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, 1f));
    var local_1: f32;
    var n: f32;
    var i: i32 = 0i;
    var k: vec2<f32>;
    var wall: vec3<f32>;
    var jw: vec3<f32>;
    var pw: vec3<f32>;
    var k_1: vec2<f32>;
    var o: vec3<f32>;
    var ox: vec3<f32>;
    var oy: vec3<f32>;
    var ex: vec2<f32>;
    var ey: vec2<f32>;
    var pk: vec2<f32>;
    var crop: vec2<f32>;
    var q: vec2<f32>;
    var local_2: vec4<f32>;
    var c: vec4<f32>;
    var e_1: vec2<f32>;
    var edge: f32;
    var j: f32;

    uv_1 = uv;
    let _e9 = glt_progress;
    t = _e9;
    let _e11 = t;
    let _e14 = glt_ease((_e11 / 0.4f));
    let _e16 = t;
    let _e20 = glt_ease(((1f - _e16) / 0.4f));
    w = (_e14 * _e20);
    let _e26 = t;
    let _e31 = glt_ease(((_e26 - 0.25f) / 0.5f));
    g = (1.31696f * _e31);
    let _e34 = uv_1;
    let _e38 = glt_ratio;
    s = ((_e34 - vec2(0.5f)) * vec2<f32>(_e38, 1f));
    let _e43 = s;
    let _e45 = glt_ratio;
    p_4 = (_e43 / vec2((0.51f * length(vec2<f32>(_e45, 1f)))));
    let _e53 = uv_1;
    k0_ = (((_e53 - vec2(0.5f)) * 2f) * glt_C);
    let _e61 = k0_;
    let _e64 = k0_;
    let _e65 = k0_;
    let _e72 = p_4;
    let _e73 = w;
    pz = mix((_e61 / vec2((1f + sqrt((1f - dot(_e64, _e65)))))), _e72, vec2(_e73));
    let _e77 = g;
    past = (_e77 > glt_A);
    let _e81 = pz;
    let _e82 = (2f * _e81);
    let _e84 = pz;
    let _e85 = pz;
    let _e91 = past;
    if _e91 {
        let _e92 = g;
        local = (_e92 - 1.31696f);
    } else {
        let _e97 = g;
        local = _e97;
    }
    let _e99 = local;
    let _e100 = glt_boost(vec3<f32>(_e82.x, _e82.y, (1f + dot(_e84, _e85))), _e99);
    v_2 = _e100;
    let _e102 = past;
    if _e102 {
        let _e104 = v_2;
        v_2.x = -(_e104.x);
    }
    let _e114 = past;
    if _e114 {
        local_1 = 1f;
    } else {
        local_1 = 0f;
    }
    let _e118 = local_1;
    n = _e118;
    loop {
        let _e122 = i;
        if !((_e122 < 24i)) {
            break;
        }
        {
            let _e129 = v_2;
            let _e131 = v_2;
            k = (_e129.xy / vec2(_e131.z));
            let _e137 = k;
            if (_e137.x > glt_C) {
                wall = vec3<f32>(1f, 0f, 0.57735f);
            } else {
                let _e144 = k;
                if (_e144.x < -0.57735f) {
                    wall = vec3<f32>(1f, 0f, -0.57735f);
                } else {
                    let _e154 = k;
                    if (_e154.y > glt_C) {
                        wall = vec3<f32>(0f, 1f, 0.57735f);
                    } else {
                        let _e161 = k;
                        if (_e161.y < -0.57735f) {
                            wall = vec3<f32>(0f, 1f, -0.57735f);
                        } else {
                            break;
                        }
                    }
                }
            }
            let _e171 = wall;
            let _e172 = _e171.xy;
            let _e173 = wall;
            jw = (vec3<f32>(_e172.x, _e172.y, -(_e173.z)) * 2.9999986f);
            let _e188 = v_2;
            let _e189 = v_2;
            let _e190 = jw;
            let _e192 = wall;
            v_2 = (_e188 - (dot(_e189, _e190) * _e192));
            let _e195 = P;
            let _e196 = wall;
            pw = (_e195 * _e196);
            let _e199 = P;
            let _e200 = pw;
            let _e201 = jw;
            let _e203 = (_e200 * _e201.x);
            let _e204 = pw;
            let _e205 = jw;
            let _e207 = (_e204 * _e205.y);
            let _e208 = pw;
            let _e209 = jw;
            let _e211 = (_e208 * _e209.z);
            P = (_e199 - mat3x3<f32>(vec3<f32>(_e203.x, _e203.y, _e203.z), vec3<f32>(_e207.x, _e207.y, _e207.z), vec3<f32>(_e211.x, _e211.y, _e211.z)));
            let _e226 = n;
            n = (_e226 + 1f);
        }
        continuing {
            let _e126 = i;
            i = (_e126 + 1i);
        }
    }
    let _e229 = v_2;
    let _e231 = v_2;
    k_1 = (_e229.xy / vec2(_e231.z));
    let _e236 = P;
    let _e244 = glt_boost((_e236 * vec3<f32>(0f, 0f, 1f)), -0.65848f);
    o = _e244;
    let _e246 = P;
    let _e254 = glt_boost((_e246 * vec3<f32>(0.1f, 0f, 1f)), -0.65848f);
    ox = _e254;
    let _e256 = P;
    let _e264 = glt_boost((_e256 * vec3<f32>(0f, 0.1f, 1f)), -0.65848f);
    oy = _e264;
    let _e266 = ox;
    let _e268 = ox;
    let _e272 = o;
    let _e274 = o;
    ex = ((_e266.xy / vec2(_e268.z)) - (_e272.xy / vec2(_e274.z)));
    let _e280 = oy;
    let _e282 = oy;
    let _e286 = o;
    let _e288 = o;
    ey = ((_e280.xy / vec2(_e282.z)) - (_e286.xy / vec2(_e288.z)));
    let _e294 = past;
    if _e294 {
        {
            let _e296 = ex;
            ex.x = -(_e296.x);
            let _e300 = ey;
            ey.x = -(_e300.x);
        }
    }
    let _e303 = ex;
    let _e305 = ey;
    let _e308 = ex;
    let _e310 = ey;
    if (((_e303.x * _e305.y) - (_e308.y * _e310.x)) < 0f) {
        {
            let _e317 = k_1;
            k_1.x = -(_e317.x);
            let _e320 = ex;
            ex = -(_e320);
        }
    }
    let _e322 = ex;
    let _e325 = ex;
    if (abs(_e322.x) >= abs(_e325.y)) {
        {
            let _e329 = ex;
            if (_e329.x < 0f) {
                let _e333 = k_1;
                k_1 = -(_e333);
            }
        }
    } else {
        let _e335 = ex;
        if (_e335.y > 0f) {
            let _e339 = k_1;
            let _e342 = k_1;
            k_1 = vec2<f32>(-(_e339.y), _e342.x);
        } else {
            let _e345 = k_1;
            let _e347 = k_1;
            k_1 = vec2<f32>(_e345.y, -(_e347.x));
        }
    }
    let _e351 = k_1;
    let _e354 = k_1;
    let _e355 = k_1;
    pk = (_e351 / vec2((1f + sqrt(max((1f - dot(_e354, _e355)), 0f)))));
    let _e366 = glt_ratio;
    let _e370 = glt_ratio;
    crop = vec2<f32>(min((1f / _e366), 1f), min(_e370, 1f));
    let _e376 = k_1;
    let _e380 = pk;
    let _e384 = w;
    let _e391 = crop;
    let _e392 = w;
    q = clamp((vec2(0.5f) + ((mix((_e376 / vec2(0.57735f)), (_e380 / vec2(0.36603f)), vec2(_e384)) * 0.5f) * mix(vec2(1f), _e391, vec2(_e392)))), vec2(0f), vec2(1f));
    let _e404 = n;
    if ((_e404 - (floor((_e404 / 2f)) * 2f)) > 0.5f) {
        let _e412 = q;
        let _e413 = glt_getToColor(_e412);
        local_2 = _e413;
    } else {
        let _e414 = q;
        let _e415 = glt_getFromColor(_e414);
        local_2 = _e415;
    }
    let _e417 = local_2;
    c = _e417;
    let _e420 = k_1;
    e_1 = (vec2(1f) - (abs(_e420) / vec2(0.57735f)));
    let _e429 = e_1;
    let _e431 = e_1;
    edge = (0.5f * min(_e429.x, _e431.y));
    let _e436 = w;
    let _e441 = pz;
    let _e442 = pz;
    j = ((glt_joints * _e436) * smoothstep(0.02f, 0.2f, (1f - dot(_e441, _e442))));
    let _e448 = c;
    let _e450 = c;
    let _e453 = j;
    let _e457 = edge;
    let _e462 = (_e450.xyz * (1f - (_e453 * (1f - smoothstep(0f, 0.03f, _e457)))));
    c.x = _e462.x;
    c.y = _e462.y;
    c.z = _e462.z;
    let _e469 = c;
    let _e471 = c;
    let _e474 = w;
    let _e477 = p_4;
    let _e482 = (_e471.xyz * (1f - (_e474 * smoothstep(0.8f, 1f, length(_e477)))));
    c.x = _e482.x;
    c.y = _e482.y;
    c.z = _e482.z;
    let _e489 = c;
    return _e489;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
