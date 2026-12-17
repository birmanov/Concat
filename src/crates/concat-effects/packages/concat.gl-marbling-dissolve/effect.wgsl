// SPDX-License-Identifier: MIT
// MarblingDissolve from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_tines: f32 = 6f;

const glt_pull: f32 = 0.12f;

const glt_bands: f32 = 12f;

const glt_veins: f32 = 0.5f;

const glt_CUSP: f32 = 0.12f;

const glt_COMB: f32 = 9f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e13 = v_1;
    let _e15 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e13 - (floor((_e13 / _e15)) * _e15)))));
}

fn glt_drag(t: f32) -> f32 {
    var t_1: f32;
    var far: f32 = 0.10714285f;

    t_1 = t;
    let _e17 = t_1;
    let _e20 = far;
    let _e23 = far;
    return (((glt_CUSP / (_e17 + glt_CUSP)) - _e20) / (1f - _e23));
}

fn glt_ease(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e11 = x_1;
    x_1 = clamp(_e11, 0f, 1f);
    let _e15 = x_1;
    let _e16 = x_1;
    let _e20 = x_1;
    return ((_e15 * _e16) * (3f - (2f * _e20)));
}

fn glt_unrake(p_4: vec2<f32>, rake: f32, comb: f32) -> vec2<f32> {
    var p_5: vec2<f32>;
    var rake_1: f32;
    var comb_1: f32;
    var c: f32;
    var t_2: f32;
    var s: f32;
    var k: f32;
    var u: f32;
    var local: f32;
    var side: f32;

    p_5 = p_4;
    rake_1 = rake;
    comb_1 = comb;
    let _e15 = p_5;
    c = (_e15.y * glt_COMB);
    let _e19 = c;
    t_2 = fract(_e19);
    let _e23 = p_5;
    let _e25 = comb_1;
    let _e27 = t_2;
    let _e29 = t_2;
    let _e33 = glt_drag((2f * min(_e27, (1f - _e29))));
    p_5.x = (_e23.x - (_e25 * _e33));
    let _e36 = glt_ratio;
    s = (max(_e36, 1f) / 6f);
    let _e44 = p_5;
    let _e47 = glt_ratio;
    let _e50 = s;
    k = ((_e44.x - (0.5f * _e47)) / _e50);
    let _e53 = k;
    u = fract(_e53);
    let _e56 = k;
    let _e57 = floor(_e56);
    if ((_e57 - (floor((_e57 / 2f)) * 2f)) < 0.5f) {
        local = 1f;
    } else {
        local = -1f;
    }
    let _e69 = local;
    side = _e69;
    let _e72 = p_5;
    let _e74 = rake_1;
    let _e75 = side;
    let _e77 = u;
    let _e78 = glt_drag(_e77);
    let _e80 = u;
    let _e82 = glt_drag((1f - _e80));
    p_5.y = (_e72.y - ((_e74 * _e75) * (_e78 - _e82)));
    let _e86 = p_5;
    return _e86;
}

fn glt_bandPhase(q: vec2<f32>) -> f32 {
    var q_1: vec2<f32>;

    q_1 = q;
    let _e11 = q_1;
    let _e15 = q_1;
    let _e25 = q_1;
    let _e29 = q_1;
    return (((_e11.y * glt_bands) + (0.35f * sin(((_e15.x * 2.3f) + 1f)))) + (0.2f * sin(((_e25.x * 5.1f) - (_e29.y * 3f)))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var rake_2: f32;
    var comb_2: f32;
    var p_6: vec2<f32>;
    var q_2: vec2<f32>;
    var e: f32 = 0.001f;
    var ph: f32;
    var gx: f32;
    var gy: f32;
    var aa: f32;
    var cover: f32;
    var w: f32;
    var d: f32;
    var m: f32;
    var suv: vec2<f32>;
    var col: vec4<f32>;
    var line: f32;
    var show: f32;

    uv_1 = uv;
    let _e11 = glt_progress;
    let _e14 = glt_ease((_e11 / 0.35f));
    let _e17 = glt_progress;
    let _e21 = glt_ease(((1f - _e17) / 0.35f));
    rake_2 = ((glt_pull * _e14) * _e21);
    let _e27 = glt_progress;
    let _e32 = glt_ease(((_e27 - 0.15f) / 0.3f));
    let _e35 = glt_progress;
    let _e39 = glt_ease(((0.85f - _e35) / 0.3f));
    comb_2 = ((0.072000004f * _e32) * _e39);
    let _e42 = uv_1;
    let _e44 = glt_ratio;
    let _e46 = uv_1;
    p_6 = vec2<f32>((_e42.x * _e44), _e46.y);
    let _e50 = p_6;
    let _e51 = rake_2;
    let _e52 = comb_2;
    let _e53 = glt_unrake(_e50, _e51, _e52);
    q_2 = _e53;
    let _e57 = q_2;
    let _e58 = glt_bandPhase(_e57);
    ph = _e58;
    let _e60 = p_6;
    let _e61 = e;
    let _e65 = rake_2;
    let _e66 = comb_2;
    let _e67 = glt_unrake((_e60 + vec2<f32>(_e61, 0f)), _e65, _e66);
    let _e68 = glt_bandPhase(_e67);
    let _e69 = ph;
    gx = (_e68 - _e69);
    let _e72 = p_6;
    let _e74 = e;
    let _e77 = rake_2;
    let _e78 = comb_2;
    let _e79 = glt_unrake((_e72 + vec2<f32>(0f, _e74)), _e77, _e78);
    let _e80 = glt_bandPhase(_e79);
    let _e81 = ph;
    gy = (_e80 - _e81);
    let _e84 = gx;
    let _e85 = gy;
    aa = max(length(vec2<f32>(_e84, _e85)), 0.002f);
    let _e91 = glt_progress;
    let _e96 = glt_ease(((_e91 - 0.08f) / 0.84f));
    cover = _e96;
    let _e98 = cover;
    let _e101 = aa;
    let _e105 = aa;
    w = ((_e98 * (0.5f + (2f * _e101))) - _e105);
    let _e108 = ph;
    d = abs((fract(_e108) - 0.5f));
    let _e115 = w;
    let _e116 = aa;
    let _e118 = w;
    let _e119 = aa;
    let _e121 = d;
    m = (1f - smoothstep((_e115 - _e116), (_e118 + _e119), _e121));
    let _e125 = q_2;
    let _e127 = glt_ratio;
    let _e129 = q_2;
    let _e132 = glt_mirror(vec2<f32>((_e125.x / _e127), _e129.y));
    suv = _e132;
    let _e134 = suv;
    let _e135 = glt_getFromColor(_e134);
    let _e136 = suv;
    let _e137 = glt_getToColor(_e136);
    let _e138 = m;
    col = mix(_e135, _e137, vec4(_e138));
    let _e145 = aa;
    let _e149 = d;
    let _e150 = w;
    line = (1f - smoothstep(0f, ((2.5f * _e145) + 0.02f), abs((_e149 - _e150))));
    let _e159 = cover;
    let _e162 = cover;
    show = ((2f * _e159) * (1f - _e162));
    let _e166 = col;
    let _e168 = col;
    let _e172 = show;
    let _e174 = line;
    let _e177 = (_e168.xyz * (1f - ((0.6f * _e172) * _e174)));
    col.x = _e177.x;
    col.y = _e177.y;
    col.z = _e177.z;
    let _e184 = col;
    return _e184;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
