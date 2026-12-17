// SPDX-License-Identifier: MIT
// HoneycombFill from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_size: f32 = 5f;

const glt_honeyColor: vec4<f32> = vec4<f32>(1f, 0.66f, 0.16f, 1f);

const glt_waxColor: vec4<f32> = vec4<f32>(0.97f, 0.86f, 0.55f, 1f);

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
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e8 = p_5;
    p3_ = fract((vec3<f32>(_e8.xyx) * 0.1031f));
    let _e15 = p3_;
    let _e16 = p3_;
    let _e17 = p3_;
    p3_ = (_e15 + vec3(dot(_e16, (_e17.yzx + vec3(33.33f)))));
    let _e25 = p3_;
    let _e27 = p3_;
    let _e30 = p3_;
    return fract(((_e25.x + _e27.y) * _e30.z));
}

fn glt_hexDist(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;

    p_7 = p_6;
    let _e8 = p_7;
    p_7 = abs(_e8);
    let _e10 = p_7;
    let _e12 = p_7;
    return max(_e10.x, dot(_e12, vec2<f32>(0.5f, 0.8660254f)));
}

fn glt_stage(center: vec2<f32>, toCells: vec2<f32>) -> f32 {
    var center_1: vec2<f32>;
    var toCells_1: vec2<f32>;
    var cy: f32;
    var start: f32;

    center_1 = center;
    toCells_1 = toCells;
    let _e10 = center_1;
    let _e12 = toCells_1;
    cy = clamp(((_e10.y / _e12.y) + 0.5f), 0f, 1f);
    let _e23 = center_1;
    let _e29 = glt_hash(((_e23 * 7.13f) + vec2(3.1f)));
    let _e32 = cy;
    start = (0.42f * ((0.6f * _e29) + (0.4f * _e32)));
    let _e37 = glt_progress;
    let _e38 = start;
    return clamp(((_e37 - _e38) / 0.55f), 0f, 1f);
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e10 = v_1;
    let _e12 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e10 - (floor((_e10 / _e12)) * _e12)))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var toCells_2: vec2<f32>;
    var p_8: vec2<f32>;
    var grid: vec2<f32> = vec2<f32>(1f, 1.7320508f);
    var a: vec2<f32>;
    var b: vec2<f32>;
    var local: vec2<f32>;
    var center_2: vec2<f32>;
    var q: vec2<f32>;
    var hd: f32;
    var px: f32;
    var u: f32;
    var fill: f32;
    var wall: f32;
    var level: f32;
    var below: f32;
    var inHoney: f32;
    var tint: f32;
    var toc: vec4<f32>;
    var amber: vec3<f32>;
    var honey: vec3<f32>;
    var surface: f32;
    var busy: f32;
    var from_: vec4<f32>;
    var c: vec4<f32>;
    var aq: vec2<f32>;
    var local_1: vec2<f32>;
    var side: vec2<f32>;
    var other: f32;
    var comb: f32;
    var wax: f32;

    uv_1 = uv;
    let _e8 = glt_ratio;
    let _e12 = glt_ratio;
    toCells_2 = ((vec2<f32>(_e8, 1f) * glt_size) / vec2(min(_e12, 1f)));
    let _e18 = uv_1;
    let _e22 = toCells_2;
    p_8 = ((_e18 - vec2(0.5f)) * _e22);
    let _e29 = p_8;
    let _e30 = grid;
    let _e36 = grid;
    a = ((floor((_e29 / _e30)) + vec2(0.5f)) * _e36);
    let _e39 = p_8;
    let _e41 = grid;
    let _e44 = grid;
    let _e50 = grid;
    b = ((floor(((_e39 - (0.5f * _e41)) / _e44)) + vec2(1f)) * _e50);
    let _e53 = p_8;
    let _e54 = a;
    let _e56 = p_8;
    let _e57 = a;
    let _e60 = p_8;
    let _e61 = b;
    let _e63 = p_8;
    let _e64 = b;
    if (dot((_e53 - _e54), (_e56 - _e57)) < dot((_e60 - _e61), (_e63 - _e64))) {
        let _e68 = a;
        local = _e68;
    } else {
        let _e69 = b;
        local = _e69;
    }
    let _e71 = local;
    center_2 = _e71;
    let _e73 = p_8;
    let _e74 = center_2;
    q = (_e73 - _e74);
    let _e77 = q;
    let _e78 = glt_hexDist(_e77);
    hd = _e78;
    let _e81 = toCells_2;
    px = (0.0015f * _e81.y);
    let _e85 = center_2;
    let _e86 = toCells_2;
    let _e87 = glt_stage(_e85, _e86);
    u = _e87;
    let _e91 = u;
    fill = smoothstep(0f, 0.62f, _e91);
    let _e96 = hd;
    wall = smoothstep(0.3f, 0.5f, _e96);
    let _e102 = fill;
    let _e105 = wall;
    let _e107 = fill;
    let _e110 = fill;
    level = (mix(-0.64f, 0.66f, _e102) + (((0.36f * _e105) * _e107) * (1f - _e110)));
    let _e115 = level;
    let _e116 = q;
    below = (_e115 - _e116.y);
    let _e120 = px;
    let _e122 = px;
    let _e123 = below;
    inHoney = smoothstep(-(_e120), _e122, _e123);
    let _e134 = u;
    tint = (1f * (1f - smoothstep(0.55f, 1f, _e134)));
    let _e139 = uv_1;
    let _e140 = q;
    let _e143 = tint;
    let _e145 = toCells_2;
    let _e148 = glt_mirror((_e139 - (((_e140 * 0.3f) * _e143) / _e145)));
    let _e149 = glt_getToColor(_e148);
    toc = _e149;
    let _e151 = toc;
    let _e156 = toc;
    amber = (((_e151.xyz * 1.1f) + vec3((0.16f * _e156.w))) * vec3<f32>(1f, 0.66f, 0.16f));
    let _e169 = toc;
    let _e171 = amber;
    let _e172 = tint;
    honey = mix(_e169.xyz, _e171, vec3(_e172));
    let _e176 = below;
    let _e186 = level;
    surface = (exp((-(max(_e176, 0f)) * 22f)) * smoothstep(0f, 0.08f, (0.66f - _e186)));
    let _e191 = honey;
    let _e192 = tint;
    let _e193 = toc;
    let _e210 = surface;
    honey = (_e191 + ((((_e192 * _e193.w) * mix(vec3<f32>(1f, 0.66f, 0.16f), vec3(1f), vec3(0.5f))) * 0.55f) * _e210));
    let _e213 = honey;
    let _e216 = tint;
    let _e220 = q;
    honey = (_e213 * (1f - ((0.15f * _e216) * smoothstep(0.05f, 0.55f, -(_e220.y)))));
    let _e228 = u;
    busy = sin((3.1415927f * _e228));
    let _e232 = uv_1;
    let _e233 = glt_getFromColor(_e232);
    from_ = _e233;
    let _e235 = from_;
    let _e237 = from_;
    let _e241 = busy;
    let _e244 = inHoney;
    let _e248 = (_e237.xyz * (1f - ((0.14f * _e241) * (1f - _e244))));
    from_.x = _e248.x;
    from_.y = _e248.y;
    from_.z = _e248.z;
    let _e255 = from_;
    let _e256 = honey;
    let _e257 = toc;
    let _e263 = inHoney;
    c = mix(_e255, vec4<f32>(_e256.x, _e256.y, _e256.z, _e257.w), vec4(_e263));
    let _e267 = q;
    aq = abs(_e267);
    let _e270 = aq;
    let _e272 = aq;
    if (_e270.x > dot(_e272, vec2<f32>(0.5f, 0.8660254f))) {
        let _e278 = q;
        local_1 = vec2<f32>(sign(_e278.x), 0f);
    } else {
        let _e286 = q;
        local_1 = (vec2<f32>(0.5f, 0.8660254f) * sign(_e286));
    }
    let _e290 = local_1;
    side = _e290;
    let _e293 = center_2;
    let _e294 = side;
    let _e296 = toCells_2;
    let _e297 = glt_stage((_e293 + _e294), _e296);
    other = sin((3.1415927f * _e297));
    let _e301 = busy;
    let _e302 = other;
    let _e306 = glt_progress;
    comb = max(max(_e301, _e302), (0.4f * sin((3.1415927f * _e306))));
    let _e312 = comb;
    let _e314 = px;
    let _e317 = px;
    let _e319 = hd;
    wax = (_e312 * smoothstep((0.455f - _e314), (0.455f + _e317), _e319));
    let _e323 = c;
    let _e325 = c;
    let _e329 = busy;
    let _e333 = hd;
    let _e337 = wax;
    let _e341 = (_e325.xyz * (1f - (((0.2f * _e329) * smoothstep(0.3f, 0.455f, _e333)) * (1f - _e337))));
    c.x = _e341.x;
    c.y = _e341.y;
    c.z = _e341.z;
    let _e348 = c;
    let _e350 = c;
    let _e358 = c;
    let _e368 = wax;
    let _e371 = mix(_e350.xyz, (vec3<f32>(0.97f, 0.86f, 0.55f) * _e358.w), vec3((0.85f * _e368)));
    c.x = _e371.x;
    c.y = _e371.y;
    c.z = _e371.z;
    let _e378 = c;
    return _e378;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
