// SPDX-License-Identifier: MIT
// Donut from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_PI: f32 = 3.1415927f;

const glt_CAM: f32 = 3f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

var<private> glt_k1_: f32;

var<private> glt_k2_: f32;

var<private> glt_ang: f32;

var<private> glt_shiftX: f32;

var<private> glt_lift: f32;

var<private> glt_seamA: f32;

var<private> glt_seamB: f32;

var<private> glt_size: vec2<f32>;

var<private> glt_wrap: vec2<f32>;

var<private> glt_portrait: bool;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_toLocal(q: vec2<f32>) -> vec2<f32> {
    var q_1: vec2<f32>;
    var local: vec2<f32>;

    q_1 = q;
    let _e17 = glt_portrait;
    if _e17 {
        let _e18 = q_1;
        let _e20 = q_1;
        local = vec2<f32>(_e18.y, -(_e20.x));
    } else {
        let _e24 = q_1;
        local = _e24;
    }
    let _e26 = local;
    return _e26;
}

fn glt_angleOf(q_2: vec2<f32>) -> f32 {
    var q_3: vec2<f32>;
    var w: f32;
    var w2_: f32;

    q_3 = q_2;
    let _e17 = q_3;
    let _e21 = q_3;
    let _e25 = q_3;
    if ((_e17.y > 0f) && (abs(_e21.x) < (0.25f * _e25.y))) {
        {
            let _e30 = q_3;
            let _e32 = q_3;
            w = (_e30.x / _e32.y);
            let _e36 = w;
            let _e37 = w;
            w2_ = (_e36 * _e37);
            let _e40 = w;
            let _e42 = w2_;
            let _e46 = w2_;
            let _e48 = w2_;
            return (_e40 * (1f - (_e42 * (0.33333334f - (_e46 * (0.2f - (_e48 / 7f)))))));
        }
    }
    let _e57 = q_3;
    let _e61 = q_3;
    return atan2((_e57.x + 0.0000001f), _e61.y);
}

fn glt_unbend(p_4: vec3<f32>) -> vec3<f32> {
    var p_5: vec3<f32>;
    var c: f32;
    var s: f32;
    var st: vec2<f32>;
    var R: f32;
    var q_4: vec2<f32>;
    var vn: vec2<f32>;
    var R_1: f32;
    var q_5: vec2<f32>;

    p_5 = p_4;
    let _e18 = p_5;
    let _e20 = glt_shiftX;
    p_5.x = (_e18.x - _e20);
    let _e22 = glt_ang;
    c = cos(_e22);
    let _e25 = glt_ang;
    s = sin(_e25);
    let _e28 = p_5;
    let _e30 = c;
    let _e31 = s;
    let _e32 = s;
    let _e34 = c;
    let _e38 = p_5;
    let _e40 = (mat2x2<f32>(vec2<f32>(_e30, _e31), vec2<f32>(-(_e32), _e34)) * _e38.xy);
    p_5.x = _e40.x;
    p_5.y = _e40.y;
    let _e45 = p_5;
    let _e47 = p_5;
    let _e49 = glt_toLocal(_e47.xy);
    p_5.x = _e49.x;
    p_5.y = _e49.y;
    let _e55 = p_5;
    let _e57 = glt_lift;
    p_5.y = (_e55.y + _e57);
    let _e59 = p_5;
    st = _e59.xy;
    let _e62 = glt_k2_;
    if (_e62 > 0.001f) {
        {
            let _e66 = glt_k2_;
            R = (1f / _e66);
            let _e69 = p_5;
            let _e71 = R;
            let _e72 = p_5;
            q_4 = vec2<f32>(_e69.x, (_e71 - _e72.y));
            let _e77 = q_4;
            let _e78 = glt_angleOf(_e77);
            let _e79 = R;
            let _e81 = R;
            let _e82 = q_4;
            st = vec2<f32>((_e78 * _e79), (_e81 - length(_e82)));
        }
    }
    let _e86 = st;
    let _e88 = p_5;
    vn = vec2<f32>(_e86.y, _e88.z);
    let _e92 = glt_k1_;
    if (_e92 > 0.001f) {
        {
            let _e96 = glt_k1_;
            R_1 = (1f / _e96);
            let _e99 = st;
            let _e101 = p_5;
            let _e103 = R_1;
            q_5 = vec2<f32>(_e99.y, (_e101.z + _e103));
            let _e107 = q_5;
            let _e108 = glt_angleOf(_e107);
            let _e109 = R_1;
            let _e111 = q_5;
            let _e113 = R_1;
            vn = vec2<f32>((_e108 * _e109), (length(_e111) - _e113));
        }
    }
    let _e116 = st;
    let _e118 = vn;
    let _e120 = vn;
    return vec3<f32>(_e116.x, _e118.x, _e120.y);
}

fn glt_sdf(p_6: vec3<f32>) -> f32 {
    var p_7: vec3<f32>;
    var u: vec3<f32>;
    var o: vec2<f32>;

    p_7 = p_6;
    let _e17 = p_7;
    let _e18 = glt_unbend(_e17);
    u = _e18;
    let _e20 = u;
    let _e24 = glt_size;
    o = max((abs(_e20.xy) - (0.5f * _e24)), vec2(0f));
    let _e31 = o;
    let _e32 = u;
    return length(vec3<f32>(_e31.x, _e31.y, _e32.z));
}

fn glt_sheet(l: vec2<f32>) -> vec4<f32> {
    var l_1: vec2<f32>;
    var sw: vec2<f32>;
    var inset: vec2<f32>;
    var local_1: vec2<f32>;
    var q_6: vec2<f32>;

    l_1 = l;
    let _e17 = glt_seamB;
    let _e18 = glt_seamA;
    sw = vec2<f32>(_e17, _e18);
    let _e22 = glt_size;
    let _e23 = glt_wrap;
    let _e24 = sw;
    let _e28 = sw;
    inset = ((0.5f * mix(_e22, _e23, _e24)) - (0.012f * _e28));
    let _e32 = l_1;
    let _e33 = inset;
    let _e35 = inset;
    l_1 = clamp(_e32, -(_e33), _e35);
    let _e37 = glt_portrait;
    if _e37 {
        let _e38 = l_1;
        let _e41 = l_1;
        local_1 = vec2<f32>(-(_e38.y), _e41.x);
    } else {
        let _e44 = l_1;
        local_1 = _e44;
    }
    let _e46 = local_1;
    q_6 = _e46;
    let _e48 = q_6;
    let _e49 = glt_ratio;
    let _e56 = glt_getFromColor(((_e48 / vec2<f32>(_e49, 1f)) + vec2(0.5f)));
    return _e56;
}

fn glt_sheetSeamless(l_2: vec2<f32>) -> vec4<f32> {
    var l_3: vec2<f32>;
    var d: vec2<f32>;
    var w_1: vec2<f32>;
    var o_1: vec2<f32>;

    l_3 = l_2;
    let _e18 = glt_wrap;
    let _e20 = l_3;
    d = ((0.5f * _e18) - abs(_e20));
    let _e28 = d;
    let _e35 = glt_seamB;
    let _e36 = glt_seamA;
    w_1 = ((0.5f * (vec2(1f) - smoothstep(vec2(0f), vec2(0.06f), _e28))) * vec2<f32>(_e35, _e36));
    let _e40 = l_3;
    let _e41 = l_3;
    let _e43 = glt_wrap;
    o_1 = (_e40 - (sign(_e41) * _e43));
    let _e47 = l_3;
    let _e48 = glt_sheet(_e47);
    let _e49 = o_1;
    let _e51 = l_3;
    let _e54 = glt_sheet(vec2<f32>(_e49.x, _e51.y));
    let _e55 = w_1;
    let _e59 = l_3;
    let _e61 = o_1;
    let _e64 = glt_sheet(vec2<f32>(_e59.x, _e61.y));
    let _e65 = o_1;
    let _e66 = glt_sheet(_e65);
    let _e67 = w_1;
    let _e71 = w_1;
    return mix(mix(_e48, _e54, vec4(_e55.x)), mix(_e64, _e66, vec4(_e67.x)), vec4(_e71.y));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var local_2: vec2<f32>;
    var t: f32;
    var a1_: f32;
    var a2_: f32;
    var a3_: f32;
    var c1_: f32;
    var c2_: f32;
    var R_2: f32;
    var ro: vec3<f32> = vec3<f32>(0f, 0f, 3f);
    var rd: vec3<f32>;
    var h: f32 = 2.5f;
    var minD: f32 = 1000f;
    var hit: bool = false;
    var i: i32 = 0i;
    var d_1: f32;
    var bg: vec4<f32>;
    var j: i32 = 0i;
    var p_8: vec3<f32>;
    var u_1: vec3<f32>;
    var e: vec2<f32> = vec2<f32>(0.001f, 0f);
    var n: vec3<f32>;
    var c_1: vec4<f32>;
    var front: bool;
    var L: vec3<f32> = vec3<f32>(-0.32444286f, 0.4866643f, 0.81110716f);
    var diff: f32;
    var spec: f32;
    var bendAmt: f32;
    var shade: f32;
    var aa: f32 = 0.0075f;
    var ex: f32;
    var ey: f32;

    uv_1 = uv;
    let _e17 = glt_ratio;
    glt_portrait = (_e17 < 1f);
    let _e20 = glt_portrait;
    if _e20 {
        let _e22 = glt_ratio;
        local_2 = vec2<f32>(1f, _e22);
    } else {
        let _e24 = glt_ratio;
        local_2 = vec2<f32>(_e24, 1f);
    }
    let _e28 = local_2;
    glt_size = _e28;
    let _e29 = glt_size;
    let _e31 = glt_size;
    let _e34 = glt_size;
    glt_wrap = vec2<f32>(_e29.x, min(_e31.y, (0.6f * _e34.x)));
    let _e39 = glt_progress;
    t = _e39;
    let _e43 = t;
    a1_ = smoothstep(0f, 0.38f, _e43);
    let _e48 = t;
    a2_ = smoothstep(0.28f, 0.62f, _e48);
    let _e53 = t;
    a3_ = smoothstep(0.58f, 1f, _e53);
    let _e58 = a1_;
    c1_ = min(1f, (1.06f * _e58));
    let _e64 = a2_;
    c2_ = min(1f, (1.06f * _e64));
    let _e70 = c1_;
    glt_seamA = smoothstep(0.8f, 1f, _e70);
    let _e74 = c2_;
    glt_seamB = smoothstep(0.8f, 1f, _e74);
    let _e79 = glt_wrap;
    let _e82 = c1_;
    glt_k1_ = ((6.2831855f / _e79.y) * _e82);
    let _e87 = glt_size;
    let _e90 = c2_;
    glt_k2_ = ((6.2831855f / _e87.x) * _e90);
    let _e92 = glt_size;
    let _e94 = glt_wrap;
    R_2 = ((_e92.x + _e94.y) / 6.2831855f);
    let _e102 = a3_;
    let _e103 = a3_;
    let _e106 = glt_ratio;
    let _e109 = R_2;
    glt_shiftX = ((_e102 * _e103) * (((0.5f * _e106) + (1.15f * _e109)) + 0.06f));
    let _e115 = glt_shiftX;
    let _e116 = R_2;
    glt_ang = (_e115 / _e116);
    let _e118 = c2_;
    let _e119 = glt_size;
    glt_lift = ((_e118 * _e119.x) / 6.2831855f);
    let _e131 = uv_1;
    let _e135 = glt_ratio;
    let _e138 = ((_e131 - vec2(0.5f)) * vec2<f32>(_e135, 1f));
    let _e143 = ro;
    rd = normalize((vec3<f32>(_e138.x, _e138.y, 0f) - _e143));
    loop {
        let _e157 = i;
        if !((_e157 < 90i)) {
            break;
        }
        {
            let _e164 = ro;
            let _e165 = rd;
            let _e166 = h;
            let _e169 = glt_sdf((_e164 + (_e165 * _e166)));
            d_1 = _e169;
            let _e171 = minD;
            let _e172 = d_1;
            minD = min(_e171, _e172);
            let _e174 = d_1;
            if (_e174 < 0.0004f) {
                {
                    hit = true;
                    break;
                }
            }
            let _e178 = h;
            let _e179 = d_1;
            h = (_e178 + (_e179 * 0.6f));
            let _e183 = h;
            if (_e183 > 4.5f) {
                break;
            }
        }
        continuing {
            let _e161 = i;
            i = (_e161 + 1i);
        }
    }
    let _e188 = uv_1;
    let _e189 = glt_getToColor(_e188);
    bg = _e189;
    let _e191 = bg;
    let _e193 = bg;
    let _e200 = minD;
    let _e205 = a3_;
    let _e206 = a3_;
    let _e211 = (_e193.xyz * (1f - ((0.5f * (1f - smoothstep(0f, 0.12f, _e200))) * (1f - (_e205 * _e206)))));
    bg.x = _e211.x;
    bg.y = _e211.y;
    bg.z = _e211.z;
    let _e218 = hit;
    if !(_e218) {
        let _e220 = bg;
        return _e220;
    }
    loop {
        let _e223 = j;
        if !((_e223 < 3i)) {
            break;
        }
        let _e230 = h;
        let _e231 = ro;
        let _e232 = rd;
        let _e233 = h;
        let _e236 = glt_sdf((_e231 + (_e232 * _e233)));
        h = (_e230 + _e236);
        continuing {
            let _e227 = j;
            j = (_e227 + 1i);
        }
    }
    let _e238 = ro;
    let _e239 = rd;
    let _e240 = h;
    p_8 = (_e238 + (_e239 * _e240));
    let _e244 = p_8;
    let _e245 = glt_unbend(_e244);
    u_1 = _e245;
    let _e251 = p_8;
    let _e252 = e;
    let _e255 = glt_unbend((_e251 + _e252.xyy));
    let _e257 = p_8;
    let _e258 = e;
    let _e261 = glt_unbend((_e257 - _e258.xyy));
    let _e264 = p_8;
    let _e265 = e;
    let _e268 = glt_unbend((_e264 + _e265.yxy));
    let _e270 = p_8;
    let _e271 = e;
    let _e274 = glt_unbend((_e270 - _e271.yxy));
    let _e277 = p_8;
    let _e278 = e;
    let _e281 = glt_unbend((_e277 + _e278.yyx));
    let _e283 = p_8;
    let _e284 = e;
    let _e287 = glt_unbend((_e283 - _e284.yyx));
    n = normalize(vec3<f32>((_e255.z - _e261.z), (_e268.z - _e274.z), (_e281.z - _e287.z)));
    let _e293 = u_1;
    let _e295 = glt_sheetSeamless(_e293.xy);
    c_1 = _e295;
    let _e297 = n;
    let _e298 = rd;
    front = (dot(_e297, _e298) < 0f);
    let _e303 = front;
    if !(_e303) {
        let _e305 = n;
        n = -(_e305);
    }
    let _e318 = n;
    let _e319 = L;
    diff = max(dot(_e318, _e319), 0f);
    let _e324 = L;
    let _e326 = n;
    let _e328 = rd;
    spec = pow(max(dot(reflect(-(_e324), _e326), -(_e328)), 0f), 30f);
    let _e336 = a1_;
    let _e337 = a2_;
    bendAmt = max(_e336, _e337);
    let _e343 = diff;
    let _e346 = bendAmt;
    shade = mix(1f, (0.4f + (0.75f * _e343)), _e346);
    let _e349 = front;
    if _e349 {
        let _e350 = c_1;
        let _e352 = c_1;
        let _e354 = shade;
        let _e357 = spec;
        let _e359 = bendAmt;
        let _e362 = ((_e352.xyz * _e354) + vec3(((0.3f * _e357) * _e359)));
        c_1.x = _e362.x;
        c_1.y = _e362.y;
        c_1.z = _e362.z;
    } else {
        let _e369 = c_1;
        let _e371 = c_1;
        let _e374 = shade;
        let _e376 = (_e371.xyz * (0.35f * _e374));
        c_1.x = _e376.x;
        c_1.y = _e376.y;
        c_1.z = _e376.z;
    }
    let _e389 = aa;
    let _e391 = glt_size;
    let _e394 = u_1;
    let _e399 = c2_;
    let _e401 = c2_;
    ex = mix(1f, smoothstep(0f, _e389, ((0.5f * _e391.x) - abs(_e394.x))), ((_e399 * (1f - _e401)) * 4f));
    let _e410 = aa;
    let _e412 = glt_size;
    let _e415 = u_1;
    let _e420 = c1_;
    let _e422 = c1_;
    ey = mix(1f, smoothstep(0f, _e410, ((0.5f * _e412.y) - abs(_e415.y))), ((_e420 * (1f - _e422)) * 4f));
    let _e429 = bg;
    let _e430 = c_1;
    let _e431 = ex;
    let _e432 = ey;
    return mix(_e429, _e430, vec4(min(_e431, _e432)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
