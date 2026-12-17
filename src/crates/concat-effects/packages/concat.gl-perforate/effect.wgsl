// SPDX-License-Identifier: MIT
// Perforate from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_wave: f32 = 0.05f;

const glt_SPACING: f32 = 0.03f;

const glt_HOLE: f32 = 0.0065f;

const glt_RIM: f32 = 0.0025f;

const glt_SHADOW: vec2<f32> = vec2<f32>(0.02f, -0.03f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_aa(d: f32) -> f32 {
    var d_1: f32;

    d_1 = d;
    let _e10 = d_1;
    return clamp(((_e10 * 400f) + 1f), 0f, 1f);
}

fn glt_frameDist(S: vec2<f32>) -> f32 {
    var S_1: vec2<f32>;
    var d_2: vec2<f32>;

    S_1 = S;
    let _e10 = S_1;
    let _e11 = glt_ratio;
    let _e14 = S_1;
    d_2 = min(_e10, (vec2<f32>(_e11, 1f) - _e14));
    let _e18 = d_2;
    let _e20 = d_2;
    return min(_e18.x, _e20.y);
}

fn glt_line(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e11 = x_1;
    return (0.5f + (glt_wave * sin(((_e11 * 4f) + 1f))));
}

fn glt_drop(t: f32) -> f32 {
    var t_1: f32;

    t_1 = t;
    let _e10 = t_1;
    t_1 = clamp(_e10, 0f, 1f);
    let _e14 = t_1;
    let _e15 = t_1;
    return (_e14 * _e15);
}

fn glt_bend(Q: vec2<f32>, T: vec2<f32>, an: f32, dir: f32) -> vec3<f32> {
    var Q_1: vec2<f32>;
    var T_1: vec2<f32>;
    var an_1: f32;
    var dir_1: f32;
    var d_3: vec2<f32>;
    var r: f32;
    var a: f32;
    var c: f32;
    var s: f32;

    Q_1 = Q;
    T_1 = T;
    an_1 = an;
    dir_1 = dir;
    let _e16 = Q_1;
    let _e17 = T_1;
    d_3 = (_e16 - _e17);
    let _e21 = d_3;
    let _e23 = dir_1;
    d_3.x = (_e21.x * _e23);
    let _e25 = d_3;
    r = length(_e25);
    let _e28 = an_1;
    let _e31 = r;
    let _e37 = d_3;
    let _e39 = d_3;
    a = ((_e28 * smoothstep(0f, 0.25f, _e31)) * smoothstep(-0.2f, 2.2f, atan2(_e37.x, -(_e39.y))));
    let _e46 = a;
    c = cos(_e46);
    let _e49 = a;
    s = sin(_e49);
    let _e52 = T_1;
    let _e53 = dir_1;
    let _e54 = d_3;
    let _e56 = c;
    let _e58 = d_3;
    let _e60 = s;
    let _e64 = d_3;
    let _e66 = c;
    let _e68 = d_3;
    let _e70 = s;
    let _e74 = (_e52 + vec2<f32>((_e53 * ((_e54.x * _e56) - (_e58.y * _e60))), ((_e64.y * _e66) + (_e68.x * _e70))));
    let _e75 = a;
    return vec3<f32>(_e74.x, _e74.y, _e75);
}

fn glt_punch(x_2: f32) -> f32 {
    var x_3: f32;
    var t_2: f32;

    x_3 = x_2;
    let _e11 = x_3;
    let _e13 = glt_ratio;
    t_2 = ((0.12f * _e11) / _e13);
    let _e16 = t_2;
    let _e17 = t_2;
    let _e20 = glt_progress;
    return smoothstep(_e16, (_e17 + 0.05f), _e20);
}

fn glt_lineDist(S_2: vec2<f32>, side: f32) -> f32 {
    var S_3: vec2<f32>;
    var side_1: f32;

    S_3 = S_2;
    side_1 = side;
    let _e12 = side_1;
    let _e13 = S_3;
    let _e15 = S_3;
    let _e17 = glt_line(_e15.x);
    return (_e12 * (_e13.y - _e17));
}

fn glt_drawPiece(col: vec4<f32>, B: vec3<f32>, side_2: f32, tornX: f32) -> vec4<f32> {
    var col_1: vec4<f32>;
    var B_1: vec3<f32>;
    var side_3: f32;
    var tornX_1: f32;
    var S_4: vec2<f32>;
    var dl: f32;
    var cx: f32;
    var h: f32;
    var m: f32;
    var c_1: vec4<f32>;
    var rim: f32;

    col_1 = col;
    B_1 = B;
    side_3 = side_2;
    tornX_1 = tornX;
    let _e16 = B_1;
    S_4 = _e16.xy;
    let _e19 = S_4;
    let _e20 = side_3;
    let _e21 = glt_lineDist(_e19, _e20);
    dl = _e21;
    let _e23 = S_4;
    cx = ((floor((_e23.x / glt_SPACING)) + 0.5f) * glt_SPACING);
    let _e31 = S_4;
    let _e33 = cx;
    let _e35 = dl;
    let _e38 = cx;
    let _e39 = glt_punch(_e38);
    h = (length(vec2<f32>((_e31.x - _e33), _e35)) - (glt_HOLE * _e39));
    let _e43 = dl;
    let _e44 = glt_aa(_e43);
    let _e45 = h;
    let _e46 = glt_aa(_e45);
    let _e48 = S_4;
    let _e49 = glt_frameDist(_e48);
    let _e50 = glt_aa(_e49);
    m = ((_e44 * _e46) * _e50);
    let _e53 = m;
    if (_e53 <= 0f) {
        let _e56 = col_1;
        return _e56;
    }
    let _e57 = S_4;
    let _e59 = glt_ratio;
    let _e61 = S_4;
    let _e69 = glt_getFromColor(clamp(vec2<f32>((_e57.x / _e59), _e61.y), vec2(0f), vec2(1f)));
    c_1 = _e69;
    let _e71 = c_1;
    let _e73 = c_1;
    let _e77 = B_1;
    let _e84 = (_e73.xyz * (1f - (0.22f * sin(min(_e77.z, 1.5f)))));
    c_1.x = _e84.x;
    c_1.y = _e84.y;
    c_1.z = _e84.z;
    let _e93 = h;
    let _e96 = cx;
    let _e97 = glt_punch(_e96);
    let _e101 = dl;
    let _e106 = tornX_1;
    let _e107 = S_4;
    rim = max(((1f - smoothstep(0f, glt_RIM, _e93)) * _e97), ((1f - smoothstep(0f, glt_RIM, _e101)) * smoothstep(0f, 0.02f, (_e106 - _e107.x))));
    let _e114 = c_1;
    let _e116 = c_1;
    let _e123 = rim;
    let _e126 = mix(_e116.xyz, vec3<f32>(0.93f, 0.91f, 0.87f), vec3((0.6f * _e123)));
    c_1.x = _e126.x;
    c_1.y = _e126.y;
    c_1.z = _e126.z;
    let _e133 = col_1;
    let _e134 = c_1;
    let _e135 = m;
    return mix(_e133, _e134, vec4(_e135));
}

fn glt_shadowOf(B_2: vec3<f32>, side_4: f32) -> f32 {
    var B_3: vec3<f32>;
    var side_5: f32;

    B_3 = B_2;
    side_5 = side_4;
    let _e15 = B_3;
    let _e17 = side_5;
    let _e18 = glt_lineDist(_e15.xy, _e17);
    let _e19 = B_3;
    let _e21 = glt_frameDist(_e19.xy);
    let _e26 = B_3;
    return (smoothstep(-0.03f, 0.03f, min(_e18, _e21)) * smoothstep(0f, 0.25f, _e26.z));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var R: f32;
    var Q_2: vec2<f32>;
    var k1_: f32;
    var k2_: f32;
    var d1_: f32;
    var d2_: f32;
    var fall1_: f32;
    var fall2_: f32;
    var an1_: f32;
    var an2_: f32;
    var x1_: f32;
    var T1_: vec2<f32>;
    var T2_: vec2<f32>;
    var col_2: vec4<f32>;
    var sh: f32;

    uv_1 = uv;
    let _e10 = glt_progress;
    p_4 = _e10;
    let _e12 = glt_ratio;
    R = _e12;
    let _e14 = uv_1;
    let _e16 = R;
    let _e18 = uv_1;
    Q_2 = vec2<f32>((_e14.x * _e16), _e18.y);
    let _e24 = p_4;
    k1_ = smoothstep(0.06f, 0.44f, _e24);
    let _e29 = p_4;
    k2_ = smoothstep(0.44f, 0.82f, _e29);
    let _e32 = p_4;
    let _e37 = glt_drop(((_e32 - 0.4f) / 0.3f));
    d1_ = _e37;
    let _e39 = p_4;
    let _e44 = glt_drop(((_e39 - 0.78f) / 0.22f));
    d2_ = _e44;
    let _e47 = d1_;
    fall1_ = (2.4f * _e47);
    let _e51 = d2_;
    fall2_ = (2.6f * _e51);
    let _e55 = k1_;
    let _e58 = d1_;
    an1_ = ((1.1f * _e55) + (0.5f * _e58));
    let _e63 = k2_;
    let _e66 = d2_;
    an2_ = ((1.1f * _e63) + (0.5f * _e66));
    let _e70 = R;
    let _e71 = k1_;
    x1_ = (_e70 * ((_e71 * 1.1f) - 0.05f));
    let _e78 = x1_;
    let _e79 = x1_;
    let _e80 = glt_line(_e79);
    T1_ = vec2<f32>(_e78, _e80);
    let _e83 = R;
    let _e86 = k2_;
    T2_ = vec2<f32>((_e83 * (1.05f - (1.1f * _e86))), 1f);
    let _e93 = uv_1;
    let _e94 = glt_getToColor(_e93);
    col_2 = _e94;
    let _e96 = Q_2;
    let _e99 = fall1_;
    let _e102 = T1_;
    let _e103 = an1_;
    let _e106 = glt_bend(((_e96 - glt_SHADOW) + vec2<f32>(0f, _e99)), _e102, _e103, -1f);
    let _e109 = glt_shadowOf(_e106, -1f);
    let _e110 = Q_2;
    let _e113 = fall2_;
    let _e116 = T2_;
    let _e117 = an2_;
    let _e119 = glt_bend(((_e110 - glt_SHADOW) + vec2<f32>(0f, _e113)), _e116, _e117, 1f);
    let _e121 = glt_shadowOf(_e119, 1f);
    sh = max(_e109, _e121);
    let _e124 = col_2;
    let _e126 = col_2;
    let _e130 = sh;
    let _e133 = (_e126.xyz * (1f - (0.5f * _e130)));
    col_2.x = _e133.x;
    col_2.y = _e133.y;
    col_2.z = _e133.z;
    let _e140 = col_2;
    let _e141 = Q_2;
    let _e143 = fall1_;
    let _e146 = T1_;
    let _e147 = an1_;
    let _e150 = glt_bend((_e141 + vec2<f32>(0f, _e143)), _e146, _e147, -1f);
    let _e153 = T1_;
    let _e155 = glt_drawPiece(_e140, _e150, -1f, _e153.x);
    col_2 = _e155;
    let _e156 = col_2;
    let _e157 = Q_2;
    let _e159 = fall2_;
    let _e162 = T2_;
    let _e163 = an2_;
    let _e165 = glt_bend((_e157 + vec2<f32>(0f, _e159)), _e162, _e163, 1f);
    let _e167 = T1_;
    let _e169 = glt_drawPiece(_e156, _e165, 1f, _e167.x);
    col_2 = _e169;
    let _e170 = col_2;
    return _e170;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
