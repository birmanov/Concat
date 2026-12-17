// SPDX-License-Identifier: MIT
// WaterWindow from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_waves: f32 = 1f;

const glt_dispersion: f32 = 0.035f;

const glt_tint: f32 = 0.6f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_pm(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e8 = c_1;
    let _e10 = c_1;
    let _e12 = (_e8.xyz * _e10.w);
    let _e13 = c_1;
    return vec4<f32>(_e12.x, _e12.y, _e12.z, _e13.w);
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e10 = v_1;
    let _e12 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e10 - (floor((_e10 / _e12)) * _e12)))));
}

fn glt_slope(q: vec2<f32>, t: f32) -> vec2<f32> {
    var q_1: vec2<f32>;
    var t_1: f32;
    var g: vec2<f32> = vec2(0f);
    var i: i32 = 0i;
    var fi: f32;
    var a: f32;
    var k: f32;
    var n: vec2<f32>;

    q_1 = q;
    t_1 = t;
    let _e13 = q_1;
    let _e16 = q_1;
    let _e19 = t_1;
    let _e25 = q_1;
    let _e28 = t_1;
    q_1 = (_e13 + (0.06f * vec2<f32>(sin(((7f * _e16.y) + (_e19 * 3f))), sin(((6f * _e25.x) - (_e28 * 4f))))));
    loop {
        let _e38 = i;
        if !((_e38 < 6i)) {
            break;
        }
        {
            let _e45 = i;
            fi = f32(_e45);
            let _e49 = fi;
            a = ((2.39996f * _e49) + 1f);
            let _e56 = fi;
            k = (6f + (4.2f * _e56));
            let _e60 = a;
            let _e62 = a;
            n = vec2<f32>(cos(_e60), sin(_e62));
            let _e66 = g;
            let _e67 = n;
            let _e68 = k;
            let _e69 = n;
            let _e70 = q_1;
            let _e73 = t_1;
            let _e76 = fi;
            let _e82 = fi;
            let _e89 = fi;
            g = (_e66 + ((_e67 * cos((((_e68 * dot(_e69, _e70)) + (_e73 * (9f + (2.5f * _e76)))) + (1.9f * _e82)))) / vec2((1f + (0.35f * _e89)))));
        }
        continuing {
            let _e42 = i;
            i = (_e42 + 1i);
        }
    }
    let _e95 = g;
    return _e95;
}

fn glt_through(d: vec3<f32>, n_1: vec3<f32>, sc: f32, fov: f32) -> vec2<f32> {
    var d_1: vec3<f32>;
    var n_2: vec3<f32>;
    var sc_1: f32;
    var fov_1: f32;
    var c_2: f32;
    var t_2: vec3<f32>;
    var k_1: f32;

    d_1 = d;
    n_2 = n_1;
    sc_1 = sc;
    fov_1 = fov;
    let _e14 = d_1;
    let _e15 = n_2;
    c_2 = dot(_e14, _e15);
    let _e18 = d_1;
    let _e19 = n_2;
    let _e20 = c_2;
    let _e23 = sc_1;
    t_2 = ((_e18 - (_e19 * _e20)) / vec3(max(_e23, 0.02f)));
    let _e30 = t_2;
    let _e31 = t_2;
    k_1 = sqrt(max((1f - dot(_e30, _e31)), 0f));
    let _e38 = t_2;
    let _e39 = n_2;
    let _e40 = k_1;
    t_2 = (_e38 + (_e39 * _e40));
    let _e43 = t_2;
    let _e45 = t_2;
    let _e51 = fov_1;
    return ((_e43.xy / vec2(max(_e45.z, 0.35f))) / vec2(_e51));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var asp: vec2<f32>;
    var q_2: vec2<f32>;
    var env: f32;
    var fov_2: f32;
    var amp: f32;
    var g_1: vec2<f32>;
    var d_2: vec3<f32>;
    var n_3: vec3<f32>;
    var c_3: f32;
    var si: f32;
    var lim: f32;
    var R: vec3<f32>;
    var qa: vec2<f32>;
    var A: vec4<f32>;
    var rc: f32;
    var B: vec4<f32> = vec4(0f);
    var m: vec3<f32> = vec3(0f);
    var i_1: i32 = 0i;
    var f: f32;
    var l: f32;
    var qb: vec2<f32>;
    var box: vec2<f32>;
    var b: vec4<f32>;
    var w: f32;
    var rgb: vec3<f32>;
    var al: f32;
    var rim: f32;
    var facet: f32;
    var local: vec4<f32>;

    uv_1 = uv;
    let _e8 = glt_progress;
    p_4 = _e8;
    let _e10 = glt_ratio;
    asp = vec2<f32>(_e10, 1f);
    let _e14 = uv_1;
    let _e18 = asp;
    q_2 = ((_e14 - vec2(0.5f)) * _e18);
    let _e22 = p_4;
    env = pow(max(sin((3.1415927f * _e22)), 0f), 1.5f);
    let _e31 = asp;
    fov_2 = (2.1f / length(_e31));
    let _e38 = env;
    let _e42 = p_4;
    amp = ((0.075f * _e38) * (1f - (0.5f * _e42)));
    let _e47 = q_2;
    let _e48 = p_4;
    let _e49 = glt_slope(_e47, _e48);
    g_1 = _e49;
    let _e51 = q_2;
    let _e52 = fov_2;
    let _e53 = (_e51 * _e52);
    d_2 = normalize(vec3<f32>(_e53.x, _e53.y, 1f));
    let _e60 = g_1;
    let _e62 = amp;
    let _e63 = (-(_e60) * _e62);
    n_3 = normalize(vec3<f32>(_e63.x, _e63.y, 1f));
    let _e70 = d_2;
    let _e71 = n_3;
    c_3 = dot(_e70, _e71);
    let _e75 = c_3;
    let _e76 = c_3;
    si = sqrt(max((1f - (_e75 * _e76)), 0f));
    let _e83 = p_4;
    let _e86 = p_4;
    lim = (_e83 * (1.45f - (0.45f * _e86)));
    let _e91 = d_2;
    let _e92 = n_3;
    R = reflect(_e91, _e92);
    let _e95 = R;
    let _e97 = R;
    let _e104 = fov_2;
    qa = ((_e95.xy / vec2(max(-(_e97.z), 0.3f))) / vec2(_e104));
    let _e108 = qa;
    let _e109 = asp;
    let _e114 = glt_mirror(((_e108 / _e109) + vec2(0.5f)));
    let _e115 = glt_getFromColor(_e114);
    let _e116 = glt_pm(_e115);
    A = _e116;
    let _e120 = p_4;
    rc = (2f * (1f - pow(_e120, 5f)));
    loop {
        let _e134 = i_1;
        if !((_e134 < 3i)) {
            break;
        }
        {
            let _e141 = i_1;
            let _e146 = env;
            let _e150 = p_4;
            f = ((((f32(_e141) - 1f) * glt_dispersion) * _e146) * (1f - (0.6f * _e150)));
            let _e155 = lim;
            let _e157 = f;
            l = max((_e155 * (1f - _e157)), 0.001f);
            let _e163 = d_2;
            let _e164 = n_3;
            let _e165 = l;
            let _e166 = fov_2;
            let _e167 = glt_through(_e163, _e164, _e165, _e166);
            qb = _e167;
            let _e169 = qb;
            let _e170 = asp;
            let _e172 = rc;
            box = ((_e169 / _e170) * _e172);
            let _e175 = box;
            let _e176 = box;
            box = (_e175 * _e176);
            let _e178 = qb;
            let _e180 = box;
            let _e181 = box;
            qb = (_e178 / vec2(pow((1f + dot(_e180, _e181)), 0.25f)));
            let _e188 = qb;
            let _e189 = asp;
            let _e194 = glt_mirror(((_e188 / _e189) + vec2(0.5f)));
            let _e195 = glt_getToColor(_e194);
            let _e196 = glt_pm(_e195);
            b = _e196;
            let _e201 = l;
            let _e202 = si;
            let _e206 = p_4;
            w = smoothstep(-0.012f, 0.012f, ((_e201 - _e202) - (0.0135f * (1f - _e206))));
            let _e212 = i_1;
            if (_e212 == 0i) {
                {
                    let _e216 = b;
                    B.x = _e216.x;
                    let _e219 = w;
                    m.x = _e219;
                }
            }
            let _e220 = i_1;
            if (_e220 == 1i) {
                {
                    let _e224 = b;
                    B.y = _e224.y;
                    let _e227 = b;
                    B.w = _e227.w;
                    let _e230 = w;
                    m.y = _e230;
                }
            }
            let _e231 = i_1;
            if (_e231 == 2i) {
                {
                    let _e235 = b;
                    B.z = _e235.z;
                    let _e238 = w;
                    m.z = _e238;
                }
            }
        }
        continuing {
            let _e138 = i_1;
            i_1 = (_e138 + 1i);
        }
    }
    let _e239 = A;
    let _e241 = B;
    let _e243 = m;
    rgb = mix(_e239.xyz, _e241.xyz, _e243);
    let _e246 = A;
    let _e248 = B;
    let _e250 = m;
    al = mix(_e246.w, _e248.w, _e250.y);
    let _e257 = lim;
    let _e258 = si;
    rim = (1f - smoothstep(0f, 0.07f, abs((_e257 - _e258))));
    let _e264 = rgb;
    let _e266 = env;
    let _e268 = rim;
    let _e270 = m;
    let _e273 = al;
    rgb = (_e264 + (((((0.3f * _e266) * _e268) * _e270.y) * _e273) * vec3<f32>(0.9f, 1f, 1f)));
    let _e281 = env;
    let _e284 = m;
    facet = ((glt_waves * _e281) * (1f - _e284.y));
    let _e289 = rgb;
    let _e291 = facet;
    let _e293 = g_1;
    rgb = (_e289 * (1f + (_e291 * clamp((0.16f * dot(_e293, vec2<f32>(-0.5f, 0.8f))), -0.3f, 0.45f))));
    let _e307 = rgb;
    let _e309 = facet;
    let _e311 = al;
    let _e315 = g_1;
    rgb = (_e307 + ((((0.35f * _e309) * _e311) * smoothstep(1.4f, 2.6f, dot(_e315, vec2<f32>(-0.5f, 0.8f)))) * vec3<f32>(0.8f, 1f, 1f)));
    let _e329 = rgb;
    let _e330 = rgb;
    let _e340 = al;
    let _e343 = env;
    let _e346 = m;
    rgb = mix(_e329, ((_e330 * vec3<f32>(0.42f, 0.86f, 1f)) + (vec3<f32>(0f, 0.03f, 0.05f) * _e340)), vec3(((glt_tint * _e343) * (1f - _e346.y))));
    let _e352 = al;
    if (_e352 > 0f) {
        let _e355 = rgb;
        let _e356 = al;
        let _e361 = min((_e355 / vec3(_e356)), vec3(1f));
        let _e362 = al;
        local = vec4<f32>(_e361.x, _e361.y, _e361.z, _e362);
    } else {
        local = vec4(0f);
    }
    let _e370 = local;
    return _e370;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
