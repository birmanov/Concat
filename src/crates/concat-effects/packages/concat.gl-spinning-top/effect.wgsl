// SPDX-License-Identifier: MIT
// SpinningTop from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_wobble: f32 = 0.5f;

const glt_turns: f32 = 7f;

const glt_PI: f32 = 3.1415927f;

const glt_CAM: f32 = 3f;

const glt_GROUND: f32 = 0.07f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

var<private> glt_a1_: f32;

var<private> glt_c1_: f32;

var<private> glt_rMax: f32;

var<private> glt_hSheet: f32;

var<private> glt_spin: f32;

var<private> glt_tilt: f32;

var<private> glt_prec: f32;

var<private> glt_wRow: f32;

var<private> glt_shift: vec3<f32>;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_profile(v: f32) -> f32 {
    var v_1: f32;
    var s: f32;

    v_1 = v;
    let _e19 = v_1;
    v_1 = clamp(_e19, 0f, 1f);
    let _e23 = v_1;
    s = min((_e23 / 0.6f), 1f);
    let _e31 = s;
    let _e39 = v_1;
    return max(mix((1f - pow((1f - _e31), 1.6f)), 0.08f, smoothstep(0.58f, 0.85f, _e39)), 0.02f);
}

fn glt_widthAt(v_2: f32) -> f32 {
    var v_3: f32;
    var e: f32;

    v_3 = v_2;
    let _e19 = v_3;
    e = clamp((abs((_e19 - 0.6f)) / 0.6f), 0f, 1f);
    let _e33 = glt_rMax;
    let _e35 = v_3;
    let _e36 = glt_profile(_e35);
    let _e38 = glt_ratio;
    let _e42 = glt_a1_;
    let _e46 = e;
    return mix(1f, (((6.2831855f * _e33) * _e36) / _e38), (1f - pow((1f - _e42), (1f + (3f * _e46)))));
}

fn glt_angleOf(q: vec2<f32>) -> f32 {
    var q_1: vec2<f32>;
    var a: vec2<f32>;
    var b: f32;
    var w: f32;
    var w2_: f32;
    var local: f32;

    q_1 = q;
    let _e19 = q_1;
    a = abs(_e19);
    let _e23 = a;
    let _e26 = a;
    if (_e23.x < (0.25f * _e26.y)) {
        {
            let _e30 = a;
            let _e32 = a;
            w = (_e30.x / _e32.y);
            let _e36 = w;
            let _e37 = w;
            w2_ = (_e36 * _e37);
            let _e40 = w;
            let _e42 = w2_;
            let _e46 = w2_;
            let _e48 = w2_;
            b = (_e40 * (1f - (_e42 * (0.33333334f - (_e46 * (0.2f - (_e48 / 7f)))))));
        }
    } else {
        let _e57 = a;
        let _e59 = a;
        if (_e57.x < _e59.y) {
            {
                let _e62 = a;
                let _e64 = a;
                b = atan((_e62.x / _e64.y));
            }
        } else {
            {
                let _e71 = a;
                let _e73 = a;
                b = (1.5707964f - atan((_e71.y / max(_e73.x, 0.000000001f))));
            }
        }
    }
    let _e80 = q_1;
    if (_e80.y < 0f) {
        let _e84 = b;
        b = (glt_PI - _e84);
    }
    let _e86 = q_1;
    if (_e86.x < 0f) {
        let _e90 = b;
        local = -(_e90);
    } else {
        let _e92 = b;
        local = _e92;
    }
    let _e94 = local;
    return _e94;
}

fn glt_rotY(p_4: vec3<f32>, a_1: f32) -> vec3<f32> {
    var p_5: vec3<f32>;
    var a_2: f32;
    var c: f32;
    var s_1: f32;

    p_5 = p_4;
    a_2 = a_1;
    let _e21 = a_2;
    c = cos(_e21);
    let _e24 = a_2;
    s_1 = sin(_e24);
    let _e27 = c;
    let _e28 = p_5;
    let _e31 = s_1;
    let _e32 = p_5;
    let _e36 = p_5;
    let _e38 = s_1;
    let _e40 = p_5;
    let _e43 = c;
    let _e44 = p_5;
    return vec3<f32>(((_e27 * _e28.x) + (_e31 * _e32.z)), _e36.y, ((-(_e38) * _e40.x) + (_e43 * _e44.z)));
}

fn glt_unbend(p_6: vec3<f32>) -> vec3<f32> {
    var p_7: vec3<f32>;
    var base: f32;
    var apex: vec3<f32>;
    var q_2: vec3<f32>;
    var c_1: f32;
    var s_2: f32;
    var v_4: f32;
    var k: f32;
    var zf: f32;
    var sl: f32;
    var lip: f32;
    var R: f32;
    var d: vec2<f32>;

    p_7 = p_6;
    let _e21 = glt_a1_;
    base = (-0.5f + (glt_GROUND * _e21));
    let _e26 = base;
    let _e27 = glt_rMax;
    let _e29 = glt_a1_;
    apex = vec3<f32>(0f, _e26, (-(_e27) * _e29));
    let _e33 = p_7;
    let _e34 = glt_shift;
    let _e36 = apex;
    let _e38 = glt_prec;
    let _e40 = glt_rotY(((_e33 - _e34) - _e36), -(_e38));
    q_2 = _e40;
    let _e42 = glt_tilt;
    c_1 = cos(_e42);
    let _e45 = glt_tilt;
    s_2 = sin(_e45);
    let _e48 = q_2;
    let _e50 = c_1;
    let _e51 = s_2;
    let _e53 = s_2;
    let _e54 = c_1;
    let _e58 = q_2;
    let _e60 = (mat2x2<f32>(vec2<f32>(_e50, -(_e51)), vec2<f32>(_e53, _e54)) * _e58.xy);
    q_2.x = _e60.x;
    q_2.y = _e60.y;
    let _e65 = q_2;
    let _e66 = glt_prec;
    let _e67 = glt_spin;
    let _e69 = glt_rotY(_e65, (_e66 + _e67));
    let _e70 = apex;
    q_2 = (_e69 + _e70);
    let _e72 = q_2;
    let _e74 = base;
    let _e76 = glt_hSheet;
    v_4 = ((_e72.y - _e74) / _e76);
    let _e79 = v_4;
    let _e80 = glt_widthAt(_e79);
    glt_wRow = _e80;
    let _e81 = glt_c1_;
    let _e85 = glt_ratio;
    let _e86 = glt_wRow;
    k = (((_e81 * 2f) * glt_PI) / (_e85 * _e86));
    let _e90 = glt_a1_;
    let _e92 = glt_rMax;
    let _e95 = v_4;
    let _e96 = glt_profile(_e95);
    zf = ((-(_e90) * _e92) * (1f - _e96));
    let _e100 = glt_a1_;
    let _e101 = glt_rMax;
    let _e105 = glt_hSheet;
    sl = (((_e100 * _e101) * 5.2f) / _e105);
    let _e109 = sl;
    let _e110 = sl;
    lip = inverseSqrt((1f + (_e109 * _e110)));
    let _e115 = k;
    if (_e115 < 0.001f) {
        let _e118 = q_2;
        let _e120 = v_4;
        let _e121 = q_2;
        let _e123 = zf;
        let _e125 = lip;
        return vec3<f32>(_e118.x, _e120, ((_e121.z - _e123) * _e125));
    }
    let _e129 = k;
    R = (1f / _e129);
    let _e132 = q_2;
    let _e134 = q_2;
    let _e136 = zf;
    let _e138 = R;
    d = vec2<f32>(_e132.x, ((_e134.z - _e136) + _e138));
    let _e142 = d;
    let _e143 = glt_angleOf(_e142);
    let _e144 = R;
    let _e146 = v_4;
    let _e147 = d;
    let _e149 = R;
    let _e151 = lip;
    return vec3<f32>((_e143 * _e144), _e146, ((length(_e147) - _e149) * _e151));
}

fn glt_sdf(p_8: vec3<f32>) -> f32 {
    var p_9: vec3<f32>;
    var u: vec3<f32>;
    var o: vec2<f32>;

    p_9 = p_8;
    let _e19 = p_9;
    let _e20 = glt_unbend(_e19);
    u = _e20;
    let _e22 = u;
    let _e30 = glt_ratio;
    let _e32 = glt_wRow;
    let _e41 = glt_hSheet;
    o = (max((abs((_e22.xy - vec2<f32>(0f, 0.5f))) - vec2<f32>(((0.5f * _e30) * _e32), 0.5f)), vec2(0f)) * vec2<f32>(1f, _e41));
    let _e45 = o;
    let _e46 = u;
    return length(vec3<f32>(_e45.x, _e45.y, _e46.z));
}

fn glt_sheet(s_3: f32, v_5: f32) -> vec4<f32> {
    var s_4: f32;
    var v_6: f32;
    var local_1: f32;
    var o_1: f32;
    var m: f32;
    var inset: vec2<f32>;

    s_4 = s_3;
    v_6 = v_5;
    let _e21 = s_4;
    if (_e21 < 0.5f) {
        let _e24 = s_4;
        local_1 = (_e24 + 1f);
    } else {
        let _e27 = s_4;
        local_1 = (_e27 - 1f);
    }
    let _e31 = local_1;
    o_1 = _e31;
    let _e37 = s_4;
    let _e39 = s_4;
    let _e47 = glt_c1_;
    m = ((0.5f * (1f - smoothstep(0f, 0.05f, min(_e37, (1f - _e39))))) * smoothstep(0.9f, 1f, _e47));
    let _e52 = m;
    inset = vec2<f32>((0.004f * _e52), 0f);
    let _e57 = s_4;
    let _e58 = v_6;
    let _e60 = inset;
    let _e62 = inset;
    let _e66 = glt_getFromColor(clamp(vec2<f32>(_e57, _e58), _e60, (vec2(1f) - _e62)));
    let _e67 = o_1;
    let _e68 = v_6;
    let _e70 = inset;
    let _e72 = inset;
    let _e76 = glt_getFromColor(clamp(vec2<f32>(_e67, _e68), _e70, (vec2(1f) - _e72)));
    let _e77 = m;
    return mix(_e66, _e76, vec4(_e77));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t: f32;
    var a2_: f32;
    var a3_: f32;
    var x2_: f32;
    var x3_: f32;
    var da2_: f32;
    var da3_: f32;
    var omega: f32;
    var hop: f32;
    var ro: vec3<f32> = vec3<f32>(0f, 1.1f, 3f);
    var rd: vec3<f32>;
    var hd: f32;
    var hEnd: f32;
    var minD: f32 = 1000f;
    var hit: bool = false;
    var i: i32 = 0i;
    var d_1: f32;
    var bg: vec4<f32>;
    var shadowAmt: f32;
    var foot: vec3<f32>;
    var fs: vec2<f32>;
    var fd: vec2<f32>;
    var contact: f32;
    var j: i32 = 0i;
    var p_10: vec3<f32>;
    var u_1: vec3<f32>;
    var w_1: f32;
    var e_1: vec2<f32> = vec2<f32>(0.001f, 0f);
    var n: vec3<f32>;
    var front: bool;
    var s0_: f32;
    var blur: f32;
    var c_2: vec4<f32> = vec4(0f);
    var tw: f32 = 0f;
    var j_1: i32 = 0i;
    var f: f32;
    var wt: f32;
    var s_5: f32;
    var local_2: f32;
    var L: vec3<f32> = vec3<f32>(-0.37904903f, 0.5306686f, 0.75809807f);
    var diff: f32;
    var spec: f32;
    var shade: f32;
    var aa: f32 = 0.0075f;
    var ex: f32;
    var ey: f32;

    uv_1 = uv;
    let _e19 = glt_progress;
    t = _e19;
    let _e23 = t;
    glt_a1_ = smoothstep(0f, 0.3f, _e23);
    let _e27 = glt_a1_;
    glt_c1_ = min(1f, (1.06f * _e27));
    let _e32 = t;
    a2_ = smoothstep(0.2f, 0.75f, _e32);
    let _e37 = t;
    a3_ = smoothstep(0.6f, 1f, _e37);
    let _e43 = glt_ratio;
    glt_rMax = (0.27f * min(1f, (1.4f * _e43)));
    let _e49 = glt_rMax;
    let _e51 = glt_a1_;
    glt_hSheet = mix(1f, (2.6f * _e49), _e51);
    let _e58 = a2_;
    let _e60 = a2_;
    let _e63 = a3_;
    glt_spin = (((43.9823f * _e58) * _e60) + (8f * _e63));
    let _e66 = t;
    x2_ = clamp(((_e66 - 0.2f) / 0.55f), 0f, 1f);
    let _e75 = t;
    x3_ = clamp(((_e75 - 0.6f) / 0.4f), 0f, 1f);
    let _e85 = x2_;
    let _e88 = x2_;
    da2_ = (((6f * _e85) * (1f - _e88)) / 0.55f);
    let _e95 = x3_;
    let _e98 = x3_;
    da3_ = (((6f * _e95) * (1f - _e98)) / 0.4f);
    let _e109 = a2_;
    let _e111 = da2_;
    let _e114 = da3_;
    omega = (((87.9646f * _e109) * _e111) + (8f * _e114));
    let _e119 = a2_;
    let _e121 = a2_;
    let _e124 = a3_;
    glt_prec = (((9f * _e119) * _e121) + (3f * _e124));
    let _e130 = a2_;
    let _e132 = a2_;
    let _e135 = a3_;
    let _e139 = a3_;
    let _e141 = a3_;
    glt_tilt = ((((0.15f * _e130) * _e132) * (1f - _e135)) + ((0.45f * _e139) * _e141));
    let _e145 = a3_;
    let _e153 = a3_;
    hop = ((0.05f * abs(sin(((_e145 * 3f) * glt_PI)))) * (1f - _e153));
    let _e157 = a3_;
    let _e158 = a3_;
    let _e161 = glt_ratio;
    let _e164 = glt_rMax;
    let _e170 = hop;
    glt_shift = vec3<f32>(((_e157 * _e158) * (((0.5f * _e161) + (2.5f * _e164)) + 0.5f)), _e170, 0f);
    let _e178 = uv_1;
    let _e182 = glt_ratio;
    let _e185 = ((_e178 - vec2(0.5f)) * vec2<f32>(_e182, 1f));
    let _e190 = ro;
    rd = normalize((vec3<f32>(_e185.x, _e185.y, 0f) - _e190));
    let _e197 = rd;
    hd = (2.4f / -(_e197.z));
    let _e205 = rd;
    hEnd = (4.2f / -(_e205.z));
    loop {
        let _e216 = i;
        if !((_e216 < 100i)) {
            break;
        }
        {
            let _e223 = ro;
            let _e224 = rd;
            let _e225 = hd;
            let _e228 = glt_sdf((_e223 + (_e224 * _e225)));
            d_1 = _e228;
            let _e230 = minD;
            let _e231 = d_1;
            minD = min(_e230, _e231);
            let _e233 = d_1;
            if (_e233 < 0.0004f) {
                {
                    hit = true;
                    break;
                }
            }
            let _e237 = hd;
            let _e238 = d_1;
            hd = (_e237 + (_e238 * 0.9f));
            let _e242 = hd;
            let _e243 = hEnd;
            if (_e242 > _e243) {
                break;
            }
        }
        continuing {
            let _e220 = i;
            i = (_e220 + 1i);
        }
    }
    let _e245 = uv_1;
    let _e246 = glt_getToColor(_e245);
    bg = _e246;
    let _e248 = glt_a1_;
    let _e250 = a3_;
    shadowAmt = (_e248 * (1f - _e250));
    let _e254 = glt_shift;
    let _e258 = glt_a1_;
    let _e261 = glt_rMax;
    foot = vec3<f32>(_e254.x, (-0.5f + (glt_GROUND * _e258)), -(_e261));
    let _e265 = ro;
    let _e266 = foot;
    let _e267 = ro;
    let _e269 = foot;
    fs = (_e265 + ((_e266 - _e267) * (glt_CAM / (glt_CAM - _e269.z)))).xy;
    let _e277 = uv_1;
    let _e281 = glt_ratio;
    let _e285 = fs;
    let _e288 = glt_rMax;
    let _e293 = glt_rMax;
    fd = (((((_e277 - vec2(0.5f)) * vec2<f32>(_e281, 1f)) - _e285) - vec2<f32>((0.5f * _e288), 0f)) / vec2<f32>((_e293 * 1.4f), 0.04f));
    let _e300 = fd;
    let _e301 = fd;
    let _e307 = glt_shift;
    contact = (exp(-(dot(_e300, _e301))) / (1f + (20f * _e307.y)));
    let _e313 = bg;
    let _e315 = bg;
    let _e322 = minD;
    let _e327 = contact;
    let _e330 = shadowAmt;
    let _e333 = (_e315.xyz * (1f - (((0.25f * (1f - smoothstep(0f, 0.08f, _e322))) + (0.5f * _e327)) * _e330)));
    bg.x = _e333.x;
    bg.y = _e333.y;
    bg.z = _e333.z;
    let _e340 = hit;
    if !(_e340) {
        let _e342 = bg;
        return _e342;
    }
    loop {
        let _e345 = j;
        if !((_e345 < 3i)) {
            break;
        }
        let _e352 = hd;
        let _e353 = ro;
        let _e354 = rd;
        let _e355 = hd;
        let _e358 = glt_sdf((_e353 + (_e354 * _e355)));
        hd = (_e352 + _e358);
        continuing {
            let _e349 = j;
            j = (_e349 + 1i);
        }
    }
    let _e360 = ro;
    let _e361 = rd;
    let _e362 = hd;
    p_10 = (_e360 + (_e361 * _e362));
    let _e366 = p_10;
    let _e367 = glt_unbend(_e366);
    u_1 = _e367;
    let _e369 = glt_wRow;
    w_1 = _e369;
    let _e375 = p_10;
    let _e376 = e_1;
    let _e379 = glt_unbend((_e375 + _e376.xyy));
    let _e381 = p_10;
    let _e382 = e_1;
    let _e385 = glt_unbend((_e381 - _e382.xyy));
    let _e388 = p_10;
    let _e389 = e_1;
    let _e392 = glt_unbend((_e388 + _e389.yxy));
    let _e394 = p_10;
    let _e395 = e_1;
    let _e398 = glt_unbend((_e394 - _e395.yxy));
    let _e401 = p_10;
    let _e402 = e_1;
    let _e405 = glt_unbend((_e401 + _e402.yyx));
    let _e407 = p_10;
    let _e408 = e_1;
    let _e411 = glt_unbend((_e407 - _e408.yyx));
    n = normalize(vec3<f32>((_e379.z - _e385.z), (_e392.z - _e398.z), (_e405.z - _e411.z)));
    let _e417 = n;
    let _e418 = rd;
    front = (dot(_e417, _e418) < 0f);
    let _e423 = front;
    if !(_e423) {
        let _e425 = n;
        n = -(_e425);
    }
    let _e427 = u_1;
    let _e429 = glt_ratio;
    let _e430 = w_1;
    s0_ = ((_e427.x / (_e429 * _e430)) + 0.5f);
    let _e436 = omega;
    let _e447 = glt_c1_;
    blur = (min(((_e436 / 6.2831855f) * 0.012f), 0.4f) * smoothstep(0.9f, 1f, _e447));
    loop {
        let _e458 = j_1;
        if !((_e458 < 12i)) {
            break;
        }
        {
            let _e465 = j_1;
            f = (f32(_e465) / 11f);
            let _e472 = f;
            wt = (1f - (0.8f * _e472));
            let _e476 = s0_;
            let _e477 = blur;
            let _e478 = f;
            s_5 = (_e476 - (_e477 * _e478));
            let _e482 = s_5;
            if (_e482 < 0f) {
                let _e485 = s_5;
                local_2 = (_e485 + 1f);
            } else {
                let _e488 = s_5;
                local_2 = _e488;
            }
            let _e490 = local_2;
            s_5 = _e490;
            let _e491 = c_2;
            let _e492 = s_5;
            let _e493 = u_1;
            let _e495 = glt_sheet(_e492, _e493.y);
            let _e496 = wt;
            c_2 = (_e491 + (_e495 * _e496));
            let _e499 = tw;
            let _e500 = wt;
            tw = (_e499 + _e500);
            let _e502 = blur;
            if (_e502 == 0f) {
                break;
            }
        }
        continuing {
            let _e462 = j_1;
            j_1 = (_e462 + 1i);
        }
    }
    let _e505 = c_2;
    let _e506 = tw;
    c_2 = (_e505 / vec4(_e506));
    let _e520 = n;
    let _e521 = L;
    diff = max(dot(_e520, _e521), 0f);
    let _e526 = L;
    let _e528 = n;
    let _e530 = rd;
    spec = pow(max(dot(reflect(-(_e526), _e528), -(_e530)), 0f), 24f);
    let _e541 = diff;
    let _e544 = glt_a1_;
    shade = mix(1f, (0.45f + (0.7f * _e541)), _e544);
    let _e547 = front;
    if _e547 {
        let _e548 = c_2;
        let _e550 = c_2;
        let _e552 = shade;
        let _e555 = spec;
        let _e557 = glt_a1_;
        let _e559 = c_2;
        let _e563 = ((_e550.xyz * _e552) + vec3((((0.35f * _e555) * _e557) * _e559.w)));
        c_2.x = _e563.x;
        c_2.y = _e563.y;
        c_2.z = _e563.z;
    } else {
        let _e570 = c_2;
        let _e572 = c_2;
        let _e575 = shade;
        let _e577 = (_e572.xyz * (0.35f * _e575));
        c_2.x = _e577.x;
        c_2.y = _e577.y;
        c_2.z = _e577.z;
    }
    let _e590 = aa;
    let _e592 = glt_ratio;
    let _e594 = w_1;
    let _e596 = u_1;
    let _e601 = glt_c1_;
    let _e603 = glt_c1_;
    ex = mix(1f, smoothstep(0f, _e590, (((0.5f * _e592) * _e594) - abs(_e596.x))), ((_e601 * (1f - _e603)) * 4f));
    let _e612 = aa;
    let _e613 = glt_hSheet;
    let _e616 = u_1;
    let _e623 = glt_a1_;
    ey = mix(1f, smoothstep(0f, (_e612 / _e613), (0.5f - abs((_e616.y - 0.5f)))), min((_e623 * 4f), 1f));
    let _e630 = bg;
    let _e631 = c_2;
    let _e632 = ex;
    let _e633 = ey;
    return mix(_e630, _e631, vec4(min(_e632, _e633)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
