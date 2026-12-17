// SPDX-License-Identifier: MIT
// FurShake from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_fur: f32 = 0.13f;

const glt_density: f32 = 80f;

const glt_shake: f32 = 0.6f;

const glt_TAU: f32 = 6.2831855f;

const glt_LAYERS: i32 = 18i;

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
    p3_ = (_e20 + vec3(dot(_e21, (_e22.yzx + vec3(7.31f)))));
    let _e30 = p3_;
    let _e32 = p3_;
    let _e35 = p3_;
    return fract(((_e30.xx + _e32.yz) * _e35.zy));
}

fn glt_noise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e10 = p_7;
    i = floor(_e10);
    let _e13 = p_7;
    let _e14 = i;
    f = (_e13 - _e14);
    let _e17 = f;
    let _e18 = f;
    let _e22 = f;
    f = ((_e17 * _e18) * (vec2(3f) - (2f * _e22)));
    let _e27 = i;
    let _e28 = glt_hash2_(_e27);
    let _e30 = i;
    let _e35 = glt_hash2_((_e30 + vec2<f32>(1f, 0f)));
    let _e37 = f;
    let _e40 = i;
    let _e45 = glt_hash2_((_e40 + vec2<f32>(0f, 1f)));
    let _e47 = i;
    let _e52 = glt_hash2_((_e47 + vec2<f32>(1f, 1f)));
    let _e54 = f;
    let _e57 = f;
    return mix(mix(_e28.x, _e35.x, _e37.x), mix(_e45.x, _e52.x, _e54.x), _e57.y);
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e12 = v_1;
    let _e14 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e12 - (floor((_e12 / _e14)) * _e14)))));
}

fn glt_image(st: vec2<f32>, s: f32) -> vec4<f32> {
    var st_1: vec2<f32>;
    var s_1: f32;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var c: vec4<f32>;
    var local: vec4<f32>;

    st_1 = st;
    s_1 = s;
    let _e12 = st_1;
    let _e13 = glt_getFromColor(_e12);
    a = _e13;
    let _e15 = st_1;
    let _e16 = glt_getToColor(_e15);
    b = _e16;
    let _e18 = a;
    let _e20 = a;
    let _e22 = (_e18.xyz * _e20.w);
    let _e23 = a;
    let _e29 = b;
    let _e31 = b;
    let _e33 = (_e29.xyz * _e31.w);
    let _e34 = b;
    let _e40 = s_1;
    c = mix(vec4<f32>(_e22.x, _e22.y, _e22.z, _e23.w), vec4<f32>(_e33.x, _e33.y, _e33.z, _e34.w), vec4(_e40));
    let _e44 = c;
    if (_e44.w > 0f) {
        let _e48 = c;
        let _e50 = c;
        let _e53 = (_e48.xyz / vec3(_e50.w));
        let _e54 = c;
        local = vec4<f32>(_e53.x, _e53.y, _e53.z, _e54.w);
    } else {
        local = vec4(0f);
    }
    let _e63 = local;
    return _e63;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_8: f32;
    var asp: vec2<f32>;
    var g: f32;
    var e: f32;
    var ph: f32;
    var q: vec2<f32>;
    var lag: f32;
    var roll: f32;
    var whip: f32;
    var lie: vec2<f32>;
    var n: f32 = 80f;
    var cover: f32 = 0f;
    var hh: f32 = 0f;
    var across: f32 = 0f;
    var tuft: f32 = 0f;
    var id: f32 = 0f;
    var shift: vec2<f32> = vec2(0f);
    var i_1: i32 = 0i;
    var h: f32;
    var at: vec2<f32>;
    var cl: vec2<f32>;
    var dc: vec2<f32>;
    var g2_: vec2<f32>;
    var row: f32;
    var slide: f32;
    var c_1: vec2<f32>;
    var r2_: vec2<f32>;
    var o: vec2<f32>;
    var len: f32;
    var rad: f32;
    var v_2: vec2<f32>;
    var m: f32;
    var root: vec2<f32>;
    var st_2: vec2<f32>;
    var when: f32;
    var clock: f32;
    var s_2: f32;
    var col: vec4<f32>;
    var lit: f32;
    var sheen: f32;
    var furry: vec3<f32>;

    uv_1 = uv;
    let _e10 = glt_progress;
    p_8 = _e10;
    let _e12 = glt_ratio;
    asp = vec2<f32>(_e12, 1f);
    let _e18 = p_8;
    let _e23 = p_8;
    g = (smoothstep(0f, 0.24f, _e18) * (1f - smoothstep(0.74f, 1f, _e23)));
    let _e30 = p_8;
    let _e35 = p_8;
    e = (smoothstep(0.14f, 0.36f, _e30) * (1f - smoothstep(0.6f, 0.88f, _e35)));
    let _e43 = p_8;
    ph = (15.707964f * _e43);
    let _e46 = uv_1;
    let _e50 = asp;
    q = ((_e46 - vec2(0.5f)) * _e50);
    let _e54 = q;
    lag = (1.5f * _e54.y);
    let _e58 = e;
    let _e60 = ph;
    let _e61 = lag;
    roll = ((glt_shake * _e58) * sin((_e60 + _e61)));
    let _e66 = e;
    let _e68 = ph;
    let _e69 = lag;
    whip = ((glt_shake * _e66) * sin(((_e68 + _e69) - 1.1f)));
    let _e77 = q;
    let _e80 = roll;
    q.x = (_e77.x - (0.09f * _e80));
    let _e84 = q;
    let _e89 = e;
    let _e91 = ph;
    let _e92 = lag;
    let _e96 = q;
    q.y = (_e84.y - (((0.018000001f * _e89) * cos((_e91 + _e92))) * _e96.x));
    let _e101 = q;
    let _e107 = glt_noise(((_e101 * 2.3f) + vec2(11f)));
    let _e114 = q;
    let _e120 = glt_noise(((_e114 * 2f) + vec2(7f)));
    lie = vec2<f32>((1.1f * (_e107 - 0.5f)), (-0.75f + (0.5f * (_e120 - 0.5f))));
    let _e128 = lie;
    let _e131 = whip;
    lie.x = (_e128.x + (1.5f * _e131));
    let _e134 = lie;
    let _e137 = g;
    lie = (_e134 * (glt_fur * mix(0.4f, 1f, _e137)));
    loop {
        let _e160 = i_1;
        if !((_e160 < glt_LAYERS)) {
            break;
        }
        {
            let _e167 = i_1;
            h = (1f - ((f32(_e167) + 0.5f) / 18f));
            let _e176 = q;
            let _e177 = lie;
            let _e178 = h;
            let _e180 = h;
            at = (_e176 - ((_e177 * _e178) * sqrt(_e180)));
            let _e185 = at;
            let _e186 = n;
            cl = floor(((_e185 * _e186) / vec2(7f)));
            let _e193 = at;
            let _e194 = cl;
            let _e199 = cl;
            let _e203 = glt_hash2_((_e199 + vec2(103f)));
            let _e208 = n;
            dc = (_e193 - ((((_e194 + vec2(0.25f)) + (0.5f * _e203)) * 7f) / vec2(_e208)));
            let _e213 = at;
            let _e214 = dc;
            let _e217 = h;
            let _e219 = h;
            at = (_e213 + (((_e214 * 0.45f) * _e217) * _e219));
            let _e222 = at;
            let _e223 = n;
            g2_ = (_e222 * _e223);
            let _e226 = g2_;
            row = floor(_e226.y);
            let _e230 = row;
            let _e233 = glt_hash2_(vec2<f32>(_e230, 57f));
            slide = _e233.x;
            let _e237 = g2_;
            let _e239 = slide;
            g2_.x = (_e237.x + _e239);
            let _e241 = g2_;
            c_1 = floor(_e241);
            let _e244 = c_1;
            let _e248 = glt_hash2_((_e244 + vec2(31f)));
            r2_ = _e248;
            let _e250 = g2_;
            let _e251 = c_1;
            let _e257 = r2_;
            o = (((_e250 - _e251) - vec2(0.3f)) - (0.4f * _e257));
            let _e263 = r2_;
            let _e267 = r2_;
            len = (0.5f + (0.5f * fract(((_e263.x * 7.3f) + (_e267.y * 3.1f)))));
            let _e278 = h;
            let _e279 = len;
            rad = (0.62f * (1f - (_e278 / _e279)));
            let _e284 = rad;
            if (_e284 > 0f) {
                {
                    let _e287 = lie;
                    let _e288 = n;
                    let _e292 = h;
                    v_2 = ((((_e287 * _e288) * 1.5f) * sqrt(_e292)) / vec2(18f));
                    let _e300 = o;
                    let _e301 = v_2;
                    let _e302 = o;
                    let _e303 = v_2;
                    let _e305 = v_2;
                    let _e306 = v_2;
                    o = (_e300 - (_e301 * clamp((dot(_e302, _e303) / max(dot(_e305, _e306), 0.00001f)), -0.5f, 0.5f)));
                    let _e318 = cover;
                    let _e321 = rad;
                    let _e322 = o;
                    let _e334 = rad;
                    m = (((1f - _e318) * clamp((0.5f + ((_e321 - length(_e322)) * 6f)), 0f, 1f)) * smoothstep(0f, 0.1f, _e334));
                    let _e338 = cover;
                    let _e339 = m;
                    cover = (_e338 + _e339);
                    let _e341 = hh;
                    let _e342 = m;
                    let _e343 = h;
                    hh = (_e341 + (_e342 * _e343));
                    let _e346 = across;
                    let _e347 = m;
                    let _e348 = o;
                    let _e351 = rad;
                    across = (_e346 + ((_e347 * _e348.x) / _e351));
                    let _e354 = tuft;
                    let _e355 = m;
                    let _e356 = dc;
                    let _e359 = n;
                    tuft = (_e354 + (((_e355 * length(_e356)) * _e359) / 7f));
                    let _e364 = id;
                    let _e365 = m;
                    let _e366 = r2_;
                    id = (_e364 + (_e365 * _e366.y));
                    let _e370 = shift;
                    let _e371 = m;
                    let _e372 = c_1;
                    let _e376 = slide;
                    let _e380 = n;
                    let _e383 = q;
                    shift = (_e370 + (_e371 * ((((_e372 + vec2(0.5f)) - vec2<f32>(_e376, 0f)) / vec2(_e380)) - _e383)));
                }
            }
            let _e387 = cover;
            if (_e387 > 0.97f) {
                break;
            }
        }
        continuing {
            let _e163 = i_1;
            i_1 = (_e163 + 1i);
        }
    }
    let _e390 = id;
    let _e393 = cover;
    id = (_e390 + (0.5f * (1f - _e393)));
    let _e397 = q;
    let _e398 = shift;
    root = (_e397 + _e398);
    let _e401 = q;
    let _e402 = g;
    let _e403 = shift;
    let _e406 = asp;
    let _e411 = glt_mirror((((_e401 + (_e402 * _e403)) / _e406) + vec2(0.5f)));
    st_2 = _e411;
    let _e416 = root;
    let _e422 = glt_noise(((_e416 * 4f) + vec2(20f)));
    let _e425 = id;
    when = (0.34f + (0.32f * ((0.65f * _e422) + (0.35f * _e425))));
    let _e431 = p_8;
    let _e435 = e;
    let _e438 = ph;
    let _e439 = lag;
    clock = (_e431 + ((0.018000001f * _e435) * sin((2f * ((_e438 + _e439) - 1.1f)))));
    let _e448 = when;
    let _e451 = when;
    let _e454 = clock;
    let _e456 = hh;
    s_2 = smoothstep((_e448 - 0.05f), (_e451 + 0.05f), (_e454 + (0.06f * (_e456 - 0.5f))));
    let _e463 = st_2;
    let _e464 = s_2;
    let _e465 = glt_image(_e463, _e464);
    col = _e465;
    let _e471 = hh;
    let _e476 = id;
    let _e483 = tuft;
    let _e486 = hh;
    lit = ((mix(0.45f, 1.12f, smoothstep(0f, 0.6f, _e471)) * mix(0.82f, 1.12f, _e476)) * (1f - ((0.35f * smoothstep(0.2f, 0.8f, _e483)) * _e486)));
    let _e491 = lit;
    let _e494 = roll;
    let _e496 = q;
    lit = (_e491 * (1f - ((0.16f * _e494) * sin((_e496.x * 3f)))));
    let _e506 = across;
    sheen = max(0f, (1f - abs((_e506 + 0.35f))));
    let _e513 = col;
    let _e515 = lit;
    let _e518 = sheen;
    let _e520 = sheen;
    let _e522 = hh;
    let _e525 = col;
    let _e528 = col;
    furry = ((_e513.xyz * _e515) + ((((0.18f * _e518) * _e520) * _e522) * (vec3((0.3f * _e525.w)) + _e528.xyz)));
    let _e535 = col;
    let _e537 = furry;
    let _e538 = g;
    let _e540 = mix(_e535.xyz, _e537, vec3(_e538));
    let _e541 = col;
    return vec4<f32>(_e540.x, _e540.y, _e540.z, _e541.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
