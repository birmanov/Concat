// SPDX-License-Identifier: MIT
// FilmLeader from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_count: i32 = 3i;

const glt_wear: f32 = 0.5f;

const glt_leaderColor: vec4<f32> = vec4<f32>(0.8f, 0.78f, 0.74f, 1f);

const glt_inkColor: vec4<f32> = vec4<f32>(0.07f, 0.07f, 0.07f, 1f);

const glt_PI: f32 = 3.1415927f;

const glt_TAU: f32 = 6.2831855f;

const glt_AA: f32 = 0.0015f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash11_(n: f32) -> f32 {
    var n_1: f32;

    n_1 = n;
    let _e12 = n_1;
    n_1 = fract((_e12 * 0.1031f));
    let _e16 = n_1;
    let _e17 = n_1;
    n_1 = (_e16 * (_e17 + 33.33f));
    let _e21 = n_1;
    let _e22 = n_1;
    let _e23 = n_1;
    n_1 = (_e21 * (_e22 + _e23));
    let _e26 = n_1;
    return fract(_e26);
}

fn glt_hash12_(v: vec2<f32>) -> f32 {
    var v_1: vec2<f32>;
    var v3_: vec3<f32>;

    v_1 = v;
    let _e12 = v_1;
    v3_ = fract((vec3<f32>(_e12.xyx) * 0.1031f));
    let _e19 = v3_;
    let _e20 = v3_;
    let _e21 = v3_;
    v3_ = (_e19 + vec3(dot(_e20, (_e21.yzx + vec3(33.33f)))));
    let _e29 = v3_;
    let _e31 = v3_;
    let _e34 = v3_;
    return fract(((_e29.x + _e31.y) * _e34.z));
}

fn glt_segment(p_4: vec2<f32>, a: vec2<f32>, b: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var a_1: vec2<f32>;
    var b_1: vec2<f32>;
    var pa: vec2<f32>;
    var ba: vec2<f32>;

    p_5 = p_4;
    a_1 = a;
    b_1 = b;
    let _e16 = p_5;
    let _e17 = a_1;
    pa = (_e16 - _e17);
    let _e20 = b_1;
    let _e21 = a_1;
    ba = (_e20 - _e21);
    let _e24 = pa;
    let _e25 = ba;
    let _e26 = pa;
    let _e27 = ba;
    let _e29 = ba;
    let _e30 = ba;
    return length((_e24 - (_e25 * clamp((dot(_e26, _e27) / dot(_e29, _e30)), 0f, 1f))));
}

fn glt_arc(p_6: vec2<f32>, c: vec2<f32>, r: f32, mid: f32, halfAngle: f32) -> f32 {
    var p_7: vec2<f32>;
    var c_1: vec2<f32>;
    var r_1: f32;
    var mid_1: f32;
    var halfAngle_1: f32;
    var q: vec2<f32>;
    var t: f32;
    var sc: vec2<f32>;
    var local: f32;

    p_7 = p_6;
    c_1 = c;
    r_1 = r;
    mid_1 = mid;
    halfAngle_1 = halfAngle;
    let _e20 = p_7;
    let _e21 = c_1;
    q = (_e20 - _e21);
    let _e27 = mid_1;
    t = (1.5707964f - _e27);
    let _e30 = q;
    let _e32 = t;
    let _e35 = q;
    let _e37 = t;
    let _e41 = q;
    let _e43 = t;
    let _e46 = q;
    let _e48 = t;
    q = vec2<f32>(((_e30.x * cos(_e32)) - (_e35.y * sin(_e37))), ((_e41.x * sin(_e43)) + (_e46.y * cos(_e48))));
    let _e54 = q;
    q.x = abs(_e54.x);
    let _e57 = halfAngle_1;
    let _e59 = halfAngle_1;
    sc = vec2<f32>(sin(_e57), cos(_e59));
    let _e63 = sc;
    let _e65 = q;
    let _e68 = sc;
    let _e70 = q;
    if ((_e63.y * _e65.x) > (_e68.x * _e70.y)) {
        let _e74 = q;
        let _e75 = sc;
        let _e76 = r_1;
        local = length((_e74 - (_e75 * _e76)));
    } else {
        let _e80 = q;
        let _e82 = r_1;
        local = abs((length(_e80) - _e82));
    }
    let _e86 = local;
    return _e86;
}

fn glt_numeral(p_8: vec2<f32>, n_2: f32) -> f32 {
    var p_9: vec2<f32>;
    var n_3: f32;
    var w: f32 = 0.14f;
    var top: f32;
    var bottom: f32;
    var d: f32;
    var d_1: f32;
    var d_2: f32;
    var d_3: f32;

    p_9 = p_8;
    n_3 = n_2;
    let _e17 = w;
    top = (1f - _e17);
    let _e22 = w;
    bottom = (-1f + _e22);
    let _e25 = n_3;
    if (_e25 < 1.5f) {
        {
            let _e28 = p_9;
            let _e30 = bottom;
            let _e33 = top;
            let _e35 = glt_segment(_e28, vec2<f32>(0.08f, _e30), vec2<f32>(0.08f, _e33));
            let _e36 = p_9;
            let _e38 = top;
            let _e44 = glt_segment(_e36, vec2<f32>(0.08f, _e38), vec2<f32>(-0.32f, 0.62f));
            return min(_e35, _e44);
        }
    }
    let _e46 = n_3;
    if (_e46 < 2.5f) {
        {
            let _e49 = p_9;
            let _e56 = glt_arc(_e49, vec2<f32>(0f, 0.42f), 0.44f, 1.05f, 1.75f);
            d = _e56;
            let _e58 = d;
            let _e59 = p_9;
            let _e65 = bottom;
            let _e67 = glt_segment(_e59, vec2<f32>(0.337f, 0.137f), vec2<f32>(-0.46f, _e65));
            d = min(_e58, _e67);
            let _e69 = d;
            let _e70 = p_9;
            let _e73 = bottom;
            let _e76 = bottom;
            let _e78 = glt_segment(_e70, vec2<f32>(-0.46f, _e73), vec2<f32>(0.5f, _e76));
            return min(_e69, _e78);
        }
    }
    let _e80 = n_3;
    if (_e80 < 3.5f) {
        {
            let _e83 = p_9;
            let _e90 = glt_arc(_e83, vec2<f32>(0f, 0.47f), 0.4f, 0.6f, 2.35f);
            d_1 = _e90;
            let _e92 = d_1;
            let _e93 = p_9;
            let _e102 = glt_arc(_e93, vec2<f32>(0f, -0.42f), 0.46f, -0.6f, 2.35f);
            return min(_e92, _e102);
        }
    }
    let _e104 = n_3;
    if (_e104 < 4.5f) {
        {
            let _e107 = p_9;
            let _e109 = bottom;
            let _e112 = top;
            let _e114 = glt_segment(_e107, vec2<f32>(0.26f, _e109), vec2<f32>(0.26f, _e112));
            d_2 = _e114;
            let _e116 = d_2;
            let _e117 = p_9;
            let _e119 = top;
            let _e126 = glt_segment(_e117, vec2<f32>(0.26f, _e119), vec2<f32>(-0.52f, -0.36f));
            d_2 = min(_e116, _e126);
            let _e128 = d_2;
            let _e129 = p_9;
            let _e139 = glt_segment(_e129, vec2<f32>(-0.52f, -0.36f), vec2<f32>(0.56f, -0.36f));
            return min(_e128, _e139);
        }
    }
    let _e141 = p_9;
    let _e144 = top;
    let _e147 = top;
    let _e149 = glt_segment(_e141, vec2<f32>(-0.36f, _e144), vec2<f32>(0.46f, _e147));
    d_3 = _e149;
    let _e151 = d_3;
    let _e152 = p_9;
    let _e155 = top;
    let _e161 = glt_segment(_e152, vec2<f32>(-0.36f, _e155), vec2<f32>(-0.4f, 0.06f));
    d_3 = min(_e151, _e161);
    let _e163 = d_3;
    let _e164 = p_9;
    let _e173 = glt_arc(_e164, vec2<f32>(0f, -0.4f), 0.52f, -0.09f, 2.5f);
    return min(_e163, _e173);
}

fn glt_leaderFrame(q_1: vec2<f32>, n_4: f32, px: f32) -> vec3<f32> {
    var q_2: vec2<f32>;
    var n_5: f32;
    var px_1: f32;
    var local_1: f32;
    var tone: f32;
    var c_2: vec3<f32>;
    var r_2: f32;
    var aa: f32;
    var ink: f32;
    var d_4: f32;
    var num: f32;
    var disc: f32;

    q_2 = q_1;
    n_5 = n_4;
    px_1 = px;
    let _e16 = n_5;
    if ((_e16 - (floor((_e16 / 2f)) * 2f)) < 0.5f) {
        local_1 = 0.86f;
    } else {
        local_1 = 1f;
    }
    let _e27 = local_1;
    tone = _e27;
    let _e35 = tone;
    c_2 = (vec3<f32>(0.8f, 0.78f, 0.74f) * _e35);
    let _e38 = q_2;
    r_2 = length(_e38);
    let _e41 = px_1;
    aa = (glt_AA * _e41);
    let _e46 = aa;
    let _e49 = aa;
    let _e51 = r_2;
    ink = (1f - smoothstep((0.003f - _e46), (0.003f + _e49), abs((_e51 - 0.31f))));
    let _e58 = ink;
    let _e61 = aa;
    let _e64 = aa;
    let _e66 = r_2;
    ink = max(_e58, (1f - smoothstep((0.0045f - _e61), (0.0045f + _e64), abs((_e66 - 0.37f)))));
    let _e73 = ink;
    let _e76 = aa;
    let _e79 = aa;
    let _e81 = q_2;
    let _e84 = q_2;
    ink = max(_e73, (1f - smoothstep((0.0015f - _e76), (0.0015f + _e79), min(abs(_e81.x), abs(_e84.y)))));
    let _e91 = q_2;
    let _e95 = n_5;
    let _e96 = glt_numeral((_e91 / vec2(0.21f)), _e95);
    d_4 = ((_e96 * 0.21f) - 0.031f);
    let _e103 = aa;
    let _e105 = aa;
    let _e106 = d_4;
    num = (1f - smoothstep(-(_e103), _e105, _e106));
    let _e114 = aa;
    let _e119 = r_2;
    disc = (1f - smoothstep((0.307f - _e114), 0.307f, _e119));
    let _e123 = ink;
    let _e125 = disc;
    let _e128 = num;
    ink = max((_e123 * (1f - _e125)), _e128);
    let _e130 = c_2;
    let _e133 = disc;
    c_2 = (_e130 * (1f + (0.06f * _e133)));
    let _e137 = c_2;
    let _e144 = ink;
    return mix(_e137, vec3<f32>(0.07f, 0.07f, 0.07f), vec3((_e144 * 1f)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var from_: vec4<f32>;
    var to: vec4<f32>;
    var n_6: f32 = 3f;
    var sweeps: f32;
    var e: f32;
    var t_1: f32;
    var k: f32;
    var f: f32;
    var frame: f32;
    var weave: f32 = 0.00075f;
    var jitter: vec2<f32>;
    var s: f32;
    var p_10: vec2<f32>;
    var q_3: vec2<f32>;
    var px_2: f32;
    var ha: f32;
    var dir: vec2<f32>;
    var along: f32;
    var across: f32;
    var local_2: f32;
    var dWedge: f32;
    var behind: f32;
    var ahead: f32;
    var swept: f32;
    var aheadLeader: bool;
    var sweptLeader: bool;
    var local_3: f32;
    var ang: f32;
    var nearCenter: f32;
    var aheadColor: vec3<f32>;
    var aheadAlpha: f32;
    var sweptColor: vec3<f32>;
    var sweptAlpha: f32;
    var c_3: vec3<f32>;
    var a_2: f32;
    var local_4: f32;
    var local_5: f32;
    var onLeader: f32;
    var env: f32;
    var amount: f32;
    var cell: vec2<f32>;
    var i: i32 = 0i;
    var fi: f32;
    var seg: f32;
    var on: f32;
    var x: f32;
    var dx: f32;
    var line: f32;
    var fade: f32;
    var grid: vec2<f32> = vec2<f32>(9f, 6f);
    var dc: vec2<f32>;
    var h: f32;
    var center: vec2<f32>;
    var speck: f32;
    var lamp: f32;
    var handOn: f32;
    var handW: f32;
    var hand: f32;
    var shadow: f32;

    uv_1 = uv;
    let _e12 = uv_1;
    let _e13 = glt_getFromColor(_e12);
    from_ = _e13;
    let _e15 = uv_1;
    let _e16 = glt_getToColor(_e15);
    to = _e16;
    let _e24 = n_6;
    sweeps = (_e24 + 1f);
    let _e28 = glt_progress;
    let _e30 = glt_progress;
    e = (_e28 - ((0.35f * sin((glt_TAU * _e30))) / glt_TAU));
    let _e37 = e;
    let _e38 = sweeps;
    t_1 = (_e37 * _e38);
    let _e41 = t_1;
    let _e43 = sweeps;
    k = min(floor(_e41), (_e43 - 1f));
    let _e48 = t_1;
    let _e49 = k;
    f = (_e48 - _e49);
    let _e52 = glt_progress;
    let _e55 = sweeps;
    frame = floor(((_e52 * 12f) * _e55));
    let _e63 = frame;
    let _e68 = glt_hash11_(((_e63 * 1.3f) + 0.7f));
    let _e71 = frame;
    let _e76 = glt_hash11_(((_e71 * 2.1f) + 5.3f));
    let _e80 = weave;
    jitter = (vec2<f32>((_e68 - 0.5f), (_e76 - 0.5f)) * _e80);
    let _e83 = glt_ratio;
    s = min(_e83, 1f);
    let _e87 = uv_1;
    let _e91 = glt_ratio;
    let _e93 = uv_1;
    p_10 = vec2<f32>(((_e87.x - 0.5f) * _e91), (_e93.y - 0.5f));
    let _e99 = p_10;
    let _e100 = jitter;
    let _e102 = s;
    q_3 = ((_e99 + _e100) / vec2(_e102));
    let _e107 = s;
    px_2 = (1f / _e107);
    let _e110 = f;
    ha = (_e110 * glt_TAU);
    let _e113 = ha;
    let _e115 = ha;
    dir = vec2<f32>(sin(_e113), cos(_e115));
    let _e119 = p_10;
    let _e120 = dir;
    along = dot(_e119, _e120);
    let _e123 = p_10;
    let _e124 = dir;
    let _e127 = dir;
    across = dot(_e123, vec2<f32>(-(_e124.y), _e127.x));
    let _e132 = f;
    if (_e132 <= 0.5f) {
        let _e135 = p_10;
        let _e137 = across;
        local_2 = min(_e135.x, _e137);
    } else {
        let _e139 = p_10;
        let _e141 = across;
        local_2 = max(_e139.x, _e141);
    }
    let _e144 = local_2;
    dWedge = _e144;
    let _e146 = dWedge;
    let _e149 = f;
    let _e155 = f;
    dWedge = (_e146 + (glt_AA * ((smoothstep(0.9f, 1f, _e149) - 1f) + smoothstep(0f, 0.1f, _e155))));
    let _e160 = dWedge;
    behind = clamp(((_e160 / glt_AA) + 0.5f), 0f, 1f);
    let _e168 = k;
    ahead = _e168;
    let _e170 = k;
    swept = (_e170 + 1f);
    let _e174 = ahead;
    aheadLeader = (_e174 > 0.5f);
    let _e178 = swept;
    let _e179 = sweeps;
    sweptLeader = (_e178 < (_e179 - 0.5f));
    let _e184 = p_10;
    let _e185 = p_10;
    if (dot(_e184, _e185) > 0f) {
        let _e189 = p_10;
        let _e191 = p_10;
        local_3 = fract(((atan2(_e189.x, _e191.y) / glt_TAU) + 1f));
    } else {
        local_3 = 0f;
    }
    let _e200 = local_3;
    ang = _e200;
    let _e204 = p_10;
    let _e206 = s;
    nearCenter = smoothstep(0f, 0.05f, (length(_e204) / _e206));
    let _e210 = from_;
    aheadColor = _e210.xyz;
    let _e213 = from_;
    aheadAlpha = _e213.w;
    let _e216 = behind;
    let _e219 = aheadLeader;
    if ((_e216 < 1f) && _e219) {
        {
            let _e221 = q_3;
            let _e222 = n_6;
            let _e223 = ahead;
            let _e227 = px_2;
            let _e228 = glt_leaderFrame(_e221, ((_e222 - _e223) + 1f), _e227);
            let _e231 = f;
            let _e234 = ang;
            let _e242 = nearCenter;
            aheadColor = (_e228 * (1f - ((0.18f * exp(((-(((_e231 + 1f) - _e234)) * glt_TAU) * 2.5f))) * _e242)));
            aheadAlpha = 1f;
        }
    }
    let _e251 = to;
    sweptColor = _e251.xyz;
    let _e254 = to;
    sweptAlpha = _e254.w;
    let _e257 = behind;
    let _e260 = sweptLeader;
    if ((_e257 > 0f) && _e260) {
        {
            let _e262 = q_3;
            let _e263 = n_6;
            let _e264 = swept;
            let _e268 = px_2;
            let _e269 = glt_leaderFrame(_e262, ((_e263 - _e264) + 1f), _e268);
            let _e272 = f;
            let _e273 = ang;
            let _e283 = nearCenter;
            sweptColor = (_e269 * (1f - ((0.18f * exp(((-(max((_e272 - _e273), 0f)) * glt_TAU) * 2.5f))) * _e283)));
            sweptAlpha = 1f;
        }
    }
    let _e292 = aheadColor;
    let _e293 = sweptColor;
    let _e294 = behind;
    c_3 = mix(_e292, _e293, vec3(_e294));
    let _e298 = aheadAlpha;
    let _e299 = sweptAlpha;
    let _e300 = behind;
    a_2 = mix(_e298, _e299, _e300);
    let _e303 = aheadLeader;
    if _e303 {
        local_4 = 1f;
    } else {
        local_4 = 0f;
    }
    let _e307 = local_4;
    let _e308 = sweptLeader;
    if _e308 {
        local_5 = 1f;
    } else {
        local_5 = 0f;
    }
    let _e312 = local_5;
    let _e313 = behind;
    onLeader = mix(_e307, _e312, _e313);
    let _e318 = glt_progress;
    let _e323 = glt_progress;
    env = (smoothstep(0f, 0.1f, _e318) * (1f - smoothstep(0.9f, 1f, _e323)));
    let _e329 = env;
    let _e332 = onLeader;
    amount = (glt_wear * mix((0.35f * _e329), 1f, _e332));
    let _e336 = uv_1;
    let _e337 = glt_ratio;
    cell = floor(((_e336 * vec2<f32>(_e337, 1f)) * 300f));
    let _e345 = c_3;
    let _e346 = cell;
    let _e347 = frame;
    let _e352 = glt_hash12_((_e346 + vec2((_e347 * 37f))));
    let _e357 = amount;
    c_3 = (_e345 + vec3((((_e352 - 0.5f) * 0.09f) * _e357)));
    loop {
        let _e363 = i;
        if !((_e363 < 4i)) {
            break;
        }
        {
            let _e370 = i;
            fi = f32(_e370);
            let _e373 = frame;
            seg = floor((_e373 / 3f));
            let _e379 = seg;
            let _e382 = fi;
            let _e388 = glt_hash11_((((_e379 * 7f) + (_e382 * 13f)) + 1f));
            on = step(0.45f, _e388);
            let _e391 = fi;
            let _e396 = glt_hash11_(((_e391 * 3.7f) + 2f));
            let _e398 = seg;
            let _e399 = fi;
            let _e403 = glt_hash11_((_e398 + (_e399 * 5.1f)));
            x = (_e396 + (0.04f * (_e403 - 0.5f)));
            let _e409 = uv_1;
            let _e411 = x;
            let _e414 = glt_ratio;
            dx = (abs((_e409.x - _e411)) * _e414);
            let _e424 = dx;
            line = (1f - smoothstep(0f, 0.0015499999f, _e424));
            let _e430 = uv_1;
            let _e433 = fi;
            let _e436 = fi;
            let _e440 = seg;
            fade = (0.6f + (0.4f * sin((((_e430.y * (5f + _e433)) + (_e436 * 2f)) + _e440))));
            let _e446 = c_3;
            let _e449 = line;
            let _e450 = on;
            let _e452 = fade;
            let _e456 = amount;
            c_3 = mix(_e446, vec3(1f), vec3(((((_e449 * _e450) * _e452) * 0.55f) * _e456)));
        }
        continuing {
            let _e367 = i;
            i = (_e367 + 1i);
        }
    }
    let _e464 = uv_1;
    let _e465 = grid;
    dc = floor((_e464 * _e465));
    let _e469 = dc;
    let _e470 = frame;
    let _e475 = glt_hash12_((_e469 + vec2((_e470 * 17f))));
    h = _e475;
    let _e477 = dc;
    let _e482 = h;
    let _e483 = dc;
    let _e485 = frame;
    let _e493 = glt_hash12_(((_e483.yx + vec2((_e485 * 11f))) + vec2(3f)));
    let _e497 = grid;
    center = (((_e477 + vec2(0.2f)) + (0.6f * vec2<f32>(_e482, _e493))) / _e497);
    let _e505 = uv_1;
    let _e506 = center;
    let _e508 = glt_ratio;
    let _e514 = h;
    speck = (1f - smoothstep(0.0015f, 0.003f, (length(((_e505 - _e506) * vec2<f32>(_e508, 1f))) - (0.002f * _e514))));
    let _e520 = c_3;
    let _e522 = speck;
    let _e524 = h;
    let _e529 = amount;
    c_3 = (_e520 * (1f - (((_e522 * step(0.9f, _e524)) * 0.85f) * _e529)));
    let _e535 = frame;
    let _e538 = glt_hash11_((_e535 + 0.5f));
    lamp = (1f - ((0.06f * (_e538 - 0.5f)) * glt_wear));
    let _e545 = lamp;
    let _e550 = q_3;
    lamp = (_e545 * (1f - (0.35f * smoothstep(0.35f, 0.95f, length(_e550)))));
    let _e556 = c_3;
    let _e558 = lamp;
    let _e559 = onLeader;
    c_3 = (_e556 * mix(1f, _e558, _e559));
    let _e564 = glt_progress;
    let _e569 = glt_progress;
    handOn = (smoothstep(0f, 0.03f, _e564) * (1f - smoothstep(0.97f, 1f, _e569)));
    let _e575 = s;
    handW = (0.0022f * _e575);
    let _e579 = handW;
    let _e581 = handW;
    let _e583 = across;
    let _e588 = along;
    hand = ((1f - smoothstep((_e579 - glt_AA), (_e581 + glt_AA), abs(_e583))) * step(0f, _e588));
    let _e592 = across;
    let _e597 = s;
    let _e602 = across;
    let _e606 = along;
    shadow = (((exp((-(max(_e592, 0f)) / (0.012f * _e597))) * step(0f, _e602)) * step(0f, _e606)) * 0.35f);
    let _e612 = c_3;
    let _e614 = shadow;
    let _e615 = handOn;
    c_3 = (_e612 * (1f - (_e614 * _e615)));
    let _e619 = c_3;
    let _e626 = hand;
    let _e627 = handOn;
    c_3 = mix(_e619, vec3<f32>(0.07f, 0.07f, 0.07f), vec3(((_e626 * _e627) * 1f)));
    let _e637 = a_2;
    let _e638 = a_2;
    let _e645 = hand;
    let _e646 = handOn;
    a_2 = mix(_e637, max(_e638, 1f), (_e645 * _e646));
    let _e649 = c_3;
    let _e654 = clamp(_e649, vec3(0f), vec3(1f));
    let _e655 = a_2;
    return vec4<f32>(_e654.x, _e654.y, _e654.z, _e655);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
