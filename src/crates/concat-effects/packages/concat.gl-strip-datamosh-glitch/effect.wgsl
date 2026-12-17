// SPDX-License-Identifier: MIT
// StripDatamoshGlitch from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by bread; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_strength: f32 = 1f;

const glt_horizontalBars: f32 = 42f;

const glt_verticalSlits: f32 = 18f;

const glt_tear: f32 = 0.18f;

const glt_chroma: f32 = 0.032f;

const glt_residue: f32 = 0.62f;

const glt_noiseAmount: f32 = 0.16f;

const glt_scanAmount: f32 = 0.13f;

const glt_flashAmount: f32 = 0.2f;

const glt_PI: f32 = 3.1415927f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(n: f32) -> f32 {
    var n_1: f32;

    n_1 = n;
    let _e15 = n_1;
    return fract((sin(_e15) * 43758.547f));
}

fn glt_hash_1(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e15 = p_5;
    return fract((sin(dot(_e15, vec2<f32>(127.1f, 311.7f))) * 43758.547f));
}

fn glt_sat(v: f32) -> f32 {
    var v_1: f32;

    v_1 = v;
    let _e15 = v_1;
    return clamp(_e15, 0f, 1f);
}

fn glt_burst() -> f32 {
    let _e14 = glt_progress;
    return (pow(max(0f, sin((_e14 * glt_PI))), 0.42f) * glt_strength);
}

fn glt_safeUv(uv: vec2<f32>) -> vec2<f32> {
    var uv_1: vec2<f32>;

    uv_1 = uv;
    let _e15 = uv_1;
    return clamp(_e15, vec2(0f), vec2(1f));
}

fn glt_stripeY(uv_2: vec2<f32>, density: f32, seed: f32, minWidth: f32, maxWidth: f32) -> f32 {
    var uv_3: vec2<f32>;
    var density_1: f32;
    var seed_1: f32;
    var minWidth_1: f32;
    var maxWidth_1: f32;
    var y: f32;
    var id: f32;
    var f: f32;
    var c: f32;
    var w: f32;

    uv_3 = uv_2;
    density_1 = density;
    seed_1 = seed;
    minWidth_1 = minWidth;
    maxWidth_1 = maxWidth;
    let _e23 = uv_3;
    let _e25 = density_1;
    let _e27 = seed_1;
    y = ((_e23.y * _e25) + (_e27 * 0.137f));
    let _e32 = y;
    id = floor(_e32);
    let _e35 = y;
    f = fract(_e35);
    let _e38 = id;
    let _e39 = seed_1;
    let _e41 = glt_hash_1(vec2<f32>(_e38, _e39));
    c = _e41;
    let _e43 = minWidth_1;
    let _e44 = maxWidth_1;
    let _e45 = id;
    let _e48 = seed_1;
    let _e52 = glt_hash_1(vec2<f32>((_e45 + 9.17f), (_e48 + 2.31f)));
    w = mix(_e43, _e44, _e52);
    let _e56 = w;
    let _e57 = w;
    let _e60 = f;
    let _e61 = c;
    return (1f - smoothstep(_e56, (_e57 + 0.018f), abs((_e60 - _e61))));
}

fn glt_stripeX(uv_4: vec2<f32>, density_2: f32, seed_2: f32, minWidth_2: f32, maxWidth_2: f32) -> f32 {
    var uv_5: vec2<f32>;
    var density_3: f32;
    var seed_3: f32;
    var minWidth_3: f32;
    var maxWidth_3: f32;
    var x: f32;
    var id_1: f32;
    var f_1: f32;
    var c_1: f32;
    var w_1: f32;

    uv_5 = uv_4;
    density_3 = density_2;
    seed_3 = seed_2;
    minWidth_3 = minWidth_2;
    maxWidth_3 = maxWidth_2;
    let _e23 = uv_5;
    let _e25 = density_3;
    let _e27 = seed_3;
    x = ((_e23.x * _e25) + (_e27 * 0.091f));
    let _e32 = x;
    id_1 = floor(_e32);
    let _e35 = x;
    f_1 = fract(_e35);
    let _e38 = id_1;
    let _e39 = seed_3;
    let _e43 = glt_hash_1(vec2<f32>(_e38, (_e39 + 41f)));
    c_1 = _e43;
    let _e45 = minWidth_3;
    let _e46 = maxWidth_3;
    let _e47 = id_1;
    let _e50 = seed_3;
    let _e54 = glt_hash_1(vec2<f32>((_e47 + 4.7f), (_e50 + 8.9f)));
    w_1 = mix(_e45, _e46, _e54);
    let _e58 = w_1;
    let _e59 = w_1;
    let _e62 = f_1;
    let _e63 = c_1;
    return (1f - smoothstep(_e58, (_e59 + 0.012f), abs((_e62 - _e63))));
}

fn glt_brokenGate(uv_6: vec2<f32>, row: f32, rnd: f32, frame: f32) -> f32 {
    var uv_7: vec2<f32>;
    var row_1: f32;
    var rnd_1: f32;
    var frame_1: f32;
    var segs: f32;
    var seg: f32;

    uv_7 = uv_6;
    row_1 = row;
    rnd_1 = rnd;
    frame_1 = frame;
    let _e23 = row_1;
    let _e24 = frame_1;
    let _e28 = glt_hash_1(vec2<f32>(_e23, (_e24 + 44f)));
    segs = mix(1f, 9f, _e28);
    let _e31 = uv_7;
    let _e33 = segs;
    seg = floor((_e31.x * _e33));
    let _e38 = seg;
    let _e39 = row_1;
    let _e40 = frame_1;
    let _e44 = rnd_1;
    let _e47 = glt_hash_1(vec2<f32>(_e38, ((_e39 + (_e40 * 3f)) + _e44)));
    return step(0.16f, _e47);
}

fn glt_horizontalMask(uv_8: vec2<f32>, frame_2: f32) -> f32 {
    var uv_9: vec2<f32>;
    var frame_3: f32;
    var r1_: f32;
    var r2_: f32;
    var r3_: f32;
    var thick: f32;
    var mid: f32;
    var hair: f32;

    uv_9 = uv_8;
    frame_3 = frame_2;
    let _e17 = uv_9;
    let _e19 = frame_3;
    let _e20 = glt_hash(_e19);
    r1_ = floor((((_e17.y + (_e20 * 0.031f)) * glt_horizontalBars) * 0.38f));
    let _e29 = uv_9;
    let _e31 = frame_3;
    let _e34 = glt_hash((_e31 + 2f));
    r2_ = floor(((_e29.y + (_e34 * 0.013f)) * glt_horizontalBars));
    let _e41 = uv_9;
    let _e43 = frame_3;
    let _e46 = glt_hash((_e43 + 7f));
    r3_ = floor((((_e41.y + (_e46 * 0.006f)) * glt_horizontalBars) * 3.4f));
    let _e55 = uv_9;
    let _e59 = frame_3;
    let _e64 = glt_stripeY(_e55, 15.96f, (_e59 + 1f), 0.035f, 0.22f);
    thick = _e64;
    let _e66 = uv_9;
    let _e67 = frame_3;
    let _e72 = glt_stripeY(_e66, glt_horizontalBars, (_e67 + 4f), 0.014f, 0.11f);
    mid = _e72;
    let _e74 = uv_9;
    let _e78 = frame_3;
    let _e83 = glt_stripeY(_e74, 142.8f, (_e78 + 9f), 0.004f, 0.035f);
    hair = _e83;
    let _e85 = thick;
    let _e87 = r1_;
    let _e88 = frame_3;
    let _e92 = glt_hash_1(vec2<f32>(_e87, (_e88 + 10f)));
    thick = (_e85 * step(0.42f, _e92));
    let _e95 = mid;
    let _e97 = r2_;
    let _e98 = frame_3;
    let _e102 = glt_hash_1(vec2<f32>(_e97, (_e98 + 20f)));
    mid = (_e95 * step(0.48f, _e102));
    let _e105 = hair;
    let _e107 = r3_;
    let _e108 = frame_3;
    let _e112 = glt_hash_1(vec2<f32>(_e107, (_e108 + 30f)));
    hair = (_e105 * step(0.62f, _e112));
    let _e115 = thick;
    let _e116 = uv_9;
    let _e117 = r1_;
    let _e118 = r1_;
    let _e119 = frame_3;
    let _e121 = glt_hash_1(vec2<f32>(_e118, _e119));
    let _e122 = frame_3;
    let _e123 = glt_brokenGate(_e116, _e117, _e121, _e122);
    thick = (_e115 * _e123);
    let _e125 = mid;
    let _e126 = uv_9;
    let _e127 = r2_;
    let _e128 = r2_;
    let _e129 = frame_3;
    let _e131 = glt_hash_1(vec2<f32>(_e128, _e129));
    let _e132 = frame_3;
    let _e135 = glt_brokenGate(_e126, _e127, _e131, (_e132 + 3f));
    mid = (_e125 * _e135);
    let _e137 = thick;
    let _e138 = mid;
    let _e139 = hair;
    let _e142 = glt_sat(max(_e137, max(_e138, _e139)));
    return _e142;
}

fn glt_verticalMask(uv_10: vec2<f32>, frame_4: f32) -> f32 {
    var uv_11: vec2<f32>;
    var frame_5: f32;
    var col: f32;
    var slit: f32;

    uv_11 = uv_10;
    frame_5 = frame_4;
    let _e17 = uv_11;
    let _e19 = frame_5;
    let _e22 = glt_hash((_e19 + 12f));
    col = floor(((_e17.x + (_e22 * 0.017f)) * glt_verticalSlits));
    let _e29 = uv_11;
    let _e30 = frame_5;
    let _e35 = glt_stripeX(_e29, glt_verticalSlits, (_e30 + 13f), 0.01f, 0.075f);
    slit = _e35;
    let _e37 = slit;
    let _e39 = col;
    let _e40 = frame_5;
    let _e44 = glt_hash_1(vec2<f32>(_e39, (_e40 + 19f)));
    slit = (_e37 * step(0.66f, _e44));
    let _e47 = slit;
    let _e48 = glt_sat(_e47);
    return _e48;
}

fn glt_chromaFrom(uv_12: vec2<f32>, s: vec2<f32>) -> vec4<f32> {
    var uv_13: vec2<f32>;
    var s_1: vec2<f32>;
    var center: vec4<f32>;

    uv_13 = uv_12;
    s_1 = s;
    let _e17 = uv_13;
    let _e18 = glt_safeUv(_e17);
    uv_13 = _e18;
    let _e19 = uv_13;
    let _e20 = glt_getFromColor(_e19);
    center = _e20;
    let _e22 = uv_13;
    let _e23 = s_1;
    let _e25 = glt_safeUv((_e22 + _e23));
    let _e26 = glt_getFromColor(_e25);
    let _e28 = center;
    let _e30 = uv_13;
    let _e31 = s_1;
    let _e33 = glt_safeUv((_e30 - _e31));
    let _e34 = glt_getFromColor(_e33);
    let _e36 = center;
    return vec4<f32>(_e26.x, _e28.y, _e34.z, _e36.w);
}

fn glt_chromaTo(uv_14: vec2<f32>, s_2: vec2<f32>) -> vec4<f32> {
    var uv_15: vec2<f32>;
    var s_3: vec2<f32>;
    var center_1: vec4<f32>;

    uv_15 = uv_14;
    s_3 = s_2;
    let _e17 = uv_15;
    let _e18 = glt_safeUv(_e17);
    uv_15 = _e18;
    let _e19 = uv_15;
    let _e20 = glt_getToColor(_e19);
    center_1 = _e20;
    let _e22 = uv_15;
    let _e23 = s_3;
    let _e25 = glt_safeUv((_e22 - _e23));
    let _e26 = glt_getToColor(_e25);
    let _e28 = center_1;
    let _e30 = uv_15;
    let _e31 = s_3;
    let _e33 = glt_safeUv((_e30 + _e31));
    let _e34 = glt_getToColor(_e33);
    let _e36 = center_1;
    return vec4<f32>(_e26.x, _e28.y, _e34.z, _e36.w);
}

fn glt_distortUv(uv_16: vec2<f32>, dir: f32, b: f32, h: f32, v_2: f32, frame_6: f32) -> vec2<f32> {
    var uv_17: vec2<f32>;
    var dir_1: f32;
    var b_1: f32;
    var h_1: f32;
    var v_3: f32;
    var frame_7: f32;
    var row_2: f32;
    var col_1: f32;
    var rowRnd: f32;
    var colRnd: f32;
    var xTear: f32;
    var yDrag: f32;
    var micro: f32;

    uv_17 = uv_16;
    dir_1 = dir;
    b_1 = b;
    h_1 = h;
    v_3 = v_2;
    frame_7 = frame_6;
    let _e25 = uv_17;
    row_2 = floor((_e25.y * glt_horizontalBars));
    let _e30 = uv_17;
    col_1 = floor((_e30.x * glt_verticalSlits));
    let _e35 = row_2;
    let _e36 = frame_7;
    let _e38 = glt_hash_1(vec2<f32>(_e35, _e36));
    rowRnd = _e38;
    let _e40 = col_1;
    let _e41 = frame_7;
    let _e45 = glt_hash_1(vec2<f32>(_e40, (_e41 + 27f)));
    colRnd = _e45;
    let _e47 = rowRnd;
    let _e53 = b_1;
    let _e55 = h_1;
    xTear = (((((_e47 - 0.5f) * 2f) * glt_tear) * _e53) * _e55);
    let _e58 = xTear;
    let _e59 = uv_17;
    let _e63 = glt_progress;
    let _e70 = b_1;
    xTear = (_e58 + ((sin(((_e59.y * 120f) + (_e63 * 95f))) * 0.006f) * _e70));
    let _e73 = colRnd;
    let _e78 = b_1;
    let _e80 = v_3;
    yDrag = ((((_e73 - 0.5f) * 0.13f) * _e78) * _e80);
    let _e83 = row_2;
    let _e84 = col_1;
    let _e85 = frame_7;
    let _e88 = glt_hash_1(vec2<f32>(_e83, (_e84 + _e85)));
    let _e93 = b_1;
    let _e95 = h_1;
    let _e96 = v_3;
    micro = ((((_e88 - 0.5f) * 0.018f) * _e93) * max(_e95, _e96));
    let _e100 = uv_17;
    let _e101 = xTear;
    let _e102 = dir_1;
    let _e104 = micro;
    let _e106 = yDrag;
    return (_e100 + vec2<f32>(((_e101 * _e102) + _e104), _e106));
}

fn glt_transition(uv_18: vec2<f32>) -> vec4<f32> {
    var uv_19: vec2<f32>;
    var b_2: f32;
    var frame_8: f32;
    var h_2: f32;
    var v_4: f32;
    var glitch: f32;
    var row_3: f32;
    var rowRnd_1: f32;
    var bandDelay: f32;
    var reveal: f32;
    var split: vec2<f32>;
    var fromUv: vec2<f32>;
    var toUv: vec2<f32>;
    var color: vec4<f32>;
    var smearUv: vec2<f32>;
    var sliceReveal: f32;
    var sliceColor: vec4<f32>;
    var hairLine: f32;
    var scan: f32;
    var nCell: vec2<f32>;
    var n_2: f32;
    var luma: f32;
    var strobe: f32;

    uv_19 = uv_18;
    let _e15 = glt_burst();
    b_2 = _e15;
    let _e17 = glt_progress;
    frame_8 = floor((_e17 * 30f));
    let _e22 = uv_19;
    let _e23 = frame_8;
    let _e24 = glt_horizontalMask(_e22, _e23);
    h_2 = _e24;
    let _e26 = uv_19;
    let _e27 = frame_8;
    let _e28 = glt_verticalMask(_e26, _e27);
    v_4 = _e28;
    let _e30 = h_2;
    let _e31 = v_4;
    let _e35 = glt_sat(max(_e30, (_e31 * 0.75f)));
    glitch = _e35;
    let _e37 = uv_19;
    row_3 = floor((_e37.y * glt_horizontalBars));
    let _e42 = row_3;
    let _e43 = frame_8;
    let _e47 = glt_hash_1(vec2<f32>(_e42, (_e43 + 5f)));
    rowRnd_1 = _e47;
    let _e49 = rowRnd_1;
    let _e54 = h_2;
    bandDelay = (((_e49 - 0.5f) * 0.3f) * _e54);
    let _e59 = glt_progress;
    let _e60 = bandDelay;
    reveal = smoothstep(0.18f, 0.84f, (_e59 + _e60));
    let _e64 = b_2;
    let _e68 = glitch;
    let _e75 = b_2;
    let _e77 = v_4;
    split = vec2<f32>(((glt_chroma * _e64) * (1f + (1.7f * _e68))), ((0.0070400005f * _e75) * _e77));
    let _e81 = uv_19;
    let _e83 = b_2;
    let _e84 = h_2;
    let _e85 = v_4;
    let _e86 = frame_8;
    let _e87 = glt_distortUv(_e81, 1f, _e83, _e84, _e85, _e86);
    fromUv = _e87;
    let _e89 = uv_19;
    let _e92 = b_2;
    let _e93 = h_2;
    let _e94 = v_4;
    let _e95 = frame_8;
    let _e96 = glt_distortUv(_e89, -1f, _e92, _e93, _e94, _e95);
    toUv = _e96;
    let _e98 = fromUv;
    let _e99 = split;
    let _e100 = glt_chromaFrom(_e98, _e99);
    let _e101 = toUv;
    let _e102 = split;
    let _e103 = glt_chromaTo(_e101, _e102);
    let _e104 = reveal;
    color = mix(_e100, _e103, vec4(_e104));
    let _e108 = uv_19;
    smearUv = _e108;
    let _e111 = smearUv;
    let _e113 = rowRnd_1;
    let _e118 = b_2;
    let _e120 = h_2;
    smearUv.x = (_e111.x + ((((_e113 - 0.5f) * 0.46f) * _e118) * _e120));
    let _e124 = smearUv;
    let _e126 = row_3;
    let _e127 = frame_8;
    let _e131 = glt_hash_1(vec2<f32>(_e126, (_e127 + 31f)));
    let _e136 = b_2;
    let _e138 = h_2;
    smearUv.y = (_e124.y + ((((_e131 - 0.5f) * 0.045f) * _e136) * _e138));
    let _e143 = glt_progress;
    let _e144 = rowRnd_1;
    sliceReveal = smoothstep(0.28f, 0.78f, (_e143 + ((_e144 - 0.5f) * 0.22f)));
    let _e152 = smearUv;
    let _e153 = split;
    let _e156 = glt_chromaFrom(_e152, (_e153 * 1.65f));
    let _e157 = smearUv;
    let _e158 = rowRnd_1;
    let _e163 = b_2;
    let _e168 = split;
    let _e171 = glt_chromaTo((_e157 - vec2<f32>((((_e158 - 0.5f) * 0.18f) * _e163), 0f)), (_e168 * 1.65f));
    let _e172 = sliceReveal;
    sliceColor = mix(_e156, _e171, vec4(_e172));
    let _e176 = color;
    let _e177 = sliceColor;
    let _e178 = h_2;
    let _e179 = b_2;
    color = mix(_e176, _e177, vec4(((_e178 * _e179) * glt_residue)));
    let _e184 = uv_19;
    let _e186 = frame_8;
    let _e191 = glt_stripeY(_e184, 190f, (_e186 + 55f), 0.002f, 0.012f);
    hairLine = _e191;
    let _e193 = hairLine;
    let _e195 = uv_19;
    let _e200 = frame_8;
    let _e204 = glt_hash_1(vec2<f32>(floor((_e195.y * 190f)), (_e200 + 56f)));
    hairLine = (_e193 * step(0.7f, _e204));
    let _e207 = color;
    let _e209 = color;
    let _e215 = hairLine;
    let _e217 = b_2;
    let _e221 = (_e209.xyz + (((vec3<f32>(0.72f, 0.9f, 1f) * _e215) * _e217) * 0.28f));
    color.x = _e221.x;
    color.y = _e221.y;
    color.z = _e221.z;
    let _e230 = uv_19;
    let _e234 = glt_progress;
    scan = (0.5f + (0.5f * sin(((_e230.y * 980f) + (_e234 * 130f)))));
    let _e242 = color;
    let _e244 = color;
    let _e247 = b_2;
    let _e249 = scan;
    let _e252 = (_e244.xyz * (1f - ((glt_scanAmount * _e247) * _e249)));
    color.x = _e252.x;
    color.y = _e252.y;
    color.z = _e252.z;
    let _e259 = uv_19;
    let _e261 = glt_ratio;
    nCell = floor((_e259 * vec2<f32>((360f * _e261), 210f)));
    let _e268 = nCell;
    let _e269 = frame_8;
    let _e272 = frame_8;
    let _e277 = glt_hash_1((_e268 + vec2<f32>((_e269 * 7f), (_e272 * 13f))));
    n_2 = _e277;
    let _e279 = color;
    let _e281 = color;
    let _e283 = n_2;
    let _e287 = b_2;
    let _e290 = glitch;
    let _e294 = (_e281.xyz + vec3(((((_e283 - 0.5f) * glt_noiseAmount) * _e287) * (0.55f + _e290))));
    color.x = _e294.x;
    color.y = _e294.y;
    color.z = _e294.z;
    let _e301 = color;
    luma = dot(_e301.xyz, vec3<f32>(0.299f, 0.587f, 0.114f));
    let _e309 = color;
    let _e311 = color;
    let _e313 = luma;
    let _e316 = b_2;
    let _e318 = glitch;
    let _e321 = mix(_e311.xyz, vec3(_e313), vec3(((0.18f * _e316) * _e318)));
    color.x = _e321.x;
    color.y = _e321.y;
    color.z = _e321.z;
    let _e329 = frame_8;
    let _e332 = glt_hash_1(vec2<f32>(_e329, 3.14f));
    let _e334 = b_2;
    strobe = (step(0.78f, _e332) * pow(_e334, 1.65f));
    let _e339 = color;
    let _e341 = color;
    let _e343 = strobe;
    let _e346 = (_e341.xyz + vec3((_e343 * glt_flashAmount)));
    color.x = _e346.x;
    color.y = _e346.y;
    color.z = _e346.z;
    let _e353 = color;
    let _e359 = clamp(_e353.xyz, vec3(0f), vec3(1f));
    let _e360 = color;
    return vec4<f32>(_e359.x, _e359.y, _e359.z, _e360.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
