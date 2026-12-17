// SPDX-License-Identifier: MIT
// Gape from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_center: vec2<f32> = vec2<f32>(0.5f, 0.5f);

const glt_slit: f32 = 0.22f;

const glt_WIDE: f32 = 1.8f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_rim(p_4: vec2<f32>, A: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var A_1: vec2<f32>;
    var q: vec2<f32>;
    var r: f32;
    var local: vec2<f32>;
    var n: vec2<f32>;

    p_5 = p_4;
    A_1 = A;
    let _e10 = p_5;
    let _e11 = A_1;
    q = (_e10 / _e11);
    let _e14 = q;
    r = length(_e14);
    let _e17 = r;
    if (_e17 > 0f) {
        let _e20 = q;
        let _e21 = r;
        local = (_e20 / vec2(_e21));
    } else {
        local = vec2<f32>(1f, 0f);
    }
    let _e28 = local;
    n = _e28;
    let _e30 = r;
    let _e33 = n;
    let _e34 = A_1;
    return ((_e30 - 1f) / length((_e33 / _e34)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t: f32;
    var c: vec2<f32>;
    var p_6: vec2<f32>;
    var open: f32;
    var reach: f32;
    var ay: f32;
    var ax: f32;
    var A_2: vec2<f32>;
    var tall: bool;
    var local_1: vec2<f32>;
    var pp: vec2<f32>;
    var M: f32;
    var m: f32;
    var F2_: f32;
    var sq: f32;
    var D: f32;
    var local_2: f32;
    var b2_: f32;
    var b: f32;
    var a: f32;
    var k: f32;
    var b02_: f32;
    var pp0_: vec2<f32>;
    var local_3: vec2<f32>;
    var from_: vec4<f32>;
    var edge: f32;
    var grown: f32;
    var cover: f32;
    var lip: f32;
    var up: f32;
    var to: vec4<f32>;
    var depth: f32;
    var big: f32;

    uv_1 = uv;
    let _e8 = glt_progress;
    t = _e8;
    let _e20 = glt_ratio;
    c = (vec2<f32>(0f, 0f) * vec2<f32>(_e20, 1f));
    let _e25 = uv_1;
    let _e29 = glt_ratio;
    let _e33 = c;
    p_6 = (((_e25 - vec2(0.5f)) * vec2<f32>(_e29, 1f)) - _e33);
    let _e38 = t;
    open = smoothstep(0.03f, 0.55f, _e38);
    let _e43 = glt_ratio;
    let _e45 = c;
    let _e51 = c;
    reach = (1.04f * length(vec2<f32>((((0.5f * _e43) + abs(_e45.x)) / glt_WIDE), (0.5f + abs(_e51.y)))));
    let _e64 = t;
    let _e67 = reach;
    let _e68 = t;
    ay = (mix((0.11f * smoothstep(0f, 0.12f, _e64)), _e67, pow(_e68, 2.2f)) + 0.0001f);
    let _e75 = ay;
    let _e77 = open;
    ax = (_e75 * mix(0.04f, glt_WIDE, _e77));
    let _e81 = ax;
    let _e82 = ay;
    A_2 = vec2<f32>(_e81, _e82);
    let _e85 = ay;
    let _e86 = ax;
    tall = (_e85 > _e86);
    let _e89 = tall;
    if _e89 {
        let _e90 = p_6;
        local_1 = _e90.yx;
    } else {
        let _e92 = p_6;
        local_1 = _e92;
    }
    let _e94 = local_1;
    pp = _e94;
    let _e96 = ax;
    let _e97 = ay;
    M = max(_e96, _e97);
    let _e100 = ax;
    let _e101 = ay;
    m = min(_e100, _e101);
    let _e104 = M;
    let _e105 = M;
    let _e107 = m;
    let _e108 = m;
    F2_ = ((_e104 * _e105) - (_e107 * _e108));
    let _e112 = pp;
    let _e113 = pp;
    let _e115 = F2_;
    sq = (dot(_e112, _e113) - _e115);
    let _e118 = sq;
    let _e119 = sq;
    let _e122 = pp;
    let _e125 = pp;
    let _e128 = F2_;
    D = sqrt(((_e118 * _e119) + (((4f * _e122.y) * _e125.y) * _e128)));
    let _e133 = sq;
    if (_e133 >= 0f) {
        let _e137 = sq;
        let _e138 = D;
        local_2 = (0.5f * (_e137 + _e138));
    } else {
        let _e142 = pp;
        let _e145 = pp;
        let _e148 = F2_;
        let _e150 = D;
        let _e151 = sq;
        local_2 = ((((2f * _e142.y) * _e145.y) * _e148) / max((_e150 - _e151), 0.00000001f));
    }
    let _e157 = local_2;
    b2_ = _e157;
    let _e159 = b2_;
    b = sqrt(_e159);
    let _e162 = b2_;
    let _e163 = F2_;
    a = sqrt((_e162 + _e163));
    let _e167 = a;
    let _e168 = b;
    let _e170 = M;
    let _e171 = m;
    k = max(((_e167 * _e168) - (_e170 * _e171)), 0f);
    let _e178 = k;
    let _e180 = k;
    let _e182 = F2_;
    let _e183 = F2_;
    let _e184 = F2_;
    let _e187 = k;
    let _e189 = k;
    b02_ = (((2f * _e178) * _e180) / max((_e182 + sqrt(((_e183 * _e184) + ((4f * _e187) * _e189)))), 0.00000001f));
    let _e198 = pp;
    let _e199 = b02_;
    let _e200 = F2_;
    let _e203 = a;
    let _e207 = b02_;
    let _e209 = b;
    pp0_ = (_e198 * vec2<f32>((sqrt((_e199 + _e200)) / max(_e203, 0.000001f)), (sqrt(_e207) / max(_e209, 0.000001f))));
    let _e216 = tall;
    if _e216 {
        let _e217 = pp0_;
        local_3 = _e217.yx;
    } else {
        let _e219 = pp0_;
        local_3 = _e219;
    }
    let _e221 = local_3;
    let _e222 = c;
    let _e224 = glt_ratio;
    let _e231 = glt_getFromColor((((_e221 + _e222) / vec2<f32>(_e224, 1f)) + vec2(0.5f)));
    from_ = _e231;
    let _e233 = p_6;
    let _e234 = A_2;
    let _e235 = glt_rim(_e233, _e234);
    edge = _e235;
    let _e239 = ax;
    grown = smoothstep(0f, 0.02f, _e239);
    let _e244 = grown;
    let _e248 = edge;
    let _e253 = t;
    cover = max(smoothstep(0f, ((0.003f * _e244) + 0.000001f), _e248), (1f - smoothstep(0f, 0.01f, _e253)));
    let _e258 = grown;
    let _e259 = edge;
    lip = (_e258 * exp((-(max(_e259, 0f)) / 0.006f)));
    let _e268 = p_6;
    let _e269 = A_2;
    up = normalize(((_e268 / _e269) + vec2<f32>(0f, 0.000001f))).y;
    let _e278 = from_;
    let _e280 = from_;
    let _e284 = lip;
    let _e289 = up;
    let _e293 = (_e280.xyz * (1f - ((0.3f * _e284) * smoothstep(-0.2f, 0.6f, _e289))));
    from_.x = _e293.x;
    from_.y = _e293.y;
    from_.z = _e293.z;
    let _e300 = from_;
    let _e302 = from_;
    let _e305 = lip;
    let _e307 = from_;
    let _e311 = from_;
    let _e318 = up;
    let _e322 = (_e302.xyz + ((((0.18f * _e305) * _e307.w) * (vec3(1f) - _e311.xyz)) * smoothstep(0f, 0.6f, -(_e318))));
    from_.x = _e322.x;
    from_.y = _e322.y;
    from_.z = _e322.z;
    let _e329 = from_;
    let _e331 = from_;
    let _e335 = grown;
    let _e337 = edge;
    let _e347 = up;
    let _e351 = (_e331.xyz * (1f - (((0.12f * _e335) * exp((-(max(_e337, 0f)) / 0.05f))) * smoothstep(0f, 0.5f, _e347))));
    from_.x = _e351.x;
    from_.y = _e351.y;
    from_.z = _e351.z;
    let _e358 = uv_1;
    let _e359 = glt_getToColor(_e358);
    to = _e359;
    let _e361 = p_6;
    let _e367 = A_2;
    let _e368 = glt_rim((_e361 - vec2<f32>(0.006f, -0.01f)), _e367);
    depth = -(_e368);
    let _e373 = ax;
    let _e374 = ay;
    big = smoothstep(0.02f, 0.15f, min(_e373, _e374));
    let _e378 = to;
    let _e380 = to;
    let _e384 = big;
    let _e387 = t;
    let _e393 = depth;
    let _e398 = (_e380.xyz * (1f - (((0.3f * _e384) * (1f - _e387)) * (1f - smoothstep(0f, 0.03f, _e393)))));
    to.x = _e398.x;
    to.y = _e398.y;
    to.z = _e398.z;
    let _e405 = to;
    let _e406 = from_;
    let _e407 = cover;
    return mix(_e405, _e406, vec4(_e407));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
