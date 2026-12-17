// SPDX-License-Identifier: MIT
// BookFlip from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by hong; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_perspective: f32 = 0.5f;

const glt_shading: f32 = 0.6f;

const glt_curl: f32 = 0.5f;

const glt_PI: f32 = 3.1415927f;

const glt_EDGE: f32 = 0.0015f;

const glt_CURL_PART: f32 = 0.45f;

const glt_LIGHT: vec2<f32> = vec2<f32>(-0.447214f, 0.894427f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_cross2_(a: vec2<f32>, b: vec2<f32>) -> f32 {
    var a_1: vec2<f32>;
    var b_1: vec2<f32>;

    a_1 = a;
    b_1 = b;
    let _e14 = a_1;
    let _e16 = b_1;
    let _e19 = a_1;
    let _e21 = b_1;
    return ((_e14.x * _e16.y) - (_e19.y * _e21.x));
}

fn glt_pageAngle() -> f32 {
    var p_4: f32;

    let _e10 = glt_progress;
    p_4 = clamp(_e10, 0f, 1f);
    let _e15 = p_4;
    let _e18 = p_4;
    let _e21 = p_4;
    return ((glt_PI * _e15) * (0.35f + (_e18 * (1.95f - (1.3f * _e21)))));
}

fn glt_hitPage(eye: vec2<f32>, dir: vec2<f32>, a_2: f32, k: f32, straight: f32, c: vec2<f32>, w: f32) -> vec3<f32> {
    var eye_1: vec2<f32>;
    var dir_1: vec2<f32>;
    var a_3: f32;
    var k_1: f32;
    var straight_1: f32;
    var c_1: vec2<f32>;
    var w_1: f32;
    var best: vec3<f32> = vec3<f32>(-1f, 0f, 0f);
    var d: vec2<f32>;
    var den: f32;
    var u: f32;
    var t: f32;
    var r: f32;
    var oc: vec2<f32>;
    var qa: f32;
    var qb: f32;
    var disc: f32;
    var sq: f32;
    var i: i32 = 0i;
    var local: f32;
    var t_1: f32;
    var v: vec2<f32>;
    var db: f32;
    var s: f32;

    eye_1 = eye;
    dir_1 = dir;
    a_3 = a_2;
    k_1 = k;
    straight_1 = straight;
    c_1 = c;
    w_1 = w;
    let _e30 = a_3;
    let _e32 = a_3;
    d = vec2<f32>(cos(_e30), sin(_e32));
    let _e36 = d;
    let _e37 = dir_1;
    let _e38 = glt_cross2_(_e36, _e37);
    den = _e38;
    let _e40 = den;
    if (abs(_e40) > 0.0000001f) {
        {
            let _e44 = eye_1;
            let _e45 = dir_1;
            let _e46 = glt_cross2_(_e44, _e45);
            let _e47 = den;
            u = (_e46 / _e47);
            let _e50 = eye_1;
            let _e51 = d;
            let _e52 = glt_cross2_(_e50, _e51);
            let _e53 = den;
            t = (_e52 / _e53);
            let _e56 = t;
            let _e59 = u;
            let _e63 = u;
            let _e64 = straight_1;
            if (((_e56 > 0f) && (_e59 >= 0f)) && (_e63 <= _e64)) {
                let _e67 = t;
                let _e68 = u;
                let _e69 = a_3;
                best = vec3<f32>(_e67, _e68, _e69);
            }
        }
    }
    let _e71 = k_1;
    if (_e71 != 0f) {
        {
            let _e75 = k_1;
            r = (1f / _e75);
            let _e78 = eye_1;
            let _e79 = c_1;
            oc = (_e78 - _e79);
            let _e82 = dir_1;
            let _e83 = dir_1;
            qa = dot(_e82, _e83);
            let _e86 = oc;
            let _e87 = dir_1;
            qb = dot(_e86, _e87);
            let _e90 = qb;
            let _e91 = qb;
            let _e93 = qa;
            let _e94 = oc;
            let _e95 = oc;
            let _e97 = r;
            let _e98 = r;
            disc = ((_e90 * _e91) - (_e93 * (dot(_e94, _e95) - (_e97 * _e98))));
            let _e104 = disc;
            if (_e104 >= 0f) {
                {
                    let _e107 = disc;
                    sq = sqrt(_e107);
                    loop {
                        let _e112 = i;
                        if !((_e112 < 2i)) {
                            break;
                        }
                        {
                            let _e119 = qb;
                            let _e121 = i;
                            if (_e121 == 0i) {
                                let _e124 = sq;
                                local = -(_e124);
                            } else {
                                let _e126 = sq;
                                local = _e126;
                            }
                            let _e128 = local;
                            let _e130 = qa;
                            t_1 = ((-(_e119) + _e128) / _e130);
                            let _e133 = t_1;
                            let _e136 = best;
                            let _e140 = t_1;
                            let _e141 = best;
                            if ((_e133 > 0f) && ((_e136.x < 0f) || (_e140 < _e141.x))) {
                                {
                                    let _e146 = oc;
                                    let _e147 = t_1;
                                    let _e148 = dir_1;
                                    let _e151 = k_1;
                                    v = ((_e146 + (_e147 * _e148)) * _e151);
                                    let _e154 = v;
                                    let _e156 = v;
                                    let _e160 = a_3;
                                    db = (atan2(_e154.x, -(_e156.y)) - _e160);
                                    let _e163 = db;
                                    let _e167 = db;
                                    db = (_e163 - (6.2831855f * floor(((_e167 + glt_PI) / 6.2831855f))));
                                    let _e176 = db;
                                    let _e177 = k_1;
                                    s = (_e176 / _e177);
                                    let _e180 = s;
                                    let _e183 = s;
                                    let _e184 = w_1;
                                    let _e185 = straight_1;
                                    if ((_e180 >= 0f) && (_e183 <= (_e184 - _e185))) {
                                        let _e189 = t_1;
                                        let _e190 = straight_1;
                                        let _e191 = s;
                                        let _e193 = a_3;
                                        let _e194 = db;
                                        best = vec3<f32>(_e189, (_e190 + _e191), (_e193 + _e194));
                                    }
                                }
                            }
                        }
                        continuing {
                            let _e116 = i;
                            i = (_e116 + 1i);
                        }
                    }
                }
            }
        }
    }
    let _e197 = best;
    return _e197;
}

fn glt_curlPoint(c_2: vec2<f32>, k_2: f32, b_2: f32) -> vec2<f32> {
    var c_3: vec2<f32>;
    var k_3: f32;
    var b_3: f32;

    c_3 = c_2;
    k_3 = k_2;
    b_3 = b_2;
    let _e16 = c_3;
    let _e17 = b_3;
    let _e19 = b_3;
    let _e23 = k_3;
    return (_e16 + (vec2<f32>(sin(_e17), -(cos(_e19))) / vec2(_e23)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a_4: f32;
    var lift: f32;
    var w_2: f32;
    var x: f32;
    var dist: f32;
    var eye_2: vec2<f32>;
    var dir_2: vec2<f32>;
    var d_1: vec2<f32>;
    var k_4: f32;
    var local_1: f32;
    var straight_2: f32;
    var local_2: f32;
    var c_4: vec2<f32>;
    var bend: vec2<f32>;
    var local_3: vec2<f32>;
    var middle: vec2<f32>;
    var local_4: vec2<f32>;
    var edge: vec2<f32>;
    var aa: f32;
    var img: vec4<f32> = vec4(0f);
    var m: f32 = 0f;
    var hit: vec3<f32>;
    var t_2: f32;
    var u_1: f32;
    var b_4: f32;
    var pt: vec2<f32>;
    var y: f32;
    var edgeX: f32;
    var local_5: f32;
    var local_6: f32;
    var normal: vec2<f32>;
    var front: bool;
    var local_7: vec4<f32>;
    var local_8: vec2<f32>;
    var diffuse: f32;
    var shade: f32;
    var local_9: vec4<f32>;
    var color: vec4<f32>;
    var toEdge: vec2<f32>;
    var cosEdge: f32;
    var local_10: f32;
    var blocked: f32;
    var shadow: f32;
    var slope: f32 = 0.5000006f;
    var reach: vec3<f32>;
    var lo: f32;
    var hi: f32;
    var soft: f32;

    uv_1 = uv;
    let _e12 = glt_pageAngle();
    a_4 = _e12;
    let _e14 = a_4;
    lift = sin(_e14);
    let _e18 = glt_ratio;
    w_2 = (0.5f * _e18);
    let _e21 = uv_1;
    let _e23 = glt_ratio;
    let _e25 = w_2;
    x = ((_e21.x * _e23) - _e25);
    let _e28 = w_2;
    dist = (_e28 * 4f);
    let _e39 = dist;
    eye_2 = vec2<f32>(0f, _e39);
    let _e42 = x;
    let _e43 = dist;
    dir_2 = vec2<f32>(_e42, -(_e43));
    let _e47 = a_4;
    let _e49 = a_4;
    d_1 = vec2<f32>(cos(_e47), sin(_e49));
    let _e58 = lift;
    let _e60 = w_2;
    k_4 = ((-0.5f * _e58) / (glt_CURL_PART * _e60));
    let _e64 = k_4;
    let _e67 = w_2;
    if (((abs(_e64) * glt_CURL_PART) * _e67) <= 0.0001f) {
        k_4 = 0f;
    }
    let _e72 = k_4;
    if (_e72 != 0f) {
        let _e78 = w_2;
        local_1 = (0.55f * _e78);
    } else {
        let _e80 = w_2;
        local_1 = _e80;
    }
    let _e82 = local_1;
    straight_2 = _e82;
    let _e84 = straight_2;
    let _e85 = d_1;
    let _e87 = d_1;
    let _e90 = d_1;
    let _e93 = k_4;
    if (_e93 != 0f) {
        let _e96 = k_4;
        local_2 = _e96;
    } else {
        local_2 = 1f;
    }
    let _e99 = local_2;
    c_4 = ((_e84 * _e85) + (vec2<f32>(-(_e87.y), _e90.x) / vec2(_e99)));
    let _e104 = straight_2;
    let _e105 = d_1;
    bend = (_e104 * _e105);
    let _e108 = k_4;
    if (_e108 != 0f) {
        let _e111 = c_4;
        let _e112 = k_4;
        let _e113 = a_4;
        let _e115 = k_4;
        let _e117 = w_2;
        let _e118 = straight_2;
        let _e122 = glt_curlPoint(_e111, _e112, (_e113 + ((0.5f * _e115) * (_e117 - _e118))));
        local_3 = _e122;
    } else {
        let _e123 = bend;
        local_3 = _e123;
    }
    let _e125 = local_3;
    middle = _e125;
    let _e127 = k_4;
    if (_e127 != 0f) {
        let _e130 = c_4;
        let _e131 = k_4;
        let _e132 = a_4;
        let _e133 = k_4;
        let _e134 = w_2;
        let _e135 = straight_2;
        let _e139 = glt_curlPoint(_e130, _e131, (_e132 + (_e133 * (_e134 - _e135))));
        local_4 = _e139;
    } else {
        let _e140 = bend;
        local_4 = _e140;
    }
    let _e142 = local_4;
    edge = _e142;
    let _e145 = lift;
    aa = (glt_EDGE * min((20f * _e145), 1f));
    let _e156 = eye_2;
    let _e157 = dir_2;
    let _e158 = a_4;
    let _e159 = k_4;
    let _e160 = straight_2;
    let _e161 = c_4;
    let _e162 = w_2;
    let _e163 = glt_hitPage(_e156, _e157, _e158, _e159, _e160, _e161, _e162);
    hit = _e163;
    let _e165 = hit;
    if (_e165.x > 0f) {
        {
            let _e169 = hit;
            t_2 = _e169.x;
            let _e172 = hit;
            u_1 = _e172.y;
            let _e175 = hit;
            b_4 = _e175.z;
            let _e178 = eye_2;
            let _e179 = t_2;
            let _e180 = dir_2;
            pt = (_e178 + (_e179 * _e180));
            let _e185 = uv_1;
            let _e189 = t_2;
            y = clamp((0.5f + ((_e185.y - 0.5f) * _e189)), 0f, 1f);
            let _e196 = edge;
            let _e198 = dist;
            let _e200 = dist;
            let _e201 = edge;
            edgeX = ((_e196.x * _e198) / max((_e200 - _e201.y), 0.0001f));
            let _e208 = aa;
            let _e211 = u_1;
            let _e212 = k_4;
            if (_e212 != 0f) {
                let _e215 = straight_2;
                local_5 = _e215;
            } else {
                let _e217 = w_2;
                local_5 = (0.5f * _e217);
            }
            let _e220 = local_5;
            if ((_e208 > 0f) && (_e211 > _e220)) {
                let _e223 = x;
                let _e224 = edgeX;
                let _e227 = aa;
                local_6 = clamp((abs((_e223 - _e224)) / _e227), 0f, 1f);
            } else {
                local_6 = 1f;
            }
            let _e234 = local_6;
            m = _e234;
            let _e235 = b_4;
            let _e238 = b_4;
            normal = vec2<f32>(-(sin(_e235)), cos(_e238));
            let _e242 = normal;
            let _e243 = eye_2;
            let _e244 = pt;
            front = (dot(_e242, (_e243 - _e244)) > 0f);
            let _e250 = front;
            if _e250 {
                let _e251 = w_2;
                let _e252 = u_1;
                let _e254 = w_2;
                let _e255 = glt_ratio;
                let _e257 = glt_ratio;
                let _e259 = y;
                let _e261 = glt_getFromColor(vec2<f32>((clamp((_e251 + _e252), _e254, _e255) / _e257), _e259));
                local_7 = _e261;
            } else {
                let _e262 = w_2;
                let _e263 = u_1;
                let _e266 = w_2;
                let _e268 = glt_ratio;
                let _e270 = y;
                let _e272 = glt_getToColor(vec2<f32>((clamp((_e262 - _e263), 0f, _e266) / _e268), _e270));
                local_7 = _e272;
            }
            let _e274 = local_7;
            img = _e274;
            let _e275 = front;
            if _e275 {
                let _e276 = normal;
                local_8 = _e276;
            } else {
                let _e277 = normal;
                local_8 = -(_e277);
            }
            let _e280 = local_8;
            diffuse = (max(dot(_e280, glt_LIGHT), 0f) / 0.894427f);
            let _e292 = diffuse;
            shade = mix(1f, (0.25f + (0.75f * _e292)), glt_shading);
            let _e297 = shade;
            let _e302 = lift;
            let _e304 = u_1;
            let _e307 = w_2;
            shade = (_e297 * (1f - ((0.21000001f * _e302) * exp((-(_e304) / (0.04f * _e307))))));
            let _e314 = img;
            let _e316 = img;
            let _e318 = shade;
            let _e319 = (_e316.xyz * _e318);
            img.x = _e319.x;
            img.y = _e319.y;
            img.z = _e319.z;
            let _e326 = m;
            if (_e326 >= 1f) {
                let _e329 = img;
                return _e329;
            }
        }
    }
    let _e330 = x;
    if (_e330 < 0f) {
        let _e333 = uv_1;
        let _e334 = glt_getFromColor(_e333);
        local_9 = _e334;
    } else {
        let _e335 = uv_1;
        let _e336 = glt_getToColor(_e335);
        local_9 = _e336;
    }
    let _e338 = local_9;
    color = _e338;
    let _e340 = edge;
    let _e341 = x;
    toEdge = (_e340 - vec2<f32>(_e341, 0f));
    let _e346 = toEdge;
    let _e348 = toEdge;
    cosEdge = (_e346.x / max(length(_e348), 0.000001f));
    let _e355 = x;
    if (_e355 < 0f) {
        local_10 = 1f;
    } else {
        local_10 = -1f;
    }
    let _e362 = local_10;
    let _e363 = cosEdge;
    blocked = (0.5f * abs((_e362 - _e363)));
    let _e368 = blocked;
    let _e369 = blocked;
    let _e373 = blocked;
    shadow = ((_e368 * _e369) * (3f - (2f * _e373)));
    let _e387 = bend;
    let _e389 = middle;
    let _e391 = edge;
    let _e394 = slope;
    let _e395 = bend;
    let _e397 = middle;
    let _e399 = edge;
    reach = (vec3<f32>(_e387.x, _e389.x, _e391.x) + (_e394 * vec3<f32>(_e395.y, _e397.y, _e399.y)));
    let _e406 = reach;
    let _e408 = reach;
    let _e410 = reach;
    lo = min(0f, min(_e406.x, min(_e408.y, _e410.z)));
    let _e417 = reach;
    let _e419 = reach;
    let _e421 = reach;
    hi = max(0f, max(_e417.x, max(_e419.y, _e421.z)));
    let _e428 = edge;
    soft = max((0.25f * _e428.y), 0.00001f);
    let _e435 = shadow;
    let _e438 = x;
    let _e439 = lo;
    let _e441 = hi;
    let _e442 = x;
    let _e445 = soft;
    let _e454 = lift;
    shadow = max((0.5f * _e435), ((0.85f * clamp(((min((_e438 - _e439), (_e441 - _e442)) / _e445) + 0.5f), 0f, 1f)) * min((4f * _e454), 1f)));
    let _e460 = color;
    let _e462 = color;
    let _e465 = shadow;
    let _e468 = (_e462.xyz * (1f - (glt_shading * _e465)));
    color.x = _e468.x;
    color.y = _e468.y;
    color.z = _e468.z;
    let _e475 = color;
    let _e476 = img;
    let _e477 = m;
    return mix(_e475, _e476, vec4(_e477));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
