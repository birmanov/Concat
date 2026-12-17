// SPDX-License-Identifier: MIT
// NailPolish from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_gloss: f32 = 0.7f;

const glt_streaks: f32 = 0.6f;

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

fn glt_vnoise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e7 = p_7;
    i = floor(_e7);
    let _e10 = p_7;
    f = fract(_e10);
    let _e13 = f;
    let _e14 = f;
    let _e18 = f;
    f = ((_e13 * _e14) * (vec2(3f) - (2f * _e18)));
    let _e23 = i;
    let _e24 = glt_hash(_e23);
    let _e25 = i;
    let _e30 = glt_hash((_e25 + vec2<f32>(1f, 0f)));
    let _e31 = f;
    let _e34 = i;
    let _e39 = glt_hash((_e34 + vec2<f32>(0f, 1f)));
    let _e40 = i;
    let _e45 = glt_hash((_e40 + vec2<f32>(1f, 1f)));
    let _e46 = f;
    let _e49 = f;
    return mix(mix(_e24, _e30, _e31.x), mix(_e39, _e45, _e46.x), _e49.y);
}

fn glt_stroke(q: vec2<f32>, cx: f32, hw: f32, t0_: f32, seed: f32) -> vec4<f32> {
    var q_1: vec2<f32>;
    var cx_1: f32;
    var hw_1: f32;
    var t0_1: f32;
    var seed_1: f32;
    var s: f32;
    var dx: f32;
    var w: f32;
    var u: f32;
    var head: f32;
    var dy: f32;
    var e: f32;
    var cov: f32;

    q_1 = q;
    cx_1 = cx;
    hw_1 = hw;
    t0_1 = t0_;
    seed_1 = seed;
    let _e15 = glt_progress;
    let _e16 = t0_1;
    s = clamp(((_e15 - _e16) / 0.5f), 0f, 1f);
    let _e24 = s;
    let _e25 = s;
    let _e29 = s;
    s = ((_e24 * _e25) * (3f - (2f * _e29)));
    let _e33 = q_1;
    let _e35 = cx_1;
    dx = (_e33.x - _e35);
    let _e38 = hw_1;
    let _e41 = q_1;
    let _e45 = seed_1;
    let _e47 = glt_vnoise(vec2<f32>((_e41.y * 5f), _e45));
    w = (_e38 * (1f + (0.06f * (_e47 - 0.5f))));
    let _e54 = dx;
    let _e55 = w;
    u = (_e54 / _e55);
    let _e61 = s;
    let _e64 = u;
    let _e66 = u;
    head = (mix(1.02f, -0.3f, _e61) + ((0.16f * _e64) * _e66));
    let _e70 = q_1;
    let _e72 = head;
    dy = (_e70.y - _e72);
    let _e75 = w;
    let _e76 = dx;
    let _e79 = dy;
    e = min((_e75 - abs(_e76)), _e79);
    let _e85 = e;
    cov = smoothstep(-0.002f, 0.002f, _e85);
    let _e88 = cov;
    let _e89 = u;
    let _e90 = dy;
    let _e95 = glt_progress;
    let _e96 = t0_1;
    let _e103 = e;
    return vec4<f32>(_e88, _e89, ((max(_e90, 0f) / 1.55f) + max(((_e95 - _e96) - 0.5f), 0f)), _e103);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var q_2: vec2<f32>;
    var hw_2: f32;
    var s0_: vec4<f32>;
    var s1_: vec4<f32>;
    var s2_: vec4<f32>;
    var s_1: vec4<f32>;
    var cov_1: f32;
    var fin: f32;
    var wet: f32;
    var lines: f32;
    var rim: f32;
    var bead: f32;
    var off: vec2<f32>;
    var a: vec4<f32>;
    var ub: vec2<f32>;
    var b: vec4<f32>;
    var c: vec3<f32>;
    var l: f32;
    var bx: f32;
    var band: f32;
    var spec: f32;
    var lip: f32;
    var shine: f32;

    uv_1 = uv;
    let _e7 = uv_1;
    let _e9 = glt_ratio;
    let _e11 = uv_1;
    q_2 = vec2<f32>((_e7.x * _e9), _e11.y);
    let _e16 = glt_ratio;
    hw_2 = (0.24f * _e16);
    let _e19 = q_2;
    let _e21 = glt_ratio;
    let _e23 = hw_2;
    let _e26 = glt_stroke(_e19, (0.5f * _e21), _e23, 0f, 1f);
    s0_ = _e26;
    let _e28 = q_2;
    let _e30 = glt_ratio;
    let _e32 = hw_2;
    let _e35 = glt_stroke(_e28, (0.2f * _e30), _e32, 0.22f, 5f);
    s1_ = _e35;
    let _e37 = q_2;
    let _e39 = glt_ratio;
    let _e41 = hw_2;
    let _e44 = glt_stroke(_e37, (0.8f * _e39), _e41, 0.44f, 9f);
    s2_ = _e44;
    let _e46 = s0_;
    s_1 = _e46;
    let _e48 = s1_;
    if (_e48.x > 0.5f) {
        let _e52 = s1_;
        s_1 = _e52;
    }
    let _e53 = s2_;
    if (_e53.x > 0.5f) {
        let _e57 = s2_;
        s_1 = _e57;
    }
    let _e58 = s0_;
    let _e60 = s1_;
    let _e63 = s2_;
    cov_1 = max(max(_e58.x, _e60.x), _e63.x);
    let _e70 = glt_progress;
    fin = (1f - smoothstep(0.8f, 1f, _e70));
    let _e76 = s_1;
    let _e80 = fin;
    wet = (exp((-3.5f * _e76.z)) * _e80);
    let _e83 = s_1;
    let _e87 = q_2;
    let _e92 = glt_vnoise(vec2<f32>((_e83.y * 38f), (_e87.y * 1.5f)));
    lines = (_e92 - 0.5f);
    let _e96 = s_1;
    let _e104 = cov_1;
    let _e106 = fin;
    rim = ((exp((-(max(_e96.w, 0f)) / 0.02f)) * _e104) * _e106);
    let _e109 = s_1;
    let _e119 = cov_1;
    let _e121 = fin;
    bead = ((exp((-(max((_e109.z * 1.55f), 0f)) / 0.03f)) * _e119) * _e121);
    let _e124 = lines;
    let _e128 = wet;
    let _e131 = bead;
    let _e133 = s_1;
    let _e138 = bead;
    let _e141 = rim;
    off = vec2<f32>(((((_e124 * 0.012f) * glt_streaks) * _e128) - ((0.02f * _e131) * _e133.y)), ((0.03f * _e138) - (0.012f * _e141)));
    let _e146 = uv_1;
    let _e147 = glt_getFromColor(_e146);
    a = _e147;
    let _e151 = uv_1;
    let _e152 = off;
    ub = (vec2(1f) - abs((vec2(1f) - abs((_e151 + _e152)))));
    let _e161 = ub;
    let _e162 = glt_getToColor(_e161);
    b = _e162;
    let _e164 = b;
    c = _e164.xyz;
    let _e167 = c;
    l = dot(_e167, vec3<f32>(0.299f, 0.587f, 0.114f));
    let _e174 = c;
    let _e175 = l;
    let _e176 = c;
    let _e177 = l;
    let _e189 = wet;
    c = mix(_e174, clamp((vec3(_e175) + ((_e176 - vec3(_e177)) * 1.35f)), vec3(0f), vec3(1f)), vec3(_e189));
    let _e192 = c;
    let _e194 = lines;
    let _e198 = wet;
    let _e202 = rim;
    let _e206 = bead;
    c = (_e192 * (((1f + (((_e194 * 0.3f) * glt_streaks) * _e198)) - (0.35f * _e202)) - (0.25f * _e206)));
    let _e210 = s_1;
    bx = ((_e210.y + 0.45f) / 0.22f);
    let _e217 = bx;
    let _e219 = bx;
    let _e224 = s_1;
    let _e228 = q_2;
    let _e233 = glt_vnoise(vec2<f32>((_e224.y * 9f), (_e228.y * 3f)));
    band = (exp((-(_e217) * _e219)) * (0.75f + (0.25f * _e233)));
    let _e240 = band;
    let _e245 = band;
    spec = ((smoothstep(0.45f, 0.95f, _e240) * 0.65f) + (0.2f * _e245));
    let _e249 = s_1;
    lip = exp((-(abs((_e249.w - 0.006f))) / 0.003f));
    let _e259 = wet;
    let _e260 = spec;
    let _e263 = rim;
    let _e265 = lip;
    let _e269 = bead;
    let _e271 = s_1;
    shine = (glt_gloss * (((_e259 * _e260) + ((0.6f * _e263) * _e265)) + ((0.5f * _e269) * exp((-(abs(((_e271.z * 1.55f) - 0.012f))) / 0.006f)))));
    let _e288 = c;
    let _e292 = shine;
    c = (vec3(1f) - ((vec3(1f) - _e288) * (1f - clamp(_e292, 0f, 1f))));
    let _e300 = a;
    let _e302 = c;
    let _e308 = cov_1;
    let _e310 = mix(_e300.xyz, clamp(_e302, vec3(0f), vec3(1f)), vec3(_e308));
    let _e311 = a;
    let _e313 = b;
    let _e315 = cov_1;
    return vec4<f32>(_e310.x, _e310.y, _e310.z, mix(_e311.w, _e313.w, _e315));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
