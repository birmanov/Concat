// SPDX-License-Identifier: MIT
// Drench from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_refraction: f32 = 1f;

const glt_cling: f32 = 0.4f;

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
    let _e7 = p_5;
    p3_ = fract((vec3<f32>(_e7.xyx) * 0.1031f));
    let _e14 = p3_;
    let _e15 = p3_;
    let _e16 = p3_;
    p3_ = (_e14 + vec3(dot(_e15, (_e16.yzx + vec3(33.33f)))));
    let _e24 = p3_;
    let _e26 = p3_;
    let _e29 = p3_;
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
    let _e46 = glt_hash((_e41 + vec2<f32>(1f, 1f)));
    let _e47 = f;
    let _e50 = f;
    return mix(mix(_e25, _e31, _e32.x), mix(_e40, _e46, _e47.x), _e50.y);
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e9 = v_1;
    let _e11 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e9 - (floor((_e9 / _e11)) * _e11)))));
}

fn glt_beads(q: vec2<f32>, scale: f32, density: f32, seed: f32) -> f32 {
    var q_1: vec2<f32>;
    var scale_1: f32;
    var density_1: f32;
    var seed_1: f32;
    var cell: vec2<f32>;
    var id: vec2<f32>;
    var c: vec2<f32>;
    var r: f32;
    var d: f32;

    q_1 = q;
    scale_1 = scale;
    density_1 = density;
    seed_1 = seed;
    let _e13 = q_1;
    let _e14 = scale_1;
    cell = (_e13 * _e14);
    let _e17 = cell;
    let _e19 = seed_1;
    id = (floor(_e17) + vec2(_e19));
    let _e25 = id;
    let _e26 = glt_hash(_e25);
    let _e27 = id;
    let _e31 = glt_hash((_e27 + vec2(7.3f)));
    c = (vec2(0.3f) + (0.4f * vec2<f32>(_e26, _e31)));
    let _e39 = id;
    let _e43 = glt_hash((_e39 + vec2(3.7f)));
    r = mix(0.1f, 0.28f, _e43);
    let _e46 = cell;
    let _e48 = c;
    let _e51 = r;
    d = (length((fract(_e46) - _e48)) / _e51);
    let _e54 = id;
    let _e58 = glt_hash((_e54 + vec2(1.9f)));
    let _e59 = density_1;
    let _e63 = d;
    let _e64 = d;
    return (step(_e58, _e59) * sqrt(max(0f, (1f - (_e63 * _e64)))));
}

fn glt_across(q_2: vec2<f32>) -> f32 {
    var q_3: vec2<f32>;
    var d_1: vec2<f32> = vec2<f32>(0.9119215f, 0.41036466f);

    q_3 = q_2;
    let _e15 = q_3;
    let _e16 = d_1;
    let _e18 = glt_ratio;
    let _e19 = d_1;
    let _e22 = d_1;
    return (dot(_e15, _e16) / ((_e18 * _e19.x) + _e22.y));
}

fn glt_water(q_4: vec2<f32>, p_8: f32) -> f32 {
    var q_5: vec2<f32>;
    var p_9: f32;
    var hitT: f32;
    var front: f32;
    var ahead: f32;
    var sheet: f32;
    var spray: f32;
    var drainT: f32;
    var level: f32;
    var waves: f32;
    var body: f32;
    var rx: f32;
    var lane: f32;
    var w: f32;
    var x: f32;
    var bump: f32;
    var rivulet: f32;
    var slide: f32;
    var tail: f32;
    var bead: f32;
    var left: f32;

    q_5 = q_4;
    p_9 = p_8;
    let _e9 = p_9;
    hitT = clamp((_e9 / 0.24f), 0f, 1f);
    let _e21 = hitT;
    let _e24 = hitT;
    front = mix(-0.32f, 1.3f, (1f - ((1f - _e21) * (1f - _e24))));
    let _e30 = front;
    let _e31 = q_5;
    let _e32 = glt_across(_e31);
    let _e35 = q_5;
    let _e39 = p_9;
    let _e44 = glt_noise(((_e35 * 5f) + vec2<f32>(0f, (_e39 * 2f))));
    ahead = ((_e30 - _e32) + (0.1f * (_e44 - 0.5f)));
    let _e52 = ahead;
    sheet = smoothstep(0f, 0.08f, _e52);
    let _e55 = q_5;
    let _e58 = p_9;
    let _e65 = glt_beads((_e55 + vec2<f32>(0f, (0.3f * _e58))), 18f, 0.55f, 0f);
    let _e70 = ahead;
    let _e74 = sheet;
    spray = ((_e65 * smoothstep(-0.28f, -0.03f, _e70)) * (1f - _e74));
    let _e84 = p_9;
    drainT = smoothstep(0.38f, 0.78f, _e84);
    let _e90 = drainT;
    level = mix(1.3f, -0.4f, _e90);
    let _e93 = q_5;
    let _e97 = q_5;
    let _e101 = p_9;
    let _e106 = glt_noise(vec2<f32>((_e93.x * 4f), ((_e97.y * 2f) + (_e101 * 6f))));
    let _e108 = q_5;
    let _e112 = q_5;
    let _e116 = p_9;
    let _e121 = glt_noise(vec2<f32>((_e108.x * 10f), ((_e112.y * 5f) + (_e116 * 12f))));
    waves = (_e106 + (0.3f * _e121));
    let _e125 = sheet;
    let _e128 = level;
    let _e129 = q_5;
    let _e133 = q_5;
    let _e139 = glt_noise(((_e133 * 3f) + vec2(9f)));
    let _e147 = waves;
    body = ((_e125 * smoothstep(0f, 0.2f, ((_e128 - _e129.y) + (0.3f * (_e139 - 0.5f))))) * (0.5f + _e147));
    let _e151 = q_5;
    let _e156 = q_5;
    let _e160 = q_5;
    let _e165 = glt_noise(vec2<f32>((_e156.x * 2f), (_e160.y * 2.2f)));
    rx = ((_e151.x * 5f) + (0.8f * (_e165 - 0.5f)));
    let _e171 = rx;
    lane = floor(_e171);
    let _e176 = lane;
    let _e179 = glt_hash(vec2<f32>(_e176, 2f));
    w = mix(0.18f, 0.32f, _e179);
    let _e182 = rx;
    let _e187 = lane;
    let _e190 = glt_hash(vec2<f32>(_e187, 5f));
    let _e195 = w;
    x = (((fract(_e182) - 0.5f) - (0.2f * (_e190 - 0.5f))) / _e195);
    let _e200 = x;
    let _e201 = x;
    bump = max(0f, (1f - (_e200 * _e201)));
    let _e207 = lane;
    let _e210 = glt_hash(vec2<f32>(_e207, 4f));
    let _e212 = bump;
    let _e214 = bump;
    let _e216 = level;
    let _e219 = level;
    let _e220 = q_5;
    let _e223 = lane;
    let _e224 = p_9;
    let _e228 = glt_noise(vec2<f32>(_e223, (_e224 * 4f)));
    let _e236 = q_5;
    let _e241 = lane;
    let _e244 = glt_hash(vec2<f32>(_e241, 6f));
    rivulet = ((((step(0.65f, _e210) * _e212) * _e214) * smoothstep((_e216 - 0.6f), _e219, (_e220.y + (0.3f * _e228)))) * (1f - smoothstep(0f, 0.05f, ((_e236.y - 0.35f) - (0.7f * _e244)))));
    let _e253 = p_9;
    slide = smoothstep(0.5f, 1f, _e253);
    let _e258 = q_5;
    let _e263 = slide;
    let _e267 = lane;
    let _e270 = glt_hash(vec2<f32>(_e267, 9f));
    tail = smoothstep(0f, 0.2f, ((_e258.y - mix(1.25f, -0.6f, _e263)) - (0.3f * _e270)));
    let _e275 = q_5;
    let _e278 = slide;
    let _e280 = slide;
    let _e287 = glt_beads((_e275 + vec2<f32>(0f, ((1.3f * _e278) * _e280))), 11f, 0.3f, 5f);
    let _e288 = level;
    let _e291 = level;
    let _e294 = q_5;
    bead = (_e287 * smoothstep((_e288 - 0.1f), (_e291 + 0.1f), _e294.y));
    let _e299 = sheet;
    let _e301 = rivulet;
    let _e304 = tail;
    let _e308 = bead;
    let _e315 = p_9;
    left = ((_e299 * max(((0.12f * _e301) * (1f - _e304)), (0.9f * _e308))) * (1f - smoothstep(0.75f, 1f, _e315)));
    let _e320 = body;
    let _e321 = left;
    let _e323 = spray;
    return max(max(_e320, _e321), _e323);
}

fn glt_scene(uv: vec2<f32>, swap: f32) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var swap_1: f32;

    uv_1 = uv;
    swap_1 = swap;
    let _e9 = uv_1;
    let _e10 = glt_mirror(_e9);
    uv_1 = _e10;
    let _e11 = uv_1;
    let _e12 = glt_getFromColor(_e11);
    let _e13 = uv_1;
    let _e14 = glt_getToColor(_e13);
    let _e15 = swap_1;
    return mix(_e12, _e14, vec4(_e15));
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var p_10: f32;
    var q_6: vec2<f32>;
    var e: f32 = 0.003f;
    var h: f32;
    var n: vec2<f32>;
    var g: f32;
    var flow: f32;
    var swap_2: f32;
    var st: vec2<f32>;
    var b: f32;
    var col: vec4<f32>;
    var nn: vec3<f32>;
    var spec: f32;
    var rim: f32;
    var c_1: vec3<f32>;

    uv_3 = uv_2;
    let _e7 = glt_progress;
    p_10 = _e7;
    let _e9 = uv_3;
    let _e11 = glt_ratio;
    let _e13 = uv_3;
    q_6 = vec2<f32>((_e9.x * _e11), _e13.y);
    let _e19 = q_6;
    let _e20 = p_10;
    let _e21 = glt_water(_e19, _e20);
    h = _e21;
    let _e23 = q_6;
    let _e24 = e;
    let _e28 = p_10;
    let _e29 = glt_water((_e23 + vec2<f32>(_e24, 0f)), _e28);
    let _e30 = h;
    let _e32 = q_6;
    let _e34 = e;
    let _e37 = p_10;
    let _e38 = glt_water((_e32 + vec2<f32>(0f, _e34)), _e37);
    let _e39 = h;
    let _e42 = e;
    n = (vec2<f32>((_e29 - _e30), (_e38 - _e39)) / vec2(_e42));
    let _e46 = n;
    g = length(_e46);
    let _e49 = n;
    let _e51 = g;
    let _e52 = g;
    n = (_e49 / vec2(sqrt((1f + ((_e51 * _e52) / 25f)))));
    let _e60 = q_6;
    let _e66 = p_10;
    let _e71 = glt_noise(((_e60 * vec2<f32>(4f, 2.5f)) + vec2<f32>(0f, (_e66 * 6f))));
    flow = _e71;
    let _e75 = p_10;
    let _e79 = q_6;
    let _e80 = glt_across(_e79);
    let _e84 = flow;
    swap_2 = smoothstep(0f, 1f, ((((_e75 - 0.16f) - (0.12f * _e80)) + (0.3f * (_e84 - 0.5f))) / 0.1f));
    let _e93 = uv_3;
    let _e94 = n;
    st = (_e93 - ((_e94 * 0.012f) * glt_refraction));
    let _e103 = h;
    b = (0.01f * min(_e103, 1f));
    let _e108 = st;
    let _e109 = swap_2;
    let _e110 = glt_scene(_e108, _e109);
    let _e113 = st;
    let _e114 = b;
    let _e116 = b;
    let _e120 = swap_2;
    let _e121 = glt_scene((_e113 + vec2<f32>(_e114, (0.3f * _e116))), _e120);
    let _e122 = st;
    let _e123 = b;
    let _e125 = b;
    let _e129 = swap_2;
    let _e130 = glt_scene((_e122 - vec2<f32>(_e123, (0.3f * _e125))), _e129);
    let _e132 = st;
    let _e135 = b;
    let _e137 = b;
    let _e140 = swap_2;
    let _e141 = glt_scene((_e132 + vec2<f32>((-0.3f * _e135), _e137)), _e140);
    let _e143 = st;
    let _e146 = b;
    let _e148 = b;
    let _e151 = swap_2;
    let _e152 = glt_scene((_e143 - vec2<f32>((-0.3f * _e146), _e148)), _e151);
    col = ((_e110 * 0.28f) + ((((_e121 + _e130) + _e141) + _e152) * 0.18f));
    let _e158 = n;
    let _e161 = (-(_e158) * 0.15f);
    nn = normalize(vec3<f32>(_e161.x, _e161.y, 1f));
    let _e169 = nn;
    let _e186 = h;
    spec = (pow(max(0f, dot(_e169, vec3<f32>(-0.27244598f, 0.31785363f, 0.90815324f))), 60f) * smoothstep(0f, 0.1f, _e186));
    let _e192 = g;
    let _e196 = h;
    rim = (smoothstep(12f, 30f, _e192) * smoothstep(0f, 0.05f, _e196));
    let _e200 = col;
    let _e204 = h;
    let _e210 = rim;
    let _e219 = h;
    let _e224 = spec;
    c_1 = ((_e200.xyz * ((1f + (0.06f * min(_e204, 1.5f))) - (0.2f * _e210))) + (vec3<f32>(0.9f, 0.96f, 1f) * ((0.05f * min(_e219, 1f)) + (0.6f * _e224))));
    let _e230 = c_1;
    let _e233 = min(_e230, vec3(1f));
    let _e234 = col;
    return vec4<f32>(_e233.x, _e233.y, _e233.z, _e234.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
