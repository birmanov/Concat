// SPDX-License-Identifier: MIT
// FlowDissolve from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: vec2<f32> = vec2<f32>(1f, 0f);

const glt_travel: f32 = 0.4f;

const glt_swirl: f32 = 1f;

const glt_seed: f32 = 0f;

const glt_STEPS: i32 = 16i;

const glt_PI: f32 = 3.1415927f;

const glt_CELL: f32 = 0.5f;

const glt_R: f32 = 0.17f;

const glt_GAMMA: f32 = 9f;

const glt_FRONT_TIME: f32 = 1.12f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(p_4: vec2<f32>) -> vec3<f32> {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e15 = p_5;
    p3_ = fract((vec3<f32>(_e15.xyx) * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e25 = p3_;
    let _e26 = p3_;
    let _e27 = p3_;
    p3_ = (_e25 + vec3(dot(_e26, (_e27.yxz + vec3(33.33f)))));
    let _e35 = p3_;
    let _e37 = p3_;
    let _e40 = p3_;
    return fract(((_e35.xxy + _e37.yzz) * _e40.zyx));
}

fn glt_eddy(c: vec2<f32>) -> vec3<f32> {
    var c_1: vec2<f32>;
    var h: vec3<f32>;
    var local: f32;

    c_1 = c;
    let _e15 = c_1;
    let _e21 = glt_hash((_e15 + vec2(0f)));
    h = _e21;
    let _e23 = c_1;
    let _e28 = h;
    let _e35 = (((_e23 + vec2(0.5f)) + (0.4f * (_e28.xy - vec2(0.5f)))) * glt_CELL);
    let _e36 = h;
    if (_e36.z < 0.5f) {
        local = -1f;
    } else {
        local = 1f;
    }
    let _e44 = local;
    let _e47 = h;
    return vec3<f32>(_e35.x, _e35.y, (_e44 * (0.7f + (0.6f * abs((_e47.z - 0.5f))))));
}

fn glt_eddies(c_2: vec2<f32>) -> mat3x3<f32> {
    var c_3: vec2<f32>;
    var l: vec3<f32>;
    var m: vec3<f32>;
    var r: vec3<f32>;

    c_3 = c_2;
    let _e15 = c_3;
    let _e20 = glt_eddy((_e15 - vec2<f32>(1f, 0f)));
    l = _e20;
    let _e22 = c_3;
    let _e23 = glt_eddy(_e22);
    m = _e23;
    let _e25 = c_3;
    let _e30 = glt_eddy((_e25 + vec2<f32>(1f, 0f)));
    r = _e30;
    let _e32 = l;
    let _e34 = m;
    let _e36 = r;
    let _e38 = l;
    let _e40 = m;
    let _e42 = r;
    let _e44 = l;
    let _e46 = m;
    let _e48 = r;
    return mat3x3<f32>(vec3<f32>(_e32.x, _e34.x, _e36.x), vec3<f32>(_e38.y, _e40.y, _e42.y), vec3<f32>(_e44.z, _e46.z, _e48.z));
}

fn glt_stir(x: vec2<f32>, e: mat3x3<f32>) -> vec2<f32> {
    var x_1: vec2<f32>;
    var e_1: mat3x3<f32>;
    var rx: vec3<f32>;
    var ry: vec3<f32>;
    var g: vec3<f32>;

    x_1 = x;
    e_1 = e;
    let _e17 = x_1;
    let _e21 = e_1[0];
    rx = (vec3(_e17.x) - _e21);
    let _e25 = x_1;
    let _e29 = e_1[1];
    ry = (vec3(_e25.y) - _e29);
    let _e35 = e_1[2];
    let _e36 = rx;
    let _e37 = rx;
    let _e39 = ry;
    let _e40 = ry;
    g = (_e35 * exp((-(((_e36 * _e37) + (_e39 * _e40))) / vec3(0.028900001f))));
    let _e52 = g;
    let _e53 = ry;
    let _e56 = g;
    let _e57 = rx;
    return vec2<f32>(-(dot(_e52, _e53)), dot(_e56, _e57));
}

fn glt_flow(x_2: vec2<f32>, drift: vec2<f32>, cell: ptr<function, vec2<f32>>, e0_: ptr<function, mat3x3<f32>>, e1_: ptr<function, mat3x3<f32>>, e2_: ptr<function, mat3x3<f32>>) -> vec2<f32> {
    var x_3: vec2<f32>;
    var drift_1: vec2<f32>;
    var c_4: vec2<f32>;

    x_3 = x_2;
    drift_1 = drift;
    let _e21 = x_3;
    c_4 = floor((_e21 / vec2(0.5f)));
    let _e27 = c_4;
    let _e28 = (*cell);
    if any((_e27 != _e28)) {
        {
            let _e31 = c_4;
            (*cell) = _e31;
            let _e32 = c_4;
            let _e37 = glt_eddies((_e32 - vec2<f32>(0f, 1f)));
            (*e0_) = _e37;
            let _e38 = c_4;
            let _e39 = glt_eddies(_e38);
            (*e1_) = _e39;
            let _e40 = c_4;
            let _e45 = glt_eddies((_e40 + vec2<f32>(0f, 1f)));
            (*e2_) = _e45;
        }
    }
    let _e46 = drift_1;
    let _e50 = x_3;
    let _e51 = (*e0_);
    let _e52 = glt_stir(_e50, _e51);
    let _e53 = x_3;
    let _e54 = (*e1_);
    let _e55 = glt_stir(_e53, _e54);
    let _e57 = x_3;
    let _e58 = (*e2_);
    let _e59 = glt_stir(_e57, _e58);
    return (_e46 + (9f * ((_e52 + _e55) + _e59)));
}

fn glt_fold(p_6: vec2<f32>, s: vec2<f32>) -> vec2<f32> {
    var p_7: vec2<f32>;
    var s_1: vec2<f32>;
    var u: vec2<f32>;

    p_7 = p_6;
    s_1 = s;
    let _e17 = p_7;
    let _e18 = s_1;
    u = ((_e17 / _e18) + vec2(0.5f));
    let _e26 = u;
    let _e28 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e26 - (floor((_e26 / _e28)) * _e28)))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var d: vec2<f32> = vec2<f32>(1f, 0f);
    var s_2: vec2<f32>;
    var x_4: vec2<f32>;
    var e_2: f32;
    var ha: f32;
    var hb: f32;
    var hf: f32;
    var cell_1: vec2<f32> = vec2(100000f);
    var e0_1: mat3x3<f32> = mat3x3<f32>(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f));
    var e1_1: mat3x3<f32> = mat3x3<f32>(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f));
    var e2_1: mat3x3<f32> = mat3x3<f32>(vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f), vec3<f32>(0f, 0f, 0f));
    var xf: vec2<f32>;
    var i: i32 = 0i;
    var mid: vec2<f32>;
    var ext: f32;
    var f: f32;
    var m_1: f32;
    var xa: vec2<f32>;
    var xb: vec2<f32>;
    var a: vec4<f32> = vec4(0f);
    var b: vec4<f32> = vec4(0f);
    var wsum: f32 = 0f;
    var i_1: i32 = 1i;
    var t: f32;
    var t2_: f32;
    var t4_: f32;
    var w: f32;
    var c_5: vec4<f32>;
    var c_6: vec4<f32>;
    var c_7: vec4<f32>;
    var local_1: vec4<f32>;

    uv_1 = uv;
    let _e23 = glt_ratio;
    let _e26 = glt_ratio;
    s_2 = (vec2<f32>(_e23, 1f) / vec2(min(_e26, 1f)));
    let _e32 = uv_1;
    let _e36 = s_2;
    x_4 = ((_e32 - vec2(0.5f)) * _e36);
    let _e39 = glt_progress;
    let _e40 = glt_progress;
    let _e44 = glt_progress;
    e_2 = ((_e39 * _e40) * (3f - (2f * _e44)));
    let _e51 = e_2;
    ha = ((-0.4f * _e51) / 16f);
    let _e58 = e_2;
    hb = ((glt_travel * (1f - _e58)) / 16f);
    let _e70 = glt_progress;
    hf = (-0.07f * sin((glt_PI * _e70)));
    let _e99 = x_4;
    xf = _e99;
    loop {
        let _e103 = i;
        if !((_e103 < glt_STEPS)) {
            break;
        }
        {
            let _e109 = xf;
            let _e111 = hf;
            let _e113 = xf;
            let _e124 = glt_flow(_e113, vec2(0f), (&cell_1), (&e0_1), (&e1_1), (&e2_1));
            mid = (_e109 + ((0.5f * _e111) * _e124));
            let _e128 = xf;
            let _e129 = hf;
            let _e130 = mid;
            let _e141 = glt_flow(_e130, vec2(0f), (&cell_1), (&e0_1), (&e1_1), (&e2_1));
            xf = (_e128 + (_e129 * _e141));
        }
        continuing {
            let _e106 = i;
            i = (_e106 + 1i);
        }
    }
    let _e145 = d;
    let _e147 = s_2;
    ext = ((0.5f * dot(abs(_e145), _e147)) + 0.02f);
    let _e153 = ext;
    let _e155 = ext;
    let _e157 = glt_progress;
    let _e158 = e_2;
    let _e162 = xf;
    let _e163 = d;
    f = (mix(-(_e153), _e155, (0.5f * (_e157 + _e158))) - dot(_e162, _e163));
    let _e170 = f;
    m_1 = smoothstep(-0.006f, 0.006f, _e170);
    let _e173 = x_4;
    xa = _e173;
    let _e175 = x_4;
    xb = _e175;
    loop {
        let _e187 = i_1;
        if !((_e187 <= glt_STEPS)) {
            break;
        }
        {
            let _e193 = i_1;
            t = (f32(_e193) / 16f);
            let _e199 = t;
            let _e200 = t;
            t2_ = (_e199 * _e200);
            let _e203 = t2_;
            let _e204 = t2_;
            t4_ = (_e203 * _e204);
            let _e208 = t4_;
            let _e209 = t4_;
            w = (0.02f + (_e208 * _e209));
            let _e213 = wsum;
            let _e214 = w;
            wsum = (_e213 + _e214);
            let _e216 = m_1;
            if (_e216 < 1f) {
                {
                    let _e219 = xa;
                    let _e220 = ha;
                    let _e221 = xa;
                    let _e223 = d;
                    let _e233 = glt_flow(_e221, (0.5f * _e223), (&cell_1), (&e0_1), (&e1_1), (&e2_1));
                    xa = (_e219 + (_e220 * _e233));
                    let _e236 = xa;
                    let _e237 = s_2;
                    let _e238 = glt_fold(_e236, _e237);
                    let _e239 = glt_getFromColor(_e238);
                    c_5 = _e239;
                    let _e241 = a;
                    let _e242 = w;
                    let _e243 = c_5;
                    let _e245 = c_5;
                    let _e247 = (_e243.xyz * _e245.w);
                    let _e248 = c_5;
                    a = (_e241 + (_e242 * vec4<f32>(_e247.x, _e247.y, _e247.z, _e248.w)));
                }
            }
            let _e256 = m_1;
            if (_e256 > 0f) {
                {
                    let _e259 = xb;
                    let _e260 = hb;
                    let _e261 = xb;
                    let _e263 = d;
                    let _e273 = glt_flow(_e261, (0.5f * _e263), (&cell_1), (&e0_1), (&e1_1), (&e2_1));
                    xb = (_e259 + (_e260 * _e273));
                    let _e276 = xb;
                    let _e277 = s_2;
                    let _e278 = glt_fold(_e276, _e277);
                    let _e279 = glt_getToColor(_e278);
                    c_6 = _e279;
                    let _e281 = b;
                    let _e282 = w;
                    let _e283 = c_6;
                    let _e285 = c_6;
                    let _e287 = (_e283.xyz * _e285.w);
                    let _e288 = c_6;
                    b = (_e281 + (_e282 * vec4<f32>(_e287.x, _e287.y, _e287.z, _e288.w)));
                }
            }
        }
        continuing {
            let _e190 = i_1;
            i_1 = (_e190 + 1i);
        }
    }
    let _e296 = a;
    let _e297 = b;
    let _e298 = m_1;
    let _e301 = wsum;
    c_7 = (mix(_e296, _e297, vec4(_e298)) / vec4(_e301));
    let _e305 = c_7;
    let _e307 = c_7;
    let _e312 = m_1;
    let _e315 = f;
    let _e322 = glt_progress;
    let _e327 = (_e307.xyz * (1f - (((0.3f * (1f - _e312)) * exp((-(abs(_e315)) / 0.03f))) * sin((glt_PI * _e322)))));
    c_7.x = _e327.x;
    c_7.y = _e327.y;
    c_7.z = _e327.z;
    let _e334 = c_7;
    if (_e334.w > 0f) {
        let _e338 = c_7;
        let _e340 = c_7;
        let _e343 = (_e338.xyz / vec3(_e340.w));
        let _e344 = c_7;
        local_1 = vec4<f32>(_e343.x, _e343.y, _e343.z, _e344.w);
    } else {
        local_1 = vec4(0f);
    }
    let _e353 = local_1;
    return _e353;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
