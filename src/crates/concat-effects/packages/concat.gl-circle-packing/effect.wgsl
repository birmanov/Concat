// SPDX-License-Identifier: MIT
// CirclePacking from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_depth: f32 = 0.6f;

const glt_lineColor: vec4<f32> = vec4<f32>(1f, 1f, 1f, 0.8f);

const glt_R1_: f32 = 0.4641016f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_rot(v: vec2<f32>, a: f32) -> vec2<f32> {
    var v_1: vec2<f32>;
    var a_1: f32;
    var c: f32;
    var s: f32;

    v_1 = v;
    a_1 = a;
    let _e10 = a_1;
    c = cos(_e10);
    let _e13 = a_1;
    s = sin(_e13);
    let _e16 = c;
    let _e17 = v_1;
    let _e20 = s;
    let _e21 = v_1;
    let _e25 = s;
    let _e26 = v_1;
    let _e29 = c;
    let _e30 = v_1;
    return vec2<f32>(((_e16 * _e17.x) - (_e20 * _e21.y)), ((_e25 * _e26.x) + (_e29 * _e30.y)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var asp: vec2<f32>;
    var Rd: f32;
    var turn: f32;
    var z: vec2<f32>;
    var a_2: vec2<f32> = vec2<f32>(0f, -1f);
    var k: f32 = 1.7320508f;
    var d: vec2<f32>;
    var w: vec2<f32>;
    var P: vec2<f32>;
    var cc: vec2<f32> = vec2<f32>(0f, -0.5358984f);
    var cr: f32 = glt_R1_;
    var steps: array<vec3<f32>, 12>;
    var level: i32 = -1i;
    var i: i32 = 0i;
    var n: f32;
    var o: vec2<f32>;
    var c_1: vec2<f32> = vec2<f32>(0f, 0.5f);
    var r: f32 = 0.5f;
    var j: i32 = 0i;
    var i_1: i32;
    var s_1: vec3<f32>;
    var q: f32;
    var q_1: f32;
    var local: f32;
    var rad: f32;
    var rho: f32;
    var t: f32;
    var thr: f32;
    var local_1: f32;
    var fill: f32;
    var aa: f32 = 0.0025f;
    var e: f32;
    var m: f32;
    var dust: f32;
    var open: f32;
    var line: f32;
    var rw: f32;
    var rim: f32;
    var center: vec2<f32>;
    var local_2: f32;
    var tuv: vec2<f32>;
    var from_: vec4<f32>;
    var to: vec4<f32>;
    var dir: vec2<f32>;
    var inner: f32;
    var c_2: vec4<f32>;
    var local_3: vec4<f32>;

    uv_1 = uv;
    let _e8 = glt_progress;
    p_4 = _e8;
    let _e10 = glt_ratio;
    asp = vec2<f32>(_e10, 1f);
    let _e15 = asp;
    Rd = ((0.5f * length(_e15)) * 1.04f);
    let _e23 = p_4;
    turn = (0.35f - (0.25f * _e23));
    let _e27 = uv_1;
    let _e31 = asp;
    let _e33 = Rd;
    let _e36 = turn;
    let _e37 = glt_rot((((_e27 - vec2(0.5f)) * _e31) / vec2(_e33)), _e36);
    z = _e37;
    let _e52 = z;
    let _e53 = a_2;
    d = (_e52 - _e53);
    let _e56 = d;
    let _e57 = k;
    let _e59 = d;
    let _e60 = d;
    w = ((_e56 * _e57) / vec2(max(dot(_e59, _e60), 0.000001f)));
    let _e67 = w;
    let _e71 = w;
    let _e74 = k;
    P = vec2<f32>((_e67.x + 0.5f), (_e71.y - (0.5f * _e74)));
    let _e91 = P;
    if (_e91.y <= 1f) {
        {
            loop {
                let _e97 = i;
                if !((_e97 < 12i)) {
                    break;
                }
                {
                    let _e104 = P;
                    n = floor((_e104.x + 0.5f));
                    let _e111 = P;
                    let _e113 = n;
                    P.x = (_e111.x - _e113);
                    let _e115 = P;
                    o = (_e115 - vec2<f32>(0f, 0.5f));
                    let _e121 = i;
                    let _e123 = n;
                    steps[_e121] = vec3<f32>(_e123, 0f, 0f);
                    let _e127 = o;
                    let _e128 = o;
                    if (dot(_e127, _e128) < 0.25f) {
                        {
                            let _e132 = i;
                            level = _e132;
                            break;
                        }
                    }
                    let _e133 = i;
                    let _e137 = P;
                    steps[_e133].y = step(0.5f, _e137.y);
                    let _e140 = P;
                    if (_e140.y > 0.5f) {
                        let _e146 = P;
                        P.y = (1f - _e146.y);
                    }
                    let _e149 = i;
                    let _e152 = P;
                    steps[_e149].z = step(_e152.x, 0f);
                    let _e157 = P;
                    P.x = abs(_e157.x);
                    let _e160 = P;
                    let _e161 = P;
                    let _e162 = P;
                    P = (_e160 / vec2(max(dot(_e161, _e162), 0.000001f)));
                }
                continuing {
                    let _e101 = i;
                    i = (_e101 + 1i);
                }
            }
            loop {
                let _e176 = j;
                if !((_e176 < 12i)) {
                    break;
                }
                {
                    let _e184 = j;
                    i_1 = (11i - _e184);
                    let _e188 = j;
                    let _e191 = steps[(11i - _e188)];
                    s_1 = _e191;
                    let _e193 = i_1;
                    let _e194 = level;
                    if (_e193 < _e194) {
                        {
                            let _e196 = c_1;
                            let _e197 = c_1;
                            let _e199 = r;
                            let _e200 = r;
                            q = (dot(_e196, _e197) - (_e199 * _e200));
                            let _e204 = c_1;
                            let _e205 = q;
                            c_1 = (_e204 / vec2(_e205));
                            let _e208 = r;
                            let _e209 = q;
                            r = (_e208 / abs(_e209));
                            let _e212 = s_1;
                            if (_e212.z > 0.5f) {
                                let _e217 = c_1;
                                c_1.x = -(_e217.x);
                            }
                            let _e220 = s_1;
                            if (_e220.y > 0.5f) {
                                let _e226 = c_1;
                                c_1.y = (1f - _e226.y);
                            }
                        }
                    }
                    let _e229 = i_1;
                    let _e230 = level;
                    if (_e229 <= _e230) {
                        let _e233 = c_1;
                        let _e235 = s_1;
                        c_1.x = (_e233.x + _e235.x);
                    }
                }
                continuing {
                    let _e180 = j;
                    j = (_e180 + 1i);
                }
            }
            let _e238 = c_1;
            let _e242 = c_1;
            let _e245 = k;
            c_1 = vec2<f32>((_e238.x - 0.5f), (_e242.y + (0.5f * _e245)));
            let _e249 = c_1;
            let _e250 = c_1;
            let _e252 = r;
            let _e253 = r;
            q_1 = (dot(_e249, _e250) - (_e252 * _e253));
            let _e257 = a_2;
            let _e258 = k;
            let _e259 = c_1;
            let _e261 = q_1;
            cc = (_e257 + ((_e258 * _e259) / vec2(_e261)));
            let _e265 = level;
            if (_e265 < 0i) {
                local = 0.0001f;
            } else {
                let _e269 = k;
                let _e270 = r;
                let _e272 = q_1;
                local = ((_e269 * _e270) / abs(_e272));
            }
            let _e276 = local;
            cr = _e276;
        }
    }
    let _e277 = cr;
    let _e278 = Rd;
    rad = (_e277 * _e278);
    let _e281 = z;
    let _e282 = cc;
    let _e285 = cr;
    rho = (length((_e281 - _e282)) / _e285);
    let _e288 = p_4;
    t = clamp((_e288 / 0.95f), 0f, 1f);
    let _e295 = t;
    let _e296 = t;
    t = (_e295 * sqrt(_e296));
    let _e299 = Rd;
    let _e306 = t;
    thr = mix(log(((glt_R1_ * _e299) * 1.02f)), -5.809143f, _e306);
    let _e309 = rad;
    let _e311 = thr;
    local_1 = clamp((log(_e309) - _e311), 0f, 1f);
    let _e319 = local_1;
    fill = (1f - pow((1f - _e319), 2.5f));
    let _e327 = fill;
    let _e328 = rho;
    let _e330 = rad;
    let _e332 = aa;
    let _e335 = fill;
    e = (((_e327 - _e328) * _e330) + (_e332 * smoothstep(0.85f, 1f, _e335)));
    let _e340 = aa;
    let _e342 = aa;
    let _e343 = e;
    let _e347 = fill;
    m = (smoothstep(-(_e340), _e342, _e343) * smoothstep(0f, 0.05f, _e347));
    let _e353 = p_4;
    dust = smoothstep(0.78f, 0.99f, _e353);
    let _e359 = local_1;
    open = (1f - smoothstep(0.75f, 1f, _e359));
    let _e367 = rho;
    let _e370 = rad;
    line = (1f - smoothstep(0.0005f, 0.0025f, (abs((1f - _e367)) * _e370)));
    let _e375 = line;
    let _e378 = p_4;
    let _e380 = thr;
    let _e383 = thr;
    let _e384 = rad;
    let _e390 = rad;
    let _e394 = m;
    let _e398 = dust;
    line = (_e375 * ((((smoothstep(0f, 0.12f, _e378) * smoothstep((_e380 - 2f), _e383, log(_e384))) * smoothstep(0.002f, 0.012f, _e390)) * (1f - _e394)) * (1f - _e398)));
    let _e406 = rad;
    rw = (0.0015f + (0.004f * smoothstep(0f, 0.2f, _e406)));
    let _e412 = rw;
    let _e415 = rw;
    let _e418 = e;
    let _e424 = local_1;
    let _e427 = open;
    let _e431 = rad;
    rim = ((((1f - smoothstep((_e412 - 0.0015f), (_e415 + 0.0015f), abs(_e418))) * smoothstep(0f, 0.03f, _e424)) * _e427) * smoothstep(0.002f, 0.02f, _e431));
    let _e435 = cc;
    let _e436 = turn;
    let _e438 = glt_rot(_e435, -(_e436));
    let _e439 = Rd;
    let _e441 = asp;
    center = clamp((((_e438 * _e439) / _e441) + vec2(0.5f)), vec2(0f), vec2(1f));
    let _e452 = uv_1;
    let _e453 = center;
    let _e454 = level;
    if (_e454 < 0i) {
        local_2 = 0f;
    } else {
        local_2 = 0.3f;
    }
    let _e460 = local_2;
    let _e465 = fill;
    let _e470 = dust;
    tuv = mix(_e452, _e453, vec2((((_e460 * glt_depth) * (1f - smoothstep(0f, 1f, _e465))) * (1f - _e470))));
    let _e476 = uv_1;
    let _e477 = glt_getFromColor(_e476);
    from_ = _e477;
    let _e479 = tuv;
    let _e480 = glt_getToColor(_e479);
    to = _e480;
    let _e482 = z;
    let _e483 = cc;
    let _e485 = turn;
    let _e487 = glt_rot((_e482 - _e483), -(_e485));
    let _e488 = cr;
    let _e489 = rho;
    dir = (_e487 / vec2(max((_e488 * _e489), 0.000001f)));
    let _e501 = rad;
    let _e506 = e;
    let _e511 = dir;
    inner = ((1f - smoothstep(0f, ((0.07f * smoothstep(0f, 0.15f, _e501)) + 0.0001f), _e506)) * (0.6f + (0.4f * dot(_e511, vec2<f32>(-0.6f, 0.8f)))));
    let _e521 = to;
    let _e523 = to;
    let _e529 = inner;
    let _e531 = open;
    let _e534 = dust;
    let _e538 = (_e523.xyz * (1f - (((0.36f * _e529) * _e531) * (1f - _e534))));
    to.x = _e538.x;
    to.y = _e538.y;
    to.z = _e538.z;
    let _e545 = from_;
    let _e547 = from_;
    let _e549 = (_e545.xyz * _e547.w);
    let _e550 = from_;
    let _e556 = to;
    let _e558 = to;
    let _e560 = (_e556.xyz * _e558.w);
    let _e561 = to;
    let _e567 = m;
    let _e568 = dust;
    c_2 = mix(vec4<f32>(_e549.x, _e549.y, _e549.z, _e550.w), vec4<f32>(_e560.x, _e560.y, _e560.z, _e561.w), vec4(max(_e567, _e568)));
    let _e573 = c_2;
    let _e587 = line;
    let _e588 = rim;
    let _e590 = dust;
    c_2 = mix(_e573, vec4<f32>(1f, 1f, 1f, 1f), vec4((0.8f * max(_e587, (_e588 * (1f - _e590))))));
    let _e597 = c_2;
    if (_e597.w > 0f) {
        let _e601 = c_2;
        let _e603 = c_2;
        let _e606 = (_e601.xyz / vec3(_e603.w));
        let _e607 = c_2;
        local_3 = vec4<f32>(_e606.x, _e606.y, _e606.z, _e607.w);
    } else {
        local_3 = vec4(0f);
    }
    let _e616 = local_3;
    return _e616;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
