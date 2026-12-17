// SPDX-License-Identifier: MIT
// Vaporize from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: vec2<f32> = vec2<f32>(0f, 1f);

const glt_rise: f32 = 0.4f;

const glt_swirl: f32 = 0.6f;

const glt_color: vec4<f32> = vec4<f32>(0.92f, 0.92f, 0.94f, 1f);

const glt_RAGGED: f32 = 0.09f;

const glt_BAND: f32 = 0.12f;

const glt_LIFE: f32 = 0.16f;

const glt_TAPS: i32 = 6i;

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
    let _e13 = p_5;
    p3_ = fract((vec3<f32>(_e13.xyx) * 0.1031f));
    let _e20 = p3_;
    let _e21 = p3_;
    let _e22 = p3_;
    p3_ = (_e20 + vec3(dot(_e21, (_e22.yzx + vec3(33.33f)))));
    let _e30 = p3_;
    let _e32 = p3_;
    let _e35 = p3_;
    return fract(((_e30.x + _e32.y) * _e35.z));
}

fn glt_vnoise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e13 = p_7;
    i = floor(_e13);
    let _e16 = p_7;
    f = fract(_e16);
    let _e19 = f;
    let _e20 = f;
    let _e24 = f;
    f = ((_e19 * _e20) * (vec2(3f) - (2f * _e24)));
    let _e29 = i;
    let _e30 = glt_hash12_(_e29);
    let _e31 = i;
    let _e36 = glt_hash12_((_e31 + vec2<f32>(1f, 0f)));
    let _e37 = f;
    let _e40 = i;
    let _e45 = glt_hash12_((_e40 + vec2<f32>(0f, 1f)));
    let _e46 = i;
    let _e51 = glt_hash12_((_e46 + vec2<f32>(1f, 1f)));
    let _e52 = f;
    let _e55 = f;
    return mix(mix(_e30, _e36, _e37.x), mix(_e45, _e51, _e52.x), _e55.y);
}

fn glt_fbm(p_8: vec2<f32>) -> f32 {
    var p_9: vec2<f32>;

    p_9 = p_8;
    let _e14 = p_9;
    let _e15 = glt_vnoise(_e14);
    let _e18 = p_9;
    let _e24 = glt_vnoise(((_e18 * 2.03f) + vec2(5.1f)));
    let _e28 = p_9;
    let _e34 = glt_vnoise(((_e28 * 4.1f) + vec2(9.7f)));
    return (((0.55f * _e15) + (0.3f * _e24)) + (0.15f * _e34));
}

fn glt_curl(p_10: vec2<f32>) -> vec2<f32> {
    var p_11: vec2<f32>;
    var e: f32 = 0.1f;
    var n: f32;
    var nx: f32;
    var ny: f32;

    p_11 = p_10;
    let _e15 = p_11;
    let _e16 = glt_vnoise(_e15);
    n = _e16;
    let _e18 = p_11;
    let _e19 = e;
    let _e23 = glt_vnoise((_e18 + vec2<f32>(_e19, 0f)));
    nx = _e23;
    let _e25 = p_11;
    let _e27 = e;
    let _e30 = glt_vnoise((_e25 + vec2<f32>(0f, _e27)));
    ny = _e30;
    let _e32 = ny;
    let _e33 = n;
    let _e35 = n;
    let _e36 = nx;
    let _e39 = e;
    return (vec2<f32>((_e32 - _e33), (_e35 - _e36)) / vec2(_e39));
}

fn glt_sweep(t: f32) -> f32 {
    var t_1: f32;

    t_1 = t;
    let _e13 = t_1;
    let _e15 = t_1;
    let _e18 = t_1;
    let _e23 = t_1;
    return (_e13 + (((0.6f * _e15) * (1f - _e18)) * (1f - (2f * _e23))));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e15 = v_1;
    let _e17 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e15 - (floor((_e15 / _e17)) * _e17)))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var local: vec2<f32>;
    var dir: vec2<f32>;
    var side: vec2<f32>;
    var q: vec2<f32>;
    var along: f32;
    var across: f32;
    var ext: f32;
    var ragged: f32;
    var start: f32;
    var travel: f32;
    var front: f32;
    var gone: f32;
    var base: vec4<f32>;
    var height: f32;
    var age: f32;
    var released: f32;
    var origin: f32;
    var org: vec2<f32>;
    var sw: vec2<f32>;
    var src: vec2<f32>;
    var spreadOut: vec2<f32>;
    var c: vec4<f32> = vec4(0f);
    var i_1: i32 = 0i;
    var t_2: f32;
    var img: vec4<f32>;
    var local_1: vec4<f32>;
    var wq: vec2<f32>;
    var w: f32;
    var density: f32;
    var pale: f32;
    var l: f32;
    var a: f32;
    var outA: f32;

    uv_1 = uv;
    if true {
        local = vec2<f32>(0f, 1f);
    } else {
        local = vec2<f32>(0f, 1f);
    }
    let _e31 = local;
    dir = _e31;
    let _e33 = dir;
    let _e36 = dir;
    side = vec2<f32>(-(_e33.y), _e36.x);
    let _e40 = uv_1;
    let _e44 = glt_ratio;
    q = ((_e40 - vec2(0.5f)) * vec2<f32>(_e44, 1f));
    let _e49 = q;
    let _e50 = dir;
    along = dot(_e49, _e50);
    let _e53 = q;
    let _e54 = side;
    across = dot(_e53, _e54);
    let _e58 = dir;
    let _e61 = glt_ratio;
    let _e63 = dir;
    ext = (0.5f * ((abs(_e58.x) * _e61) + abs(_e63.y)));
    let _e70 = q;
    let _e76 = glt_fbm(((_e70 * 2.5f) + vec2(1.3f)));
    ragged = (glt_RAGGED * ((2f * _e76) - 1f));
    let _e82 = ext;
    start = (-(_e82) - glt_RAGGED);
    let _e87 = ext;
    travel = (((2f * _e87) + 0.18f) + glt_BAND);
    let _e95 = start;
    let _e96 = travel;
    let _e97 = glt_progress;
    let _e98 = glt_sweep(_e97);
    let _e101 = ragged;
    front = ((_e95 + (_e96 * _e98)) + _e101);
    let _e105 = front;
    let _e106 = along;
    gone = smoothstep(0f, glt_BAND, (_e105 - _e106));
    let _e110 = uv_1;
    let _e111 = glt_getFromColor(_e110);
    let _e112 = uv_1;
    let _e113 = glt_getToColor(_e112);
    let _e114 = gone;
    base = mix(_e111, _e113, vec4(_e114));
    let _e123 = across;
    let _e130 = glt_vnoise(vec2<f32>(((_e123 * 3f) + 2.7f), 0.5f));
    height = (0.4f * (0.7f + (0.6f * _e130)));
    let _e135 = along;
    let _e136 = front;
    let _e138 = height;
    age = ((_e135 - _e136) / _e138);
    let _e141 = glt_progress;
    let _e142 = age;
    released = (_e141 - (_e142 * glt_LIFE));
    let _e146 = age;
    let _e149 = age;
    let _e153 = released;
    if (((_e146 <= 0f) || (_e149 >= 1f)) || (_e153 <= 0f)) {
        let _e157 = base;
        return _e157;
    }
    let _e158 = start;
    let _e159 = travel;
    let _e160 = released;
    let _e161 = glt_sweep(_e160);
    let _e164 = ragged;
    origin = ((_e158 + (_e159 * _e161)) + _e164);
    let _e167 = q;
    let _e168 = dir;
    let _e169 = along;
    let _e170 = origin;
    org = (_e167 - (_e168 * (_e169 - _e170)));
    let _e175 = org;
    let _e178 = dir;
    let _e179 = glt_progress;
    let _e184 = glt_curl(((_e175 * 3f) + ((_e178 * _e179) * 1.5f)));
    let _e188 = age;
    sw = (_e184 * (0.048f * sqrt(_e188)));
    let _e193 = org;
    let _e194 = sw;
    src = (_e193 - _e194);
    let _e197 = side;
    let _e200 = dir;
    let _e204 = age;
    spreadOut = (((_e197 * 0.07f) + (_e200 * 0.02f)) * sqrt(_e204));
    loop {
        let _e213 = i_1;
        if !((_e213 < glt_TAPS)) {
            break;
        }
        {
            let _e219 = i_1;
            t_2 = ((f32(_e219) / 5f) - 0.5f);
            let _e229 = src;
            let _e230 = spreadOut;
            let _e231 = t_2;
            let _e234 = glt_ratio;
            let _e241 = glt_mirror((((_e229 + (_e230 * _e231)) / vec2<f32>(_e234, 1f)) + vec2(0.5f)));
            let _e242 = glt_getFromColor(_e241);
            img = _e242;
            let _e244 = c;
            let _e245 = img;
            let _e247 = img;
            let _e249 = (_e245.xyz * _e247.w);
            let _e250 = img;
            c = (_e244 + vec4<f32>(_e249.x, _e249.y, _e249.z, _e250.w));
        }
        continuing {
            let _e216 = i_1;
            i_1 = (_e216 + 1i);
        }
    }
    let _e257 = c;
    if (_e257.w > 0f) {
        let _e261 = c;
        let _e263 = c;
        let _e266 = (_e261.xyz / vec3(_e263.w));
        let _e267 = c;
        local_1 = vec4<f32>(_e266.x, _e266.y, _e266.z, (_e267.w / 6f));
    } else {
        local_1 = vec4(0f);
    }
    let _e279 = local_1;
    c = _e279;
    let _e280 = q;
    let _e282 = sw;
    let _e285 = dir;
    let _e286 = glt_progress;
    wq = (((_e280 - (0.6f * _e282)) - (_e285 * (_e286 * 2.5f))) * 4f);
    let _e294 = wq;
    let _e295 = side;
    let _e297 = wq;
    let _e298 = dir;
    let _e306 = glt_fbm((vec2<f32>(dot(_e294, _e295), (dot(_e297, _e298) * 0.6f)) + vec2(2f)));
    w = _e306;
    let _e309 = age;
    let _e314 = age;
    let _e318 = w;
    density = smoothstep(((1.2f * _e309) - 0.2f), ((1.2f * _e314) + 0.1f), _e318);
    let _e321 = density;
    let _e325 = age;
    density = (_e321 * (1f - smoothstep(0.3f, 1f, _e325)));
    let _e329 = density;
    let _e330 = ext;
    let _e332 = ext;
    let _e336 = origin;
    density = (_e329 * smoothstep(-(_e330), (-(_e332) + 0.05f), _e336));
    let _e341 = age;
    pale = smoothstep(0f, 0.5f, _e341);
    let _e344 = c;
    l = dot(_e344.xyz, vec3<f32>(0.299f, 0.587f, 0.114f));
    let _e352 = c;
    let _e353 = l;
    let _e363 = mix(vec3(_e353), vec3<f32>(0.92f, 0.92f, 0.94f), vec3(0.7f));
    let _e364 = c;
    let _e376 = pale;
    c = mix(_e352, vec4<f32>(_e363.x, _e363.y, _e363.z, (_e364.w * 1f)), vec4((_e376 * 0.85f)));
    let _e381 = c;
    let _e383 = c;
    let _e386 = pale;
    let _e388 = density;
    let _e391 = density;
    let _e398 = min((_e383.xyz + vec3((((0.12f * _e386) * _e388) * (1f - _e391)))), vec3(1f));
    c.x = _e398.x;
    c.y = _e398.y;
    c.z = _e398.z;
    let _e405 = density;
    let _e406 = c;
    a = (_e405 * _e406.w);
    let _e410 = a;
    let _e411 = base;
    let _e414 = a;
    outA = (_e410 + (_e411.w * (1f - _e414)));
    let _e419 = outA;
    if (_e419 <= 0f) {
        return vec4(0f);
    }
    let _e424 = c;
    let _e426 = a;
    let _e428 = base;
    let _e430 = base;
    let _e434 = a;
    let _e438 = outA;
    let _e440 = (((_e424.xyz * _e426) + ((_e428.xyz * _e430.w) * (1f - _e434))) / vec3(_e438));
    let _e441 = outA;
    return vec4<f32>(_e440.x, _e440.y, _e440.z, _e441);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
