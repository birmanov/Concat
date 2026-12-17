// SPDX-License-Identifier: MIT
// ForceField from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_size: f32 = 9f;

const glt_glow: f32 = 1f;

const glt_shieldColor: vec4<f32> = vec4<f32>(0.35f, 0.85f, 1f, 1f);

const glt_HIT0_: vec2<f32> = vec2<f32>(0.3f, 0.64f);

const glt_HIT1_: vec2<f32> = vec2<f32>(0.74f, 0.34f);

const glt_HIT2_: vec2<f32> = vec2<f32>(0.22f, 0.22f);

const glt_HIT3_: vec2<f32> = vec2<f32>(0.78f, 0.8f);

const glt_SHOT: vec3<f32> = vec3<f32>(0.12f, 0.24f, 0.36f);

const glt_END: f32 = 0.9f;

const glt_GROW: f32 = 0.1f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hexDist(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e15 = p_5;
    p_5 = abs(_e15);
    let _e17 = p_5;
    let _e19 = p_5;
    return max(_e17.x, dot(_e19, vec2<f32>(0.5f, 0.8660254f)));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e17 = v_1;
    let _e19 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e17 - (floor((_e17 / _e19)) * _e19)))));
}

fn glt_toAspect(v_2: vec2<f32>) -> vec2<f32> {
    var v_3: vec2<f32>;

    v_3 = v_2;
    let _e15 = v_3;
    let _e19 = glt_ratio;
    return ((_e15 - vec2(0.5f)) * vec2<f32>(_e19, 1f));
}

fn glt_arrival(q: vec2<f32>, shots: vec4<f32>) -> f32 {
    var q_1: vec2<f32>;
    var shots_1: vec4<f32>;

    q_1 = q;
    shots_1 = shots;
    let _e17 = shots_1;
    let _e19 = q_1;
    let _e20 = glt_toAspect(glt_HIT0_);
    let _e24 = shots_1;
    let _e26 = q_1;
    let _e27 = glt_toAspect(glt_HIT1_);
    let _e32 = shots_1;
    let _e34 = q_1;
    let _e35 = glt_toAspect(glt_HIT2_);
    let _e39 = shots_1;
    let _e41 = q_1;
    let _e42 = glt_toAspect(glt_HIT3_);
    return min(min((_e17.x + length((_e19 - _e20))), (_e24.y + length((_e26 - _e27)))), min((_e32.z + length((_e34 - _e35))), (_e39.w + length((_e41 - _e42)))));
}

fn glt_shotTimes() -> vec4<f32> {
    var s1_: f32;
    var s2_: f32;
    var s3_: f32;

    let _e18 = glt_toAspect(glt_HIT1_);
    let _e24 = glt_arrival(_e18, vec4<f32>(0f, 9f, 9f, 9f));
    s1_ = min(0.12f, (0.6f * _e24));
    let _e33 = glt_toAspect(glt_HIT2_);
    let _e35 = s1_;
    let _e39 = glt_arrival(_e33, vec4<f32>(0f, _e35, 9f, 9f));
    s2_ = min(0.24f, (0.6f * _e39));
    let _e48 = glt_toAspect(glt_HIT3_);
    let _e50 = s1_;
    let _e51 = s2_;
    let _e54 = glt_arrival(_e48, vec4<f32>(0f, _e50, _e51, 9f));
    s3_ = min(0.36f, (0.6f * _e54));
    let _e59 = s1_;
    let _e60 = s2_;
    let _e61 = s3_;
    return vec4<f32>(0f, _e59, _e60, _e61);
}

fn glt_timing(t: f32, last: f32) -> f32 {
    var t_1: f32;
    var last_1: f32;

    t_1 = t;
    last_1 = last;
    let _e19 = t_1;
    let _e20 = last_1;
    return (glt_END * smoothstep(0f, 1f, (_e19 / _e20)));
}

fn glt_flare(q_2: vec2<f32>, hit: vec2<f32>, t0_: f32) -> f32 {
    var q_3: vec2<f32>;
    var hit_1: vec2<f32>;
    var t0_1: f32;
    var dt: f32;
    var d: vec2<f32>;

    q_3 = q_2;
    hit_1 = hit;
    t0_1 = t0_;
    let _e19 = glt_progress;
    let _e20 = t0_1;
    dt = max((_e19 - _e20), 0f);
    let _e25 = q_3;
    let _e26 = hit_1;
    let _e27 = glt_toAspect(_e26);
    d = (_e25 - _e27);
    let _e30 = dt;
    let _e31 = dt;
    let _e35 = dt;
    let _e39 = d;
    let _e40 = d;
    return ((_e30 / (_e31 + 0.01f)) * exp(((-(_e35) / 0.07f) - (dot(_e39, _e40) / 0.006f))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var ar: vec2<f32>;
    var toCells: vec2<f32>;
    var p_6: vec2<f32>;
    var grid: vec2<f32> = vec2<f32>(1f, 1.7320508f);
    var a: vec2<f32>;
    var b: vec2<f32>;
    var local: vec2<f32>;
    var center: vec2<f32>;
    var local_1: vec2<f32>;
    var q_4: vec2<f32>;
    var shots_2: vec4<f32>;
    var h: f32;
    var last_2: f32;
    var T: f32;
    var grow: f32;
    var hd: f32;
    var r: f32;
    var s: f32;
    var env: f32;
    var front: f32;
    var ring: f32;
    var lit: f32;
    var edge: f32;
    var rim: f32;
    var bend: vec2<f32>;
    var col: vec4<f32>;
    var impact: f32;
    var g: f32;
    var light: vec3<f32>;

    uv_1 = uv;
    let _e15 = glt_ratio;
    ar = vec2<f32>(_e15, 1f);
    let _e19 = ar;
    let _e21 = glt_ratio;
    toCells = ((_e19 * glt_size) / vec2(min(_e21, 1f)));
    let _e27 = uv_1;
    let _e31 = toCells;
    p_6 = ((_e27 - vec2(0.5f)) * _e31);
    let _e38 = p_6;
    let _e39 = grid;
    let _e45 = grid;
    a = ((floor((_e38 / _e39)) + vec2(0.5f)) * _e45);
    let _e48 = p_6;
    let _e50 = grid;
    let _e53 = grid;
    let _e59 = grid;
    b = ((floor(((_e48 - (0.5f * _e50)) / _e53)) + vec2(1f)) * _e59);
    let _e62 = p_6;
    let _e63 = a;
    let _e65 = p_6;
    let _e66 = a;
    let _e69 = p_6;
    let _e70 = b;
    let _e72 = p_6;
    let _e73 = b;
    if (dot((_e62 - _e63), (_e65 - _e66)) < dot((_e69 - _e70), (_e72 - _e73))) {
        let _e77 = a;
        local = _e77;
    } else {
        let _e78 = b;
        local = _e78;
    }
    let _e80 = local;
    center = _e80;
    let _e82 = p_6;
    let _e83 = center;
    local_1 = (_e82 - _e83);
    let _e86 = uv_1;
    let _e90 = ar;
    q_4 = ((_e86 - vec2(0.5f)) * _e90);
    let _e93 = glt_shotTimes();
    shots_2 = _e93;
    let _e96 = glt_ratio;
    h = (0.5f * _e96);
    let _e99 = h;
    let _e104 = shots_2;
    let _e105 = glt_arrival(vec2<f32>(-(_e99), -0.5f), _e104);
    let _e106 = h;
    let _e110 = shots_2;
    let _e111 = glt_arrival(vec2<f32>(_e106, -0.5f), _e110);
    let _e113 = h;
    let _e117 = shots_2;
    let _e118 = glt_arrival(vec2<f32>(-(_e113), 0.5f), _e117);
    let _e119 = h;
    let _e122 = shots_2;
    let _e123 = glt_arrival(vec2<f32>(_e119, 0.5f), _e122);
    let _e130 = shots_2;
    let _e131 = glt_arrival(vec2<f32>(0f, -0.5f), _e130);
    let _e135 = shots_2;
    let _e136 = glt_arrival(vec2<f32>(0f, 0.5f), _e135);
    last_2 = max(max(max(_e105, _e111), max(_e118, _e123)), max(_e131, _e136));
    let _e140 = center;
    let _e141 = toCells;
    let _e143 = ar;
    let _e145 = shots_2;
    let _e146 = glt_arrival(((_e140 / _e141) * _e143), _e145);
    let _e147 = last_2;
    let _e148 = glt_timing(_e146, _e147);
    T = _e148;
    let _e150 = T;
    let _e151 = T;
    let _e153 = glt_progress;
    grow = smoothstep(_e150, (_e151 + glt_GROW), _e153);
    let _e156 = local_1;
    let _e157 = glt_hexDist(_e156);
    hd = _e157;
    let _e160 = grow;
    r = (0.64f * _e160);
    let _e164 = r;
    let _e167 = r;
    let _e168 = hd;
    s = (1f - smoothstep((_e164 - 0.05f), _e167, _e168));
    let _e174 = glt_progress;
    let _e177 = glt_progress;
    env = min(1f, ((8f * _e174) * (1f - _e177)));
    let _e182 = glt_progress;
    let _e183 = T;
    front = ((_e182 - _e183) / 0.06f);
    let _e188 = env;
    let _e189 = front;
    let _e191 = front;
    ring = (_e188 * exp((-(_e189) * _e191)));
    let _e197 = grow;
    let _e200 = grow;
    let _e204 = grow;
    lit = (((6.75f * _e197) * (1f - _e200)) * (1f - _e204));
    let _e210 = hd;
    edge = smoothstep(0.25f, 0.5f, _e210);
    let _e213 = r;
    let _e216 = r;
    let _e217 = hd;
    let _e220 = r;
    let _e221 = r;
    let _e224 = hd;
    let _e228 = lit;
    rim = ((smoothstep((_e213 - 0.14f), _e216, _e217) * (1f - smoothstep(_e220, (_e221 + 0.02f), _e224))) * _e228);
    let _e231 = local_1;
    let _e232 = toCells;
    let _e236 = ring;
    let _e238 = lit;
    bend = (((_e231 / _e232) * 0.06f) * (_e236 + (0.5f * _e238)));
    let _e243 = uv_1;
    let _e244 = bend;
    let _e246 = glt_mirror((_e243 - _e244));
    let _e247 = glt_getFromColor(_e246);
    let _e248 = uv_1;
    let _e249 = bend;
    let _e251 = glt_mirror((_e248 - _e249));
    let _e252 = glt_getToColor(_e251);
    let _e253 = s;
    col = mix(_e247, _e252, vec4(_e253));
    let _e257 = q_4;
    let _e259 = glt_flare(_e257, glt_HIT0_, 0f);
    let _e260 = q_4;
    let _e261 = shots_2;
    let _e263 = last_2;
    let _e264 = glt_timing(_e261.y, _e263);
    let _e265 = glt_flare(_e260, glt_HIT1_, _e264);
    let _e267 = q_4;
    let _e268 = shots_2;
    let _e270 = last_2;
    let _e271 = glt_timing(_e268.z, _e270);
    let _e272 = glt_flare(_e267, glt_HIT2_, _e271);
    let _e274 = q_4;
    let _e275 = shots_2;
    let _e277 = last_2;
    let _e278 = glt_timing(_e275.w, _e277);
    let _e279 = glt_flare(_e274, glt_HIT3_, _e278);
    impact = (((_e259 + _e265) + _e272) + _e279);
    let _e289 = ring;
    let _e292 = edge;
    let _e297 = lit;
    let _e299 = edge;
    let _e303 = rim;
    let _e306 = env;
    let _e307 = impact;
    g = (1f * ((((_e289 * (0.25f + (0.75f * _e292))) + ((0.3f * _e297) * _e299)) + (0.7f * _e303)) + (_e306 * _e307)));
    let _e318 = g;
    light = (vec3<f32>(0.35f, 0.85f, 1f) * _e318);
    let _e321 = col;
    let _e323 = col;
    let _e327 = light;
    let _e332 = col;
    let _e334 = light;
    let _e338 = light;
    let _e343 = ((_e323.xyz * (vec3(1f) + (1.4f * _e327))) + ((_e332.w * _e334) * (vec3(0.08f) + (0.12f * _e338))));
    col.x = _e343.x;
    col.y = _e343.y;
    col.z = _e343.z;
    let _e350 = col;
    let _e352 = col;
    let _e355 = min(_e350.xyz, vec3(_e352.w));
    let _e356 = col;
    return vec4<f32>(_e355.x, _e355.y, _e355.z, _e356.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
