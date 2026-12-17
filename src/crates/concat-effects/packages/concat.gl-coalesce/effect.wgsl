// SPDX-License-Identifier: MIT
// Coalesce from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_tightness: f32 = 11f;

const glt_N: i32 = 12i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_luma(c: vec3<f32>) -> f32 {
    var c_1: vec3<f32>;

    c_1 = c;
    let _e7 = c_1;
    return dot(_e7, vec3<f32>(0.299f, 0.587f, 0.114f));
}

fn glt_fold(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e9 = p_5;
    let _e11 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e9 - (floor((_e9 / _e11)) * _e11)))));
}

fn glt_spot(i: f32) -> vec2<f32> {
    var i_1: f32;

    i_1 = i;
    let _e10 = i_1;
    return (((fract(((vec2<f32>(0.754878f, 0.56984f) * _e10) + vec2(0.4f))) - vec2(0.5f)) * vec2<f32>(0.92f, 0.88f)) + vec2(0.5f));
}

fn glt_partner(i_2: f32) -> f32 {
    var i_3: f32;

    i_3 = i_2;
    let _e7 = i_3;
    let _e11 = ((_e7 * 5f) + 4f);
    return (_e11 - (floor((_e11 / 12f)) * 12f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var asp: vec2<f32>;
    var p_6: vec2<f32>;
    var bend: f32;
    var soft: f32;
    var late: bool;
    var mean: vec2<f32> = vec2(0f);
    var i_4: i32 = 0i;
    var f: f32;
    var tight: f32;
    var sums: vec2<f32> = vec2(0f);
    var dark: f32 = 0.001f;
    var light: f32 = 0.001f;
    var cd: vec4<f32> = vec4(0f);
    var cl: vec4<f32> = vec4(0f);
    var i_5: i32 = 0i;
    var f_1: f32;
    var ca: vec4<f32>;
    var cb: vec4<f32>;
    var t: f32;
    var m: vec2<f32>;
    var q: vec2<f32>;
    var v: f32;
    var pull: vec2<f32>;
    var d: vec2<f32>;
    var g: f32;
    var c_2: vec4<f32>;
    var y: f32 = 0f;
    var i_6: i32 = 0i;
    var n: f32;
    var q_1: vec2<f32>;
    var local: vec3<f32>;
    var local_1: f32;
    var h: f32;
    var aa: f32;
    var dk: vec3<f32>;
    var lt: vec3<f32>;
    var col: vec3<f32>;
    var photo: vec4<f32>;
    var l: f32;
    var ink: f32;

    uv_1 = uv;
    let _e7 = uv_1;
    let _e8 = glt_getFromColor(_e7);
    a = _e8;
    let _e10 = uv_1;
    let _e11 = glt_getToColor(_e10);
    b = _e11;
    let _e13 = glt_ratio;
    asp = vec2<f32>(_e13, 1f);
    let _e17 = uv_1;
    let _e18 = asp;
    p_6 = (_e17 * _e18);
    let _e23 = glt_progress;
    let _e28 = glt_progress;
    bend = (smoothstep(0.02f, 0.32f, _e23) * (1f - smoothstep(0.68f, 0.98f, _e28)));
    let _e35 = glt_progress;
    let _e40 = glt_progress;
    soft = (smoothstep(0f, 0.2f, _e35) * (1f - smoothstep(0.8f, 1f, _e40)));
    let _e45 = glt_progress;
    late = (_e45 > 0.5f);
    loop {
        let _e54 = i_4;
        if !((_e54 < glt_N)) {
            break;
        }
        {
            let _e60 = i_4;
            f = f32(_e60);
            let _e63 = mean;
            let _e64 = f;
            let _e65 = glt_spot(_e64);
            let _e66 = glt_getFromColor(_e65);
            let _e68 = glt_luma(_e66.xyz);
            let _e69 = f;
            let _e70 = glt_partner(_e69);
            let _e71 = glt_spot(_e70);
            let _e72 = glt_getToColor(_e71);
            let _e74 = glt_luma(_e72.xyz);
            mean = (_e63 + vec2<f32>(_e68, _e74));
        }
        continuing {
            let _e57 = i_4;
            i_4 = (_e57 + 1i);
        }
    }
    let _e77 = mean;
    mean = (_e77 / vec2(12f));
    let _e85 = glt_ratio;
    tight = (17.6f / _e85);
    loop {
        let _e103 = i_5;
        if !((_e103 < glt_N)) {
            break;
        }
        {
            let _e109 = i_5;
            f_1 = f32(_e109);
            let _e112 = f_1;
            let _e113 = glt_spot(_e112);
            let _e114 = glt_getFromColor(_e113);
            ca = _e114;
            let _e116 = f_1;
            let _e117 = glt_partner(_e116);
            let _e118 = glt_spot(_e117);
            let _e119 = glt_getToColor(_e118);
            cb = _e119;
            let _e123 = f_1;
            let _e128 = f_1;
            let _e131 = glt_progress;
            t = smoothstep((0.06f + (0.03f * _e123)), (0.6f + (0.03f * _e128)), _e131);
            let _e134 = f_1;
            let _e135 = glt_spot(_e134);
            let _e136 = f_1;
            let _e137 = glt_partner(_e136);
            let _e138 = glt_spot(_e137);
            let _e139 = t;
            m = mix(_e135, _e138, vec2(_e139));
            let _e143 = m;
            let _e144 = asp;
            let _e147 = glt_ratio;
            let _e152 = t;
            let _e156 = f_1;
            let _e160 = f_1;
            q = ((_e143 * _e144) + (((0.18f * min(_e147, 1.3f)) * sin((3.14159f * _e152))) * vec2<f32>(cos((_e156 * 2.4f)), sin((_e160 * 2.4f)))));
            let _e168 = ca;
            let _e170 = glt_luma(_e168.xyz);
            let _e171 = mean;
            let _e174 = cb;
            let _e176 = glt_luma(_e174.xyz);
            let _e177 = mean;
            let _e180 = t;
            v = clamp((mix((_e170 - _e171.x), (_e176 - _e177.y), _e180) * 6f), -1.2f, 1.2f);
            let _e191 = v;
            let _e195 = v;
            pull = vec2<f32>(exp((-2f * _e191)), exp((2f * _e195)));
            let _e200 = sums;
            let _e201 = pull;
            sums = (_e200 + _e201);
            let _e203 = p_6;
            let _e204 = q;
            d = (_e203 - _e204);
            let _e207 = tight;
            let _e209 = d;
            let _e210 = d;
            g = exp((-(_e207) * dot(_e209, _e210)));
            let _e215 = dark;
            let _e216 = g;
            let _e217 = pull;
            dark = (_e215 + (_e216 * _e217.x));
            let _e221 = light;
            let _e222 = g;
            let _e223 = pull;
            light = (_e221 + (_e222 * _e223.y));
            let _e227 = ca;
            let _e229 = cb;
            let _e233 = t;
            let _e236 = mix(_e227.xyz, _e229.xyz, vec3(smoothstep(0.3f, 0.7f, _e233)));
            let _e244 = tight;
            let _e246 = d;
            let _e247 = d;
            c_2 = (vec4<f32>(_e236.x, _e236.y, _e236.z, 1f) * exp(((-0.5f * _e244) * dot(_e246, _e247))));
            let _e253 = cd;
            let _e254 = c_2;
            let _e255 = pull;
            cd = (_e253 + (_e254 * _e255.x));
            let _e259 = cl;
            let _e260 = c_2;
            let _e261 = pull;
            cl = (_e259 + (_e260 * _e261.y));
        }
        continuing {
            let _e106 = i_5;
            i_5 = (_e106 + 1i);
        }
    }
    loop {
        let _e269 = i_6;
        if !((_e269 < 6i)) {
            break;
        }
        {
            let _e276 = i_6;
            n = (f32(_e276) * 1.0472f);
            let _e281 = uv_1;
            let _e284 = i_6;
            let _e285 = f32(_e284);
            let _e293 = soft;
            let _e295 = n;
            let _e297 = n;
            let _e301 = asp;
            let _e304 = glt_fold((_e281 + ((((0.015f + (0.015f * (_e285 - (floor((_e285 / 2f)) * 2f)))) * _e293) * vec2<f32>(cos(_e295), sin(_e297))) / _e301)));
            q_1 = _e304;
            let _e306 = y;
            let _e307 = late;
            if _e307 {
                let _e308 = q_1;
                let _e309 = glt_getToColor(_e308);
                local = _e309.xyz;
            } else {
                let _e311 = q_1;
                let _e312 = glt_getFromColor(_e311);
                local = _e312.xyz;
            }
            let _e315 = local;
            let _e316 = glt_luma(_e315);
            y = (_e306 + (_e316 / 6f));
        }
        continuing {
            let _e273 = i_6;
            i_6 = (_e273 + 1i);
        }
    }
    let _e320 = y;
    let _e321 = late;
    if _e321 {
        let _e322 = mean;
        local_1 = _e322.y;
    } else {
        let _e324 = mean;
        local_1 = _e324.x;
    }
    let _e327 = local_1;
    let _e331 = light;
    let _e332 = dark;
    let _e334 = sums;
    let _e337 = sums;
    let _e341 = bend;
    h = mix(((_e320 - _e327) * 5f), log((((_e331 / _e332) * _e334.x) / _e337.y)), _e341);
    let _e346 = bend;
    aa = mix(0.12f, 0.06f, _e346);
    let _e349 = cd;
    let _e351 = cd;
    dk = (_e349.xyz / vec3(max(_e351.w, 0.000001f)));
    let _e358 = cl;
    let _e360 = cl;
    lt = (_e358.xyz / vec3(max(_e360.w, 0.000001f)));
    let _e367 = dk;
    let _e368 = glt_luma(_e367);
    let _e375 = dk;
    let _e376 = dk;
    let _e377 = glt_luma(_e376);
    dk = clamp((vec3(max(((_e368 * 0.75f) + 0.02f), 0.17f)) + ((_e375 - vec3(_e377)) * 1.3f)), vec3(0f), vec3(1f));
    let _e389 = lt;
    let _e390 = glt_luma(_e389);
    let _e395 = lt;
    let _e396 = lt;
    let _e397 = glt_luma(_e396);
    lt = clamp((vec3(((_e390 * 0.8f) + 0.22f)) + ((_e395 - vec3(_e397)) * 1.3f)), vec3(0f), vec3(1f));
    let _e409 = dk;
    let _e410 = lt;
    let _e411 = aa;
    let _e413 = aa;
    let _e414 = h;
    col = mix(_e409, _e410, vec3(smoothstep(-(_e411), _e413, _e414)));
    let _e419 = col;
    let _e420 = dk;
    let _e421 = lt;
    let _e426 = aa;
    let _e428 = aa;
    let _e429 = h;
    col = mix(_e419, mix(_e420, _e421, vec3(0.5f)), vec3(((1f - smoothstep(-(_e426), _e428, (abs(_e429) - 0.5f))) * 0.9f)));
    let _e439 = a;
    let _e440 = b;
    let _e443 = glt_progress;
    photo = mix(_e439, _e440, vec4(smoothstep(0.4f, 0.6f, _e443)));
    let _e448 = y;
    l = clamp(_e448, 0f, 1f);
    let _e455 = glt_progress;
    let _e457 = l;
    let _e465 = l;
    let _e467 = glt_progress;
    ink = (smoothstep(0f, 0.16f, (_e455 - (0.06f * _e457))) * smoothstep(0f, 0.22f, (mix(1f, 0.88f, _e465) - _e467)));
    let _e472 = photo;
    let _e474 = col;
    let _e475 = ink;
    let _e477 = mix(_e472.xyz, _e474, vec3(_e475));
    let _e478 = photo;
    return vec4<f32>(_e477.x, _e477.y, _e477.z, _e478.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
