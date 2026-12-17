// SPDX-License-Identifier: MIT
// TileShuffle from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_tiles: i32 = 5i;

const glt_gap: f32 = 0.05f;

const glt_shadow: f32 = 0.55f;

const glt_tray: vec4<f32> = vec4<f32>(0.07f, 0.07f, 0.08f, 1f);

const glt_MAX_TILES: f32 = 8f;

const glt_ROUNDS: i32 = 4i;

const glt_OPEN: f32 = 0.15f;

const glt_START: f32 = 0.07f;

const glt_WAVE: f32 = 0.4f;

const glt_JITTER: f32 = 0.15f;

const glt_GROW: f32 = 0.08f;

const glt_SINK: f32 = 0.03f;

const glt_SWING: f32 = 0.2f;

const glt_EDGE: f32 = 0.0015f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash12_(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e19 = p_5;
    p3_ = fract((vec3<f32>(_e19.xyx) * 0.1031f));
    let _e26 = p3_;
    let _e27 = p3_;
    let _e28 = p3_;
    p3_ = (_e26 + vec3(dot(_e27, (_e28.yzx + vec3(33.33f)))));
    let _e36 = p3_;
    let _e38 = p3_;
    let _e41 = p3_;
    return fract(((_e36.x + _e38.y) * _e41.z));
}

fn glt_boxDist(p_6: vec2<f32>, b: vec2<f32>, r: f32) -> f32 {
    var p_7: vec2<f32>;
    var b_1: vec2<f32>;
    var r_1: f32;
    var d: vec2<f32>;

    p_7 = p_6;
    b_1 = b;
    r_1 = r;
    let _e23 = p_7;
    let _e25 = b_1;
    let _e27 = r_1;
    d = ((abs(_e23) - _e25) + vec2(_e27));
    let _e31 = d;
    let _e36 = d;
    let _e38 = d;
    let _e44 = r_1;
    return ((length(max(_e31, vec2(0f))) + min(max(_e36.x, _e38.y), 0f)) - _e44);
}

fn glt_partner(c: vec2<f32>, k: f32, n: vec2<f32>) -> vec2<f32> {
    var c_1: vec2<f32>;
    var k_1: f32;
    var n_1: vec2<f32>;
    var rows: bool;
    var local: f32;
    var a: f32;
    var local_1: f32;
    var len: f32;
    var local_2: f32;
    var line: f32;
    var local_3: f32;
    var par: f32;
    var local_4: f32;
    var b_2: f32;
    var local_5: vec2<f32>;

    c_1 = c;
    k_1 = k;
    n_1 = n;
    let _e23 = k_1;
    rows = ((_e23 - (floor((_e23 / 2f)) * 2f)) < 0.5f);
    let _e32 = rows;
    if _e32 {
        let _e33 = c_1;
        local = _e33.x;
    } else {
        let _e35 = c_1;
        local = _e35.y;
    }
    let _e38 = local;
    a = _e38;
    let _e40 = rows;
    if _e40 {
        let _e41 = n_1;
        local_1 = _e41.x;
    } else {
        let _e43 = n_1;
        local_1 = _e43.y;
    }
    let _e46 = local_1;
    len = _e46;
    let _e48 = rows;
    if _e48 {
        let _e49 = c_1;
        local_2 = _e49.y;
    } else {
        let _e51 = c_1;
        local_2 = _e51.x;
    }
    let _e54 = local_2;
    line = _e54;
    let _e56 = len;
    if (_e56 < 2.5f) {
        let _e59 = line;
        let _e61 = k_1;
        let _e64 = (_e59 + floor((0.5f * _e61)));
        local_3 = (_e64 - (floor((_e64 / 2f)) * 2f));
    } else {
        let _e71 = line;
        let _e73 = k_1;
        let _e78 = glt_hash12_(vec2<f32>(_e71, ((7f * _e73) + 1f)));
        local_3 = step(0.5f, _e78);
    }
    let _e81 = local_3;
    par = _e81;
    let _e83 = a;
    let _e84 = par;
    let _e85 = (_e83 - _e84);
    if ((_e85 - (floor((_e85 / 2f)) * 2f)) < 0.5f) {
        let _e93 = a;
        local_4 = (_e93 + 1f);
    } else {
        let _e96 = a;
        local_4 = (_e96 - 1f);
    }
    let _e100 = local_4;
    b_2 = _e100;
    let _e102 = a;
    let _e103 = par;
    let _e105 = b_2;
    let _e106 = len;
    if ((_e102 < _e103) || (_e105 >= _e106)) {
        let _e109 = a;
        b_2 = _e109;
    }
    let _e110 = rows;
    if _e110 {
        let _e111 = b_2;
        let _e112 = c_1;
        local_5 = vec2<f32>(_e111, _e112.y);
    } else {
        let _e115 = c_1;
        let _e117 = b_2;
        local_5 = vec2<f32>(_e115.x, _e117);
    }
    let _e120 = local_5;
    return _e120;
}

fn glt_differ(a_1: vec2<f32>, b_3: vec2<f32>) -> bool {
    var a_2: vec2<f32>;
    var b_4: vec2<f32>;

    a_2 = a_1;
    b_4 = b_3;
    let _e21 = a_2;
    let _e23 = b_4;
    let _e27 = a_2;
    let _e29 = b_4;
    return ((abs((_e21.x - _e23.x)) + abs((_e27.y - _e29.y))) > 0.5f);
}

fn glt_swapTime(c_2: vec2<f32>, b_5: vec2<f32>, k_2: f32, n_2: vec2<f32>, sw: vec2<f32>) -> f32 {
    var c_3: vec2<f32>;
    var b_6: vec2<f32>;
    var k_3: f32;
    var n_3: vec2<f32>;
    var sw_1: vec2<f32>;
    var m: vec2<f32>;
    var t0_: f32;

    c_3 = c_2;
    b_6 = b_5;
    k_3 = k_2;
    n_3 = n_2;
    sw_1 = sw;
    let _e28 = c_3;
    let _e29 = b_6;
    m = (0.5f * (_e28 + _e29));
    let _e33 = k_3;
    let _e34 = sw_1;
    let _e38 = sw_1;
    let _e40 = m;
    let _e42 = n_3;
    let _e47 = m;
    let _e51 = c_3;
    let _e52 = b_6;
    let _e55 = k_3;
    let _e59 = glt_hash12_((min(_e51, _e52) + vec2((13f * _e55))));
    t0_ = ((glt_START + (_e33 * _e34.y)) + (_e38.x * ((glt_WAVE * (((_e40.x + _e42.y) - 1f) - _e47.y)) + (glt_JITTER * _e59))));
    let _e65 = glt_progress;
    let _e66 = t0_;
    let _e68 = sw_1;
    return ((_e65 - _e66) / _e68.x);
}

fn glt_currentSwap(c_4: vec2<f32>, n_4: vec2<f32>, sw_2: vec2<f32>) -> vec4<f32> {
    var c_5: vec2<f32>;
    var n_5: vec2<f32>;
    var sw_3: vec2<f32>;
    var i: i32 = 0i;
    var k_4: f32;
    var b_7: vec2<f32>;
    var u: f32;

    c_5 = c_4;
    n_5 = n_4;
    sw_3 = sw_2;
    loop {
        let _e25 = i;
        if !((_e25 < glt_ROUNDS)) {
            break;
        }
        {
            let _e31 = i;
            k_4 = f32(_e31);
            let _e34 = c_5;
            let _e35 = k_4;
            let _e36 = n_5;
            let _e37 = glt_partner(_e34, _e35, _e36);
            b_7 = _e37;
            let _e39 = b_7;
            let _e40 = c_5;
            let _e41 = glt_differ(_e39, _e40);
            if _e41 {
                {
                    let _e42 = c_5;
                    let _e43 = b_7;
                    let _e44 = k_4;
                    let _e45 = n_5;
                    let _e46 = sw_3;
                    let _e47 = glt_swapTime(_e42, _e43, _e44, _e45, _e46);
                    u = _e47;
                    let _e49 = u;
                    if (_e49 < 1f) {
                        let _e52 = k_4;
                        let _e53 = u;
                        let _e56 = b_7;
                        return vec4<f32>(_e52, max(_e53, 0f), _e56.x, _e56.y);
                    }
                }
            }
        }
        continuing {
            let _e28 = i;
            i = (_e28 + 1i);
        }
    }
    let _e63 = c_5;
    return vec4<f32>(4f, 0f, _e63.x, _e63.y);
}

fn glt_swapLift(c_6: vec2<f32>, cur: vec4<f32>) -> f32 {
    var c_7: vec2<f32>;
    var cur_1: vec4<f32>;
    var u_1: f32;
    var bell: f32;
    var over: bool;
    var local_6: f32;

    c_7 = c_6;
    cur_1 = cur;
    let _e21 = cur_1;
    if (_e21.x >= 4f) {
        return 0f;
    }
    let _e27 = cur_1;
    u_1 = _e27.y;
    let _e31 = u_1;
    let _e33 = u_1;
    let _e36 = u_1;
    let _e40 = u_1;
    bell = ((((16f * _e31) * _e33) * (1f - _e36)) * (1f - _e40));
    let _e44 = c_7;
    let _e45 = cur_1;
    let _e49 = cur_1;
    let _e57 = glt_hash12_(((min(_e44, _e45.zw) + vec2((13f * _e49.x))) + vec2(3.7f)));
    let _e60 = c_7;
    let _e62 = c_7;
    let _e65 = cur_1;
    let _e67 = cur_1;
    over = ((_e57 < 0.5f) == ((_e60.x + _e62.y) < (_e65.z + _e67.w)));
    let _e73 = over;
    if _e73 {
        let _e74 = bell;
        local_6 = _e74;
    } else {
        let _e75 = bell;
        local_6 = -(_e75);
    }
    let _e78 = local_6;
    return _e78;
}

fn glt_swapPos(c_8: vec2<f32>, cur_2: vec4<f32>, lift: f32) -> vec2<f32> {
    var c_9: vec2<f32>;
    var cur_3: vec4<f32>;
    var lift_1: f32;
    var u_2: f32;
    var e: f32;
    var local_7: f32;
    var side: vec2<f32>;

    c_9 = c_8;
    cur_3 = cur_2;
    lift_1 = lift;
    let _e23 = cur_3;
    u_2 = _e23.y;
    let _e26 = u_2;
    let _e27 = u_2;
    let _e29 = u_2;
    let _e31 = u_2;
    let _e33 = u_2;
    e = (((_e26 * _e27) * _e29) * ((_e31 * ((6f * _e33) - 15f)) + 10f));
    let _e42 = cur_3;
    let _e44 = c_9;
    let _e47 = cur_3;
    let _e49 = c_9;
    let _e52 = cur_3;
    let _e57 = glt_hash12_(((_e47.zw + _e49) + vec2((1.9f * _e52.x))));
    if (_e57 < 0.5f) {
        local_7 = 1f;
    } else {
        local_7 = -1f;
    }
    let _e64 = local_7;
    side = ((_e42.zw - _e44).yx * _e64);
    let _e67 = c_9;
    let _e68 = cur_3;
    let _e70 = e;
    let _e76 = lift_1;
    let _e80 = side;
    return ((mix(_e67, _e68.zw, vec2(_e70)) + vec2(0.5f)) + ((glt_SWING * max(_e76, 0f)) * _e80));
}

fn glt_outOfReach(d_1: vec2<f32>, reach: f32) -> bool {
    var d_2: vec2<f32>;
    var reach_1: f32;

    d_2 = d_1;
    reach_1 = reach;
    let _e21 = d_2;
    d_2 = abs(_e21);
    let _e23 = d_2;
    let _e25 = d_2;
    let _e29 = reach_1;
    let _e32 = d_2;
    let _e34 = d_2;
    let _e37 = reach_1;
    return ((max(_e23.x, _e25.y) > (1f + _e29)) || (min(_e32.x, _e34.y) > (glt_SWING + _e37)));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e21 = v_1;
    return (vec2(1f) - abs((vec2(1f) - abs(_e21))));
}

fn glt_tileColor(src: vec4<f32>, w: f32, lift_2: f32, e_1: f32, sh: f32) -> vec4<f32> {
    var src_1: vec4<f32>;
    var w_1: f32;
    var lift_3: f32;
    var e_2: f32;
    var sh_1: f32;
    var local_8: vec4<f32>;
    var local_9: vec4<f32>;
    var c_10: vec4<f32>;
    var up: f32;
    var rim: f32;

    src_1 = src;
    w_1 = w;
    lift_3 = lift_2;
    e_2 = e_1;
    sh_1 = sh;
    let _e27 = w_1;
    if (_e27 <= 0f) {
        let _e30 = src_1;
        let _e32 = glt_mirror(_e30.xy);
        let _e33 = glt_getFromColor(_e32);
        local_9 = _e33;
    } else {
        let _e34 = w_1;
        if (_e34 >= 1f) {
            let _e37 = src_1;
            let _e39 = glt_mirror(_e37.zw);
            let _e40 = glt_getToColor(_e39);
            local_8 = _e40;
        } else {
            let _e41 = src_1;
            let _e43 = glt_mirror(_e41.xy);
            let _e44 = glt_getFromColor(_e43);
            let _e45 = src_1;
            let _e47 = glt_mirror(_e45.zw);
            let _e48 = glt_getToColor(_e47);
            let _e49 = w_1;
            local_8 = mix(_e44, _e48, vec4(_e49));
        }
        let _e53 = local_8;
        local_9 = _e53;
    }
    let _e55 = local_9;
    c_10 = _e55;
    let _e57 = lift_3;
    up = max(_e57, 0f);
    let _e62 = up;
    let _e67 = e_2;
    rim = ((0.2f * _e62) * (1f - smoothstep(0f, 0.006f, _e67)));
    let _e72 = c_10;
    let _e74 = c_10;
    let _e78 = up;
    let _e82 = lift_3;
    let _e89 = sh_1;
    let _e99 = rim;
    let _e101 = mix(clamp(((_e74.xyz * ((1f + (0.06f * _e78)) + (0.1f * min(_e82, 0f)))) * (1f - _e89)), vec3(0f), vec3(1f)), vec3(1f), vec3(_e99));
    c_10.x = _e101.x;
    c_10.y = _e101.y;
    c_10.z = _e101.z;
    let _e108 = c_10;
    return _e108;
}

fn glt_above(a_3: vec2<f32>, b_8: vec2<f32>) -> bool {
    var a_4: vec2<f32>;
    var b_9: vec2<f32>;

    a_4 = a_3;
    b_9 = b_8;
    let _e21 = a_4;
    let _e24 = a_4;
    let _e28 = b_9;
    let _e31 = b_9;
    return ((_e21.x + (0.001f * _e24.y)) > (_e28.x + (0.001f * _e31.y)));
}

fn glt_shadowOn(h: vec2<f32>, z: f32) -> f32 {
    var h_1: vec2<f32>;
    var z_1: f32;
    var local_10: f32;

    h_1 = h;
    z_1 = z;
    let _e21 = h_1;
    let _e23 = z_1;
    if (_e21.x > (_e23 + 0.01f)) {
        let _e27 = h_1;
        local_10 = _e27.y;
    } else {
        local_10 = 0f;
    }
    let _e31 = local_10;
    return _e31;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var nl: f32 = 5f;
    var local_11: vec2<f32>;
    var n_6: vec2<f32>;
    var cell: vec2<f32>;
    var x: vec2<f32>;
    var here: vec2<f32>;
    var open: f32;
    var g: f32;
    var hb: vec2<f32>;
    var rad: f32;
    var gapK: f32 = 1.55f;
    var sd: f32;
    var sw_4: vec2<f32>;
    var reach_2: f32;
    var z1_: f32 = -9f;
    var z2_: f32 = -9f;
    var m1_: f32 = 0f;
    var m2_: f32 = 0f;
    var l1_: f32 = 0f;
    var l2_: f32 = 0f;
    var w1_: f32 = 0f;
    var w2_: f32 = 0f;
    var e1_: f32 = 0f;
    var e2_: f32 = 0f;
    var s1_: vec4<f32> = vec4(0f);
    var s2_: vec4<f32> = vec4(0f);
    var h1_: vec2<f32> = vec2<f32>(-9f, 0f);
    var h2_: vec2<f32>;
    var h3_: vec2<f32>;
    var sh0_: f32 = 0f;
    var light: vec2<f32>;
    var j: i32 = 0i;
    var i_1: i32;
    var o: vec2<f32>;
    var c_11: vec2<f32>;
    var cur_4: vec4<f32>;
    var lift_4: f32;
    var up_1: f32;
    var sc: f32;
    var away: vec2<f32>;
    var q: vec2<f32>;
    var e_3: f32;
    var d_3: vec2<f32>;
    var blur: f32;
    var sdist: f32;
    var cs: vec2<f32>;
    var cov: f32;
    var z_2: f32;
    var s: vec2<f32>;
    var h_2: vec2<f32>;
    var before: f32;
    var after: f32;
    var k_5: i32;
    var b_10: vec2<f32>;
    var k_6: i32;
    var b_11: vec2<f32>;
    var turn: f32;
    var local_12: f32;
    var local_13: f32;
    var local_14: f32;
    var w_2: f32;
    var l: vec2<f32>;
    var src_2: vec4<f32>;
    var sh1_: f32;
    var sh2_: f32;
    var k_7: f32 = 0.55f;
    var col: vec4<f32>;

    uv_1 = uv;
    let _e25 = glt_ratio;
    if (_e25 >= 1f) {
        let _e28 = nl;
        let _e29 = nl;
        let _e30 = glt_ratio;
        local_11 = vec2<f32>(_e28, clamp(floor(((_e29 / _e30) + 0.5f)), 2f, glt_MAX_TILES));
    } else {
        let _e38 = nl;
        let _e39 = glt_ratio;
        let _e46 = nl;
        local_11 = vec2<f32>(clamp(floor(((_e38 * _e39) + 0.5f)), 2f, glt_MAX_TILES), _e46);
    }
    let _e49 = local_11;
    n_6 = _e49;
    let _e51 = glt_ratio;
    let _e54 = n_6;
    cell = (vec2<f32>(_e51, 1f) / _e54);
    let _e57 = uv_1;
    let _e58 = glt_ratio;
    x = (_e57 * vec2<f32>(_e58, 1f));
    let _e63 = uv_1;
    let _e64 = n_6;
    let _e69 = n_6;
    here = clamp(floor((_e63 * _e64)), vec2(0f), (_e69 - vec2(1f)));
    let _e76 = glt_progress;
    let _e83 = glt_progress;
    open = (smoothstep(0f, glt_OPEN, _e76) * (1f - smoothstep(0.85f, 1f, _e83)));
    let _e92 = open;
    let _e94 = cell;
    let _e96 = cell;
    g = ((0.05f * _e92) * min(_e94.x, _e96.y));
    let _e102 = cell;
    let _e105 = g;
    let _e111 = g;
    hb = vec2<f32>((((0.5f * _e102) - vec2((0.5f * _e105))) + vec2((glt_EDGE * max((1f - ((0.5f * _e111) / glt_EDGE)), 0f)))));
    let _e123 = g;
    rad = (0.6f * _e123);
    let _e141 = gapK;
    let _e145 = n_6;
    let _e147 = n_6;
    sd = (0.86f / ((((3f * _e141) + 1f) + (glt_WAVE * ((_e145.x + _e147.y) - 2f))) + glt_JITTER));
    let _e157 = sd;
    let _e158 = sd;
    let _e159 = gapK;
    sw_4 = vec2<f32>(_e157, (_e158 * _e159));
    let _e171 = cell;
    let _e173 = cell;
    reach_2 = (0.70000005f + (0.006f / min(_e171.x, _e173.y)));
    let _e212 = h1_;
    h2_ = _e212;
    let _e214 = h1_;
    h3_ = _e214;
    let _e222 = cell;
    let _e224 = cell;
    light = (vec2<f32>(0.45f, -0.75f) * min(_e222.x, _e224.y));
    loop {
        let _e231 = j;
        if !((_e231 < 5i)) {
            break;
        }
        {
            i_1 = 0i;
            loop {
                let _e240 = i_1;
                if !((_e240 < 5i)) {
                    break;
                }
                {
                    let _e247 = i_1;
                    let _e251 = j;
                    o = vec2<f32>((f32(_e247) - 2f), (f32(_e251) - 2f));
                    let _e257 = here;
                    let _e258 = o;
                    c_11 = (_e257 + _e258);
                    let _e261 = c_11;
                    let _e265 = c_11;
                    let _e270 = c_11;
                    let _e272 = n_6;
                    let _e276 = c_11;
                    let _e278 = n_6;
                    let _e282 = uv_1;
                    let _e283 = n_6;
                    let _e285 = c_11;
                    let _e290 = reach_2;
                    let _e291 = glt_outOfReach((((_e282 * _e283) - _e285) - vec2(0.5f)), _e290);
                    if (((((_e261.x < 0f) || (_e265.y < 0f)) || (_e270.x >= _e272.x)) || (_e276.y >= _e278.y)) || _e291) {
                        continue;
                    }
                    let _e293 = c_11;
                    let _e294 = n_6;
                    let _e295 = sw_4;
                    let _e296 = glt_currentSwap(_e293, _e294, _e295);
                    cur_4 = _e296;
                    let _e298 = c_11;
                    let _e299 = cur_4;
                    let _e300 = glt_swapLift(_e298, _e299);
                    lift_4 = _e300;
                    let _e302 = lift_4;
                    up_1 = max(_e302, 0f);
                    let _e307 = up_1;
                    let _e310 = lift_4;
                    sc = ((1f + (glt_GROW * _e307)) - (glt_SINK * max(-(_e310), 0f)));
                    let _e317 = x;
                    let _e318 = c_11;
                    let _e319 = cur_4;
                    let _e320 = lift_4;
                    let _e321 = glt_swapPos(_e318, _e319, _e320);
                    let _e322 = cell;
                    away = (_e317 - (_e321 * _e322));
                    let _e326 = away;
                    let _e327 = sc;
                    q = (_e326 / vec2(_e327));
                    let _e331 = q;
                    let _e332 = hb;
                    let _e333 = rad;
                    let _e334 = glt_boxDist(_e331, _e332, _e333);
                    let _e336 = sc;
                    e_3 = (-(_e334) * _e336);
                    let _e339 = away;
                    let _e340 = light;
                    let _e342 = g;
                    let _e344 = cell;
                    let _e346 = cell;
                    let _e351 = up_1;
                    d_3 = (_e339 - (_e340 * (((0.15f * _e342) / min(_e344.x, _e346.y)) + (0.06f * _e351))));
                    let _e359 = g;
                    let _e363 = up_1;
                    let _e365 = cell;
                    let _e367 = cell;
                    blur = ((0.003f + (0.25f * _e359)) + ((0.04f * _e363) * min(_e365.x, _e367.y)));
                    let _e373 = d_3;
                    let _e374 = hb;
                    let _e375 = sc;
                    let _e377 = rad;
                    let _e378 = glt_boxDist(_e373, (_e374 * _e375), _e377);
                    sdist = _e378;
                    let _e380 = lift_4;
                    let _e382 = blur;
                    let _e384 = blur;
                    let _e385 = sdist;
                    let _e390 = up_1;
                    cs = vec2<f32>(_e380, ((1f - smoothstep(-(_e382), _e384, _e385)) * (0.75f - (0.25f * _e390))));
                    let _e396 = sh0_;
                    let _e397 = cs;
                    sh0_ = max(_e396, _e397.y);
                    let _e400 = cs;
                    if (_e400.y > 0f) {
                        {
                            let _e404 = cs;
                            let _e405 = h1_;
                            let _e406 = glt_above(_e404, _e405);
                            if _e406 {
                                {
                                    let _e407 = h2_;
                                    h3_ = _e407;
                                    let _e408 = h1_;
                                    h2_ = _e408;
                                    let _e409 = cs;
                                    h1_ = _e409;
                                }
                            } else {
                                let _e410 = cs;
                                let _e411 = h2_;
                                let _e412 = glt_above(_e410, _e411);
                                if _e412 {
                                    {
                                        let _e413 = h2_;
                                        h3_ = _e413;
                                        let _e414 = cs;
                                        h2_ = _e414;
                                    }
                                } else {
                                    let _e415 = cs;
                                    let _e416 = h3_;
                                    let _e417 = glt_above(_e415, _e416);
                                    if _e417 {
                                        let _e418 = cs;
                                        h3_ = _e418;
                                    }
                                }
                            }
                        }
                    }
                    let _e419 = e_3;
                    cov = clamp(((_e419 / glt_EDGE) + 0.5f), 0f, 1f);
                    let _e427 = lift_4;
                    let _e429 = cov;
                    z_2 = (_e427 + (0.001f * _e429));
                    let _e433 = cov;
                    let _e436 = z_2;
                    let _e437 = z2_;
                    if ((_e433 <= 0f) || (_e436 <= _e437)) {
                        continue;
                    }
                    let _e440 = c_11;
                    s = _e440;
                    let _e442 = c_11;
                    h_2 = _e442;
                    before = 0f;
                    after = 0f;
                    k_5 = 3i;
                    loop {
                        let _e452 = k_5;
                        if !((_e452 >= 0i)) {
                            break;
                        }
                        {
                            let _e459 = k_5;
                            let _e461 = cur_4;
                            if (f32(_e459) < _e461.x) {
                                {
                                    let _e464 = s;
                                    let _e465 = k_5;
                                    let _e467 = n_6;
                                    let _e468 = glt_partner(_e464, f32(_e465), _e467);
                                    b_10 = _e468;
                                    let _e470 = b_10;
                                    let _e471 = s;
                                    let _e472 = glt_differ(_e470, _e471);
                                    if _e472 {
                                        let _e473 = before;
                                        before = (_e473 + 1f);
                                    }
                                    let _e476 = b_10;
                                    s = _e476;
                                }
                            }
                        }
                        continuing {
                            let _e456 = k_5;
                            k_5 = (_e456 - 1i);
                        }
                    }
                    k_6 = 0i;
                    loop {
                        let _e479 = k_6;
                        if !((_e479 < glt_ROUNDS)) {
                            break;
                        }
                        {
                            let _e485 = k_6;
                            let _e487 = cur_4;
                            if (f32(_e485) >= _e487.x) {
                                {
                                    let _e490 = h_2;
                                    let _e491 = k_6;
                                    let _e493 = n_6;
                                    let _e494 = glt_partner(_e490, f32(_e491), _e493);
                                    b_11 = _e494;
                                    let _e496 = b_11;
                                    let _e497 = h_2;
                                    let _e498 = glt_differ(_e496, _e497);
                                    if _e498 {
                                        let _e499 = after;
                                        after = (_e499 + 1f);
                                    }
                                    let _e502 = b_11;
                                    h_2 = _e502;
                                }
                            }
                        }
                        continuing {
                            let _e482 = k_6;
                            k_6 = (_e482 + 1i);
                        }
                    }
                    let _e503 = h_2;
                    let _e507 = glt_hash12_((_e503 + vec2(21.3f)));
                    let _e508 = before;
                    let _e509 = after;
                    turn = floor((_e507 * (_e508 + _e509)));
                    let _e514 = before;
                    let _e515 = after;
                    if ((_e514 + _e515) < 0.5f) {
                        let _e527 = glt_progress;
                        local_14 = smoothstep(0.7f, 0.93f, _e527);
                    } else {
                        let _e529 = before;
                        let _e530 = turn;
                        if (_e529 > _e530) {
                            local_13 = 1f;
                        } else {
                            let _e533 = before;
                            let _e534 = turn;
                            if (_e533 == _e534) {
                                let _e538 = cur_4;
                                local_12 = smoothstep(0.35f, 0.65f, _e538.y);
                            } else {
                                local_12 = 0f;
                            }
                            let _e543 = local_12;
                            local_13 = _e543;
                        }
                        let _e545 = local_13;
                        local_14 = _e545;
                    }
                    let _e547 = local_14;
                    w_2 = _e547;
                    let _e549 = q;
                    let _e550 = cell;
                    l = ((_e549 / _e550) + vec2(0.5f));
                    let _e556 = s;
                    let _e557 = l;
                    let _e559 = n_6;
                    let _e560 = ((_e556 + _e557) / _e559);
                    let _e561 = h_2;
                    let _e562 = l;
                    let _e564 = n_6;
                    let _e565 = ((_e561 + _e562) / _e564);
                    src_2 = vec4<f32>(_e560.x, _e560.y, _e565.x, _e565.y);
                    let _e572 = z_2;
                    let _e573 = z1_;
                    if (_e572 > _e573) {
                        {
                            let _e575 = z1_;
                            z2_ = _e575;
                            let _e576 = m1_;
                            m2_ = _e576;
                            let _e577 = l1_;
                            l2_ = _e577;
                            let _e578 = w1_;
                            w2_ = _e578;
                            let _e579 = e1_;
                            e2_ = _e579;
                            let _e580 = s1_;
                            s2_ = _e580;
                            let _e581 = z_2;
                            z1_ = _e581;
                            let _e582 = cov;
                            m1_ = _e582;
                            let _e583 = lift_4;
                            l1_ = _e583;
                            let _e584 = w_2;
                            w1_ = _e584;
                            let _e585 = e_3;
                            e1_ = _e585;
                            let _e586 = src_2;
                            s1_ = _e586;
                        }
                    } else {
                        {
                            let _e587 = z_2;
                            z2_ = _e587;
                            let _e588 = cov;
                            m2_ = _e588;
                            let _e589 = lift_4;
                            l2_ = _e589;
                            let _e590 = w_2;
                            w2_ = _e590;
                            let _e591 = e_3;
                            e2_ = _e591;
                            let _e592 = src_2;
                            s2_ = _e592;
                        }
                    }
                }
                continuing {
                    let _e244 = i_1;
                    i_1 = (_e244 + 1i);
                }
            }
        }
        continuing {
            let _e235 = j;
            j = (_e235 + 1i);
        }
    }
    let _e593 = h1_;
    let _e594 = z1_;
    let _e595 = glt_shadowOn(_e593, _e594);
    sh1_ = _e595;
    let _e597 = h1_;
    let _e598 = z2_;
    let _e599 = glt_shadowOn(_e597, _e598);
    sh2_ = _e599;
    let _e601 = sh1_;
    let _e602 = h2_;
    let _e603 = z1_;
    let _e604 = glt_shadowOn(_e602, _e603);
    let _e605 = h3_;
    let _e606 = z1_;
    let _e607 = glt_shadowOn(_e605, _e606);
    sh1_ = max(_e601, max(_e604, _e607));
    let _e610 = sh2_;
    let _e611 = h2_;
    let _e612 = z2_;
    let _e613 = glt_shadowOn(_e611, _e612);
    let _e614 = h3_;
    let _e615 = z2_;
    let _e616 = glt_shadowOn(_e614, _e615);
    sh2_ = max(_e610, max(_e613, _e616));
    let _e631 = k_7;
    let _e632 = sh0_;
    let _e635 = (vec3<f32>(0.07f, 0.07f, 0.08f) * (1f - (_e631 * _e632)));
    col = vec4<f32>(_e635.x, _e635.y, _e635.z, 1f);
    let _e646 = m2_;
    let _e649 = m1_;
    if ((_e646 > 0f) && (_e649 < 1f)) {
        let _e653 = col;
        let _e654 = s2_;
        let _e655 = w2_;
        let _e656 = l2_;
        let _e657 = e2_;
        let _e658 = k_7;
        let _e659 = sh2_;
        let _e661 = glt_tileColor(_e654, _e655, _e656, _e657, (_e658 * _e659));
        let _e662 = m2_;
        col = mix(_e653, _e661, vec4(_e662));
    }
    let _e665 = m1_;
    if (_e665 > 0f) {
        let _e668 = col;
        let _e669 = s1_;
        let _e670 = w1_;
        let _e671 = l1_;
        let _e672 = e1_;
        let _e673 = k_7;
        let _e674 = sh1_;
        let _e676 = glt_tileColor(_e669, _e670, _e671, _e672, (_e673 * _e674));
        let _e677 = m1_;
        col = mix(_e668, _e676, vec4(_e677));
    }
    let _e680 = col;
    return _e680;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
