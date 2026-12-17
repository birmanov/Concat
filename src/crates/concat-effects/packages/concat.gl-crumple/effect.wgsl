// SPDX-License-Identifier: MIT
// Crumple from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_creases: i32 = 16i;

const glt_size: f32 = 0.2f;

const glt_direction: vec2<f32> = vec2<f32>(1f, 0.4f);

const glt_paper: vec4<f32> = vec4<f32>(0.96f, 0.95f, 0.91f, 1f);

const glt_shadow: vec4<f32> = vec4<f32>(0f, 0f, 0f, 0.45f);

const glt_PI: f32 = 3.1415927f;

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

    p_5 = p_4;
    let _e11 = p_5;
    let _e16 = p_5;
    p_5 = vec2<f32>(dot(_e11, vec2<f32>(127.1f, 311.7f)), dot(_e16, vec2<f32>(269.5f, 183.3f)));
    let _e22 = p_5;
    return fract((sin(_e22) * 43758.547f));
}

fn glt_rot(a: f32) -> mat2x2<f32> {
    var a_1: f32;
    var s: f32;
    var c: f32;

    a_1 = a;
    let _e11 = a_1;
    s = sin(_e11);
    let _e14 = a_1;
    c = cos(_e14);
    let _e17 = c;
    let _e18 = s;
    let _e20 = s;
    let _e21 = c;
    return mat2x2<f32>(vec2<f32>(_e17, -(_e18)), vec2<f32>(_e20, _e21));
}

fn glt_frame(a_2: vec2<f32>) -> f32 {
    var a_3: vec2<f32>;

    a_3 = a_2;
    let _e12 = glt_ratio;
    let _e14 = a_3;
    let _e21 = a_3;
    return min(((0.5f * _e12) / max(abs(_e14.x), 0.0001f)), (0.5f / max(abs(_e21.y), 0.0001f)));
}

fn glt_outline(a_4: vec2<f32>, c_1: f32, k: f32, radius: f32) -> f32 {
    var a_5: vec2<f32>;
    var c_2: f32;
    var k_1: f32;
    var radius_1: f32;
    var rect: f32;
    var th: f32;
    var buckle: f32;
    var i: f32;
    var a0_: f32;
    var a1_: f32;
    var v0_: vec2<f32>;
    var v1_: vec2<f32>;
    var e: vec2<f32>;
    var ball: f32;

    a_5 = a_4;
    c_2 = c_1;
    k_1 = k;
    radius_1 = radius;
    let _e17 = a_5;
    let _e18 = glt_frame(_e17);
    rect = _e18;
    let _e20 = a_5;
    let _e22 = a_5;
    th = atan2(_e20.y, _e22.x);
    let _e29 = th;
    let _e39 = th;
    let _e49 = th;
    buckle = (((0.03f + (0.05f * abs(sin(((4f * _e29) + 0.7f))))) + (0.03f * abs(sin(((9f * _e39) + 2f))))) + (0.015f * abs(sin(((23f * _e49) + 1.3f)))));
    let _e58 = th;
    i = floor((((_e58 / 6.2831855f) + 0.5f) * 9f));
    let _e69 = i;
    a0_ = ((((_e69 * 2f) * glt_PI) / 9f) - glt_PI);
    let _e77 = a0_;
    a1_ = (_e77 + 0.69813174f);
    let _e85 = a0_;
    let _e87 = a0_;
    let _e92 = i;
    let _e100 = glt_hash2_(vec2<f32>((_e92 - (floor((_e92 / 9f)) * 9f)), 3f));
    v0_ = (vec2<f32>(cos(_e85), sin(_e87)) * (0.78f + (0.27f * _e100.x)));
    let _e106 = a1_;
    let _e108 = a1_;
    let _e113 = i;
    let _e115 = (_e113 + 1f);
    let _e123 = glt_hash2_(vec2<f32>((_e115 - (floor((_e115 / 9f)) * 9f)), 3f));
    v1_ = (vec2<f32>(cos(_e106), sin(_e108)) * (0.78f + (0.27f * _e123.x)));
    let _e129 = v1_;
    let _e130 = v0_;
    e = (_e129 - _e130);
    let _e133 = radius_1;
    let _e134 = v0_;
    let _e136 = e;
    let _e139 = v0_;
    let _e141 = e;
    let _e146 = a_5;
    let _e148 = e;
    let _e151 = a_5;
    let _e153 = e;
    ball = ((_e133 * ((_e134.x * _e136.y) - (_e139.y * _e141.x))) / ((_e146.x * _e148.y) - (_e151.y * _e153.x)));
    let _e159 = rect;
    let _e162 = c_2;
    let _e166 = c_2;
    let _e167 = buckle;
    let _e171 = ball;
    let _e172 = k_1;
    return mix(((_e159 * mix(1f, 0.75f, _e162)) * (1f - (_e166 * _e167))), _e171, _e172);
}

fn glt_fold(x: vec2<f32>, seed: f32, n: i32, span: vec2<f32>, len: f32, c_3: f32, px: f32, weight: f32, grad: ptr<function, vec2<f32>>, shift: ptr<function, vec2<f32>>, valley: ptr<function, f32>, ridge: ptr<function, f32>) {
    var x_1: vec2<f32>;
    var seed_1: f32;
    var n_1: i32;
    var span_1: vec2<f32>;
    var len_1: f32;
    var c_4: f32;
    var px_1: f32;
    var weight_1: f32;
    var tilt: f32;
    var i_1: i32 = 0i;
    var fi: f32;
    var h: vec2<f32>;
    var g: vec2<f32>;
    var o: vec2<f32>;
    var nrm: vec2<f32>;
    var d: f32;
    var along: f32;
    var l: f32;
    var start: f32;
    var act: f32;
    var local: f32;
    var amp: f32;
    var side: f32;
    var line: f32;

    x_1 = x;
    seed_1 = seed;
    n_1 = n;
    span_1 = span;
    len_1 = len;
    c_4 = c_3;
    px_1 = px;
    weight_1 = weight;
    let _e30 = n_1;
    tilt = (2f / sqrt(f32(_e30)));
    loop {
        let _e37 = i_1;
        if !((_e37 < 32i)) {
            break;
        }
        {
            let _e44 = i_1;
            let _e45 = n_1;
            if (_e44 >= _e45) {
                break;
            }
            let _e47 = i_1;
            fi = f32(_e47);
            let _e50 = fi;
            let _e51 = seed_1;
            let _e53 = glt_hash2_(vec2<f32>(_e50, _e51));
            h = _e53;
            let _e55 = fi;
            let _e56 = seed_1;
            let _e60 = glt_hash2_(vec2<f32>(_e55, (_e56 + 11.8f)));
            g = _e60;
            let _e62 = h;
            let _e68 = span_1;
            o = (((_e62 - vec2(0.5f)) * 2f) * _e68);
            let _e74 = g;
            let _e81 = g;
            nrm = vec2<f32>(cos((6.2831855f * _e74.x)), sin((6.2831855f * _e81.x)));
            let _e87 = x_1;
            let _e88 = o;
            let _e90 = nrm;
            d = dot((_e87 - _e88), _e90);
            let _e93 = x_1;
            let _e94 = o;
            let _e96 = nrm;
            let _e99 = nrm;
            along = dot((_e93 - _e94), vec2<f32>(-(_e96.y), _e99.x));
            let _e104 = len_1;
            let _e106 = g;
            l = (_e104 * (0.5f + _e106.y));
            let _e112 = fi;
            let _e114 = n_1;
            start = ((0.4f * _e112) / f32(_e114));
            let _e118 = weight_1;
            let _e119 = start;
            let _e120 = start;
            let _e123 = c_4;
            let _e128 = l;
            let _e130 = l;
            let _e131 = along;
            act = ((_e118 * smoothstep(_e119, (_e120 + 0.3f), _e123)) * (1f - smoothstep((0.5f * _e128), _e130, abs(_e131))));
            let _e137 = h;
            if (_e137.x > 0.5f) {
                local = 1f;
            } else {
                local = -1f;
            }
            let _e145 = local;
            let _e148 = h;
            amp = (_e145 * (0.5f + (0.5f * _e148.y)));
            let _e154 = d;
            let _e155 = d;
            let _e157 = px_1;
            side = (_e154 / (abs(_e155) + _e157));
            let _e161 = (*grad);
            let _e162 = act;
            let _e163 = amp;
            let _e165 = side;
            let _e167 = nrm;
            let _e169 = tilt;
            (*grad) = (_e161 + ((((_e162 * _e163) * _e165) * _e167) * _e169));
            let _e172 = (*shift);
            let _e173 = act;
            let _e176 = side;
            let _e178 = nrm;
            (*shift) = (_e172 + (((_e173 * 0.03f) * _e176) * _e178));
            let _e184 = px_1;
            let _e186 = d;
            line = (1f - smoothstep(0f, (2f * _e184), abs(_e186)));
            let _e191 = amp;
            if (_e191 < 0f) {
                let _e194 = (*valley);
                let _e195 = act;
                let _e196 = line;
                (*valley) = (_e194 + (_e195 * _e196));
            } else {
                let _e199 = (*ridge);
                let _e200 = act;
                let _e201 = line;
                let _e203 = amp;
                (*ridge) = (_e199 + ((_e200 * _e201) * _e203));
            }
        }
        continuing {
            let _e41 = i_1;
            i_1 = (_e41 + 1i);
        }
    }
    return;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var b: vec4<f32>;
    var c_5: f32;
    var k_2: f32;
    var t: f32;
    var local_1: vec2<f32>;
    var dir: vec2<f32>;
    var radius_2: f32;
    var reach: f32;
    var local_2: f32;
    var bend: f32;
    var center: vec2<f32>;
    var angle: f32;
    var lift: f32;
    var p_6: vec2<f32>;
    var sp: vec2<f32>;
    var sl: f32;
    var local_3: vec2<f32>;
    var sd: f32;
    var blur: f32;
    var col: vec4<f32>;
    var q: vec2<f32>;
    var l_1: f32;
    var local_4: vec2<f32>;
    var dq: vec2<f32>;
    var edge: f32;
    var aa: f32;
    var inside: f32;
    var r: f32;
    var rect_1: f32;
    var s_1: vec2<f32>;
    var local_5: i32;
    var count: i32;
    var grad_1: vec2<f32> = vec2(0f);
    var shift_1: vec2<f32> = vec2(0f);
    var valley_1: f32 = 0f;
    var ridge_1: f32 = 0f;
    var g2_: vec2<f32> = vec2(0f);
    var s2_: vec2<f32> = vec2(0f);
    var v2_: f32 = 0f;
    var r2_: f32 = 0f;
    var piece: vec2<f32>;
    var rr: f32;
    var sphere: vec3<f32>;
    var n_2: vec3<f32>;
    var light: vec3<f32> = vec3<f32>(-0.4472136f, 0.5366563f, 0.7155418f);
    var diffuse: f32;
    var hv: vec3<f32>;
    var spec: f32;
    var level: f32;
    var relief: f32;
    var shade: f32;
    var f: vec2<f32>;
    var img: vec4<f32>;
    var ball_1: vec4<f32>;
    var m: f32;
    var o_1: vec4<f32>;
    var local_6: vec4<f32>;

    uv_1 = uv;
    let _e11 = uv_1;
    let _e12 = glt_getToColor(_e11);
    b = _e12;
    let _e16 = glt_progress;
    c_5 = smoothstep(0f, 0.6f, _e16);
    let _e21 = glt_progress;
    k_2 = smoothstep(0.1f, 0.62f, _e21);
    let _e26 = glt_progress;
    t = smoothstep(0.58f, 1f, _e26);
    let _e29 = t;
    let _e30 = t;
    t = (_e29 * _e30);
    if true {
        local_1 = vec2<f32>(0.92847675f, 0.3713907f);
    } else {
        local_1 = vec2<f32>(1f, 0f);
    }
    let _e50 = local_1;
    dir = _e50;
    let _e57 = t;
    radius_2 = (0.2f * mix(1f, 0.6f, _e57));
    let _e62 = dir;
    let _e65 = glt_ratio;
    let _e67 = dir;
    let _e73 = radius_2;
    reach = (((0.5f * ((abs(_e62.x) * _e65) + abs(_e67.y))) + (1.2f * _e73)) + 0.3f);
    let _e79 = dir;
    if (_e79.x < 0f) {
        local_2 = -1f;
    } else {
        local_2 = 1f;
    }
    let _e87 = local_2;
    bend = _e87;
    let _e89 = dir;
    let _e90 = reach;
    let _e92 = t;
    let _e94 = dir;
    let _e97 = dir;
    let _e102 = bend;
    let _e104 = t;
    center = (((_e89 * _e90) * _e92) + (((vec2<f32>(-(_e94.y), _e97.x) * 0.15f) * _e102) * sin((glt_PI * _e104))));
    let _e111 = c_5;
    let _e114 = bend;
    let _e116 = t;
    angle = ((0.6f * _e111) - ((5f * _e114) * _e116));
    let _e121 = c_5;
    let _e124 = t;
    lift = ((0.012f * _e121) + (0.06f * _e124));
    let _e128 = uv_1;
    let _e132 = glt_ratio;
    p_6 = ((_e128 - vec2(0.5f)) * vec2<f32>(_e132, 1f));
    let _e137 = angle;
    let _e138 = glt_rot(_e137);
    let _e139 = p_6;
    let _e140 = center;
    let _e146 = lift;
    sp = (_e138 * ((_e139 - _e140) - (vec2<f32>(0.6f, -1f) * _e146)));
    let _e151 = sp;
    sl = length(_e151);
    let _e154 = sl;
    let _e155 = sl;
    if (_e155 > 0.00001f) {
        let _e158 = sp;
        let _e159 = sl;
        local_3 = (_e158 / vec2(_e159));
    } else {
        local_3 = vec2<f32>(1f, 0f);
    }
    let _e166 = local_3;
    let _e167 = c_5;
    let _e168 = k_2;
    let _e169 = radius_2;
    let _e170 = glt_outline(_e166, _e167, _e168, _e169);
    sd = (_e154 - _e170);
    let _e175 = lift;
    blur = (0.005f + (1.2f * _e175));
    let _e179 = b;
    let _e192 = c_5;
    let _e195 = blur;
    let _e197 = blur;
    let _e198 = sd;
    let _e203 = mix(_e179.xyz, vec3<f32>(0f, 0f, 0f), vec3(((0.45f * _e192) * (1f - smoothstep(-(_e195), _e197, _e198)))));
    let _e204 = b;
    col = vec4<f32>(_e203.x, _e203.y, _e203.z, _e204.w);
    let _e211 = angle;
    let _e212 = glt_rot(_e211);
    let _e213 = p_6;
    let _e214 = center;
    q = (_e212 * (_e213 - _e214));
    let _e218 = q;
    l_1 = length(_e218);
    let _e221 = l_1;
    if (_e221 > 0.00001f) {
        let _e224 = q;
        let _e225 = l_1;
        local_4 = (_e224 / vec2(_e225));
    } else {
        local_4 = vec2<f32>(1f, 0f);
    }
    let _e232 = local_4;
    dq = _e232;
    let _e234 = dq;
    let _e235 = c_5;
    let _e236 = k_2;
    let _e237 = radius_2;
    let _e238 = glt_outline(_e234, _e235, _e236, _e237);
    edge = _e238;
    let _e243 = glt_progress;
    aa = ((0.003f * smoothstep(0f, 0.1f, _e243)) + 0.00001f);
    let _e250 = aa;
    let _e252 = aa;
    let _e253 = l_1;
    let _e254 = edge;
    inside = (1f - smoothstep(-(_e250), _e252, (_e253 - _e254)));
    let _e259 = inside;
    if (_e259 <= 0f) {
        let _e262 = col;
        return _e262;
    }
    let _e263 = l_1;
    let _e264 = edge;
    r = (_e263 / _e264);
    let _e267 = dq;
    let _e268 = glt_frame(_e267);
    rect_1 = _e268;
    let _e270 = dq;
    let _e271 = rect_1;
    let _e273 = r;
    let _e274 = r;
    let _e277 = r;
    let _e281 = k_2;
    s_1 = ((_e270 * _e271) * mix(_e273, (_e274 * (0.6f + (0.4f * _e277))), _e281));
    if false {
        local_5 = 1i;
    } else {
        local_5 = glt_creases;
    }
    let _e290 = local_5;
    count = _e290;
    let _e302 = s_1;
    let _e304 = count;
    let _e306 = glt_ratio;
    let _e311 = c_5;
    let _e313 = rect_1;
    let _e315 = edge;
    let _e319 = k_2;
    glt_fold(_e302, 7.3f, _e304, (0.45f * vec2<f32>(_e306, 1f)), 0.6f, _e311, ((0.003f * _e313) / _e315), (1f - (0.8f * _e319)), (&grad_1), (&shift_1), (&valley_1), (&ridge_1));
    let _e340 = q;
    let _e341 = radius_2;
    let _e345 = count;
    let _e349 = k_2;
    let _e351 = radius_2;
    let _e353 = k_2;
    glt_fold((_e340 / vec2(_e341)), 2.9f, _e345, vec2(0.7f), 8f, _e349, (0.003f / _e351), _e353, (&g2_), (&s2_), (&v2_), (&r2_));
    let _e362 = grad_1;
    let _e363 = g2_;
    grad_1 = (_e362 + (_e363 * 0.8f));
    let _e367 = s_1;
    let _e368 = shift_1;
    let _e370 = s2_;
    piece = ((_e367 + _e368) + (_e370 * 3f));
    let _e375 = l_1;
    let _e376 = radius_2;
    rr = clamp((_e375 / (_e376 * 1.1f)), 0f, 1f);
    let _e384 = q;
    let _e385 = radius_2;
    let _e390 = k_2;
    let _e393 = (((_e384 / vec2((_e385 * 1.1f))) * _e390) * 0.8f);
    let _e396 = rr;
    let _e398 = rr;
    let _e400 = k_2;
    sphere = vec3<f32>(_e393.x, _e393.y, sqrt((1f - (((0.64f * _e396) * _e398) * _e400))));
    let _e408 = sphere;
    let _e409 = grad_1;
    n_2 = normalize((_e408 + vec3<f32>(_e409.x, _e409.y, 0f)));
    let _e417 = n_2;
    let _e419 = angle;
    let _e421 = glt_rot(-(_e419));
    let _e422 = n_2;
    let _e424 = (_e421 * _e422.xy);
    n_2.x = _e424.x;
    n_2.y = _e424.y;
    let _e440 = n_2;
    let _e441 = light;
    diffuse = max(dot(_e440, _e441), 0f);
    let _e446 = light;
    hv = normalize((_e446 + vec3<f32>(0f, 0f, 1f)));
    let _e454 = n_2;
    let _e455 = hv;
    let _e461 = hv;
    spec = max((pow(max(dot(_e454, _e455), 0f), 20f) - pow(_e461.z, 20f)), 0f);
    let _e469 = light;
    level = _e469.z;
    let _e473 = c_5;
    relief = min((2f * _e473), 1f);
    let _e479 = relief;
    let _e481 = diffuse;
    let _e484 = level;
    let _e492 = spec;
    let _e494 = relief;
    shade = ((1f + (_e479 * (((0.12f + _e481) / (0.12f + _e484)) - 1f))) + ((0.7f * _e492) * _e494));
    let _e498 = shade;
    let _e500 = relief;
    let _e502 = valley_1;
    shade = (_e498 - ((0.2f * _e500) * min(_e502, 1f)));
    let _e507 = shade;
    let _e510 = k_2;
    let _e514 = r;
    shade = (_e507 * (1f - ((0.3f * _e510) * smoothstep(0.6f, 1f, _e514))));
    let _e519 = piece;
    let _e520 = glt_ratio;
    f = ((_e519 / vec2<f32>(_e520, 1f)) + vec2(0.5f));
    let _e530 = f;
    let _e532 = vec2(2f);
    let _e542 = glt_getFromColor((vec2(1f) - abs((vec2(1f) - (_e530 - (floor((_e530 / _e532)) * _e532))))));
    img = _e542;
    let _e544 = img;
    let _e546 = img;
    let _e555 = ridge_1;
    let _e565 = c_5;
    let _e568 = mix(_e546.xyz, vec3<f32>(0.96f, 0.95f, 0.91f), vec3((((0.6f * min(_e555, 1f)) * 1f) * _e565)));
    img.x = _e568.x;
    img.y = _e568.y;
    img.z = _e568.z;
    let _e575 = img;
    let _e577 = shade;
    let _e578 = (_e575.xyz * _e577);
    let _e579 = img;
    ball_1 = vec4<f32>(_e578.x, _e578.y, _e578.z, _e579.w);
    let _e586 = inside;
    let _e587 = ball_1;
    m = (_e586 * _e587.w);
    let _e591 = col;
    let _e593 = col;
    let _e596 = ball_1;
    let _e598 = m;
    let _e600 = mix((_e591.xyz * _e593.w), _e596.xyz, vec3(_e598));
    let _e601 = col;
    let _e604 = m;
    o_1 = vec4<f32>(_e600.x, _e600.y, _e600.z, mix(_e601.w, 1f, _e604));
    let _e611 = o_1;
    if (_e611.w > 0f) {
        let _e615 = o_1;
        let _e617 = o_1;
        let _e620 = (_e615.xyz / vec3(_e617.w));
        let _e621 = o_1;
        local_6 = vec4<f32>(_e620.x, _e620.y, _e620.z, _e621.w);
    } else {
        local_6 = vec4(0f);
    }
    let _e630 = local_6;
    return _e630;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
