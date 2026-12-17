// SPDX-License-Identifier: MIT
// JacquardWeave from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_threads: f32 = 60f;

const glt_sheen: f32 = 0.5f;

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
    let _e7 = p_5;
    q = fract((vec3<f32>(_e7.xyx) * 0.1031f));
    let _e14 = q;
    let _e15 = q;
    let _e16 = q;
    q = (_e14 + vec3(dot(_e15, (_e16.yzx + vec3(33.33f)))));
    let _e24 = q;
    let _e26 = q;
    let _e29 = q;
    return fract(((_e24.x + _e26.y) * _e29.z));
}

fn glt_noise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e7 = p_7;
    i = floor(_e7);
    let _e10 = p_7;
    let _e11 = i;
    f = (_e10 - _e11);
    let _e14 = f;
    let _e15 = f;
    let _e19 = f;
    f = ((_e14 * _e15) * (vec2(3f) - (2f * _e19)));
    let _e24 = i;
    let _e25 = glt_hash(_e24);
    let _e26 = i;
    let _e31 = glt_hash((_e26 + vec2<f32>(1f, 0f)));
    let _e32 = f;
    let _e35 = i;
    let _e40 = glt_hash((_e35 + vec2<f32>(0f, 1f)));
    let _e41 = i;
    let _e45 = glt_hash((_e41 + vec2(1f)));
    let _e46 = f;
    let _e49 = f;
    return mix(mix(_e25, _e31, _e32.x), mix(_e40, _e45, _e46.x), _e49.y);
}

fn glt_over(c: vec2<f32>, flip: f32) -> f32 {
    var c_1: vec2<f32>;
    var flip_1: f32;
    var satin: f32;
    var when: f32;

    c_1 = c;
    flip_1 = flip;
    let _e9 = c_1;
    let _e13 = c_1;
    let _e15 = ((_e9.x * 2f) + _e13.y);
    satin = ((_e15 - (floor((_e15 / 5f)) * 5f)) / 4f);
    let _e25 = satin;
    let _e28 = c_1;
    let _e35 = glt_noise(((_e28 / vec2(9f)) + vec2(50f)));
    when = ((0.6f * _e25) + (0.4f * _e35));
    let _e41 = when;
    let _e44 = when;
    let _e47 = flip_1;
    return (1f - (2f * smoothstep((_e41 - 0.09f), (_e44 + 0.09f), _e47)));
}

fn glt_pm(c_2: vec4<f32>) -> vec4<f32> {
    var c_3: vec4<f32>;

    c_3 = c_2;
    let _e7 = c_3;
    let _e9 = c_3;
    let _e11 = (_e7.xyz * _e9.w);
    let _e12 = c_3;
    return vec4<f32>(_e11.x, _e11.y, _e11.z, _e12.w);
}

fn glt_cloth(v: vec2<f32>, grid: vec2<f32>, flip_2: f32, relief: f32) -> vec4<f32> {
    var v_1: vec2<f32>;
    var grid_1: vec2<f32>;
    var flip_3: f32;
    var relief_1: f32;
    var g: vec2<f32>;
    var c_4: vec2<f32>;
    var l: vec2<f32>;
    var local: f32;
    var local_1: f32;
    var s: vec2<f32>;
    var o: f32;
    var oy: f32;
    var ox: f32;
    var ky: f32;
    var kx: f32;
    var ra: f32;
    var rb: f32;
    var za: f32;
    var zb: f32;
    var top: f32;
    var na: vec3<f32>;
    var nb: vec3<f32>;
    var n: vec3<f32>;
    var mid: vec2<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var twist: f32;
    var col: vec4<f32>;
    var lamp: vec3<f32> = vec3<f32>(-0.37139064f, 0.557086f, 0.7427813f);
    var lit: f32;
    var spec: f32;
    var shaded: vec3<f32>;
    var plain: vec4<f32>;
    var tex: f32;

    v_1 = v;
    grid_1 = grid;
    flip_3 = flip_2;
    relief_1 = relief;
    let _e13 = v_1;
    let _e17 = grid_1;
    g = ((_e13 - vec2(0.5f)) * _e17);
    let _e20 = g;
    c_4 = floor(_e20);
    let _e23 = g;
    let _e24 = c_4;
    l = ((_e23 - _e24) - vec2(0.5f));
    let _e30 = l;
    if (_e30.x < 0f) {
        local = -1f;
    } else {
        local = 1f;
    }
    let _e38 = local;
    let _e39 = l;
    if (_e39.y < 0f) {
        local_1 = -1f;
    } else {
        local_1 = 1f;
    }
    let _e47 = local_1;
    s = vec2<f32>(_e38, _e47);
    let _e50 = c_4;
    let _e51 = flip_3;
    let _e52 = glt_over(_e50, _e51);
    o = _e52;
    let _e54 = c_4;
    let _e56 = s;
    let _e60 = flip_3;
    let _e61 = glt_over((_e54 + vec2<f32>(0f, _e56.y)), _e60);
    oy = _e61;
    let _e63 = c_4;
    let _e64 = s;
    let _e69 = flip_3;
    let _e70 = glt_over((_e63 + vec2<f32>(_e64.x, 0f)), _e69);
    ox = _e70;
    let _e74 = l;
    ky = smoothstep(0.1f, 0.9f, abs(_e74.y));
    let _e81 = l;
    kx = smoothstep(0.1f, 0.9f, abs(_e81.x));
    let _e87 = l;
    let _e89 = l;
    ra = sqrt(max((1f - ((_e87.x * _e89.x) * 4.2f)), 0f));
    let _e100 = l;
    let _e102 = l;
    rb = sqrt(max((1f - ((_e100.y * _e102.y) * 4.2f)), 0f));
    let _e112 = o;
    let _e113 = oy;
    let _e114 = ky;
    let _e116 = ra;
    za = (mix(_e112, _e113, _e114) + (_e116 * 0.9f));
    let _e121 = o;
    let _e122 = ox;
    let _e123 = kx;
    let _e126 = rb;
    zb = (-(mix(_e121, _e122, _e123)) + (_e126 * 0.9f));
    let _e134 = za;
    let _e135 = zb;
    top = smoothstep(-0.15f, 0.15f, (_e134 - _e135));
    let _e139 = l;
    let _e143 = oy;
    let _e144 = o;
    let _e147 = s;
    let _e153 = ra;
    na = normalize(vec3<f32>((_e139.x * 2f), ((-((_e143 - _e144)) * _e147.y) * 0.5f), (0.35f + _e153)));
    let _e158 = ox;
    let _e159 = o;
    let _e161 = s;
    let _e166 = l;
    let _e171 = rb;
    nb = normalize(vec3<f32>((((_e158 - _e159) * _e161.x) * 0.5f), (_e166.y * 2f), (0.35f + _e171)));
    let _e176 = nb;
    let _e177 = na;
    let _e178 = top;
    n = normalize(mix(_e176, _e177, vec3(_e178)));
    let _e183 = c_4;
    let _e187 = grid_1;
    mid = (((_e183 + vec2(0.5f)) / _e187) + vec2(0.5f));
    let _e193 = v_1;
    let _e195 = mid;
    let _e198 = relief_1;
    let _e201 = v_1;
    let _e204 = glt_getFromColor(vec2<f32>(mix(_e193.x, _e195.x, (0.85f * _e198)), _e201.y));
    let _e205 = glt_pm(_e204);
    a = _e205;
    let _e207 = v_1;
    let _e209 = v_1;
    let _e211 = mid;
    let _e214 = relief_1;
    let _e218 = glt_getToColor(vec2<f32>(_e207.x, mix(_e209.y, _e211.y, (0.85f * _e214))));
    let _e219 = glt_pm(_e218);
    b = _e219;
    let _e221 = l;
    let _e223 = c_4;
    let _e226 = l;
    let _e234 = l;
    let _e236 = c_4;
    let _e239 = l;
    let _e247 = top;
    twist = mix(sin((((_e221.x + _e223.x) + (_e226.y * 1.6f)) * 12.566f)), sin((((_e234.y + _e236.y) + (_e239.x * 1.6f)) * 12.566f)), _e247);
    let _e250 = b;
    let _e251 = a;
    let _e252 = top;
    col = mix(_e250, _e251, vec4(_e252));
    let _e269 = n;
    let _e270 = lamp;
    lit = (0.55f + (0.6f * max(dot(_e269, _e270), 0f)));
    let _e277 = lit;
    let _e278 = za;
    let _e279 = zb;
    lit = (_e277 * clamp(((max(_e278, _e279) * 0.5f) + 0.6f), 0.5f, 1.05f));
    let _e289 = lit;
    let _e295 = za;
    let _e296 = zb;
    lit = (_e289 * (1f - (0.28f * (1f - smoothstep(0f, 0.6f, abs((_e295 - _e296)))))));
    let _e309 = n;
    let _e311 = lamp;
    spec = pow(max(dot(reflect(vec3<f32>(0f, 0f, -1f), _e309), _e311), 0f), 8f);
    let _e318 = col;
    let _e320 = lit;
    let _e324 = twist;
    let _e333 = spec;
    let _e336 = col;
    let _e339 = col;
    shaded = ((((_e318.xyz * _e320) * (1f + (0.07f * _e324))) * 1.12f) + ((0.175f * _e333) * (vec3((0.3f * _e336.w)) + _e339.xyz)));
    let _e346 = b;
    let _e347 = a;
    let _e350 = o;
    plain = mix(_e346, _e347, vec4((0.5f + (0.5f * _e350))));
    let _e358 = relief_1;
    tex = smoothstep(0f, 1f, _e358);
    let _e361 = plain;
    let _e363 = shaded;
    let _e364 = tex;
    let _e366 = mix(_e361.xyz, _e363, vec3(_e364));
    let _e367 = plain;
    let _e369 = col;
    let _e371 = tex;
    return vec4<f32>(_e366.x, _e366.y, _e366.z, mix(_e367.w, _e369.w, _e371));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_8: f32;
    var relief_2: f32;
    var e: f32;
    var flip_4: f32;
    var asp: vec2<f32>;
    var grid_2: vec2<f32>;
    var sum: vec4<f32> = vec4(0f);
    var i_1: i32 = 0i;
    var j: vec2<f32>;
    var local_2: vec4<f32>;

    uv_1 = uv;
    let _e7 = glt_progress;
    p_8 = _e7;
    let _e11 = p_8;
    let _e16 = p_8;
    relief_2 = (smoothstep(0f, 0.26f, _e11) * (1f - smoothstep(0.74f, 1f, _e16)));
    let _e21 = p_8;
    e = clamp(((_e21 - 0.1f) / 0.8f), 0f, 1f);
    let _e33 = e;
    let _e34 = e;
    let _e35 = e;
    let _e39 = e;
    flip_4 = mix(-0.1f, 1.1f, mix(_e33, ((_e34 * _e35) * (3f - (2f * _e39))), 0.5f));
    let _e47 = glt_ratio;
    asp = vec2<f32>(_e47, 1f);
    let _e51 = asp;
    let _e53 = asp;
    grid_2 = max(floor(((glt_threads * _e51) / vec2(length(_e53)))), vec2(2f));
    loop {
        let _e67 = i_1;
        if !((_e67 < 4i)) {
            break;
        }
        {
            let _e74 = i_1;
            let _e75 = f32(_e74);
            let _e81 = i_1;
            j = (vec2<f32>((_e75 - (floor((_e75 / 2f)) * 2f)), floor(((f32(_e81) * 0.5f) + 0.01f))) - vec2(0.5f));
            let _e93 = j;
            let _e97 = j;
            let _e102 = j;
            let _e106 = j;
            let _e114 = relief_2;
            let _e116 = asp;
            j = (((vec2<f32>(((_e93.x * 0.8f) - (_e97.y * 0.4f)), ((_e102.x * 0.4f) + (_e106.y * 0.8f))) * 0.0016f) * _e114) / _e116);
            let _e118 = sum;
            let _e120 = uv_1;
            let _e121 = j;
            let _e123 = grid_2;
            let _e124 = flip_4;
            let _e125 = relief_2;
            let _e126 = glt_cloth((_e120 + _e121), _e123, _e124, _e125);
            sum = (_e118 + (0.25f * _e126));
        }
        continuing {
            let _e71 = i_1;
            i_1 = (_e71 + 1i);
        }
    }
    let _e129 = sum;
    if (_e129.w > 0f) {
        let _e133 = sum;
        let _e135 = sum;
        let _e141 = min((_e133.xyz / vec3(_e135.w)), vec3(1f));
        let _e142 = sum;
        local_2 = vec4<f32>(_e141.x, _e141.y, _e141.z, _e142.w);
    } else {
        local_2 = vec4(0f);
    }
    let _e151 = local_2;
    return _e151;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
