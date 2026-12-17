// SPDX-License-Identifier: MIT
// TileBlast from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_rows: i32 = 6i;

const glt_center: vec2<f32> = vec2<f32>(0.5f, 0.5f);

const glt_spin: f32 = 0.6f;

const glt_shading: f32 = 0.6f;

const glt_EYE: f32 = 2f;

const glt_ZEND: f32 = 1.6f;

const glt_DRIFT: f32 = 0.3f;

const glt_WAVE: f32 = 0.75f;

const glt_JITTER: f32 = 0.06f;

const glt_FLIGHT: f32 = 0.45f;

const glt_FINAL: f32 = 0.75f;

const glt_EDGE: f32 = 0.0015f;

const glt_L: vec3<f32> = vec3<f32>(-0.32f, 0.4f, 0.86f);

const glt_HV: vec3<f32> = vec3<f32>(-0.1659f, 0.2073f, 0.9641f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash4_(p_4: vec2<f32>) -> vec4<f32> {
    var p_5: vec2<f32>;
    var q: vec4<f32>;

    p_5 = p_4;
    let _e19 = p_5;
    q = fract((vec4<f32>(_e19.xyxy) * vec4<f32>(0.1031f, 0.103f, 0.0973f, 0.1099f)));
    let _e30 = q;
    let _e31 = q;
    let _e32 = q;
    q = (_e30 + vec4(dot(_e31, (_e32.wzxy + vec4(33.33f)))));
    let _e40 = q;
    let _e42 = q;
    let _e45 = q;
    return fract(((_e40.xxyz + _e42.yzzw) * _e45.zywx));
}

fn glt_flight(far: f32, jitter: f32, size: vec2<f32>, dmax: f32) -> f32 {
    var far_1: f32;
    var jitter_1: f32;
    var size_1: vec2<f32>;
    var dmax_1: f32;
    var d: f32;
    var t: f32;

    far_1 = far;
    jitter_1 = jitter;
    size_1 = size;
    dmax_1 = dmax;
    let _e25 = far_1;
    let _e27 = size_1;
    let _e31 = dmax_1;
    d = clamp(((_e25 - (0.7f * _e27.y)) / _e31), 0f, 1f);
    let _e37 = glt_progress;
    let _e38 = d;
    let _e41 = jitter_1;
    t = (((_e37 - (glt_WAVE * _e38)) - (glt_JITTER * _e41)) / glt_FLIGHT);
    let _e46 = t;
    let _e47 = glt_progress;
    t = clamp(max(_e46, ((_e47 - glt_FINAL) / 0.25f)), 0f, 1f);
    let _e57 = t;
    let _e60 = t;
    return (_e57 * (0.55f + (0.45f * _e60)));
}

fn glt_flyDir(g: vec2<f32>, size_2: vec2<f32>, c: vec2<f32>) -> vec2<f32> {
    var g_1: vec2<f32>;
    var size_3: vec2<f32>;
    var c_1: vec2<f32>;
    var v: vec2<f32>;
    var l: f32;
    var a: f32;

    g_1 = g;
    size_3 = size_2;
    c_1 = c;
    let _e23 = g_1;
    let _e27 = size_3;
    let _e29 = c_1;
    v = (((_e23 + vec2(0.5f)) * _e27) - _e29);
    let _e32 = v;
    l = length(_e32);
    let _e35 = l;
    let _e37 = size_3;
    if (_e35 > (0.02f * _e37.y)) {
        let _e41 = v;
        let _e42 = l;
        return (_e41 / vec2(_e42));
    }
    let _e46 = g_1;
    let _e50 = glt_hash4_((_e46 + vec2(7f)));
    a = (6.2831855f * _e50.x);
    let _e54 = a;
    let _e56 = a;
    return vec2<f32>(cos(_e54), sin(_e56));
}

fn glt_turn(v_1: vec3<f32>, k: vec3<f32>, cb: f32, sb: f32) -> vec3<f32> {
    var v_2: vec3<f32>;
    var k_1: vec3<f32>;
    var cb_1: f32;
    var sb_1: f32;

    v_2 = v_1;
    k_1 = k;
    cb_1 = cb;
    sb_1 = sb;
    let _e25 = v_2;
    let _e26 = cb_1;
    let _e28 = k_1;
    let _e29 = v_2;
    let _e31 = sb_1;
    let _e34 = k_1;
    let _e35 = k_1;
    let _e36 = v_2;
    let _e40 = cb_1;
    return (((_e25 * _e26) + (cross(_e28, _e29) * _e31)) + ((_e34 * dot(_e35, _e36)) * (1f - _e40)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var aspect: vec2<f32>;
    var P: vec2<f32>;
    var c_2: vec2<f32>;
    var n: f32 = 6f;
    var grid: vec2<f32>;
    var size_4: vec2<f32>;
    var dmax_2: f32;
    var spinAmt: f32 = 0.6f;
    var shadeAmt: f32 = 0.6f;
    var eye: vec3<f32>;
    var ray: vec3<f32>;
    var z1_: f32 = 1000000000f;
    var z2_: f32 = 1000000000f;
    var g1_: vec2<f32> = vec2(-10000f);
    var g2_: vec2<f32> = vec2(-10000f);
    var q1_: vec2<f32>;
    var q2_: vec2<f32>;
    var m1_: f32 = 0f;
    var m2_: f32 = 0f;
    var s1_: f32 = 1f;
    var s2_: f32 = 1f;
    var lift1_: f32 = 0f;
    var lift2_: f32 = 0f;
    var dw: f32;
    var reach: f32;
    var reach2_: f32;
    var lastCell: vec2<f32> = vec2(-10000f);
    var lastSide: vec2<f32> = vec2(0f);
    var k_2: i32 = 0i;
    var wk: f32;
    var back: vec2<f32>;
    var home: vec2<f32>;
    var f: vec2<f32>;
    var cell: vec2<f32>;
    var side: vec2<f32>;
    var far_2: f32;
    var near: f32;
    var pastCell: vec2<f32>;
    var pastSide: vec2<f32>;
    var j: i32;
    var local: f32;
    var local_1: f32;
    var g_2: vec2<f32>;
    var past: vec2<f32>;
    var u: f32;
    var dir: vec2<f32>;
    var h0_: vec2<f32>;
    var tc: vec3<f32>;
    var off: vec3<f32>;
    var h: vec4<f32>;
    var a_1: f32;
    var local_2: f32;
    var b: f32;
    var ax: vec3<f32>;
    var ca: f32;
    var sa: f32;
    var cb_2: f32;
    var sb_2: f32;
    var a1_: vec3<f32>;
    var a2_: vec3<f32>;
    var nrm: vec3<f32>;
    var den: f32;
    var lam: f32;
    var hit: vec3<f32>;
    var l_1: vec2<f32>;
    var box: vec2<f32>;
    var e: f32;
    var m: f32;
    var local_3: vec3<f32>;
    var nf: vec3<f32>;
    var lit: f32;
    var lift: f32;
    var shTo: f32 = 0f;
    var sh1_: f32 = 0f;
    var sh2_: f32 = 0f;
    var base: vec2<f32>;
    var y: i32 = -1i;
    var x: i32;
    var g_3: vec2<f32>;
    var far_3: f32;
    var u_1: f32;
    var z: f32;
    var w: f32;
    var o: vec2<f32>;
    var blur: f32;
    var sb_3: vec2<f32>;
    var sh: f32;
    var dark: f32;
    var settle: f32;
    var tq: vec2<f32>;
    var col: vec4<f32>;
    var img: vec4<f32>;
    var img_1: vec4<f32>;

    uv_1 = uv;
    let _e19 = glt_ratio;
    aspect = vec2<f32>(_e19, 1f);
    let _e23 = uv_1;
    let _e24 = aspect;
    P = (_e23 * _e24);
    let _e40 = aspect;
    c_2 = (vec2<f32>(0.5f, 0.5f) * _e40);
    let _e50 = glt_ratio;
    let _e51 = n;
    let _e57 = n;
    grid = vec2<f32>(max(1f, floor(((_e50 * _e51) + 0.5f))), _e57);
    let _e60 = aspect;
    let _e61 = grid;
    size_4 = (_e60 / _e61);
    let _e64 = c_2;
    let _e65 = aspect;
    let _e66 = c_2;
    let _e70 = size_4;
    let _e75 = size_4;
    dmax_2 = max((length((max(_e64, (_e65 - _e66)) - (0.5f * _e70))) - (0.7f * _e75.y)), 0.001f);
    let _e92 = c_2;
    eye = vec3<f32>(_e92.x, _e92.y, glt_EYE);
    let _e97 = P;
    let _e98 = c_2;
    let _e99 = (_e97 - _e98);
    ray = vec3<f32>(_e99.x, _e99.y, -2f);
    let _e118 = P;
    q1_ = _e118;
    let _e120 = P;
    q2_ = _e120;
    let _e135 = size_4;
    let _e138 = P;
    let _e139 = c_2;
    dw = max(((0.4f * _e135.y) / (((length((_e138 - _e139)) * glt_ZEND) / glt_EYE) + glt_DRIFT)), 0.032258064f);
    let _e152 = size_4;
    reach = ((0.5f * length(_e152)) + 0.02f);
    let _e158 = reach;
    let _e159 = reach;
    let _e161 = ray;
    let _e162 = ray;
    reach2_ = ((_e158 * _e159) * dot(_e161, _e162));
    loop {
        let _e175 = k_2;
        if !((_e175 < 32i)) {
            break;
        }
        {
            let _e182 = k_2;
            let _e184 = dw;
            wk = (f32(_e182) * _e184);
            let _e187 = wk;
            let _e189 = dw;
            if (_e187 > (1f + _e189)) {
                break;
            }
            let _e192 = wk;
            wk = min(_e192, 1f);
            let _e195 = c_2;
            let _e196 = P;
            let _e197 = c_2;
            let _e199 = wk;
            back = (_e195 + (((_e196 - _e197) * (glt_EYE - (glt_ZEND * _e199))) / vec2(2f)));
            let _e208 = back;
            let _e209 = wk;
            let _e211 = back;
            let _e212 = size_4;
            let _e215 = size_4;
            let _e216 = c_2;
            let _e217 = glt_flyDir(floor((_e211 / _e212)), _e215, _e216);
            home = (_e208 - ((glt_DRIFT * _e209) * _e217));
            let _e221 = back;
            let _e222 = wk;
            let _e224 = home;
            let _e225 = size_4;
            let _e228 = size_4;
            let _e229 = c_2;
            let _e230 = glt_flyDir(floor((_e224 / _e225)), _e228, _e229);
            home = (_e221 - ((glt_DRIFT * _e222) * _e230));
            let _e233 = home;
            let _e234 = size_4;
            f = (_e233 / _e234);
            let _e237 = f;
            cell = floor(_e237);
            let _e241 = f;
            side = ((step(vec2(0.5f), fract(_e241)) * 2f) - vec2(1f));
            let _e251 = cell;
            let _e252 = lastCell;
            let _e255 = side;
            let _e256 = lastSide;
            if (all((_e251 == _e252)) && all((_e255 == _e256))) {
                continue;
            }
            let _e260 = home;
            let _e261 = c_2;
            far_2 = length((_e260 - _e261));
            let _e266 = size_4;
            near = (1.5f * length(_e266));
            let _e270 = wk;
            let _e271 = far_2;
            let _e272 = near;
            let _e275 = size_4;
            let _e276 = dmax_2;
            let _e277 = glt_flight((_e271 - _e272), 0f, _e275, _e276);
            let _e279 = dw;
            let _e283 = wk;
            let _e284 = far_2;
            let _e285 = near;
            let _e288 = size_4;
            let _e289 = dmax_2;
            let _e290 = glt_flight((_e284 + _e285), 1f, _e288, _e289);
            let _e292 = dw;
            if ((_e270 > (_e277 + (2f * _e279))) || (_e283 < (_e290 - (2f * _e292)))) {
                continue;
            }
            let _e297 = lastCell;
            pastCell = _e297;
            let _e299 = lastSide;
            pastSide = _e299;
            let _e301 = cell;
            lastCell = _e301;
            let _e302 = side;
            lastSide = _e302;
            j = 0i;
            loop {
                let _e305 = j;
                if !((_e305 < 4i)) {
                    break;
                }
                {
                    let _e312 = cell;
                    let _e313 = j;
                    let _e316 = j;
                    if ((_e313 == 1i) || (_e316 == 3i)) {
                        let _e320 = side;
                        local = _e320.x;
                    } else {
                        local = 0f;
                    }
                    let _e324 = local;
                    let _e325 = j;
                    if (_e325 >= 2i) {
                        let _e328 = side;
                        local_1 = _e328.y;
                    } else {
                        local_1 = 0f;
                    }
                    let _e332 = local_1;
                    g_2 = (_e312 + vec2<f32>(_e324, _e332));
                    let _e336 = g_2;
                    let _e340 = g_2;
                    let _e345 = g_2;
                    let _e347 = grid;
                    let _e351 = g_2;
                    let _e353 = grid;
                    if ((((_e336.x < 0f) || (_e340.y < 0f)) || (_e345.x >= _e347.x)) || (_e351.y >= _e353.y)) {
                        continue;
                    }
                    let _e357 = g_2;
                    let _e358 = pastCell;
                    past = (_e357 - _e358);
                    let _e361 = past;
                    let _e365 = past;
                    let _e367 = pastSide;
                    let _e371 = past;
                    let _e375 = past;
                    let _e377 = pastSide;
                    if (((_e361.x == 0f) || (_e365.x == _e367.x)) && ((_e371.y == 0f) || (_e375.y == _e377.y))) {
                        continue;
                    }
                    let _e382 = g_2;
                    let _e383 = g1_;
                    let _e386 = g_2;
                    let _e387 = g2_;
                    if (all((_e382 == _e383)) || all((_e386 == _e387))) {
                        continue;
                    }
                    let _e391 = g_2;
                    let _e395 = size_4;
                    let _e397 = c_2;
                    let _e400 = g_2;
                    let _e401 = glt_hash4_(_e400);
                    let _e403 = size_4;
                    let _e404 = dmax_2;
                    let _e405 = glt_flight(length((((_e391 + vec2(0.5f)) * _e395) - _e397)), _e401.x, _e403, _e404);
                    u = _e405;
                    let _e407 = u;
                    if (_e407 >= 1f) {
                        continue;
                    }
                    let _e410 = g_2;
                    let _e411 = size_4;
                    let _e412 = c_2;
                    let _e413 = glt_flyDir(_e410, _e411, _e412);
                    dir = _e413;
                    let _e415 = g_2;
                    let _e419 = size_4;
                    h0_ = ((_e415 + vec2(0.5f)) * _e419);
                    let _e422 = h0_;
                    let _e423 = dir;
                    let _e425 = u;
                    let _e427 = (_e422 + ((_e423 * glt_DRIFT) * _e425));
                    let _e428 = u;
                    tc = vec3<f32>(_e427.x, _e427.y, (glt_ZEND * _e428));
                    let _e434 = tc;
                    let _e435 = eye;
                    let _e437 = ray;
                    off = cross((_e434 - _e435), _e437);
                    let _e440 = off;
                    let _e441 = off;
                    let _e443 = reach2_;
                    if (dot(_e440, _e441) > _e443) {
                        continue;
                    }
                    let _e445 = g_2;
                    let _e449 = glt_hash4_((_e445 + vec2(31f)));
                    h = _e449;
                    let _e451 = spinAmt;
                    let _e454 = h;
                    let _e459 = u;
                    a_1 = (((_e451 * 2.4f) * (_e454.x - 0.5f)) * _e459);
                    let _e462 = spinAmt;
                    let _e465 = h;
                    let _e470 = h;
                    if (_e470.z < 0.5f) {
                        local_2 = -1f;
                    } else {
                        local_2 = 1f;
                    }
                    let _e478 = local_2;
                    let _e482 = u;
                    b = ((((_e462 * (0.5f + (0.7f * _e465.y))) * _e478) * 1.8f) * _e482);
                    let _e485 = dir;
                    let _e489 = h;
                    let _e495 = dir;
                    ax = normalize(vec3<f32>((-(_e485.y) + (0.4f * (_e489.w - 0.5f))), _e495.x, 0f));
                    let _e501 = a_1;
                    ca = cos(_e501);
                    let _e504 = a_1;
                    sa = sin(_e504);
                    let _e507 = b;
                    cb_2 = cos(_e507);
                    let _e510 = b;
                    sb_2 = sin(_e510);
                    let _e513 = ca;
                    let _e514 = sa;
                    let _e517 = ax;
                    let _e518 = cb_2;
                    let _e519 = sb_2;
                    let _e520 = glt_turn(vec3<f32>(_e513, _e514, 0f), _e517, _e518, _e519);
                    a1_ = _e520;
                    let _e522 = sa;
                    let _e524 = ca;
                    let _e527 = ax;
                    let _e528 = cb_2;
                    let _e529 = sb_2;
                    let _e530 = glt_turn(vec3<f32>(-(_e522), _e524, 0f), _e527, _e528, _e529);
                    a2_ = _e530;
                    let _e536 = ax;
                    let _e537 = cb_2;
                    let _e538 = sb_2;
                    let _e539 = glt_turn(vec3<f32>(0f, 0f, 1f), _e536, _e537, _e538);
                    nrm = _e539;
                    let _e541 = ray;
                    let _e542 = nrm;
                    den = dot(_e541, _e542);
                    let _e545 = den;
                    if (abs(_e545) < 0.00001f) {
                        continue;
                    }
                    let _e549 = tc;
                    let _e550 = eye;
                    let _e552 = nrm;
                    let _e554 = den;
                    lam = (dot((_e549 - _e550), _e552) / _e554);
                    let _e557 = lam;
                    let _e560 = lam;
                    let _e561 = z2_;
                    if ((_e557 <= 0f) || (_e560 >= _e561)) {
                        continue;
                    }
                    let _e564 = eye;
                    let _e565 = lam;
                    let _e566 = ray;
                    let _e569 = tc;
                    hit = ((_e564 + (_e565 * _e566)) - _e569);
                    let _e572 = hit;
                    let _e573 = a1_;
                    let _e575 = hit;
                    let _e576 = a2_;
                    l_1 = vec2<f32>(dot(_e572, _e573), dot(_e575, _e576));
                    let _e581 = size_4;
                    let _e583 = l_1;
                    box = ((0.5f * _e581) - abs(_e583));
                    let _e587 = box;
                    let _e589 = box;
                    let _e593 = tc;
                    let _e597 = nrm;
                    e = (((min(_e587.x, _e589.y) * glt_EYE) / (glt_EYE - _e593.z)) * max(abs(_e597.z), 0.15f));
                    let _e604 = e;
                    let _e615 = u;
                    m = clamp((((_e604 / 0.003f) + 0.5f) + (0.5f * (1f - smoothstep(0f, 0.06f, _e615)))), 0f, 1f);
                    let _e624 = m;
                    if (_e624 <= 0f) {
                        continue;
                    }
                    let _e627 = den;
                    if (_e627 < 0f) {
                        let _e630 = nrm;
                        local_3 = _e630;
                    } else {
                        let _e631 = nrm;
                        local_3 = -(_e631);
                    }
                    let _e634 = local_3;
                    nf = _e634;
                    let _e638 = shadeAmt;
                    let _e641 = nf;
                    lit = (1f - ((0.6f * _e638) * (1f - clamp((dot(_e641, glt_L) / 0.86f), 0f, 1f))));
                    let _e657 = u;
                    lift = smoothstep(0f, 0.15f, _e657);
                    let _e660 = lit;
                    let _e661 = shadeAmt;
                    let _e662 = lift;
                    let _e665 = nf;
                    let _e676 = e;
                    lit = (_e660 + ((_e661 * _e662) * ((0.2f * pow(max(dot(_e665, glt_HV), 0f), 60f)) + (0.3f * (1f - smoothstep(0f, 0.003f, _e676))))));
                    let _e683 = den;
                    if (_e683 >= 0f) {
                        let _e686 = lit;
                        lit = (_e686 * 0.55f);
                    }
                    let _e689 = lam;
                    let _e690 = z1_;
                    if (_e689 < _e690) {
                        {
                            let _e692 = z1_;
                            z2_ = _e692;
                            let _e693 = g1_;
                            g2_ = _e693;
                            let _e694 = q1_;
                            q2_ = _e694;
                            let _e695 = m1_;
                            m2_ = _e695;
                            let _e696 = s1_;
                            s2_ = _e696;
                            let _e697 = lift1_;
                            lift2_ = _e697;
                            let _e698 = lam;
                            z1_ = _e698;
                            let _e699 = g_2;
                            g1_ = _e699;
                            let _e700 = h0_;
                            let _e701 = l_1;
                            q1_ = (_e700 + _e701);
                            let _e703 = m;
                            m1_ = _e703;
                            let _e704 = lit;
                            s1_ = _e704;
                            let _e705 = lift;
                            lift1_ = _e705;
                        }
                    } else {
                        {
                            let _e706 = lam;
                            z2_ = _e706;
                            let _e707 = g_2;
                            g2_ = _e707;
                            let _e708 = h0_;
                            let _e709 = l_1;
                            q2_ = (_e708 + _e709);
                            let _e711 = m;
                            m2_ = _e711;
                            let _e712 = lit;
                            s2_ = _e712;
                            let _e713 = lift;
                            lift2_ = _e713;
                        }
                    }
                }
                continuing {
                    let _e309 = j;
                    j = (_e309 + 1i);
                }
            }
        }
        continuing {
            let _e179 = k_2;
            k_2 = (_e179 + 1i);
        }
    }
    let _e720 = shadeAmt;
    if (_e720 > 0f) {
        {
            let _e723 = P;
            let _e724 = size_4;
            base = floor((_e723 / _e724));
            loop {
                let _e731 = y;
                if !((_e731 <= 1i)) {
                    break;
                }
                {
                    x = -1i;
                    loop {
                        let _e741 = x;
                        if !((_e741 <= 1i)) {
                            break;
                        }
                        {
                            let _e748 = base;
                            let _e749 = x;
                            let _e751 = y;
                            g_3 = (_e748 + vec2<f32>(f32(_e749), f32(_e751)));
                            let _e756 = g_3;
                            let _e760 = g_3;
                            let _e765 = g_3;
                            let _e767 = grid;
                            let _e771 = g_3;
                            let _e773 = grid;
                            if ((((_e756.x < 0f) || (_e760.y < 0f)) || (_e765.x >= _e767.x)) || (_e771.y >= _e773.y)) {
                                continue;
                            }
                            let _e777 = g_3;
                            let _e781 = size_4;
                            let _e783 = c_2;
                            far_3 = length((((_e777 + vec2(0.5f)) * _e781) - _e783));
                            let _e787 = far_3;
                            let _e789 = size_4;
                            let _e790 = dmax_2;
                            let _e791 = glt_flight(_e787, 0f, _e789, _e790);
                            if (_e791 <= 0f) {
                                continue;
                            }
                            let _e794 = far_3;
                            let _e795 = g_3;
                            let _e796 = glt_hash4_(_e795);
                            let _e798 = size_4;
                            let _e799 = dmax_2;
                            let _e800 = glt_flight(_e794, _e796.x, _e798, _e799);
                            u_1 = _e800;
                            let _e802 = u_1;
                            z = (glt_ZEND * _e802);
                            let _e807 = u_1;
                            let _e811 = size_4;
                            let _e815 = size_4;
                            let _e818 = z;
                            w = (smoothstep(0f, 0.03f, _e807) * (1f - smoothstep((0.1f * _e811.y), (0.7f * _e815.y), _e818)));
                            let _e823 = w;
                            if (_e823 <= 0f) {
                                continue;
                            }
                            let _e826 = P;
                            let _e842 = z;
                            let _e845 = g_3;
                            let _e849 = size_4;
                            let _e851 = g_3;
                            let _e852 = size_4;
                            let _e853 = c_2;
                            let _e854 = glt_flyDir(_e851, _e852, _e853);
                            let _e856 = u_1;
                            o = ((_e826 + (vec2<f32>(-0.37209302f, 0.4651163f) * _e842)) - (((_e845 + vec2(0.5f)) * _e849) + ((_e854 * glt_DRIFT) * _e856)));
                            let _e863 = z;
                            blur = (0.004f + (0.25f * _e863));
                            let _e868 = size_4;
                            let _e870 = o;
                            let _e874 = blur;
                            sb_3 = (((0.5f * _e868) - abs(_e870)) + vec2((0.5f * _e874)));
                            let _e880 = blur;
                            let _e881 = sb_3;
                            let _e885 = blur;
                            let _e886 = sb_3;
                            let _e890 = w;
                            sh = ((smoothstep(0f, _e880, _e881.x) * smoothstep(0f, _e885, _e886.y)) * _e890);
                            let _e893 = shTo;
                            let _e894 = sh;
                            shTo = max(_e893, _e894);
                            let _e896 = g_3;
                            let _e897 = g1_;
                            if any((_e896 != _e897)) {
                                let _e900 = sh1_;
                                let _e901 = sh;
                                sh1_ = max(_e900, _e901);
                            }
                            let _e903 = g_3;
                            let _e904 = g2_;
                            if any((_e903 != _e904)) {
                                let _e907 = sh2_;
                                let _e908 = sh;
                                sh2_ = max(_e907, _e908);
                            }
                        }
                        continuing {
                            let _e745 = x;
                            x = (_e745 + 1i);
                        }
                    }
                }
                continuing {
                    let _e735 = y;
                    y = (_e735 + 1i);
                }
            }
        }
    }
    let _e911 = shadeAmt;
    dark = (0.5f * _e911);
    let _e915 = glt_progress;
    settle = (1f - _e915);
    let _e918 = c_2;
    let _e919 = P;
    let _e920 = c_2;
    let _e924 = settle;
    let _e926 = settle;
    tq = (_e918 + ((_e919 - _e920) / vec2((1f + ((0.06f * _e924) * _e926)))));
    let _e933 = tq;
    let _e934 = aspect;
    let _e936 = glt_getToColor((_e933 / _e934));
    col = _e936;
    let _e938 = col;
    let _e940 = col;
    let _e943 = dark;
    let _e944 = shTo;
    let _e949 = shadeAmt;
    let _e954 = glt_progress;
    let _e960 = (_e940.xyz * ((1f - (_e943 * _e944)) * (1f - ((0.25f * _e949) * (1f - smoothstep(0.2f, 0.9f, _e954))))));
    col.x = _e960.x;
    col.y = _e960.y;
    col.z = _e960.z;
    let _e967 = m2_;
    if (_e967 > 0f) {
        {
            let _e970 = q2_;
            let _e971 = aspect;
            let _e978 = glt_getFromColor(clamp((_e970 / _e971), vec2(0f), vec2(1f)));
            img = _e978;
            let _e980 = img;
            let _e982 = img;
            let _e984 = s2_;
            let _e986 = dark;
            let _e987 = sh2_;
            let _e991 = lift2_;
            let _e994 = (_e982.xyz * (_e984 * mix((1f - (_e986 * _e987)), 1f, _e991)));
            img.x = _e994.x;
            img.y = _e994.y;
            img.z = _e994.z;
            let _e1001 = col;
            let _e1002 = img;
            let _e1003 = m2_;
            col = mix(_e1001, _e1002, vec4(_e1003));
        }
    }
    let _e1006 = m1_;
    if (_e1006 > 0f) {
        {
            let _e1009 = q1_;
            let _e1010 = aspect;
            let _e1017 = glt_getFromColor(clamp((_e1009 / _e1010), vec2(0f), vec2(1f)));
            img_1 = _e1017;
            let _e1019 = img_1;
            let _e1021 = img_1;
            let _e1023 = s1_;
            let _e1025 = dark;
            let _e1026 = sh1_;
            let _e1030 = lift1_;
            let _e1033 = (_e1021.xyz * (_e1023 * mix((1f - (_e1025 * _e1026)), 1f, _e1030)));
            img_1.x = _e1033.x;
            img_1.y = _e1033.y;
            img_1.z = _e1033.z;
            let _e1040 = col;
            let _e1041 = img_1;
            let _e1042 = m1_;
            col = mix(_e1040, _e1041, vec4(_e1042));
        }
    }
    let _e1045 = col;
    return _e1045;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
