// SPDX-License-Identifier: MIT
// IceFerns from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_bend: f32 = 1f;

const glt_shine: f32 = 1f;

const glt_size: f32 = 1f;

const glt_FERNS: i32 = 10i;

const glt_TAPS: i32 = 2i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash2_(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e10 = p_5;
    p3_ = fract((vec3<f32>(_e10.xyx) * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e20 = p3_;
    let _e21 = p3_;
    let _e22 = p3_;
    p3_ = (_e20 + vec3(dot(_e21, (_e22.yzx + vec3(33.33f)))));
    let _e30 = p3_;
    let _e32 = p3_;
    let _e35 = p3_;
    return fract(((_e30.xx + _e32.yz) * _e35.zy));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e12 = v_1;
    let _e14 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e12 - (floor((_e12 / _e14)) * _e14)))));
}

fn glt_pm(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e10 = c_1;
    let _e12 = c_1;
    let _e14 = (_e10.xyz * _e12.w);
    let _e15 = c_1;
    return vec4<f32>(_e14.x, _e14.y, _e14.z, _e15.w);
}

fn glt_look(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_6: f32;
    var asp: vec2<f32>;
    var q: vec2<f32>;
    var first: f32 = 9f;
    var edge: f32 = 0f;
    var seam: f32 = 1f;
    var dir: vec2<f32> = vec2(0f);
    var freq: f32 = 18f;
    var i: i32 = 0i;
    var fi: f32;
    var r: vec2<f32>;
    var r2_: vec2<f32>;
    var c_2: vec2<f32>;
    var an: f32;
    var d: vec2<f32>;
    var n: vec2<f32>;
    var x: f32;
    var y: f32;
    var ay: f32;
    var local: f32;
    var sx: f32;
    var local_1: f32;
    var sy: f32;
    var xb: f32;
    var k: f32;
    var f: f32;
    var tooth: f32;
    var off: f32;
    var h: f32;
    var barb: f32;
    var tt: f32;
    var bd: vec2<f32>;
    var s: f32;
    var s2_: f32;
    var p3_1: f32;
    var age: f32;
    var m: f32;
    var e: f32;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var lit: f32;
    var fresh: f32;
    var cold: f32;
    var glint: f32;

    uv_1 = uv;
    let _e10 = glt_progress;
    p_6 = _e10;
    let _e12 = glt_ratio;
    let _e17 = glt_ratio;
    asp = ((vec2<f32>(_e12, 1f) * 1.33f) / vec2(sqrt(_e17)));
    let _e22 = uv_1;
    let _e26 = asp;
    q = ((_e22 - vec2(0.5f)) * _e26);
    loop {
        let _e46 = i;
        if !((_e46 < glt_FERNS)) {
            break;
        }
        {
            let _e52 = i;
            fi = f32(_e52);
            let _e55 = fi;
            let _e58 = glt_hash2_(vec2<f32>(_e55, 4f));
            r = _e58;
            let _e60 = fi;
            let _e63 = glt_hash2_(vec2<f32>(_e60, 14f));
            r2_ = _e63;
            let _e68 = fi;
            let _e76 = asp;
            let _e79 = r;
            c_2 = (((fract((vec2<f32>(0.7549f, 0.5698f) * (_e68 + 1f))) - vec2(0.5f)) * _e76) + (0.2f * (_e79 - vec2(0.5f))));
            let _e87 = r2_;
            let _e96 = r2_;
            an = (((1.0472f * floor((_e87.x * 3f))) + 0.3f) + (0.2f * _e96.y));
            let _e101 = an;
            let _e103 = an;
            d = vec2<f32>(cos(_e101), sin(_e103));
            let _e107 = d;
            let _e110 = d;
            n = vec2<f32>(-(_e107.y), _e110.x);
            let _e114 = q;
            let _e115 = c_2;
            let _e117 = d;
            x = dot((_e114 - _e115), _e117);
            let _e120 = q;
            let _e121 = c_2;
            let _e123 = n;
            y = dot((_e120 - _e121), _e123);
            let _e126 = y;
            ay = abs(_e126);
            let _e129 = x;
            if (_e129 < 0f) {
                local = -1f;
            } else {
                local = 1f;
            }
            let _e136 = local;
            sx = _e136;
            let _e138 = y;
            if (_e138 < 0f) {
                local_1 = -1f;
            } else {
                local_1 = 1f;
            }
            let _e145 = local_1;
            sy = _e145;
            let _e147 = x;
            let _e150 = ay;
            xb = (abs(_e147) - (0.577f * _e150));
            let _e154 = xb;
            let _e155 = freq;
            let _e157 = r;
            k = ((_e154 * _e155) + _e157.y);
            let _e161 = k;
            f = fract(_e161);
            let _e164 = f;
            tooth = abs((_e164 - 0.5f));
            let _e171 = ay;
            off = smoothstep(0f, 0.05f, _e171);
            let _e174 = k;
            let _e177 = sx;
            let _e180 = fi;
            let _e182 = sy;
            let _e186 = glt_hash2_(vec2<f32>((floor(_e174) + (40f * _e177)), (_e180 + (20f * _e182))));
            h = _e186.x;
            let _e189 = ay;
            let _e192 = freq;
            let _e195 = tooth;
            barb = abs((fract((((_e189 * 3f) * _e192) + (1.5f * _e195))) - 0.5f));
            let _e204 = fi;
            let _e206 = xb;
            let _e211 = ay;
            let _e214 = h;
            let _e221 = barb;
            let _e224 = tooth;
            let _e226 = off;
            tt = ((((0.035f * _e204) + (abs(_e206) * 0.3f)) + (_e211 * (0.62f + (0.75f * _e214)))) + (((0.15f + (0.07f * _e221)) * _e224) * _e226));
            let _e230 = tt;
            let _e231 = first;
            if (_e230 < _e231) {
                {
                    let _e233 = tt;
                    first = _e233;
                    let _e235 = d;
                    let _e237 = sx;
                    let _e240 = n;
                    let _e242 = sy;
                    bd = (((0.5f * _e235) * _e237) + ((0.866f * _e240) * _e242));
                    let _e246 = bd;
                    let _e249 = bd;
                    let _e252 = f;
                    let _e257 = n;
                    let _e259 = sy;
                    let _e263 = ay;
                    dir = ((vec2<f32>(-(_e246.y), _e249.x) * (_e252 - 0.5f)) + (((0.35f * _e257) * _e259) * smoothstep(0f, 0.03f, _e263)));
                    let _e267 = ay;
                    seam = min((_e267 * 30f), 1f);
                    let _e274 = tooth;
                    let _e276 = off;
                    edge = (smoothstep(0.4f, 0.5f, _e274) * _e276);
                }
            }
        }
        continuing {
            let _e49 = i;
            i = (_e49 + 1i);
        }
    }
    let _e279 = p_6;
    s = (1f - _e279);
    let _e282 = s;
    let _e283 = s;
    s2_ = (_e282 * _e283);
    let _e286 = p_6;
    let _e287 = p_6;
    let _e289 = p_6;
    p3_1 = ((_e286 * _e287) * _e289);
    let _e293 = p_6;
    let _e296 = p_6;
    let _e298 = s2_;
    let _e300 = s2_;
    let _e304 = p3_1;
    let _e306 = p3_1;
    let _e311 = first;
    age = (((((0.6f * _e293) + (((0.45f * _e296) * _e298) * _e300)) + ((0.2f * _e304) * _e306)) - 0.02f) - _e311);
    let _e316 = age;
    m = smoothstep(0f, 0.006f, _e316);
    let _e322 = p_6;
    e = (1f - smoothstep(0.62f, 1f, _e322));
    let _e326 = uv_1;
    let _e327 = glt_getFromColor(_e326);
    let _e328 = glt_pm(_e327);
    a = _e328;
    let _e330 = uv_1;
    let _e334 = e;
    let _e336 = dir;
    let _e338 = asp;
    let _e341 = glt_mirror((_e330 + (((0.1f * _e334) * _e336) / _e338)));
    let _e342 = glt_getToColor(_e341);
    let _e343 = glt_pm(_e342);
    b = _e343;
    let _e345 = dir;
    lit = dot(normalize((_e345 + vec2(0.0001f))), vec2<f32>(-0.6f, 0.8f));
    let _e356 = age;
    fresh = exp((-(max(_e356, 0f)) * 22f));
    let _e364 = age;
    cold = exp((-(max(_e364, 0f)) * 5f));
    let _e372 = e;
    glint = (glt_shine * _e372);
    let _e375 = b;
    let _e377 = b;
    let _e379 = b;
    let _e389 = cold;
    let _e392 = glint;
    let _e397 = mix(_e377.xyz, vec3(dot(_e379.xyz, vec3<f32>(0.299f, 0.587f, 0.114f))), vec3(min(((0.15f + (0.35f * _e389)) * _e392), 1f)));
    b.x = _e397.x;
    b.y = _e397.y;
    b.z = _e397.z;
    let _e404 = b;
    let _e406 = b;
    let _e409 = glint;
    let _e411 = lit;
    let _e423 = (_e406.xyz * (vec3(1f) + (_e409 * (vec3((0.22f * _e411)) + vec3<f32>(-0.1f, 0.06f, 0.2f)))));
    b.x = _e423.x;
    b.y = _e423.y;
    b.z = _e423.z;
    let _e430 = b;
    let _e432 = b;
    let _e438 = b;
    let _e441 = b;
    let _e444 = glint;
    let _e446 = fresh;
    let _e450 = seam;
    let _e455 = edge;
    let _e459 = cold;
    let _e466 = (_e432.xyz + (((vec3<f32>(0.85f, 0.96f, 1f) * _e438.w) - _e441.xyz) * min((_e444 * ((((0.5f * _e446) + (0.2f * (1f - _e450))) + (0.16f * _e455)) + (0.1f * _e459))), 1f)));
    b.x = _e466.x;
    b.y = _e466.y;
    b.z = _e466.z;
    let _e473 = a;
    let _e474 = b;
    let _e475 = m;
    return mix(_e473, _e474, vec4(_e475));
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var spread: f32;
    var c_3: vec4<f32> = vec4(0f);
    var i_1: i32 = 0i;
    var local_2: vec4<f32>;

    uv_3 = uv_2;
    let _e13 = glt_progress;
    let _e16 = glt_progress;
    spread = (0.0005f * min(1f, ((20f * _e13) * (1f - _e16))));
    loop {
        let _e27 = i_1;
        if !((_e27 < glt_TAPS)) {
            break;
        }
        let _e33 = c_3;
        let _e34 = uv_3;
        let _e35 = i_1;
        let _e39 = spread;
        let _e42 = glt_ratio;
        let _e48 = glt_look((_e34 + (((f32(_e35) - 0.5f) * _e39) * vec2<f32>((1f / _e42), 0.7f))));
        c_3 = (_e33 + _e48);
        continuing {
            let _e30 = i_1;
            i_1 = (_e30 + 1i);
        }
    }
    let _e50 = c_3;
    if (_e50.w > 0f) {
        let _e54 = c_3;
        let _e56 = c_3;
        let _e62 = min((_e54.xyz / vec3(_e56.w)), vec3(1f));
        let _e63 = c_3;
        local_2 = vec4<f32>(_e62.x, _e62.y, _e62.z, (_e63.w / 2f));
    } else {
        local_2 = vec4(0f);
    }
    let _e75 = local_2;
    return _e75;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
