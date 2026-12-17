// SPDX-License-Identifier: MIT
// Cube from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_persp: f32 = 0.7f;

const glt_unzoom: f32 = 0.3f;

const glt_reflection: f32 = 0.4f;

const glt_floating: f32 = 3f;

const glt_shading: f32 = 0.5f;

const glt_PI: f32 = 3.1415927f;

const glt_EDGE: f32 = 0.002f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hitBox(eye: vec3<f32>, dir: vec3<f32>, w: f32, c: f32, s: f32) -> vec4<f32> {
    var eye_1: vec3<f32>;
    var dir_1: vec3<f32>;
    var w_1: f32;
    var c_1: f32;
    var s_1: f32;
    var pivot: vec2<f32>;
    var e: vec2<f32>;
    var o: vec2<f32>;
    var d: vec2<f32>;
    var local: f32;
    var local_1: f32;
    var inv: vec2<f32>;
    var t0_: vec2<f32>;
    var t1_: vec2<f32>;
    var tn: vec2<f32>;
    var tf: vec2<f32>;
    var tin: f32;
    var hit: vec2<f32>;
    var y: f32;

    eye_1 = eye;
    dir_1 = dir;
    w_1 = w;
    c_1 = c;
    s_1 = s;
    let _e21 = w_1;
    pivot = vec2((0.5f * _e21));
    let _e25 = eye_1;
    let _e27 = pivot;
    e = (_e25.xz - _e27);
    let _e30 = e;
    let _e32 = c_1;
    let _e34 = e;
    let _e36 = s_1;
    let _e39 = e;
    let _e42 = s_1;
    let _e44 = e;
    let _e46 = c_1;
    let _e50 = pivot;
    o = (vec2<f32>(((_e30.x * _e32) + (_e34.y * _e36)), ((-(_e39.x) * _e42) + (_e44.y * _e46))) + _e50);
    let _e53 = dir_1;
    let _e55 = c_1;
    let _e57 = dir_1;
    let _e59 = s_1;
    let _e62 = dir_1;
    let _e65 = s_1;
    let _e67 = dir_1;
    let _e69 = c_1;
    d = vec2<f32>(((_e53.x * _e55) + (_e57.z * _e59)), ((-(_e62.x) * _e65) + (_e67.z * _e69)));
    let _e75 = d;
    if (_e75.x < 0f) {
        let _e79 = d;
        local = min(_e79.x, -0.000001f);
    } else {
        let _e84 = d;
        local = max(_e84.x, 0.000001f);
    }
    let _e89 = local;
    let _e90 = d;
    if (_e90.y < 0f) {
        let _e94 = d;
        local_1 = min(_e94.y, -0.000001f);
    } else {
        let _e99 = d;
        local_1 = max(_e99.y, 0.000001f);
    }
    let _e104 = local_1;
    inv = (vec2(1f) / vec2<f32>(_e89, _e104));
    let _e111 = o;
    let _e113 = inv;
    t0_ = ((vec2(0f) - _e111) * _e113);
    let _e116 = w_1;
    let _e118 = o;
    let _e120 = inv;
    t1_ = ((vec2(_e116) - _e118) * _e120);
    let _e123 = t0_;
    let _e124 = t1_;
    tn = min(_e123, _e124);
    let _e127 = t0_;
    let _e128 = t1_;
    tf = max(_e127, _e128);
    let _e131 = tn;
    let _e133 = tn;
    tin = max(_e131.x, _e133.y);
    let _e137 = tin;
    let _e140 = tin;
    let _e141 = tf;
    let _e143 = tf;
    if ((_e137 <= 0f) || (_e140 > min(_e141.x, _e143.y))) {
        return vec4(-1f);
    }
    let _e151 = o;
    let _e152 = tin;
    let _e153 = d;
    hit = (_e151 + (_e152 * _e153));
    let _e157 = eye_1;
    let _e159 = tin;
    let _e160 = dir_1;
    y = (_e157.y + (_e159 * _e160.y));
    let _e165 = y;
    let _e168 = y;
    if ((_e165 < 0f) || (_e168 > 1f)) {
        return vec4(-1f);
    }
    let _e175 = tn;
    let _e177 = tn;
    if (_e175.y >= _e177.x) {
        {
            let _e180 = d;
            if (_e180.y <= 0f) {
                return vec4(-1f);
            }
            let _e187 = tin;
            let _e188 = hit;
            let _e190 = w_1;
            let _e192 = y;
            return vec4<f32>(_e187, (_e188.x / _e190), _e192, 0f);
        }
    }
    let _e195 = d;
    if (_e195.x <= 0f) {
        return vec4(-1f);
    }
    let _e202 = tin;
    let _e204 = hit;
    let _e206 = w_1;
    let _e209 = y;
    return vec4<f32>(_e202, (1f - (_e204.y / _e206)), _e209, 1f);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var w_2: f32;
    var turn: f32;
    var a: f32;
    var c_2: f32;
    var s_2: f32;
    var motion: f32;
    var zoom: f32;
    var dist: f32;
    var eye_2: vec3<f32>;
    var sp: vec2<f32>;
    var dir_2: vec3<f32>;
    var px: f32;
    var shade0_: f32;
    var shade1_: f32;
    var front: vec4<f32> = vec4(0f);
    var b: vec4<f32>;
    var local_2: vec4<f32>;
    var img: vec4<f32>;
    var m: f32 = 1f;
    var e_1: f32;
    var local_3: vec3<f32>;
    var n: vec3<f32>;
    var fore: f32;
    var local_4: f32;
    var edge: f32;
    var local_5: f32;
    var local_6: f32;
    var ground: vec4<f32> = vec4(0f);
    var h: f32 = 0.015f;
    var tf_1: f32;
    var f: vec3<f32>;
    var meye: vec3<f32>;
    var mdir: vec3<f32>;
    var r: vec4<f32>;
    var local_7: vec4<f32>;
    var img_1: vec4<f32>;
    var k: f32;
    var local_8: f32;
    var q: vec2<f32>;
    var l: vec2<f32>;
    var soft: f32;
    var sh: f32;
    var bl: vec2<f32>;
    var local_9: f32;
    var color: vec4<f32>;
    var local_10: vec4<f32>;

    uv_1 = uv;
    let _e12 = glt_ratio;
    w_2 = _e12;
    let _e14 = glt_progress;
    let _e15 = glt_progress;
    let _e19 = glt_progress;
    turn = ((_e14 * _e15) * (3f - (2f * _e19)));
    let _e27 = turn;
    a = (1.5707964f * _e27);
    let _e30 = a;
    c_2 = cos(_e30);
    let _e33 = a;
    s_2 = sin(_e33);
    let _e36 = glt_progress;
    if (_e36 >= 1f) {
        {
            c_2 = 0f;
            s_2 = 1f;
        }
    }
    let _e41 = glt_progress;
    motion = sin((glt_PI * clamp(_e41, 0f, 1f)));
    let _e52 = motion;
    zoom = (1f + (0.3f * _e52));
    let _e57 = w_2;
    dist = ((0.8f * max(_e57, 1f)) / 0.7f);
    let _e68 = w_2;
    let _e71 = dist;
    eye_2 = vec3<f32>((0.5f * _e68), 0.5f, -(_e71));
    let _e75 = uv_1;
    let _e79 = zoom;
    sp = (((_e75 - vec2(0.5f)) * _e79) + vec2(0.5f));
    let _e85 = sp;
    let _e87 = w_2;
    let _e89 = sp;
    let _e93 = eye_2;
    dir_2 = (vec3<f32>((_e85.x * _e87), _e89.y, 0f) - _e93);
    let _e96 = zoom;
    let _e99 = motion;
    px = ((glt_EDGE * _e96) * min((10f * _e99), 1f));
    let _e107 = c_2;
    shade0_ = (1f - (glt_shading * (1f - _e107)));
    let _e114 = s_2;
    shade1_ = (1f - (glt_shading * (1f - _e114)));
    let _e122 = eye_2;
    let _e123 = dir_2;
    let _e124 = w_2;
    let _e125 = c_2;
    let _e126 = s_2;
    let _e127 = glt_hitBox(_e122, _e123, _e124, _e125, _e126);
    b = _e127;
    let _e129 = b;
    if (_e129.x > 0f) {
        {
            let _e133 = b;
            if (_e133.w < 0.5f) {
                let _e137 = b;
                let _e139 = b;
                let _e142 = glt_getFromColor(vec2<f32>(_e137.y, _e139.z));
                local_2 = _e142;
            } else {
                let _e143 = b;
                let _e145 = b;
                let _e148 = glt_getToColor(vec2<f32>(_e143.y, _e145.z));
                local_2 = _e148;
            }
            let _e150 = local_2;
            img = _e150;
            let _e154 = px;
            if (_e154 > 0f) {
                {
                    let _e157 = px;
                    let _e158 = b;
                    e_1 = (_e157 * _e158.x);
                    let _e162 = b;
                    if (_e162.w < 0.5f) {
                        let _e166 = s_2;
                        let _e168 = c_2;
                        local_3 = vec3<f32>(_e166, 0f, -(_e168));
                    } else {
                        let _e171 = c_2;
                        let _e174 = s_2;
                        local_3 = vec3<f32>(-(_e171), 0f, -(_e174));
                    }
                    let _e178 = local_3;
                    n = _e178;
                    let _e180 = n;
                    let _e181 = dir_2;
                    fore = max(abs(dot(_e180, normalize(_e181))), 0.05f);
                    let _e188 = b;
                    if (_e188.w < 0.5f) {
                        let _e193 = b;
                        local_4 = (1f - _e193.y);
                    } else {
                        let _e196 = b;
                        local_4 = _e196.y;
                    }
                    let _e199 = local_4;
                    edge = _e199;
                    let _e201 = b;
                    let _e204 = b;
                    let _e208 = e_1;
                    let _e213 = edge;
                    let _e214 = w_2;
                    let _e216 = fore;
                    let _e218 = e_1;
                    m = (clamp((min(_e201.z, (1f - _e204.z)) / _e208), 0f, 1f) * clamp((((_e213 * _e214) * _e216) / _e218), 0f, 1f));
                }
            }
            let _e224 = m;
            let _e227 = img;
            if ((_e224 >= 1f) && (_e227.w >= 1f)) {
                {
                    let _e232 = img;
                    let _e234 = b;
                    if (_e234.w < 0.5f) {
                        let _e238 = shade0_;
                        local_5 = _e238;
                    } else {
                        let _e239 = shade1_;
                        local_5 = _e239;
                    }
                    let _e241 = local_5;
                    let _e242 = (_e232.xyz * _e241);
                    let _e243 = img;
                    return vec4<f32>(_e242.x, _e242.y, _e242.z, _e243.w);
                }
            }
            let _e249 = img;
            let _e251 = b;
            if (_e251.w < 0.5f) {
                let _e255 = shade0_;
                local_6 = _e255;
            } else {
                let _e256 = shade1_;
                local_6 = _e256;
            }
            let _e258 = local_6;
            let _e260 = img;
            let _e262 = ((_e249.xyz * _e258) * _e260.w);
            let _e263 = img;
            let _e269 = m;
            front = (vec4<f32>(_e262.x, _e262.y, _e262.z, _e263.w) * _e269);
        }
    }
    let _e280 = dir_2;
    let _e284 = motion;
    if ((_e280.y < 0f) && (_e284 > 0f)) {
        {
            let _e288 = eye_2;
            let _e290 = h;
            let _e293 = dir_2;
            tf_1 = (-((_e288.y + _e290)) / _e293.y);
            let _e297 = eye_2;
            let _e298 = tf_1;
            let _e299 = dir_2;
            f = (_e297 + (_e298 * _e299));
            let _e303 = eye_2;
            let _e307 = h;
            let _e309 = eye_2;
            let _e312 = eye_2;
            meye = vec3<f32>(_e303.x, ((-2f * _e307) - _e309.y), _e312.z);
            let _e316 = dir_2;
            let _e318 = dir_2;
            let _e321 = dir_2;
            mdir = vec3<f32>(_e316.x, -(_e318.y), _e321.z);
            let _e325 = meye;
            let _e326 = mdir;
            let _e327 = w_2;
            let _e328 = c_2;
            let _e329 = s_2;
            let _e330 = glt_hitBox(_e325, _e326, _e327, _e328, _e329);
            r = _e330;
            let _e332 = r;
            if (_e332.x > 0f) {
                {
                    let _e336 = r;
                    if (_e336.w < 0.5f) {
                        let _e340 = r;
                        let _e342 = r;
                        let _e345 = glt_getFromColor(vec2<f32>(_e340.y, _e342.z));
                        local_7 = _e345;
                    } else {
                        let _e346 = r;
                        let _e348 = r;
                        let _e351 = glt_getToColor(vec2<f32>(_e346.y, _e348.z));
                        local_7 = _e351;
                    }
                    let _e353 = local_7;
                    img_1 = _e353;
                    let _e360 = r;
                    let _e365 = r;
                    k = ((0.4f * (1f - _e360.z)) * (1f - _e365.z));
                    let _e370 = img_1;
                    let _e372 = r;
                    if (_e372.w < 0.5f) {
                        let _e376 = shade0_;
                        local_8 = _e376;
                    } else {
                        let _e377 = shade1_;
                        local_8 = _e377;
                    }
                    let _e379 = local_8;
                    let _e381 = img_1;
                    let _e383 = ((_e370.xyz * _e379) * _e381.w);
                    let _e384 = img_1;
                    let _e390 = k;
                    ground = (vec4<f32>(_e383.x, _e383.y, _e383.z, _e384.w) * _e390);
                }
            }
            let _e392 = f;
            let _e395 = w_2;
            q = (_e392.xz - vec2((0.5f * _e395)));
            let _e400 = q;
            let _e402 = c_2;
            let _e404 = q;
            let _e406 = s_2;
            let _e409 = q;
            let _e412 = s_2;
            let _e414 = q;
            let _e416 = c_2;
            l = vec2<f32>(((_e400.x * _e402) + (_e404.y * _e406)), ((-(_e409.x) * _e412) + (_e414.y * _e416)));
            let _e423 = h;
            soft = (0.03f + (1.5f * _e423));
            let _e430 = l;
            let _e433 = w_2;
            let _e442 = soft;
            sh = (0.35f * exp((-(length(max((abs(_e430) - vec2((0.5f * _e433))), vec2(0f)))) / _e442)));
            let _e447 = l;
            let _e449 = w_2;
            bl = (_e447 + vec2((0.5f * _e449)));
            let _e454 = sh;
            let _e455 = l;
            let _e457 = l;
            if (_e455.y < _e457.x) {
                let _e460 = bl;
                let _e462 = w_2;
                let _e469 = glt_getFromColor(vec2<f32>(clamp((_e460.x / _e462), 0f, 1f), 0f));
                local_9 = _e469.w;
            } else {
                let _e472 = bl;
                let _e474 = w_2;
                let _e482 = glt_getToColor(vec2<f32>(clamp((1f - (_e472.y / _e474)), 0f, 1f), 0f));
                local_9 = _e482.w;
            }
            let _e485 = local_9;
            sh = (_e454 * _e485);
            let _e487 = ground;
            let _e489 = sh;
            let _e495 = sh;
            ground = ((_e487 * (1f - _e489)) + vec4<f32>(0f, 0f, 0f, _e495));
            let _e498 = ground;
            let _e500 = motion;
            ground = (_e498 * min((6f * _e500), 1f));
        }
    }
    let _e505 = front;
    let _e506 = ground;
    let _e508 = front;
    color = (_e505 + (_e506 * (1f - _e508.w)));
    let _e514 = color;
    if (_e514.w > 0f) {
        let _e518 = color;
        let _e520 = color;
        let _e523 = (_e518.xyz / vec3(_e520.w));
        let _e524 = color;
        local_10 = vec4<f32>(_e523.x, _e523.y, _e523.z, _e524.w);
    } else {
        local_10 = vec4(0f);
    }
    let _e533 = local_10;
    return _e533;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
