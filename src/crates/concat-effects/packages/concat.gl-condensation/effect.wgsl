// SPDX-License-Identifier: MIT
// Condensation from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_droplets: f32 = 8f;

const glt_milk: f32 = 0.7f;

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

    p_9 = p_8;
    let _e8 = p_9;
    let _e9 = glt_noise(_e8);
    let _e12 = p_9;
    let _e18 = glt_noise(((_e12 * 2.1f) + vec2(3.7f)));
    let _e22 = p_9;
    let _e28 = glt_noise(((_e22 * 4.3f) - vec2(1.9f)));
    return (((0.5f * _e9) + (0.3f * _e18)) + (0.2f * _e28));
}

fn glt_scene(uv: vec2<f32>, m: f32) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var m_1: f32;
    var a: vec4<f32>;
    var b: vec4<f32>;

    uv_1 = uv;
    m_1 = m;
    let _e9 = uv_1;
    let _e11 = vec2(2f);
    uv_1 = (_e9 - (floor((_e9 / _e11)) * _e11));
    let _e16 = uv_1;
    let _e18 = uv_1;
    uv_1 = min(_e16, (vec2(2f) - _e18));
    let _e22 = uv_1;
    let _e23 = glt_getFromColor(_e22);
    a = _e23;
    let _e25 = uv_1;
    let _e26 = glt_getToColor(_e25);
    b = _e26;
    let _e28 = a;
    let _e30 = a;
    let _e32 = (_e28.xyz * _e30.w);
    let _e33 = a;
    let _e39 = b;
    let _e41 = b;
    let _e43 = (_e39.xyz * _e41.w);
    let _e44 = b;
    let _e50 = m_1;
    return mix(vec4<f32>(_e32.x, _e32.y, _e32.z, _e33.w), vec4<f32>(_e43.x, _e43.y, _e43.z, _e44.w), vec4(_e50));
}

fn glt_front() -> f32 {
    var e: f32;

    let _e5 = glt_progress;
    e = clamp((_e5 / 0.3f), 0f, 1f);
    let _e17 = e;
    let _e20 = e;
    return mix(-0.4f, 1.6f, (1f - ((1f - _e17) * (1f - _e20))));
}

fn glt_reach(q: vec2<f32>, jitter: f32) -> f32 {
    var q_1: vec2<f32>;
    var jitter_1: f32;

    q_1 = q;
    jitter_1 = jitter;
    let _e9 = q_1;
    let _e21 = glt_ratio;
    let _e28 = jitter_1;
    return ((length(((_e9 - vec2<f32>(0.06f, -0.04f)) * vec2<f32>(0.85f, 1f))) / (0.5f * length(vec2<f32>(_e21, 1f)))) + (0.35f * (_e28 - 0.5f)));
}

fn glt_beadSize(rr: f32, lag: f32) -> f32 {
    var rr_1: f32;
    var lag_1: f32;
    var end: f32;

    rr_1 = rr;
    lag_1 = lag;
    let _e12 = rr_1;
    end = (0.8f + (0.2f * clamp((1f - _e12), 0f, 1f)));
    let _e22 = glt_front();
    let _e23 = lag_1;
    let _e25 = rr_1;
    let _e28 = end;
    let _e29 = glt_progress;
    return (smoothstep(0f, 0.3f, ((_e22 - _e23) - _e25)) * sqrt(clamp(((_e28 - _e29) / 0.3f), 0f, 1f)));
}

fn glt_bead(g: vec2<f32>, ctr: vec2<f32>, r: f32, cell: f32) -> vec4<f32> {
    var g_1: vec2<f32>;
    var ctr_1: vec2<f32>;
    var r_1: f32;
    var cell_1: f32;
    var rs: f32;
    var d: vec2<f32>;
    var w: f32;
    var sw: f32;
    var slope: vec2<f32>;
    var local: f32;

    g_1 = g;
    ctr_1 = ctr;
    r_1 = r;
    cell_1 = cell;
    let _e13 = r_1;
    rs = max(_e13, 0.001f);
    let _e17 = g_1;
    let _e18 = ctr_1;
    d = ((_e17 - _e18) * vec2<f32>(1f, 1.08f));
    let _e26 = d;
    let _e27 = d;
    let _e29 = rs;
    let _e30 = rs;
    w = max((1f - (dot(_e26, _e27) / (_e29 * _e30))), 0f);
    let _e37 = w;
    sw = sqrt(_e37);
    let _e40 = d;
    let _e42 = sw;
    let _e44 = rs;
    let _e45 = w;
    let _e51 = r_1;
    slope = (((-(_e40) * _e42) / vec2((_e44 * (_e45 + 0.01f)))) * min((_e51 * 1000f), 1f));
    let _e58 = w;
    if (_e58 > 0f) {
        let _e61 = r_1;
        let _e62 = sw;
        local = (_e61 * _e62);
    } else {
        local = -1f;
    }
    let _e67 = local;
    let _e68 = slope;
    let _e69 = slope;
    let _e71 = cell_1;
    return vec4<f32>(_e67, _e68.x, _e68.y, (length(_e69) / _e71));
}

fn glt_merge(a_1: vec4<f32>, b_1: vec4<f32>) -> vec4<f32> {
    var a_2: vec4<f32>;
    var b_2: vec4<f32>;
    var k: f32 = 0.03f;
    var h: f32;
    var c: vec4<f32>;

    a_2 = a_1;
    b_2 = b_1;
    let _e13 = b_2;
    let _e15 = a_2;
    let _e19 = k;
    h = clamp((0.5f + ((0.5f * (_e13.x - _e15.x)) / _e19)), 0f, 1f);
    let _e26 = a_2;
    let _e27 = b_2;
    let _e28 = h;
    c = mix(_e26, _e27, vec4(_e28));
    let _e33 = c;
    let _e35 = k;
    let _e36 = h;
    let _e39 = h;
    c.x = (_e33.x + ((_e35 * _e36) * (1f - _e39)));
    let _e43 = c;
    return _e43;
}

fn glt_beads(acc: vec4<f32>, q_2: vec2<f32>, cell_2: f32, fill: f32, lag_2: f32, grow: f32, salt: f32) -> vec4<f32> {
    var acc_1: vec4<f32>;
    var q_3: vec2<f32>;
    var cell_3: f32;
    var fill_1: f32;
    var lag_3: f32;
    var grow_1: f32;
    var salt_1: f32;
    var g_2: vec2<f32>;
    var base: vec2<f32>;
    var j: i32 = -1i;
    var i_1: i32;
    var c_1: vec2<f32>;
    var h_1: f32;
    var ctr_2: vec2<f32>;
    var size: f32;
    var r_2: f32;

    acc_1 = acc;
    q_3 = q_2;
    cell_3 = cell_2;
    fill_1 = fill;
    lag_3 = lag_2;
    grow_1 = grow;
    salt_1 = salt;
    let _e19 = q_3;
    let _e20 = cell_3;
    g_2 = (_e19 / vec2(_e20));
    let _e24 = g_2;
    base = floor(_e24);
    loop {
        let _e30 = j;
        if !((_e30 <= 1i)) {
            break;
        }
        i_1 = -1i;
        loop {
            let _e40 = i_1;
            if !((_e40 <= 1i)) {
                break;
            }
            {
                let _e47 = base;
                let _e48 = i_1;
                let _e50 = j;
                let _e54 = salt_1;
                c_1 = ((_e47 + vec2<f32>(f32(_e48), f32(_e50))) + vec2(_e54));
                let _e58 = c_1;
                let _e59 = glt_hash(_e58);
                h_1 = _e59;
                let _e61 = c_1;
                let _e62 = salt_1;
                let _e69 = c_1;
                let _e73 = glt_hash((_e69 + vec2(17f)));
                let _e74 = c_1;
                let _e78 = glt_hash((_e74 + vec2(31f)));
                ctr_2 = (((_e61 - vec2(_e62)) + vec2(0.2f)) + (0.6f * vec2<f32>(_e73, _e78)));
                let _e83 = ctr_2;
                let _e84 = cell_3;
                let _e86 = c_1;
                let _e90 = glt_hash((_e86 + vec2(71f)));
                let _e91 = glt_reach((_e83 * _e84), _e90);
                let _e92 = lag_3;
                let _e93 = glt_beadSize(_e91, _e92);
                let _e94 = grow_1;
                size = (_e93 * _e94);
                let _e99 = h_1;
                let _e101 = h_1;
                let _e104 = size;
                let _e107 = fill_1;
                let _e109 = c_1;
                let _e113 = glt_hash((_e109 + vec2(53f)));
                r_2 = (((0.16f + ((0.34f * _e99) * _e101)) * _e104) * step((1f - _e107), _e113));
                let _e117 = acc_1;
                let _e118 = g_2;
                let _e119 = ctr_2;
                let _e120 = r_2;
                let _e121 = cell_3;
                let _e122 = glt_bead(_e118, _e119, _e120, _e121);
                let _e123 = glt_merge(_e117, _e122);
                acc_1 = _e123;
            }
            continuing {
                let _e44 = i_1;
                i_1 = (_e44 + 1i);
            }
        }
        continuing {
            let _e34 = j;
            j = (_e34 + 1i);
        }
    }
    let _e124 = acc_1;
    return _e124;
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var p_10: f32;
    var q_4: vec2<f32>;
    var n: f32;
    var rr_2: f32;
    var fr: f32;
    var back: f32;
    var fog: f32;
    var m_2: f32;
    var cell_4: f32 = 0.125f;
    var grow_2: f32;
    var water: vec4<f32>;
    var cw: f32;
    var col: f32;
    var hk: f32;
    var t0_: f32;
    var slide: f32;
    var y0_: f32;
    var yr: f32;
    var xr: f32;
    var xh: f32;
    var rRun: f32;
    var trail: f32;
    var dens: f32;
    var rad: f32;
    var c_2: vec4<f32> = vec4(0f);
    var k_1: i32 = 0i;
    var fk: f32;
    var a_3: f32;
    var local_1: vec3<f32>;
    var rgb: vec3<f32>;
    var haze: vec3<f32>;
    var T: f32 = 0.03f;
    var aa: f32;
    var inside: f32;
    var slope_1: vec2<f32>;
    var nrm: vec3<f32>;
    var lc: vec4<f32>;
    var local_2: vec3<f32>;
    var drop: vec3<f32>;
    var steep: f32;
    var L: vec3<f32> = vec3<f32>(-0.4504281f, 0.60057086f, 0.6606279f);
    var spec: f32;
    var caustic: f32;
    var aOut: f32;

    uv_3 = uv_2;
    let _e7 = glt_progress;
    p_10 = _e7;
    let _e9 = uv_3;
    let _e13 = glt_ratio;
    q_4 = ((_e9 - vec2(0.5f)) * vec2<f32>(_e13, 1f));
    let _e18 = q_4;
    let _e24 = glt_fbm(((_e18 * 3f) + vec2(2f)));
    n = _e24;
    let _e26 = q_4;
    let _e38 = glt_ratio;
    let _e45 = n;
    rr_2 = ((length(((_e26 - vec2<f32>(0.06f, -0.04f)) * vec2<f32>(0.85f, 1f))) / (0.5f * length(vec2<f32>(_e38, 1f)))) + (0.35f * (_e45 - 0.5f)));
    let _e51 = glt_front();
    fr = _e51;
    let _e55 = p_10;
    back = (1.6f - (2.7f * clamp(((_e55 - 0.42f) / 0.58f), 0f, 1f)));
    let _e68 = fr;
    let _e69 = rr_2;
    let _e74 = back;
    let _e75 = rr_2;
    fog = (smoothstep(0f, 0.3f, (_e68 - _e69)) * smoothstep(0f, 0.3f, (_e74 - _e75)));
    let _e82 = p_10;
    m_2 = smoothstep(0.34f, 0.5f, _e82);
    let _e91 = p_10;
    grow_2 = smoothstep(0.08f, 0.45f, _e91);
    let _e100 = q_4;
    let _e101 = cell_4;
    let _e104 = grow_2;
    let _e106 = glt_beads(vec4<f32>(-1f, 0f, 0f, 0f), _e100, _e101, 0.6f, 0.2f, _e104, 0f);
    water = _e106;
    let _e108 = water;
    let _e109 = q_4;
    let _e110 = cell_4;
    let _e117 = glt_beads(_e108, _e109, (_e110 * 0.4f), 0.5f, 0.05f, 1f, 71f);
    water = _e117;
    let _e119 = cell_4;
    cw = (2.3f * _e119);
    let _e122 = q_4;
    let _e124 = cw;
    col = floor((_e122.x / _e124));
    let _e128 = col;
    let _e131 = glt_hash(vec2<f32>(_e128, 7f));
    hk = _e131;
    let _e135 = col;
    let _e138 = glt_hash(vec2<f32>(_e135, 13f));
    t0_ = (0.24f + (0.16f * _e138));
    let _e142 = t0_;
    let _e143 = t0_;
    let _e146 = p_10;
    slide = smoothstep(_e142, (_e143 + 0.55f), _e146);
    let _e151 = col;
    let _e154 = glt_hash(vec2<f32>(_e151, 29f));
    y0_ = (0.45f - (0.6f * _e154));
    let _e158 = y0_;
    let _e160 = slide;
    yr = (_e158 - (1.4f * _e160));
    let _e164 = col;
    let _e167 = cw;
    let _e170 = cell_4;
    let _e172 = q_4;
    let _e176 = hk;
    xr = (((_e164 + 0.5f) * _e167) + ((0.25f * _e170) * sin(((_e172.y * 9f) + (_e176 * 6f)))));
    let _e184 = col;
    let _e187 = cw;
    let _e190 = cell_4;
    let _e192 = yr;
    let _e195 = hk;
    xh = (((_e184 + 0.5f) * _e187) + ((0.25f * _e190) * sin(((_e192 * 9f) + (_e195 * 6f)))));
    let _e204 = grow_2;
    let _e206 = xh;
    let _e207 = yr;
    let _e209 = hk;
    let _e210 = glt_reach(vec2<f32>(_e206, _e207), _e209);
    let _e212 = glt_beadSize(_e210, 0.2f);
    let _e215 = hk;
    rRun = (((0.36f * _e204) * _e212) * step(0.35f, _e215));
    let _e222 = q_4;
    let _e224 = xr;
    let _e227 = cell_4;
    let _e231 = yr;
    let _e232 = q_4;
    let _e237 = y0_;
    let _e240 = y0_;
    let _e243 = q_4;
    let _e250 = rRun;
    trail = ((((1f - smoothstep(0.15f, 0.3f, (abs((_e222.x - _e224)) / _e227))) * step(_e231, _e232.y)) * (1f - smoothstep((_e237 - 0.02f), (_e240 + 0.02f), _e243.y))) * smoothstep(0f, 0.1f, _e250));
    let _e254 = water;
    let _e261 = trail;
    let _e264 = q_4;
    let _e265 = cell_4;
    let _e268 = xh;
    let _e269 = yr;
    let _e271 = cell_4;
    let _e274 = rRun;
    let _e275 = cell_4;
    let _e276 = glt_bead((_e264 / vec2(_e265)), (vec2<f32>(_e268, _e269) / vec2(_e271)), _e274, _e275);
    let _e277 = glt_merge(mix(_e254, vec4<f32>(-1f, 0f, 0f, 0f), vec4(_e261)), _e276);
    water = _e277;
    let _e278 = fog;
    let _e281 = q_4;
    let _e287 = glt_fbm(((_e281 * 2.2f) + vec2(9f)));
    let _e293 = q_4;
    let _e299 = glt_fbm(((_e293 * 8f) - vec2(4f)));
    let _e304 = trail;
    dens = (((_e278 * (0.6f + (0.9f * _e287))) * (0.8f + (0.4f * _e299))) * (1f - _e304));
    let _e308 = dens;
    let _e313 = water;
    dens = (_e308 * (1f - (0.5f * smoothstep(0f, 0.05f, _e313.x))));
    let _e319 = dens;
    dens = clamp(_e319, 0f, 1f);
    let _e324 = dens;
    rad = (0.035f * _e324);
    loop {
        let _e332 = k_1;
        if !((_e332 < 12i)) {
            break;
        }
        {
            let _e339 = k_1;
            fk = f32(_e339);
            let _e342 = fk;
            a_3 = (_e342 * 2.39996f);
            let _e346 = c_2;
            let _e347 = uv_3;
            let _e348 = rad;
            let _e349 = fk;
            let _e356 = a_3;
            let _e358 = glt_ratio;
            let _e360 = a_3;
            let _e365 = m_2;
            let _e366 = glt_scene((_e347 + ((_e348 * sqrt(((_e349 + 0.5f) / 12f))) * vec2<f32>((cos(_e356) / _e358), sin(_e360)))), _e365);
            c_2 = (_e346 + _e366);
        }
        continuing {
            let _e336 = k_1;
            k_1 = (_e336 + 1i);
        }
    }
    let _e368 = c_2;
    c_2 = (_e368 / vec4(12f));
    let _e372 = c_2;
    if (_e372.w > 0f) {
        let _e376 = c_2;
        let _e378 = c_2;
        local_1 = (_e376.xyz / vec3(_e378.w));
    } else {
        local_1 = vec3(0f);
    }
    let _e385 = local_1;
    rgb = _e385;
    let _e387 = rgb;
    haze = (mix(vec3(dot(_e387, vec3<f32>(0.299f, 0.587f, 0.114f))), vec3(1f), vec3(0.65f)) * vec3<f32>(0.95f, 0.97f, 1f));
    let _e405 = rgb;
    let _e406 = haze;
    let _e407 = dens;
    rgb = mix(_e405, _e406, vec3(clamp((glt_milk * _e407), 0f, 1f)));
    let _e416 = water;
    let _e422 = T;
    aa = clamp((_e416.w * 0.0015f), 0.0001f, (0.4f * _e422));
    let _e426 = aa;
    let _e428 = aa;
    let _e429 = water;
    let _e431 = T;
    inside = smoothstep(-(_e426), _e428, (_e429.x - _e431));
    let _e435 = water;
    slope_1 = (_e435.yz * 1.3f);
    let _e440 = slope_1;
    let _e441 = -(_e440);
    nrm = normalize(vec3<f32>(_e441.x, _e441.y, 1f));
    let _e448 = uv_3;
    let _e449 = nrm;
    let _e452 = glt_ratio;
    let _e458 = m_2;
    let _e459 = glt_scene((_e448 - (_e449.xy * vec2<f32>((0.35f / _e452), 0.35f))), _e458);
    lc = _e459;
    let _e461 = lc;
    if (_e461.w > 0f) {
        let _e465 = lc;
        let _e467 = lc;
        local_2 = (_e465.xyz / vec3(_e467.w));
    } else {
        local_2 = vec3(0f);
    }
    let _e474 = local_2;
    drop = _e474;
    let _e477 = nrm;
    steep = (1f - _e477.z);
    let _e492 = nrm;
    let _e493 = L;
    spec = pow(max(dot(_e492, normalize((_e493 + vec3<f32>(0f, 0f, 1f)))), 0f), 80f);
    let _e508 = steep;
    let _e510 = slope_1;
    let _e511 = L;
    let _e518 = slope_1;
    caustic = ((smoothstep(0.1f, 0.4f, _e508) * max(dot(_e510, -(_e511.xy)), 0f)) / max(length(_e518), 0.001f));
    let _e524 = drop;
    let _e529 = steep;
    let _e535 = caustic;
    let _e540 = steep;
    drop = ((_e524 * (1f - (0.8f * smoothstep(0.45f, 0.8f, _e529)))) + vec3(((0.3f * _e535) * (1f - smoothstep(0.5f, 0.75f, _e540)))));
    let _e546 = drop;
    let _e548 = spec;
    let _e553 = steep;
    drop = (_e546 + vec3(((0.9f * _e548) + (0.12f * smoothstep(0.75f, 0.9f, _e553)))));
    let _e559 = rgb;
    let _e563 = T;
    let _e565 = T;
    let _e566 = water;
    let _e571 = inside;
    rgb = (_e559 * (1f - ((0.25f * smoothstep((0.5f * _e563), _e565, _e566.x)) * (1f - _e571))));
    let _e576 = c_2;
    let _e578 = lc;
    let _e580 = inside;
    aOut = mix(_e576.w, _e578.w, _e580);
    let _e583 = rgb;
    let _e584 = drop;
    let _e585 = inside;
    let _e587 = mix(_e583, _e584, vec3(_e585));
    let _e588 = aOut;
    return vec4<f32>(_e587.x, _e587.y, _e587.z, _e588);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
