// SPDX-License-Identifier: MIT
// PaintDissolve from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_brushSize: f32 = 0.3f;

const glt_angle: f32 = 25f;

const glt_crossing: f32 = 0.5f;

const glt_impasto: f32 = 0.6f;

const glt_PI: f32 = 3.1415927f;

const glt_ROW: f32 = 0.4f;

const glt_MIN_SIZE: f32 = 0.042f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_pdHash(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e11 = p_5;
    p3_ = fract((vec3<f32>(_e11.xyx) * 0.1031f));
    let _e18 = p3_;
    let _e19 = p3_;
    let _e20 = p3_;
    p3_ = (_e18 + vec3(dot(_e19, (_e20.yzx + vec3(33.33f)))));
    let _e28 = p3_;
    let _e30 = p3_;
    let _e33 = p3_;
    return fract(((_e28.x + _e30.y) * _e33.z));
}

fn glt_pdHash4_(p_6: vec2<f32>) -> vec4<f32> {
    var p_7: vec2<f32>;
    var p4_: vec4<f32>;

    p_7 = p_6;
    let _e11 = p_7;
    p4_ = fract((vec4<f32>(_e11.xyxy) * vec4<f32>(0.1031f, 0.103f, 0.0973f, 0.1099f)));
    let _e22 = p4_;
    let _e23 = p4_;
    let _e24 = p4_;
    p4_ = (_e22 + vec4(dot(_e23, (_e24.wzxy + vec4(33.33f)))));
    let _e32 = p4_;
    let _e34 = p4_;
    let _e37 = p4_;
    return fract(((_e32.xxyz + _e34.yzzw) * _e37.zywx));
}

fn glt_pdNoise(p_8: vec2<f32>) -> f32 {
    var p_9: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_9 = p_8;
    let _e11 = p_9;
    i = floor(_e11);
    let _e14 = p_9;
    f = fract(_e14);
    let _e17 = f;
    let _e18 = f;
    let _e22 = f;
    f = ((_e17 * _e18) * (vec2(3f) - (2f * _e22)));
    let _e27 = i;
    let _e28 = glt_pdHash(_e27);
    let _e29 = i;
    let _e34 = glt_pdHash((_e29 + vec2<f32>(1f, 0f)));
    let _e35 = f;
    let _e38 = i;
    let _e43 = glt_pdHash((_e38 + vec2<f32>(0f, 1f)));
    let _e44 = i;
    let _e49 = glt_pdHash((_e44 + vec2<f32>(1f, 1f)));
    let _e50 = f;
    let _e53 = f;
    return mix(mix(_e28, _e34, _e35.x), mix(_e43, _e49, _e50.x), _e53.y);
}

fn glt_pdFold(p_10: vec2<f32>) -> vec2<f32> {
    var p_11: vec2<f32>;

    p_11 = p_10;
    let _e13 = p_11;
    let _e15 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e13 - (floor((_e13 / _e15)) * _e15)))));
}

fn glt_pdCenter(cell: vec2<f32>, shift: f32, h: vec4<f32>) -> vec2<f32> {
    var cell_1: vec2<f32>;
    var shift_1: f32;
    var h_1: vec4<f32>;

    cell_1 = cell;
    shift_1 = shift;
    h_1 = h;
    let _e16 = cell_1;
    let _e20 = shift_1;
    let _e22 = h_1;
    let _e29 = cell_1;
    let _e33 = h_1;
    return vec2<f32>((((_e16.x + 0.5f) + _e20) + ((_e22.x - 0.5f) * 0.16f)), ((_e29.y + 0.5f) + ((_e33.y - 0.5f) * 0.1f)));
}

fn glt_pdToUv(p_12: vec2<f32>, off: vec2<f32>, size: f32, dir: vec2<f32>) -> vec2<f32> {
    var p_13: vec2<f32>;
    var off_1: vec2<f32>;
    var size_1: f32;
    var dir_1: vec2<f32>;
    var l: vec2<f32>;
    var q: vec2<f32>;

    p_13 = p_12;
    off_1 = off;
    size_1 = size;
    dir_1 = dir;
    let _e18 = p_13;
    let _e19 = off_1;
    let _e21 = size_1;
    let _e22 = size_1;
    l = ((_e18 - _e19) * vec2<f32>(_e21, (_e22 * glt_ROW)));
    let _e27 = dir_1;
    let _e28 = l;
    let _e31 = dir_1;
    let _e34 = dir_1;
    let _e37 = l;
    q = ((_e27 * _e28.x) + (vec2<f32>(-(_e31.y), _e34.x) * _e37.y));
    let _e42 = q;
    let _e43 = glt_ratio;
    return ((_e42 / vec2<f32>(_e43, 1f)) + vec2(0.5f));
}

fn glt_pdStroke(p_14: vec2<f32>, c: vec2<f32>, cell_2: vec2<f32>, h_2: vec4<f32>, size_2: f32, k: f32, off_2: vec2<f32>, t0_: f32, spread: f32, dur: f32, dry: f32, dir_2: vec2<f32>) -> vec4<f32> {
    var p_15: vec2<f32>;
    var c_1: vec2<f32>;
    var cell_3: vec2<f32>;
    var h_3: vec4<f32>;
    var size_3: f32;
    var k_1: f32;
    var off_3: vec2<f32>;
    var t0_1: f32;
    var spread_1: f32;
    var dur_1: f32;
    var dry_1: f32;
    var dir_3: vec2<f32>;
    var d: vec2<f32>;
    var tilt: f32;
    var a: f32;
    var b: f32;
    var L: f32;
    var W: f32;
    var aa: f32;
    var bw: f32;
    var u: f32;
    var world: vec2<f32>;
    var order: f32;
    var start: f32;
    var s: f32;
    var seed: f32;
    var hairs: f32;
    var br: f32;
    var width: f32;
    var side: f32;
    var tail: f32;
    var head: f32;
    var lay: f32;
    var lift: f32;
    var fb: f32;
    var dryness: f32;
    var cover: f32;
    var ridge: f32;
    var facing: f32;

    p_15 = p_14;
    c_1 = c;
    cell_3 = cell_2;
    h_3 = h_2;
    size_3 = size_2;
    k_1 = k;
    off_3 = off_2;
    t0_1 = t0_;
    spread_1 = spread;
    dur_1 = dur;
    dry_1 = dry;
    dir_3 = dir_2;
    let _e34 = p_15;
    let _e35 = c_1;
    d = ((_e34 - _e35) * vec2<f32>(1f, 0.4f));
    let _e42 = h_3;
    tilt = ((_e42.z - 0.5f) * 0.12f);
    let _e49 = d;
    let _e51 = tilt;
    let _e52 = d;
    a = (_e49.x + (_e51 * _e52.y));
    let _e57 = d;
    let _e59 = tilt;
    let _e60 = d;
    let _e64 = h_3;
    let _e70 = a;
    let _e72 = a;
    b = ((_e57.y - (_e59 * _e60.x)) - ((((_e64.w - 0.5f) * 0.12f) * _e70) * _e72));
    let _e78 = h_3;
    L = (0.66f + (0.1f * _e78.w));
    let _e85 = h_3;
    W = (0.17f + (0.03f * _e85.z));
    let _e91 = size_3;
    aa = (0.0025f / _e91);
    let _e94 = b;
    let _e95 = W;
    bw = (_e94 / _e95);
    let _e98 = a;
    let _e99 = L;
    u = clamp((_e98 / _e99), -1f, 1f);
    let _e106 = bw;
    let _e110 = u;
    let _e112 = u;
    let _e115 = aa;
    let _e116 = W;
    let _e120 = a;
    let _e121 = L;
    let _e124 = aa;
    let _e128 = a;
    let _e130 = bw;
    let _e132 = bw;
    let _e134 = L;
    let _e136 = aa;
    if (((abs(_e106) > ((1f - ((0.2f * _e110) * _e112)) + (_e115 / _e116))) || (_e120 > ((_e121 + 0.06f) + _e124))) || (_e128 < ((((0.12f * _e130) * _e132) - _e134) - _e136))) {
        return vec4(0f);
    }
    let _e142 = c_1;
    let _e143 = off_3;
    let _e145 = size_3;
    let _e146 = size_3;
    world = ((_e142 - _e143) * vec2<f32>(_e145, (_e146 * glt_ROW)));
    let _e152 = world;
    let _e155 = k_1;
    let _e160 = glt_pdNoise(((_e152 * 3f) + vec2((_e155 * 5f))));
    let _e163 = cell_3;
    let _e166 = k_1;
    let _e172 = glt_pdHash(((_e163 * 1.7f) + vec2<f32>((_e166 * 9f), 3f)));
    order = ((0.55f * _e160) + (0.45f * _e172));
    let _e176 = t0_1;
    let _e177 = spread_1;
    let _e178 = order;
    start = (_e176 + (_e177 * clamp(((_e178 - 0.15f) / 0.7f), 0f, 1f)));
    let _e189 = glt_progress;
    let _e190 = start;
    let _e192 = dur_1;
    s = clamp(((_e189 - _e190) / _e192), 0f, 1f);
    let _e198 = s;
    if (_e198 <= 0f) {
        return vec4(0f);
    }
    let _e205 = s;
    let _e208 = s;
    s = (1f - ((1f - _e205) * (1f - _e208)));
    let _e212 = h_3;
    let _e216 = k_1;
    seed = ((_e212.x * 37f) + (_e216 * 11f));
    let _e221 = size_3;
    hairs = clamp((_e221 * 50f), 3f, 16f);
    let _e229 = bw;
    let _e232 = hairs;
    let _e234 = seed;
    let _e236 = a;
    let _e240 = glt_pdNoise(vec2<f32>((((_e229 * 0.4f) * _e232) + _e234), (_e236 * 2f)));
    let _e243 = bw;
    let _e246 = hairs;
    let _e248 = seed;
    let _e250 = a;
    let _e256 = glt_pdNoise(vec2<f32>((((_e243 * 0.8f) * _e246) - _e248), ((_e250 * 1.2f) + 5f)));
    br = ((0.6f * _e240) + (0.4f * _e256));
    let _e263 = u;
    let _e264 = u;
    let _e271 = a;
    let _e274 = seed;
    let _e276 = glt_pdNoise(vec2<f32>((_e271 * 6f), _e274));
    let _e281 = br;
    width = (((0.8f + (0.2f * (1f - (_e263 * _e264)))) * (0.92f + (0.08f * _e276))) - (0.1f * _e281));
    let _e286 = width;
    let _e287 = aa;
    let _e288 = W;
    let _e291 = width;
    let _e292 = aa;
    let _e293 = W;
    let _e296 = bw;
    side = (1f - smoothstep((_e286 - (_e287 / _e288)), (_e291 + (_e292 / _e293)), abs(_e296)));
    let _e301 = aa;
    let _e303 = aa;
    let _e304 = a;
    let _e305 = L;
    let _e308 = bw;
    let _e310 = bw;
    tail = smoothstep(-(_e301), _e303, ((_e304 + _e305) - ((0.12f * _e308) * _e310)));
    let _e315 = L;
    let _e319 = L;
    let _e322 = s;
    head = mix((-(_e315) - 0.1f), (_e319 + 0.2f), _e322);
    let _e327 = head;
    let _e328 = a;
    let _e333 = br;
    lay = smoothstep(0f, 0.25f, (((_e327 - _e328) / 0.2f) - (0.6f * _e333)));
    let _e338 = aa;
    let _e340 = aa;
    let _e341 = L;
    let _e343 = br;
    let _e348 = a;
    lift = smoothstep(-(_e338), _e340, ((_e341 + (0.12f * (_e343 - 0.5f))) - _e348));
    let _e352 = side;
    let _e353 = lay;
    let _e355 = lift;
    if (((_e352 * _e353) * _e355) <= 0f) {
        return vec4(0f);
    }
    let _e361 = bw;
    let _e362 = hairs;
    let _e364 = seed;
    let _e366 = a;
    let _e369 = seed;
    let _e372 = glt_pdNoise(vec2<f32>(((_e361 * _e362) + _e364), ((_e366 * 0.9f) - _e369)));
    fb = _e372;
    let _e374 = dry_1;
    let _e377 = u;
    dryness = (_e374 * smoothstep(0.1f, 1f, _e377));
    let _e381 = side;
    let _e382 = tail;
    let _e384 = lay;
    let _e386 = lift;
    let _e389 = dryness;
    let _e393 = fb;
    cover = ((((_e381 * _e382) * _e384) * _e386) * (1f - (_e389 * (1f - smoothstep(0.3f, 0.6f, _e393)))));
    let _e400 = bw;
    let _e403 = bw;
    let _e410 = br;
    let _e415 = fb;
    ridge = ((((_e400 * (1f - (0.5f * abs(_e403)))) * 0.8f) + (_e410 - 0.5f)) + (0.7f * (_e415 - 0.5f)));
    let _e421 = dir_3;
    let _e424 = dir_3;
    facing = dot(vec2<f32>(-(_e421.y), _e424.x), vec2<f32>(-0.6f, 0.8f));
    let _e433 = cover;
    let _e434 = ridge;
    let _e436 = facing;
    let _e438 = start;
    let _e439 = br;
    return vec4<f32>(_e433, (-(_e434) * _e436), _e438, _e439);
}

fn glt_pdUnder(x: vec4<f32>, y: vec4<f32>) -> f32 {
    var x_1: vec4<f32>;
    var y_1: vec4<f32>;
    var local: f32;

    x_1 = x;
    y_1 = y;
    let _e14 = y_1;
    let _e16 = x_1;
    if (_e14.z > _e16.z) {
        let _e20 = y_1;
        local = (1f - _e20.x);
    } else {
        local = 1f;
    }
    let _e25 = local;
    return _e25;
}

fn glt_pdLayer(acc: ptr<function, vec4<f32>>, left: ptr<function, f32>, q_1: vec2<f32>, size_4: f32, k_2: f32, th: f32, t0_2: f32, spread_2: f32, dur_2: f32, solid: bool, detail: vec4<f32>) {
    var q_2: vec2<f32>;
    var size_5: f32;
    var k_3: f32;
    var th_1: f32;
    var t0_3: f32;
    var spread_3: f32;
    var dur_3: f32;
    var solid_1: bool;
    var detail_1: vec4<f32>;
    var dir_4: vec2<f32>;
    var off_4: vec2<f32>;
    var p_16: vec2<f32>;
    var r: f32;
    var sh0_: f32;
    var sh1_: f32;
    var x0_: f32;
    var x1_: f32;
    var c0_: vec2<f32>;
    var c1_: vec2<f32>;
    var c2_: vec2<f32>;
    var c3_: vec2<f32>;
    var kk: vec2<f32>;
    var h0_: vec4<f32>;
    var h1_: vec4<f32>;
    var h2_: vec4<f32>;
    var h3_: vec4<f32>;
    var m0_: vec2<f32>;
    var m1_: vec2<f32>;
    var m2_: vec2<f32>;
    var m3_: vec2<f32>;
    var local_1: f32;
    var dry_2: f32;
    var s0_: vec4<f32>;
    var s1_: vec4<f32>;
    var s2_: vec4<f32>;
    var s3_: vec4<f32>;
    var v0_: f32;
    var v1_: f32;
    var v2_: f32;
    var v3_: f32;
    var k0_: vec4<f32>;
    var k1_: vec4<f32>;
    var k2_: vec4<f32>;
    var k3_: vec4<f32>;
    var local_2: f32;
    var relief: f32;
    var vis: f32;

    q_2 = q_1;
    size_5 = size_4;
    k_3 = k_2;
    th_1 = th;
    t0_3 = t0_2;
    spread_3 = spread_2;
    dur_3 = dur_2;
    solid_1 = solid;
    detail_1 = detail;
    let _e30 = glt_progress;
    let _e31 = t0_3;
    let _e33 = (*left);
    if ((_e30 <= _e31) || (abs(_e33) < 0.001f)) {
        return;
    }
    let _e38 = size_5;
    size_5 = max(_e38, glt_MIN_SIZE);
    let _e40 = th_1;
    let _e42 = th_1;
    dir_4 = vec2<f32>(cos(_e40), sin(_e42));
    let _e46 = k_3;
    let _e49 = k_3;
    off_4 = vec2<f32>((_e46 * 0.37f), (_e49 * 0.61f));
    let _e54 = q_2;
    let _e55 = dir_4;
    let _e57 = q_2;
    let _e58 = dir_4;
    let _e61 = dir_4;
    let _e66 = size_5;
    let _e67 = size_5;
    let _e71 = off_4;
    p_16 = ((vec2<f32>(dot(_e54, _e55), dot(_e57, vec2<f32>(-(_e58.y), _e61.x))) / vec2<f32>(_e66, (_e67 * glt_ROW))) + _e71);
    let _e74 = p_16;
    r = floor((_e74.y - 0.5f));
    let _e80 = r;
    let _e83 = glt_pdHash(vec2<f32>(_e80, 7.3f));
    sh0_ = _e83;
    let _e85 = r;
    let _e90 = glt_pdHash(vec2<f32>((_e85 + 1f), 7.3f));
    sh1_ = _e90;
    let _e92 = p_16;
    let _e94 = sh0_;
    x0_ = floor(((_e92.x - _e94) - 0.5f));
    let _e100 = p_16;
    let _e102 = sh1_;
    x1_ = floor(((_e100.x - _e102) - 0.5f));
    let _e108 = x0_;
    let _e109 = r;
    c0_ = vec2<f32>(_e108, _e109);
    let _e112 = x0_;
    let _e115 = r;
    c1_ = vec2<f32>((_e112 + 1f), _e115);
    let _e118 = x1_;
    let _e119 = r;
    c2_ = vec2<f32>(_e118, (_e119 + 1f));
    let _e124 = x1_;
    let _e127 = r;
    c3_ = vec2<f32>((_e124 + 1f), (_e127 + 1f));
    let _e132 = k_3;
    let _e135 = k_3;
    kk = vec2<f32>((_e132 * 41f), (_e135 * 17f));
    let _e140 = c0_;
    let _e141 = kk;
    let _e143 = glt_pdHash4_((_e140 + _e141));
    h0_ = _e143;
    let _e145 = c1_;
    let _e146 = kk;
    let _e148 = glt_pdHash4_((_e145 + _e146));
    h1_ = _e148;
    let _e150 = c2_;
    let _e151 = kk;
    let _e153 = glt_pdHash4_((_e150 + _e151));
    h2_ = _e153;
    let _e155 = c3_;
    let _e156 = kk;
    let _e158 = glt_pdHash4_((_e155 + _e156));
    h3_ = _e158;
    let _e160 = c0_;
    let _e161 = sh0_;
    let _e162 = h0_;
    let _e163 = glt_pdCenter(_e160, _e161, _e162);
    m0_ = _e163;
    let _e165 = c1_;
    let _e166 = sh0_;
    let _e167 = h1_;
    let _e168 = glt_pdCenter(_e165, _e166, _e167);
    m1_ = _e168;
    let _e170 = c2_;
    let _e171 = sh1_;
    let _e172 = h2_;
    let _e173 = glt_pdCenter(_e170, _e171, _e172);
    m2_ = _e173;
    let _e175 = c3_;
    let _e176 = sh1_;
    let _e177 = h3_;
    let _e178 = glt_pdCenter(_e175, _e176, _e177);
    m3_ = _e178;
    let _e180 = solid_1;
    if _e180 {
        local_1 = 0.85f;
    } else {
        local_1 = 0.4f;
    }
    let _e184 = local_1;
    dry_2 = _e184;
    let _e186 = p_16;
    let _e187 = m0_;
    let _e188 = c0_;
    let _e189 = h0_;
    let _e190 = size_5;
    let _e191 = k_3;
    let _e192 = off_4;
    let _e193 = t0_3;
    let _e194 = spread_3;
    let _e195 = dur_3;
    let _e196 = dry_2;
    let _e197 = dir_4;
    let _e198 = glt_pdStroke(_e186, _e187, _e188, _e189, _e190, _e191, _e192, _e193, _e194, _e195, _e196, _e197);
    s0_ = _e198;
    let _e200 = p_16;
    let _e201 = m1_;
    let _e202 = c1_;
    let _e203 = h1_;
    let _e204 = size_5;
    let _e205 = k_3;
    let _e206 = off_4;
    let _e207 = t0_3;
    let _e208 = spread_3;
    let _e209 = dur_3;
    let _e210 = dry_2;
    let _e211 = dir_4;
    let _e212 = glt_pdStroke(_e200, _e201, _e202, _e203, _e204, _e205, _e206, _e207, _e208, _e209, _e210, _e211);
    s1_ = _e212;
    let _e214 = p_16;
    let _e215 = m2_;
    let _e216 = c2_;
    let _e217 = h2_;
    let _e218 = size_5;
    let _e219 = k_3;
    let _e220 = off_4;
    let _e221 = t0_3;
    let _e222 = spread_3;
    let _e223 = dur_3;
    let _e224 = dry_2;
    let _e225 = dir_4;
    let _e226 = glt_pdStroke(_e214, _e215, _e216, _e217, _e218, _e219, _e220, _e221, _e222, _e223, _e224, _e225);
    s2_ = _e226;
    let _e228 = p_16;
    let _e229 = m3_;
    let _e230 = c3_;
    let _e231 = h3_;
    let _e232 = size_5;
    let _e233 = k_3;
    let _e234 = off_4;
    let _e235 = t0_3;
    let _e236 = spread_3;
    let _e237 = dur_3;
    let _e238 = dry_2;
    let _e239 = dir_4;
    let _e240 = glt_pdStroke(_e228, _e229, _e230, _e231, _e232, _e233, _e234, _e235, _e236, _e237, _e238, _e239);
    s3_ = _e240;
    let _e242 = s0_;
    let _e244 = s0_;
    let _e245 = s1_;
    let _e246 = glt_pdUnder(_e244, _e245);
    let _e248 = s0_;
    let _e249 = s2_;
    let _e250 = glt_pdUnder(_e248, _e249);
    let _e252 = s0_;
    let _e253 = s3_;
    let _e254 = glt_pdUnder(_e252, _e253);
    v0_ = (((_e242.x * _e246) * _e250) * _e254);
    let _e257 = s1_;
    let _e259 = s1_;
    let _e260 = s0_;
    let _e261 = glt_pdUnder(_e259, _e260);
    let _e263 = s1_;
    let _e264 = s2_;
    let _e265 = glt_pdUnder(_e263, _e264);
    let _e267 = s1_;
    let _e268 = s3_;
    let _e269 = glt_pdUnder(_e267, _e268);
    v1_ = (((_e257.x * _e261) * _e265) * _e269);
    let _e272 = s2_;
    let _e274 = s2_;
    let _e275 = s0_;
    let _e276 = glt_pdUnder(_e274, _e275);
    let _e278 = s2_;
    let _e279 = s1_;
    let _e280 = glt_pdUnder(_e278, _e279);
    let _e282 = s2_;
    let _e283 = s3_;
    let _e284 = glt_pdUnder(_e282, _e283);
    v2_ = (((_e272.x * _e276) * _e280) * _e284);
    let _e287 = s3_;
    let _e289 = s3_;
    let _e290 = s0_;
    let _e291 = glt_pdUnder(_e289, _e290);
    let _e293 = s3_;
    let _e294 = s1_;
    let _e295 = glt_pdUnder(_e293, _e294);
    let _e297 = s3_;
    let _e298 = s2_;
    let _e299 = glt_pdUnder(_e297, _e298);
    v3_ = (((_e287.x * _e291) * _e295) * _e299);
    let _e302 = detail_1;
    k0_ = _e302;
    let _e304 = detail_1;
    k1_ = _e304;
    let _e306 = detail_1;
    k2_ = _e306;
    let _e308 = detail_1;
    k3_ = _e308;
    let _e310 = solid_1;
    if _e310 {
        {
            let _e311 = v0_;
            if (_e311 > 0f) {
                let _e314 = m0_;
                let _e315 = off_4;
                let _e316 = size_5;
                let _e317 = dir_4;
                let _e318 = glt_pdToUv(_e314, _e315, _e316, _e317);
                let _e319 = glt_pdFold(_e318);
                let _e320 = glt_getToColor(_e319);
                k0_ = _e320;
            }
            let _e321 = v1_;
            if (_e321 > 0f) {
                let _e324 = m1_;
                let _e325 = off_4;
                let _e326 = size_5;
                let _e327 = dir_4;
                let _e328 = glt_pdToUv(_e324, _e325, _e326, _e327);
                let _e329 = glt_pdFold(_e328);
                let _e330 = glt_getToColor(_e329);
                k1_ = _e330;
            }
            let _e331 = v2_;
            if (_e331 > 0f) {
                let _e334 = m2_;
                let _e335 = off_4;
                let _e336 = size_5;
                let _e337 = dir_4;
                let _e338 = glt_pdToUv(_e334, _e335, _e336, _e337);
                let _e339 = glt_pdFold(_e338);
                let _e340 = glt_getToColor(_e339);
                k2_ = _e340;
            }
            let _e341 = v3_;
            if (_e341 > 0f) {
                let _e344 = m3_;
                let _e345 = off_4;
                let _e346 = size_5;
                let _e347 = dir_4;
                let _e348 = glt_pdToUv(_e344, _e345, _e346, _e347);
                let _e349 = glt_pdFold(_e348);
                let _e350 = glt_getToColor(_e349);
                k3_ = _e350;
            }
        }
    }
    let _e351 = solid_1;
    if _e351 {
        local_2 = 0.18f;
    } else {
        local_2 = 0.12f;
    }
    let _e355 = local_2;
    let _e360 = glt_progress;
    relief = ((glt_impasto * _e355) * (1f - smoothstep(0.7f, 0.95f, _e360)));
    let _e365 = k0_;
    let _e367 = k0_;
    let _e370 = relief;
    let _e371 = s0_;
    let _e374 = s0_;
    let _e382 = (_e367.xyz * (1f + (_e370 * (_e371.y + (0.5f * (_e374.w - 0.5f))))));
    k0_.x = _e382.x;
    k0_.y = _e382.y;
    k0_.z = _e382.z;
    let _e389 = k1_;
    let _e391 = k1_;
    let _e394 = relief;
    let _e395 = s1_;
    let _e398 = s1_;
    let _e406 = (_e391.xyz * (1f + (_e394 * (_e395.y + (0.5f * (_e398.w - 0.5f))))));
    k1_.x = _e406.x;
    k1_.y = _e406.y;
    k1_.z = _e406.z;
    let _e413 = k2_;
    let _e415 = k2_;
    let _e418 = relief;
    let _e419 = s2_;
    let _e422 = s2_;
    let _e430 = (_e415.xyz * (1f + (_e418 * (_e419.y + (0.5f * (_e422.w - 0.5f))))));
    k2_.x = _e430.x;
    k2_.y = _e430.y;
    k2_.z = _e430.z;
    let _e437 = k3_;
    let _e439 = k3_;
    let _e442 = relief;
    let _e443 = s3_;
    let _e446 = s3_;
    let _e454 = (_e439.xyz * (1f + (_e442 * (_e443.y + (0.5f * (_e446.w - 0.5f))))));
    k3_.x = _e454.x;
    k3_.y = _e454.y;
    k3_.z = _e454.z;
    let _e461 = v0_;
    let _e462 = v1_;
    let _e464 = v2_;
    let _e466 = v3_;
    vis = (((_e461 + _e462) + _e464) + _e466);
    let _e469 = (*acc);
    let _e470 = (*left);
    let _e471 = k0_;
    let _e472 = v0_;
    let _e474 = k1_;
    let _e475 = v1_;
    let _e478 = k2_;
    let _e479 = v2_;
    let _e482 = k3_;
    let _e483 = v3_;
    (*acc) = (_e469 + (_e470 * ((((_e471 * _e472) + (_e474 * _e475)) + (_e478 * _e479)) + (_e482 * _e483))));
    let _e488 = (*left);
    let _e490 = vis;
    (*left) = (_e488 * (1f - _e490));
    return;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var q_3: vec2<f32>;
    var to: vec4<f32>;
    var sz: f32 = glt_brushSize;
    var th_2: f32 = 0.43633232f;
    var x_2: f32 = 0.3f;
    var col: vec4<f32> = vec4(0f);
    var left_1: f32 = 1f;

    uv_1 = uv;
    let _e12 = uv_1;
    let _e16 = glt_ratio;
    q_3 = ((_e12 - vec2(0.5f)) * vec2<f32>(_e16, 1f));
    let _e21 = uv_1;
    let _e22 = glt_getToColor(_e21);
    to = _e22;
    let _e42 = q_3;
    let _e43 = sz;
    let _e47 = th_2;
    let _e48 = x_2;
    let _e56 = to;
    glt_pdLayer((&col), (&left_1), _e42, (_e43 * 0.2f), 4f, (_e47 - (_e48 * 0.3f)), 0.68f, 0.2f, 0.08f, false, _e56);
    let _e61 = q_3;
    let _e62 = sz;
    let _e66 = th_2;
    let _e67 = x_2;
    let _e75 = to;
    glt_pdLayer((&col), (&left_1), _e61, (_e62 * 0.22f), 3f, (_e66 + (_e67 * 0.4f)), 0.56f, 0.22f, 0.08f, false, _e75);
    let _e80 = q_3;
    let _e81 = sz;
    let _e85 = th_2;
    let _e86 = x_2;
    let _e94 = to;
    glt_pdLayer((&col), (&left_1), _e80, (_e81 * 0.36f), 2f, (_e85 - (_e86 * 0.7f)), 0.38f, 0.26f, 0.09f, true, _e94);
    let _e99 = q_3;
    let _e100 = sz;
    let _e104 = th_2;
    let _e105 = x_2;
    let _e111 = to;
    glt_pdLayer((&col), (&left_1), _e99, (_e100 * 0.6f), 1f, (_e104 + _e105), 0.2f, 0.28f, 0.1f, true, _e111);
    let _e116 = q_3;
    let _e117 = sz;
    let _e119 = th_2;
    let _e124 = to;
    glt_pdLayer((&col), (&left_1), _e116, _e117, 0f, _e119, 0f, 0.3f, 0.12f, true, _e124);
    let _e127 = col;
    let _e128 = left_1;
    let _e129 = uv_1;
    let _e130 = glt_getFromColor(_e129);
    col = (_e127 + (_e128 * _e130));
    let _e133 = col;
    let _e134 = to;
    let _e137 = glt_progress;
    col = mix(_e133, _e134, vec4(smoothstep(0.92f, 1f, _e137)));
    let _e141 = col;
    return clamp(_e141, vec4(0f), vec4(1f));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
