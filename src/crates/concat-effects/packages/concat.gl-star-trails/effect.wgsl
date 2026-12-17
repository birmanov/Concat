// SPDX-License-Identifier: MIT
// StarTrails from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_turn: f32 = 1f;

const glt_density: f32 = 1f;

const glt_glow: f32 = 1f;

const glt_pole: vec2<f32> = vec2<f32>(0.5f, 0.58f);

const glt_TAPS: i32 = 13i;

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
    var q: vec3<f32>;

    p_5 = p_4;
    let _e10 = p_5;
    q = fract((vec3<f32>(_e10.xyx) * 0.1031f));
    let _e17 = q;
    let _e18 = q;
    let _e19 = q;
    q = (_e17 + vec3(dot(_e18, (_e19.yzx + vec3(33.33f)))));
    let _e27 = q;
    let _e29 = q;
    let _e32 = q;
    return fract(((_e27.x + _e29.y) * _e32.z));
}

fn glt_mirrored(u: vec2<f32>) -> vec2<f32> {
    var u_1: vec2<f32>;

    u_1 = u;
    let _e12 = u_1;
    let _e14 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e12 - (floor((_e12 / _e14)) * _e14)))));
}

fn glt_rot(v: vec2<f32>, a: f32) -> vec2<f32> {
    var v_1: vec2<f32>;
    var a_1: f32;
    var c: f32;
    var s: f32;

    v_1 = v;
    a_1 = a;
    let _e12 = a_1;
    c = cos(_e12);
    let _e15 = a_1;
    s = sin(_e15);
    let _e18 = v_1;
    let _e20 = c;
    let _e22 = v_1;
    let _e24 = s;
    let _e27 = v_1;
    let _e29 = s;
    let _e31 = v_1;
    let _e33 = c;
    return vec2<f32>(((_e18.x * _e20) - (_e22.y * _e24)), ((_e27.x * _e29) + (_e31.y * _e33)));
}

fn glt_premultiplied(c_1: vec4<f32>) -> vec4<f32> {
    var c_2: vec4<f32>;

    c_2 = c_1;
    let _e10 = c_2;
    let _e12 = c_2;
    let _e14 = (_e10.xyz * _e12.w);
    let _e15 = c_2;
    return vec4<f32>(_e14.x, _e14.y, _e14.z, _e15.w);
}

fn glt_fromAt(v_2: vec2<f32>) -> vec4<f32> {
    var v_3: vec2<f32>;

    v_3 = v_2;
    let _e10 = v_3;
    let _e11 = glt_ratio;
    let _e16 = glt_mirrored(((_e10 / vec2<f32>(_e11, 1f)) + glt_pole));
    let _e17 = glt_getFromColor(_e16);
    let _e18 = glt_premultiplied(_e17);
    return _e18;
}

fn glt_toAt(v_4: vec2<f32>) -> vec4<f32> {
    var v_5: vec2<f32>;

    v_5 = v_4;
    let _e10 = v_5;
    let _e11 = glt_ratio;
    let _e16 = glt_mirrored(((_e10 / vec2<f32>(_e11, 1f)) + glt_pole));
    let _e17 = glt_getToColor(_e16);
    let _e18 = glt_premultiplied(_e17);
    return _e18;
}

fn glt_incoming(a_2: f32) -> f32 {
    var a_3: f32;

    a_3 = a_2;
    let _e12 = a_3;
    return smoothstep(0.3f, 0.7f, _e12);
}

fn glt_burn(c_3: vec4<f32>, k: f32) -> f32 {
    var c_4: vec4<f32>;
    var k_1: f32;

    c_4 = c_3;
    k_1 = k;
    let _e14 = k_1;
    let _e16 = c_4;
    let _e18 = c_4;
    return (1f + (((2.5f * _e14) * dot(_e16.xyz, _e18.xyz)) / 3f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var head: f32;
    var tail: f32;
    var k_2: f32;
    var d: vec2<f32>;
    var r: f32;
    var f: vec2<f32>;
    var g: vec2<f32>;
    var shift: f32;
    var sum: vec4<f32> = vec4(0f);
    var total: f32 = 0f;
    var i: i32 = 0i;
    var u_2: f32;
    var a_4: f32;
    var c_5: vec4<f32>;
    var w: f32;
    var col: vec4<f32>;
    var e: vec2<f32>;
    var middle: f32;
    var reach: f32;
    var l: i32 = 0i;
    var local: f32;
    var w_1: f32;
    var ring: f32;
    var x: f32;
    var rim: f32;
    var best: f32;
    var at: f32;
    var home: vec2<f32>;
    var j: i32;
    var id: vec2<f32>;
    var rc: f32;
    var ta: f32;
    var q_1: vec2<f32>;
    var local_1: f32;
    var off: f32;
    var on: f32;
    var dist: f32;
    var mag: f32;
    var wide: f32;
    var aged: f32;
    var lit: f32;
    var local_2: f32;
    var c_6: vec4<f32>;

    uv_1 = uv;
    let _e12 = glt_progress;
    head = smoothstep(0f, 0.76f, _e12);
    let _e17 = glt_progress;
    tail = smoothstep(0.24f, 1f, _e17);
    let _e22 = head;
    let _e23 = tail;
    k_2 = smoothstep(0.03f, 0.45f, (_e22 - _e23));
    let _e27 = uv_1;
    let _e29 = glt_ratio;
    d = ((_e27 - glt_pole) * vec2<f32>(_e29, 1f));
    let _e34 = d;
    r = length(_e34);
    let _e37 = tail;
    let _e38 = head;
    f = min(vec2<f32>(_e37, _e38), vec2(0.7f));
    let _e44 = tail;
    let _e45 = head;
    g = max(vec2<f32>(_e44, _e45), vec2(0.3f));
    let _e52 = f;
    let _e54 = f;
    f.y = max(_e52.y, (_e54.x + 0.00001f));
    let _e60 = g;
    let _e62 = g;
    g.y = max(_e60.y, (_e62.x + 0.00001f));
    let _e67 = r;
    let _e73 = glt_hash(vec2<f32>(floor((_e67 * 300f)), 7f));
    shift = _e73;
    loop {
        let _e82 = i;
        if !((_e82 < glt_TAPS)) {
            break;
        }
        {
            let _e88 = i;
            let _e90 = shift;
            u_2 = ((f32(_e88) + _e90) / 13f);
            let _e96 = f;
            let _e98 = f;
            let _e100 = u_2;
            a_4 = mix(_e96.x, _e98.y, _e100);
            let _e103 = d;
            let _e104 = a_4;
            let _e107 = glt_rot(_e103, (-(_e104) * glt_turn));
            let _e108 = glt_fromAt(_e107);
            c_5 = _e108;
            let _e110 = f;
            let _e112 = f;
            let _e116 = a_4;
            let _e117 = glt_incoming(_e116);
            let _e120 = c_5;
            let _e121 = k_2;
            let _e122 = glt_burn(_e120, _e121);
            w = (((_e110.y - _e112.x) * (1f - _e117)) * _e122);
            let _e125 = sum;
            let _e126 = w;
            let _e127 = c_5;
            sum = (_e125 + (_e126 * _e127));
            let _e130 = total;
            let _e131 = w;
            total = (_e130 + _e131);
            let _e133 = g;
            let _e135 = g;
            let _e137 = u_2;
            a_4 = mix(_e133.x, _e135.y, _e137);
            let _e139 = d;
            let _e141 = a_4;
            let _e144 = glt_rot(_e139, ((1f - _e141) * glt_turn));
            let _e145 = glt_toAt(_e144);
            c_5 = _e145;
            let _e146 = g;
            let _e148 = g;
            let _e151 = a_4;
            let _e152 = glt_incoming(_e151);
            let _e154 = c_5;
            let _e155 = k_2;
            let _e156 = glt_burn(_e154, _e155);
            w = (((_e146.y - _e148.x) * _e152) * _e156);
            let _e158 = sum;
            let _e159 = w;
            let _e160 = c_5;
            sum = (_e158 + (_e159 * _e160));
            let _e163 = total;
            let _e164 = w;
            total = (_e163 + _e164);
        }
        continuing {
            let _e85 = i;
            i = (_e85 + 1i);
        }
    }
    let _e166 = sum;
    let _e167 = total;
    col = (_e166 / vec4(_e167));
    let _e171 = col;
    if (_e171.w <= 0f) {
        return vec4(0f);
    }
    let _e177 = col;
    let _e179 = col;
    let _e183 = k_2;
    let _e186 = (_e179.xyz * (1f - (0.45f * _e183)));
    col.x = _e186.x;
    col.y = _e186.y;
    col.z = _e186.z;
    let _e193 = d;
    let _e194 = r;
    e = (_e193 / vec2(max(_e194, 0.0001f)));
    let _e201 = head;
    let _e202 = tail;
    middle = ((0.5f * (_e201 + _e202)) * glt_turn);
    let _e208 = head;
    let _e209 = tail;
    reach = ((0.5f * (_e208 - _e209)) * 1f);
    loop {
        let _e218 = l;
        if !((_e218 < 2i)) {
            break;
        }
        {
            let _e225 = l;
            if (_e225 == 0i) {
                local = 0.014f;
            } else {
                local = 0.027f;
            }
            let _e231 = local;
            w_1 = (_e231 / 1f);
            let _e237 = r;
            let _e238 = w_1;
            ring = floor((_e237 / _e238));
            let _e242 = r;
            let _e243 = w_1;
            let _e245 = ring;
            x = ((_e242 / _e243) - _e245);
            let _e250 = x;
            let _e252 = x;
            rim = smoothstep(0f, 0.2f, min(_e250, (1f - _e252)));
            best = 0f;
            at = 0f;
            home = vec2(0f);
            j = 0i;
            loop {
                let _e266 = j;
                if !((_e266 < 6i)) {
                    break;
                }
                {
                    let _e273 = ring;
                    let _e275 = l;
                    let _e279 = j;
                    id = vec2<f32>((_e273 + (400f * f32(_e275))), f32(_e279));
                    let _e283 = ring;
                    let _e287 = id;
                    let _e291 = glt_hash((_e287 + vec2(5f)));
                    let _e294 = w_1;
                    rc = (((_e283 + 0.3f) + (0.4f * _e291)) * _e294);
                    let _e298 = j;
                    let _e300 = id;
                    let _e301 = glt_hash(_e300);
                    ta = ((6.2831855f * (f32(_e298) + _e301)) / 6f);
                    let _e307 = e;
                    let _e308 = ta;
                    let _e310 = middle;
                    let _e312 = glt_rot(_e307, (-(_e308) - _e310));
                    q_1 = _e312;
                    let _e314 = q_1;
                    if (_e314.x < -0.9f) {
                        local_1 = 3f;
                    } else {
                        let _e320 = q_1;
                        let _e322 = q_1;
                        local_1 = atan2(_e320.y, _e322.x);
                    }
                    let _e326 = local_1;
                    off = _e326;
                    let _e328 = off;
                    let _e329 = reach;
                    let _e331 = reach;
                    on = clamp(_e328, -(_e329), _e331);
                    let _e334 = r;
                    let _e335 = rc;
                    let _e337 = off;
                    let _e338 = on;
                    let _e340 = r;
                    dist = length(vec2<f32>((_e334 - _e335), ((_e337 - _e338) * _e340)));
                    let _e345 = id;
                    let _e349 = glt_hash((_e345 + vec2(31f)));
                    mag = _e349;
                    let _e351 = w_1;
                    let _e354 = mag;
                    let _e355 = mag;
                    wide = (_e351 * mix(0.1f, 0.24f, (_e354 * _e355)));
                    let _e364 = on;
                    let _e369 = reach;
                    aged = mix(0.4f, 1f, (0.5f + (((0.5f * _e364) * 1f) / max(_e369, 0.0001f))));
                    let _e376 = dist;
                    let _e378 = dist;
                    let _e380 = wide;
                    let _e381 = wide;
                    let _e387 = mag;
                    let _e391 = aged;
                    let _e393 = rim;
                    lit = (((exp(((-(_e376) * _e378) / (_e380 * _e381))) * (0.3f + (0.9f * _e387))) * _e391) * _e393);
                    let _e396 = lit;
                    let _e397 = best;
                    if (_e396 > _e397) {
                        {
                            let _e399 = lit;
                            best = _e399;
                            let _e400 = on;
                            at = _e400;
                            let _e401 = rc;
                            let _e402 = ta;
                            let _e404 = ta;
                            home = (_e401 * vec2<f32>(cos(_e402), sin(_e404)));
                        }
                    }
                }
                continuing {
                    let _e270 = j;
                    j = (_e270 + 1i);
                }
            }
            let _e408 = home;
            let _e409 = glt_fromAt(_e408);
            let _e410 = home;
            let _e411 = glt_rot(_e410, glt_turn);
            let _e412 = glt_toAt(_e411);
            let _e414 = head;
            let _e415 = tail;
            let _e418 = at;
            if false {
                local_2 = 0.001f;
            } else {
                local_2 = glt_turn;
            }
            let _e425 = local_2;
            let _e428 = glt_incoming(((0.5f * (_e414 + _e415)) + (_e418 / _e425)));
            c_6 = mix(_e409, _e412, vec4(_e428));
            let _e432 = col;
            let _e434 = col;
            let _e436 = k_2;
            let _e438 = best;
            let _e440 = c_6;
            let _e445 = c_6;
            let _e453 = (_e434.xyz + ((((_e436 * glt_glow) * _e438) * _e440.xyz) * (0.5f + (1.1f * dot(_e445.xyz, vec3(0.333f))))));
            col.x = _e453.x;
            col.y = _e453.y;
            col.z = _e453.z;
        }
        continuing {
            let _e222 = l;
            l = (_e222 + 1i);
        }
    }
    let _e460 = col;
    let _e462 = col;
    let _e468 = min((_e460.xyz / vec3(_e462.w)), vec3(1f));
    let _e469 = col;
    return vec4<f32>(_e468.x, _e468.y, _e468.z, _e469.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
