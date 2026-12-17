// SPDX-License-Identifier: MIT
// DropHop from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_steps: f32 = 4f;

const glt_gloss: f32 = 0.8f;

const glt_PI: f32 = 3.1415927f;

const glt_SHRINK: f32 = 0.65f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_sdBox(p_4: vec2<f32>, h: vec2<f32>, r: f32) -> f32 {
    var p_5: vec2<f32>;
    var h_1: vec2<f32>;
    var r_1: f32;
    var q: vec2<f32>;

    p_5 = p_4;
    h_1 = h;
    r_1 = r;
    let _e13 = p_5;
    let _e15 = h_1;
    let _e17 = r_1;
    q = ((abs(_e13) - _e15) + vec2(_e17));
    let _e21 = q;
    let _e26 = q;
    let _e28 = q;
    let _e34 = r_1;
    return ((length(max(_e21, vec2(0f))) + min(max(_e26.x, _e28.y), 0f)) - _e34);
}

fn glt_stageEnd(k: f32, n: f32) -> f32 {
    var k_1: f32;
    var n_1: f32;

    k_1 = k;
    n_1 = n;
    let _e14 = k_1;
    let _e15 = n_1;
    return (0.94f * (1f - pow(max((1f - (_e14 / _e15)), 0f), 1.4f)));
}

fn glt_spot(k_2: f32, rr: f32, r0_: f32) -> vec2<f32> {
    var k_3: f32;
    var rr_1: f32;
    var r0_1: f32;
    var c: vec2<f32>;
    var xmax: f32;
    var local: vec2<f32>;

    k_3 = k_2;
    rr_1 = rr;
    r0_1 = r0_;
    let _e14 = rr_1;
    let _e17 = k_3;
    let _e25 = k_3;
    let _e34 = k_3;
    c = (vec2<f32>(((0.3f * _e14) * cos(((2.2f * _e17) + 0.6f))), (0.16f * sin(((2.2f * _e25) + 0.6f)))) * (1f - (0.1f * _e34)));
    let _e40 = glt_ratio;
    let _e43 = r0_1;
    let _e45 = k_3;
    xmax = max(((0.5f * _e40) - ((1.3f * _e43) * pow(glt_SHRINK, _e45))), 0f);
    let _e52 = k_3;
    if (_e52 < 0.5f) {
        local = vec2(0f);
    } else {
        let _e57 = c;
        let _e59 = xmax;
        let _e61 = xmax;
        let _e63 = c;
        local = vec2<f32>(clamp(_e57.x, -(_e59), _e61), _e63.y);
    }
    let _e67 = local;
    return _e67;
}

fn glt_mirrored(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e11 = v_1;
    return (vec2(1f) - abs((vec2(1f) - abs(_e11))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var n_2: f32 = 4f;
    var frame: vec2<f32>;
    var p_6: vec2<f32>;
    var aa: f32 = 0.0075f;
    var rr_2: f32;
    var r0_2: f32;
    var s: f32 = 1f;
    var rnd: f32 = 0f;
    var hgt: f32 = 0f;
    var fade: f32 = 0f;
    var c_1: vec2<f32> = vec2(0f);
    var ripple: vec2<f32> = vec2(0f);
    var glint: f32 = 0f;
    var i: i32 = 0i;
    var k_4: f32;
    var t0_: f32;
    var t1_: f32;
    var t: f32;
    var last: bool;
    var s0_: f32;
    var s1_: f32;
    var c0_: vec2<f32>;
    var c1_: vec2<f32>;
    var local_1: f32;
    var drain: f32;
    var v_2: f32;
    var dip: f32;
    var melt: f32;
    var h_2: f32;
    var local_2: f32;
    var age: f32;
    var d: f32;
    var amp: f32;
    var env: f32;
    var hb: vec2<f32>;
    var cr: f32;
    var lp: vec2<f32>;
    var sd: f32;
    var inside: f32;
    var pool: vec4<f32>;
    var sp: vec2<f32>;
    var ssd: f32;
    var soft: f32;
    var col: vec4<f32>;
    var rim: f32;
    var h_3: f32;
    var edge: f32;
    var lit: f32;
    var hp: vec2<f32>;

    uv_1 = uv;
    let _e15 = glt_ratio;
    frame = (vec2<f32>(_e15, 1f) * 0.5f);
    let _e21 = uv_1;
    let _e25 = glt_ratio;
    p_6 = ((_e21 - vec2(0.5f)) * vec2<f32>(_e25, 1f));
    let _e34 = glt_ratio;
    rr_2 = min(_e34, 1f);
    let _e39 = rr_2;
    r0_2 = (0.45f * _e39);
    loop {
        let _e60 = i;
        if !((_e60 < 5i)) {
            break;
        }
        {
            let _e67 = i;
            k_4 = f32(_e67);
            let _e70 = k_4;
            let _e71 = n_2;
            if (_e70 >= _e71) {
                break;
            }
            let _e73 = k_4;
            let _e74 = n_2;
            let _e75 = glt_stageEnd(_e73, _e74);
            t0_ = _e75;
            let _e77 = k_4;
            let _e80 = n_2;
            let _e81 = glt_stageEnd((_e77 + 1f), _e80);
            t1_ = _e81;
            let _e83 = glt_progress;
            let _e84 = t0_;
            let _e86 = t1_;
            let _e87 = t0_;
            t = clamp(((_e83 - _e84) / (_e86 - _e87)), 0f, 1f);
            let _e94 = k_4;
            let _e97 = n_2;
            last = ((_e94 + 1f) >= _e97);
            let _e100 = k_4;
            s0_ = pow(glt_SHRINK, _e100);
            let _e103 = s0_;
            s1_ = (_e103 * glt_SHRINK);
            let _e106 = k_4;
            let _e107 = rr_2;
            let _e108 = r0_2;
            let _e109 = glt_spot(_e106, _e107, _e108);
            c0_ = _e109;
            let _e111 = k_4;
            let _e114 = rr_2;
            let _e115 = r0_2;
            let _e116 = glt_spot((_e111 + 1f), _e114, _e115);
            c1_ = _e116;
            let _e118 = i;
            if (_e118 == 0i) {
                local_1 = 0.36f;
            } else {
                local_1 = 0.15f;
            }
            let _e124 = local_1;
            let _e126 = t;
            drain = smoothstep(_e124, 0.58f, _e126);
            let _e131 = t;
            v_2 = smoothstep(0.55f, 1f, _e131);
            let _e134 = glt_progress;
            let _e135 = t0_;
            if (_e134 >= _e135) {
                {
                    let _e139 = t;
                    dip = (1f - (0.3f * sin((glt_PI * clamp(((_e139 - 0.35f) / 0.25f), 0f, 1f)))));
                    let _e152 = last;
                    if _e152 {
                        {
                            let _e155 = t;
                            melt = smoothstep(0.3f, 0.9f, _e155);
                            let _e158 = s0_;
                            let _e161 = melt;
                            let _e165 = dip;
                            let _e167 = melt;
                            s = ((_e158 * (1f + (0.35f * _e161))) * mix(_e165, 1f, _e167));
                            let _e170 = melt;
                            fade = _e170;
                            hgt = 0f;
                            let _e172 = c0_;
                            c_1 = _e172;
                        }
                    } else {
                        {
                            let _e173 = v_2;
                            h_2 = sin((glt_PI * _e173));
                            let _e177 = s0_;
                            let _e178 = s1_;
                            let _e179 = drain;
                            let _e180 = drain;
                            let _e183 = dip;
                            let _e187 = h_2;
                            s = ((mix(_e177, _e178, (_e179 * _e180)) * _e183) * (1f + (0.3f * _e187)));
                            let _e191 = h_2;
                            let _e192 = s1_;
                            hgt = ((_e191 * _e192) * 2f);
                            let _e196 = c0_;
                            let _e197 = c1_;
                            let _e198 = v_2;
                            c_1 = mix(_e196, _e197, vec2(_e198));
                        }
                    }
                    let _e201 = i;
                    if (_e201 == 0i) {
                        let _e206 = t;
                        rnd = smoothstep(0f, 0.4f, _e206);
                    }
                }
            }
            let _e208 = glt_progress;
            let _e209 = t0_;
            let _e210 = t1_;
            let _e211 = last;
            if _e211 {
                local_2 = 0.6f;
            } else {
                local_2 = 0.5f;
            }
            let _e215 = local_2;
            age = (_e208 - mix(_e209, _e210, _e215));
            let _e219 = p_6;
            let _e220 = c0_;
            let _e223 = s0_;
            let _e224 = r0_2;
            let _e228 = age;
            d = (length((_e219 - _e220)) - (((_e223 * _e224) * 0.9f) + (_e228 * 0.9f)));
            let _e235 = s0_;
            let _e240 = age;
            let _e243 = age;
            let _e252 = glt_progress;
            amp = ((((0.03f * sqrt(_e235)) * smoothstep(0f, 0.03f, _e240)) * exp((-(_e243) * 4f))) * min(1f, (8f * (1f - _e252))));
            let _e258 = d;
            let _e260 = d;
            env = exp(((-(_e258) * _e260) / 0.003f));
            let _e266 = ripple;
            let _e267 = p_6;
            let _e268 = c0_;
            let _e274 = amp;
            let _e276 = env;
            let _e278 = d;
            ripple = (_e266 + (((normalize(((_e267 - _e268) + vec2(0.00001f))) * _e274) * _e276) * sin((_e278 * 60f))));
            let _e284 = glint;
            let _e285 = amp;
            let _e288 = env;
            let _e290 = d;
            glint = (_e284 + (((_e285 * 12f) * _e288) * cos((_e290 * 60f))));
        }
        continuing {
            let _e64 = i;
            i = (_e64 + 1i);
        }
    }
    let _e296 = s;
    let _e297 = frame;
    let _e299 = aa;
    let _e303 = r0_2;
    let _e305 = rnd;
    let _e310 = aa;
    hb = ((_e296 * mix((_e297 + vec2((3f * _e299))), vec2(_e303), vec2(_e305))) - vec2((2f * _e310)));
    let _e315 = rnd;
    let _e316 = hb;
    let _e318 = hb;
    cr = (_e315 * min(_e316.x, _e318.y));
    let _e323 = p_6;
    let _e324 = c_1;
    lp = (_e323 - _e324);
    let _e327 = lp;
    let _e328 = hb;
    let _e329 = cr;
    let _e330 = glt_sdBox(_e327, _e328, _e329);
    sd = _e330;
    let _e332 = aa;
    let _e333 = aa;
    let _e335 = sd;
    let _e338 = fade;
    inside = (smoothstep(_e332, -(_e333), _e335) * (1f - _e338));
    let _e342 = uv_1;
    let _e343 = ripple;
    let _e345 = glt_ratio;
    let _e350 = glt_mirrored((_e342 + ((_e343 * glt_gloss) / vec2<f32>(_e345, 1f))));
    let _e351 = glt_getToColor(_e350);
    pool = _e351;
    let _e353 = pool;
    let _e355 = pool;
    let _e358 = glint;
    let _e361 = (_e355.xyz * (1f + (_e358 * glt_gloss)));
    pool.x = _e361.x;
    pool.y = _e361.y;
    pool.z = _e361.z;
    let _e368 = lp;
    let _e373 = hgt;
    let _e375 = s;
    let _e377 = rnd;
    sp = (_e368 - (vec2<f32>(0.12f, -0.16f) * (_e373 + ((0.08f * _e375) * _e377))));
    let _e383 = sp;
    let _e384 = hb;
    let _e385 = cr;
    let _e386 = glt_sdBox(_e383, _e384, _e385);
    ssd = _e386;
    let _e390 = hgt;
    soft = (0.02f + (0.06f * _e390));
    let _e394 = pool;
    let _e396 = pool;
    let _e402 = rnd;
    let _e405 = fade;
    let _e408 = soft;
    let _e409 = soft;
    let _e411 = ssd;
    let _e416 = hgt;
    let _e421 = (_e396.xyz * (1f - ((((0.35999998f * _e402) * (1f - _e405)) * smoothstep(_e408, -(_e409), _e411)) / (1f + (3f * _e416)))));
    pool.x = _e421.x;
    pool.y = _e421.y;
    pool.z = _e421.z;
    let _e428 = lp;
    let _e429 = s;
    let _e434 = glt_ratio;
    let _e446 = glt_getFromColor(clamp((((_e428 / vec2(max(_e429, 0.001f))) / vec2<f32>(_e434, 1f)) + vec2(0.5f)), vec2(0f), vec2(1f)));
    col = _e446;
    let _e449 = s;
    rim = (0.07f * max(_e449, 0.15f));
    let _e454 = sd;
    let _e456 = rim;
    h_3 = clamp((-(_e454) / _e456), 0f, 1f);
    let _e465 = h_3;
    let _e468 = h_3;
    let _e474 = rnd;
    edge = ((1f - sqrt((1f - ((1f - _e465) * (1f - _e468))))) * _e474);
    let _e477 = lp;
    lit = dot(normalize((_e477 + vec2(0.00001f))), vec2<f32>(-0.6f, 0.8f));
    let _e492 = col;
    let _e494 = col;
    let _e500 = edge;
    let _e504 = lit;
    let _e509 = (_e494.xyz * (1f - ((0.35999998f * _e500) * (0.6f - (0.4f * _e504)))));
    col.x = _e509.x;
    col.y = _e509.y;
    col.z = _e509.z;
    let _e516 = col;
    let _e518 = col;
    let _e520 = edge;
    let _e524 = lit;
    let _e530 = (_e518.xyz + vec3((((glt_gloss * _e520) * smoothstep(0.4f, 1f, _e524)) * 0.6f)));
    col.x = _e530.x;
    col.y = _e530.y;
    col.z = _e530.z;
    let _e537 = lp;
    let _e538 = hb;
    let _e545 = hb;
    let _e547 = hb;
    hp = ((_e537 - (_e538 * vec2<f32>(-0.45f, 0.45f))) / vec2(max(min(_e545.x, _e547.y), 0.001f)));
    let _e555 = col;
    let _e557 = col;
    let _e559 = rnd;
    let _e566 = hp;
    let _e574 = (_e557.xyz + vec3((((glt_gloss * _e559) * 0.5f) * (1f - smoothstep(0f, 0.35f, (length(_e566) * 2.5f))))));
    col.x = _e574.x;
    col.y = _e574.y;
    col.z = _e574.z;
    let _e581 = pool;
    let _e582 = col;
    let _e583 = inside;
    return mix(_e581, _e582, vec4(_e583));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
