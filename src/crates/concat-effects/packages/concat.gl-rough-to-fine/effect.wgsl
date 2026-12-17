// SPDX-License-Identifier: MIT
// RoughToFine from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_big: f32 = 1f;

const glt_kick: f32 = 0.5f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash3_(p_4: vec3<f32>) -> vec3<f32> {
    var p_5: vec3<f32>;

    p_5 = p_4;
    let _e7 = p_5;
    p_5 = fract((_e7 * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e14 = p_5;
    let _e15 = p_5;
    let _e16 = p_5;
    p_5 = (_e14 + vec3(dot(_e15, (_e16.yxz + vec3(33.33f)))));
    let _e24 = p_5;
    let _e26 = p_5;
    let _e29 = p_5;
    return fract(((_e24.xxy + _e26.yxx) * _e29.zyx));
}

fn glt_flatColor(square: vec3<f32>) -> vec4<f32> {
    var square_1: vec3<f32>;
    var s: vec4<f32> = vec4(0f);
    var i: i32 = 0i;
    var f: f32;
    var o: vec2<f32>;
    var c: vec4<f32>;

    square_1 = square;
    loop {
        let _e12 = i;
        if !((_e12 < 8i)) {
            break;
        }
        {
            let _e19 = i;
            f = f32(_e19);
            let _e23 = square_1;
            let _e26 = f;
            let _e33 = f;
            let _e37 = f;
            o = (((0.35f * _e23.z) * sqrt(((_e26 + 0.5f) / 8f))) * vec2<f32>(cos((_e33 * 2.4f)), sin((_e37 * 2.4f))));
            let _e44 = square_1;
            let _e46 = o;
            let _e48 = glt_ratio;
            let _e60 = glt_getToColor(clamp((((_e44.xy + _e46) / vec2<f32>(_e48, 1f)) + vec2(0.5f)), vec2(0f), vec2(1f)));
            c = _e60;
            let _e62 = s;
            let _e63 = c;
            let _e65 = c;
            let _e67 = (_e63.xyz * _e65.w);
            let _e68 = c;
            s = (_e62 + vec4<f32>(_e67.x, _e67.y, _e67.z, _e68.w));
        }
        continuing {
            let _e16 = i;
            i = (_e16 + 1i);
        }
    }
    let _e75 = s;
    let _e77 = s;
    let _e82 = (_e75.xyz / vec3(max(_e77.w, 0.0001f)));
    let _e83 = s;
    return vec4<f32>(_e82.x, _e82.y, _e82.z, (_e83.w / 8f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_6: vec2<f32>;
    var top: vec3<f32> = vec3(0f);
    var under: vec3<f32> = vec3(0f);
    var edge: f32 = 1f;
    var l: i32 = 0i;
    var L: f32;
    var age: f32;
    var n: f32;
    var turn: f32;
    var r: vec2<f32>;
    var g: vec2<f32>;
    var c_1: vec2<f32>;
    var z1_: f32;
    var z2_: f32;
    var cov: f32;
    var e1_: vec2<f32>;
    var e2_: vec2<f32>;
    var i_1: i32;
    var o_1: vec2<f32>;
    var h: vec3<f32>;
    var t: f32;
    var b: f32;
    var size: f32;
    var e: vec2<f32>;
    var v: vec2<f32>;
    var cv: f32;
    var s1_: vec3<f32>;
    var s2_: vec3<f32>;
    var local: vec4<f32>;
    var c1_: vec4<f32>;
    var c0_: vec4<f32>;
    var local_1: vec4<f32>;

    uv_1 = uv;
    let _e7 = uv_1;
    let _e11 = glt_ratio;
    p_6 = ((_e7 - vec2(0.5f)) * vec2<f32>(_e11, 1f));
    loop {
        let _e26 = l;
        if !((_e26 < 7i)) {
            break;
        }
        {
            let _e34 = l;
            L = (6f - f32(_e34));
            let _e38 = glt_progress;
            let _e42 = L;
            age = ((_e38 - 0.01f) - (0.105f * _e42));
            let _e46 = age;
            if (_e46 <= 0f) {
                continue;
            }
            let _e50 = L;
            n = (glt_big * pow(1.8f, _e50));
            let _e56 = L;
            turn = (0.42f + (0.9f * _e56));
            let _e60 = turn;
            let _e62 = turn;
            r = vec2<f32>(cos(_e60), sin(_e62));
            let _e66 = r;
            let _e68 = p_6;
            let _e71 = r;
            let _e73 = p_6;
            let _e77 = r;
            let _e79 = p_6;
            let _e82 = r;
            let _e84 = p_6;
            let _e89 = n;
            let _e91 = L;
            g = ((vec2<f32>(((_e66.x * _e68.x) - (_e71.y * _e73.y)), ((_e77.y * _e79.x) + (_e82.x * _e84.y))) * _e89) + vec2((_e91 * 7.31f)));
            let _e97 = g;
            c_1 = floor(_e97);
            z1_ = -1f;
            z2_ = -1f;
            cov = 0f;
            e1_ = vec2(0f);
            e2_ = vec2(0f);
            i_1 = 0i;
            loop {
                let _e116 = i_1;
                if !((_e116 < 9i)) {
                    break;
                }
                {
                    let _e123 = c_1;
                    let _e124 = i_1;
                    let _e125 = f32(_e124);
                    let _e133 = i_1;
                    o_1 = (_e123 + vec2<f32>(((_e125 - (floor((_e125 / 3f)) * 3f)) - 1f), (floor((f32(_e133) / 3f)) - 1f)));
                    let _e143 = o_1;
                    let _e144 = L;
                    let _e150 = glt_hash3_(vec3<f32>(_e143.x, _e143.y, (_e144 + 3f)));
                    h = _e150;
                    let _e152 = age;
                    let _e154 = h;
                    t = clamp(((_e152 - (0.13f * _e154.z)) / 0.13f), 0f, 1f);
                    let _e164 = t;
                    b = (_e164 - 1f);
                    let _e170 = b;
                    let _e171 = b;
                    let _e178 = b;
                    size = (0.86f * (1f + ((_e170 * _e171) * ((2f * _e178) + 1f))));
                    let _e188 = o_1;
                    let _e193 = h;
                    e = ((_e188 + vec2(0.5f)) + (0.7f * (_e193.xy - vec2(0.5f))));
                    let _e201 = g;
                    let _e202 = e;
                    v = abs((_e201 - _e202));
                    let _e207 = v;
                    let _e209 = v;
                    let _e212 = size;
                    let _e214 = n;
                    let _e223 = t;
                    cv = (clamp((0.5f - (((max(_e207.x, _e209.y) - _e212) / _e214) * 500f)), 0f, 1f) * step(0.0001f, _e223));
                    let _e227 = cv;
                    let _e230 = h;
                    let _e232 = z1_;
                    if ((_e227 > 0f) && (_e230.z > _e232)) {
                        {
                            let _e235 = z1_;
                            z2_ = _e235;
                            let _e236 = e1_;
                            e2_ = _e236;
                            let _e237 = h;
                            z1_ = _e237.z;
                            let _e239 = e;
                            e1_ = _e239;
                            let _e240 = cv;
                            cov = _e240;
                        }
                    } else {
                        let _e241 = cv;
                        let _e244 = h;
                        let _e246 = z2_;
                        if ((_e241 > 0f) && (_e244.z > _e246)) {
                            {
                                let _e249 = h;
                                z2_ = _e249.z;
                                let _e251 = e;
                                e2_ = _e251;
                            }
                        }
                    }
                }
                continuing {
                    let _e120 = i_1;
                    i_1 = (_e120 + 1i);
                }
            }
            let _e252 = z1_;
            if (_e252 >= 0f) {
                {
                    let _e255 = e1_;
                    let _e256 = L;
                    let _e261 = n;
                    e1_ = ((_e255 - vec2((_e256 * 7.31f))) / vec2(_e261));
                    let _e264 = e2_;
                    let _e265 = L;
                    let _e270 = n;
                    e2_ = ((_e264 - vec2((_e265 * 7.31f))) / vec2(_e270));
                    let _e273 = r;
                    let _e275 = e1_;
                    let _e278 = r;
                    let _e280 = e1_;
                    let _e284 = r;
                    let _e286 = e1_;
                    let _e289 = r;
                    let _e291 = e1_;
                    let _e296 = n;
                    s1_ = vec3<f32>(((_e273.x * _e275.x) + (_e278.y * _e280.y)), ((_e284.x * _e286.y) - (_e289.y * _e291.x)), (1f / _e296));
                    let _e300 = r;
                    let _e302 = e2_;
                    let _e305 = r;
                    let _e307 = e2_;
                    let _e311 = r;
                    let _e313 = e2_;
                    let _e316 = r;
                    let _e318 = e2_;
                    let _e323 = n;
                    s2_ = vec3<f32>(((_e300.x * _e302.x) + (_e305.y * _e307.y)), ((_e311.x * _e313.y) - (_e316.y * _e318.x)), (1f / _e323));
                    let _e327 = top;
                    if (_e327.z > 0f) {
                        {
                            let _e331 = s1_;
                            under = _e331;
                            break;
                        }
                    }
                    let _e332 = s1_;
                    top = _e332;
                    let _e333 = cov;
                    edge = _e333;
                    let _e334 = z2_;
                    if (_e334 >= 0f) {
                        let _e337 = s2_;
                        under = _e337;
                    }
                    let _e338 = z2_;
                    let _e341 = cov;
                    if ((_e338 >= 0f) || (_e341 >= 1f)) {
                        break;
                    }
                }
            }
        }
        continuing {
            let _e30 = l;
            l = (_e30 + 1i);
        }
    }
    let _e345 = top;
    if (_e345.z > 0f) {
        let _e349 = top;
        let _e350 = glt_flatColor(_e349);
        local = _e350;
    } else {
        let _e351 = uv_1;
        let _e352 = glt_getFromColor(_e351);
        local = _e352;
    }
    let _e354 = local;
    c1_ = _e354;
    let _e356 = c1_;
    c0_ = _e356;
    let _e358 = edge;
    if (_e358 < 1f) {
        let _e361 = under;
        if (_e361.z > 0f) {
            let _e365 = under;
            let _e366 = glt_flatColor(_e365);
            local_1 = _e366;
        } else {
            let _e367 = uv_1;
            let _e368 = glt_getFromColor(_e367);
            local_1 = _e368;
        }
        let _e370 = local_1;
        c0_ = _e370;
    }
    let _e371 = c0_;
    let _e372 = c1_;
    let _e373 = edge;
    let _e376 = uv_1;
    let _e377 = glt_getToColor(_e376);
    let _e380 = glt_progress;
    return mix(mix(_e371, _e372, vec4(_e373)), _e377, vec4(smoothstep(0.82f, 1f, _e380)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
