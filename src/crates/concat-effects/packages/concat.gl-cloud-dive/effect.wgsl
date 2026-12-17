// SPDX-License-Identifier: MIT
// CloudDive from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_density: f32 = 0.85f;

const glt_shade: vec4<f32> = vec4<f32>(0.56f, 0.62f, 0.74f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e7 = p_5;
    p3_ = fract((vec3<f32>(_e7.xyx) * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e17 = p3_;
    let _e18 = p3_;
    let _e19 = p3_;
    p3_ = (_e17 + vec3(dot(_e18, (_e19.yxz + vec3(33.33f)))));
    let _e27 = p3_;
    let _e29 = p3_;
    let _e32 = p3_;
    return fract(((_e27.x + _e29.y) * _e32.z));
}

fn glt_noise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e7 = p_7;
    i = floor(_e7);
    let _e10 = p_7;
    f = fract(_e10);
    let _e13 = f;
    let _e14 = f;
    let _e18 = f;
    f = ((_e13 * _e14) * (vec2(3f) - (2f * _e18)));
    let _e23 = i;
    let _e24 = glt_hash(_e23);
    let _e25 = i;
    let _e30 = glt_hash((_e25 + vec2<f32>(1f, 0f)));
    let _e31 = f;
    let _e34 = i;
    let _e39 = glt_hash((_e34 + vec2<f32>(0f, 1f)));
    let _e40 = i;
    let _e44 = glt_hash((_e40 + vec2(1f)));
    let _e45 = f;
    let _e48 = f;
    return mix(mix(_e24, _e30, _e31.x), mix(_e39, _e44, _e45.x), _e48.y);
}

fn glt_fbm(p_8: vec2<f32>) -> f32 {
    var p_9: vec2<f32>;
    var s: f32 = 0f;
    var a: f32 = 0.5f;
    var r: mat2x2<f32> = mat2x2<f32>(vec2<f32>(1.6f, 1.2f), vec2<f32>(-1.2f, 1.6f));
    var i_1: i32 = 0i;

    p_9 = p_8;
    loop {
        let _e22 = i_1;
        if !((_e22 < 5i)) {
            break;
        }
        {
            let _e29 = s;
            let _e30 = a;
            let _e31 = p_9;
            let _e32 = glt_noise(_e31);
            s = (_e29 + (_e30 * _e32));
            let _e35 = r;
            let _e36 = p_9;
            p_9 = (_e35 * _e36);
            let _e38 = a;
            a = (_e38 * 0.48f);
        }
        continuing {
            let _e26 = i_1;
            i_1 = (_e26 + 1i);
        }
    }
    let _e41 = s;
    return _e41;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_10: f32;
    var c: vec2<f32>;
    var m: f32;
    var sa: vec2<f32>;
    var sb: vec2<f32>;
    var a_1: vec4<f32>;
    var b: vec4<f32>;
    var col: vec4<f32>;
    var local: vec3<f32>;
    var sun: vec2<f32> = vec2<f32>(-0.52999896f, 0.8479983f);
    var up: f32;
    var sky: f32;
    var k: i32 = 0i;
    var fi: f32;
    var t: f32;
    var z: f32;
    var life: f32;
    var q: vec2<f32>;
    var cov: f32;
    var d: f32;
    var body: f32;
    var ds: f32;
    var lit: f32;
    var rim: f32;
    var cl: vec3<f32>;
    var white: f32;

    uv_1 = uv;
    let _e7 = glt_progress;
    p_10 = _e7;
    let _e9 = uv_1;
    let _e13 = glt_ratio;
    c = ((_e9 - vec2(0.5f)) * vec2<f32>(_e13, 1f));
    let _e20 = p_10;
    m = smoothstep(0.46f, 0.54f, _e20);
    let _e23 = c;
    let _e26 = p_10;
    let _e28 = p_10;
    let _e33 = glt_ratio;
    sa = (((_e23 / vec2((1f + ((0.5f * _e26) * _e28)))) / vec2<f32>(_e33, 1f)) + vec2(0.5f));
    let _e41 = c;
    let _e45 = p_10;
    let _e49 = p_10;
    let _e55 = glt_ratio;
    sb = (((_e41 / vec2((1f + ((0.3f * (1f - _e45)) * (1f - _e49))))) / vec2<f32>(_e55, 1f)) + vec2(0.5f));
    let _e63 = sa;
    let _e64 = glt_getFromColor(_e63);
    a_1 = _e64;
    let _e66 = sb;
    let _e67 = glt_getToColor(_e66);
    b = _e67;
    let _e69 = a_1;
    let _e71 = a_1;
    let _e73 = (_e69.xyz * _e71.w);
    let _e74 = a_1;
    let _e80 = b;
    let _e82 = b;
    let _e84 = (_e80.xyz * _e82.w);
    let _e85 = b;
    let _e91 = m;
    col = mix(vec4<f32>(_e73.x, _e73.y, _e73.z, _e74.w), vec4<f32>(_e84.x, _e84.y, _e84.z, _e85.w), vec4(_e91));
    let _e95 = col;
    let _e97 = col;
    if (_e97.w > 0f) {
        let _e101 = col;
        let _e103 = col;
        local = (_e101.xyz / vec3(_e103.w));
    } else {
        local = vec3(0f);
    }
    let _e110 = local;
    col.x = _e110.x;
    col.y = _e110.y;
    col.z = _e110.z;
    let _e129 = c;
    up = smoothstep(-0.5f, 0.5f, _e129.y);
    let _e135 = up;
    sky = (0.88f + (0.12f * _e135));
    loop {
        let _e141 = k;
        if !((_e141 < 6i)) {
            break;
        }
        {
            let _e149 = k;
            fi = f32((5i - _e149));
            let _e154 = p_10;
            let _e157 = fi;
            t = ((1.6f * _e154) - (0.12f * _e157));
            let _e163 = t;
            z = (2.2f - (2f * clamp(_e163, 0f, 1f)));
            let _e172 = t;
            let _e177 = t;
            life = (smoothstep(0f, 0.15f, _e172) * (1f - smoothstep(0.75f, 1f, _e177)));
            let _e182 = c;
            let _e183 = z;
            let _e188 = fi;
            let _e191 = fi;
            q = (((_e182 / vec2(_e183)) * 1.8f) + vec2<f32>((_e188 * 1.7f), (_e191 * 0.9f)));
            let _e200 = life;
            cov = (1f - (glt_density * (0.34f + (0.34f * _e200))));
            let _e206 = q;
            let _e207 = glt_fbm(_e206);
            d = _e207;
            let _e209 = cov;
            let _e210 = cov;
            let _e213 = d;
            body = smoothstep(_e209, (_e210 + 0.1f), _e213);
            let _e216 = q;
            let _e217 = sun;
            let _e221 = glt_fbm((_e216 + (_e217 * 0.12f)));
            ds = _e221;
            let _e225 = ds;
            let _e226 = cov;
            lit = exp((-6f * max((_e225 - _e226), 0f)));
            let _e236 = d;
            let _e237 = cov;
            rim = ((1f - smoothstep(0f, 0.1f, (_e236 - _e237))) * 0.35f);
            let _e254 = lit;
            let _e255 = rim;
            cl = mix(vec3<f32>(0.56f, 0.62f, 0.74f), vec3<f32>(1f, 0.98f, 0.94f), vec3(clamp((_e254 + _e255), 0f, 1f)));
            let _e263 = col;
            let _e265 = col;
            let _e267 = cl;
            let _e268 = sky;
            let _e270 = body;
            let _e271 = life;
            let _e274 = mix(_e265.xyz, (_e267 * _e268), vec3((_e270 * _e271)));
            col.x = _e274.x;
            col.y = _e274.y;
            col.z = _e274.z;
        }
        continuing {
            let _e145 = k;
            k = (_e145 + 1i);
        }
    }
    let _e283 = p_10;
    let _e288 = p_10;
    white = (smoothstep(0.38f, 0.5f, _e283) * (1f - smoothstep(0.5f, 0.62f, _e288)));
    let _e293 = col;
    let _e295 = col;
    let _e303 = up;
    let _e307 = white;
    let _e309 = mix(_e295.xyz, (vec3<f32>(0.96f, 0.97f, 1f) * (0.92f + (0.08f * _e303))), vec3(_e307));
    col.x = _e309.x;
    col.y = _e309.y;
    col.z = _e309.z;
    let _e316 = col;
    return _e316;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
