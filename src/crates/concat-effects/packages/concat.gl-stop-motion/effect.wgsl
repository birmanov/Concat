// SPDX-License-Identifier: MIT
// StopMotion from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_steps: i32 = 12i;

const glt_jitter: f32 = 0.5f;

const glt_shadow: f32 = 0.5f;

const glt_backColor: vec4<f32> = vec4<f32>(0.8f, 0.71f, 0.56f, 1f);

const glt_rimColor: vec4<f32> = vec4<f32>(0.97f, 0.96f, 0.93f, 1f);

const glt_SHRINK: f32 = 0.2f;

const glt_RIM: f32 = 0.012f;

const glt_RADIUS: f32 = 0.006f;

const glt_AA: f32 = 0.0015f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash11_(p_4: f32) -> f32 {
    var p_5: f32;

    p_5 = p_4;
    let _e14 = p_5;
    p_5 = fract((_e14 * 0.1031f));
    let _e18 = p_5;
    let _e19 = p_5;
    p_5 = (_e18 * (_e19 + 33.33f));
    let _e23 = p_5;
    let _e24 = p_5;
    let _e25 = p_5;
    p_5 = (_e23 * (_e24 + _e25));
    let _e28 = p_5;
    return fract(_e28);
}

fn glt_roundedBox(q: vec2<f32>, b: vec2<f32>, r: f32) -> f32 {
    var q_1: vec2<f32>;
    var b_1: vec2<f32>;
    var r_1: f32;
    var d: vec2<f32>;

    q_1 = q;
    b_1 = b;
    r_1 = r;
    let _e18 = q_1;
    let _e20 = b_1;
    let _e22 = r_1;
    d = ((abs(_e18) - _e20) + vec2(_e22));
    let _e26 = d;
    let _e31 = d;
    let _e33 = d;
    let _e39 = r_1;
    return ((length(max(_e26, vec2(0f))) + min(max(_e31.x, _e33.y), 0f)) - _e39);
}

fn glt_premultiply(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e14 = c_1;
    let _e16 = c_1;
    let _e18 = (_e14.xyz * _e16.w);
    let _e19 = c_1;
    return vec4<f32>(_e18.x, _e18.y, _e18.z, _e19.w);
}

fn glt_offFrame(h: vec2<f32>, a: f32) -> f32 {
    var h_1: vec2<f32>;
    var a_1: f32;

    h_1 = h;
    a_1 = a;
    let _e17 = glt_ratio;
    let _e19 = a_1;
    let _e22 = h_1;
    let _e26 = a_1;
    let _e29 = h_1;
    return ((((0.5f * _e17) + (abs(cos(_e19)) * _e22.x)) + (abs(sin(_e26)) * _e29.y)) + 0.08f);
}

fn glt_cutoutSize(s: f32, l: f32) -> vec2<f32> {
    var s_1: f32;
    var l_1: f32;

    s_1 = s;
    l_1 = l;
    let _e17 = glt_ratio;
    let _e21 = l_1;
    let _e25 = s_1;
    return (((0.5f * vec2<f32>(_e17, 1f)) + vec2((glt_RIM * _e21))) * _e25);
}

fn glt_drawCutout(col: vec4<f32>, q_2: vec2<f32>, c_2: vec2<f32>, a_2: f32, s_2: f32, l_2: f32, incoming: bool) -> vec4<f32> {
    var col_1: vec4<f32>;
    var q_3: vec2<f32>;
    var c_3: vec2<f32>;
    var a_3: f32;
    var s_3: f32;
    var l_3: f32;
    var incoming_1: bool;
    var asp: vec2<f32>;
    var halfImage: vec2<f32>;
    var halfCut: vec2<f32>;
    var rad: f32;
    var ca: f32;
    var sa: f32;
    var unrotate: mat2x2<f32>;
    var rs: vec2<f32>;
    var ss: vec2<f32>;
    var local: f32;
    var sAlpha: f32;
    var ds: f32;
    var blur: f32;
    var r_2: vec2<f32>;
    var dCut: f32;
    var dImage: f32;
    var cutCover: f32;
    var imageCover: f32;
    var st: vec2<f32>;
    var local_1: vec4<f32>;
    var img: vec4<f32>;
    var cut: vec4<f32>;

    col_1 = col;
    q_3 = q_2;
    c_3 = c_2;
    a_3 = a_2;
    s_3 = s_2;
    l_3 = l_2;
    incoming_1 = incoming;
    let _e26 = glt_ratio;
    asp = vec2<f32>(_e26, 1f);
    let _e31 = asp;
    halfImage = (0.5f * _e31);
    let _e34 = halfImage;
    let _e35 = l_3;
    halfCut = (_e34 + vec2((glt_RIM * _e35)));
    let _e40 = l_3;
    rad = (glt_RADIUS * _e40);
    let _e43 = a_3;
    ca = cos(_e43);
    let _e46 = a_3;
    sa = sin(_e46);
    let _e49 = ca;
    let _e50 = sa;
    let _e52 = sa;
    let _e53 = ca;
    unrotate = mat2x2<f32>(vec2<f32>(_e49, -(_e50)), vec2<f32>(_e52, _e53));
    let _e58 = unrotate;
    let _e59 = q_3;
    let _e60 = c_3;
    let _e66 = l_3;
    let _e70 = s_3;
    rs = ((_e58 * ((_e59 - _e60) - (vec2<f32>(0.018f, -0.026f) * _e66))) / vec2(_e70));
    let _e74 = rs;
    let _e75 = asp;
    ss = clamp(((_e74 / _e75) + vec2(0.5f)), vec2(0f), vec2(1f));
    let _e86 = incoming_1;
    if _e86 {
        let _e87 = ss;
        let _e88 = glt_getToColor(_e87);
        local = _e88.w;
    } else {
        let _e90 = ss;
        let _e91 = glt_getFromColor(_e90);
        local = _e91.w;
    }
    let _e94 = local;
    sAlpha = max(_e94, 1f);
    let _e102 = rs;
    let _e103 = halfCut;
    let _e104 = rad;
    let _e105 = glt_roundedBox(_e102, _e103, _e104);
    let _e106 = s_3;
    ds = (_e105 * _e106);
    let _e111 = l_3;
    blur = (0.004f + (0.016f * _e111));
    let _e115 = col_1;
    let _e117 = col_1;
    let _e126 = l_3;
    let _e128 = sAlpha;
    let _e131 = blur;
    let _e133 = blur;
    let _e134 = ds;
    let _e139 = (_e117.xyz * (1f - (((0.375f * _e126) * _e128) * (1f - smoothstep(-(_e131), _e133, _e134)))));
    col_1.x = _e139.x;
    col_1.y = _e139.y;
    col_1.z = _e139.z;
    let _e146 = unrotate;
    let _e147 = q_3;
    let _e148 = c_3;
    let _e151 = s_3;
    r_2 = ((_e146 * (_e147 - _e148)) / vec2(_e151));
    let _e155 = r_2;
    let _e156 = halfCut;
    let _e157 = rad;
    let _e158 = glt_roundedBox(_e155, _e156, _e157);
    let _e159 = s_3;
    dCut = (_e158 * _e159);
    let _e162 = r_2;
    let _e163 = halfImage;
    let _e165 = glt_roundedBox(_e162, _e163, 0f);
    let _e166 = s_3;
    dImage = (_e165 * _e166);
    let _e170 = dCut;
    cutCover = clamp((0.5f - (_e170 / glt_AA)), 0f, 1f);
    let _e178 = dImage;
    imageCover = clamp((0.5f - (_e178 / glt_AA)), 0f, 1f);
    let _e185 = r_2;
    let _e186 = asp;
    st = clamp(((_e185 / _e186) + vec2(0.5f)), vec2(0f), vec2(1f));
    let _e197 = incoming_1;
    if _e197 {
        let _e198 = st;
        let _e199 = glt_getToColor(_e198);
        local_1 = _e199;
    } else {
        let _e200 = st;
        let _e201 = glt_getFromColor(_e200);
        local_1 = _e201;
    }
    let _e203 = local_1;
    let _e204 = glt_premultiply(_e203);
    img = _e204;
    let _e206 = glt_premultiply(glt_rimColor);
    let _e207 = img;
    let _e208 = imageCover;
    let _e211 = cutCover;
    cut = (mix(_e206, _e207, vec4(_e208)) * _e211);
    let _e214 = cut;
    let _e215 = col_1;
    let _e217 = cut;
    return (_e214 + (_e215 * (1f - _e217.w)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var local_2: i32;
    var n: f32;
    var k: f32;
    var q_4: vec2<f32>;
    var j: f32 = 0.5f;
    var l0_: f32;
    var m0_: f32;
    var s0_: f32;
    var a0_: f32;
    var c0_: vec2<f32>;
    var l1_: f32;
    var m1_: f32;
    var s1_: f32;
    var a1_: f32;
    var c1_: vec2<f32>;
    var col_2: vec4<f32>;

    uv_1 = uv;
    if false {
        local_2 = 2i;
    } else {
        local_2 = glt_steps;
    }
    let _e19 = local_2;
    n = f32(_e19);
    let _e22 = glt_progress;
    let _e23 = n;
    k = floor(((_e22 * _e23) + 0.5f));
    let _e29 = k;
    if (_e29 <= 0f) {
        let _e32 = uv_1;
        let _e33 = glt_getFromColor(_e32);
        return _e33;
    }
    let _e34 = k;
    let _e35 = n;
    if (_e34 >= _e35) {
        let _e37 = uv_1;
        let _e38 = glt_getToColor(_e37);
        return _e38;
    }
    let _e39 = uv_1;
    let _e43 = glt_ratio;
    q_4 = ((_e39 - vec2(0.5f)) * vec2<f32>(_e43, 1f));
    let _e53 = k;
    l0_ = min((_e53 / 2f), 1f);
    let _e59 = k;
    let _e63 = n;
    m0_ = clamp(((_e59 - 1f) / (0.45f * _e63)), 0f, 1f);
    let _e70 = m0_;
    let _e71 = m0_;
    let _e75 = m0_;
    m0_ = ((_e70 * _e71) * (0.4f + (0.6f * _e75)));
    let _e80 = l0_;
    s0_ = (1f - (glt_SHRINK * _e80));
    let _e85 = m0_;
    let _e87 = l0_;
    let _e88 = j;
    let _e92 = k;
    let _e93 = glt_hash11_(_e92);
    a0_ = ((0.22f * _e85) + (((_e87 * _e88) * 0.2f) * (_e93 - 0.5f)));
    let _e99 = s0_;
    let _e100 = l0_;
    let _e101 = glt_cutoutSize(_e99, _e100);
    let _e102 = a0_;
    let _e103 = glt_offFrame(_e101, _e102);
    let _e105 = m0_;
    let _e108 = m0_;
    let _e110 = m0_;
    let _e113 = l0_;
    let _e114 = j;
    let _e117 = k;
    let _e120 = glt_hash11_((_e117 + 100f));
    let _e125 = k;
    let _e128 = glt_hash11_((_e125 + 200f));
    c0_ = (vec2<f32>((-(_e103) * _e105), ((0.05f * _e108) * _e110)) + ((_e113 * _e114) * vec2<f32>((0.07f * (_e120 - 0.5f)), (0.05f * (_e128 - 0.5f)))));
    let _e136 = n;
    let _e137 = k;
    l1_ = min(((_e136 - _e137) / 2f), 1f);
    let _e144 = n;
    let _e147 = k;
    let _e150 = n;
    m1_ = clamp((((_e144 - 2f) - _e147) / (0.45f * _e150)), 0f, 1f);
    let _e157 = m1_;
    let _e158 = m1_;
    let _e162 = m1_;
    m1_ = ((_e157 * _e158) * (0.4f + (0.6f * _e162)));
    let _e167 = l1_;
    s1_ = (1f - (glt_SHRINK * _e167));
    let _e173 = m1_;
    let _e175 = l1_;
    let _e176 = j;
    let _e180 = k;
    let _e183 = glt_hash11_((_e180 + 300f));
    a1_ = ((-0.25f * _e173) + (((_e175 * _e176) * 0.2f) * (_e183 - 0.5f)));
    let _e189 = s1_;
    let _e190 = l1_;
    let _e191 = glt_cutoutSize(_e189, _e190);
    let _e192 = a1_;
    let _e193 = glt_offFrame(_e191, _e192);
    let _e194 = m1_;
    let _e198 = m1_;
    let _e200 = m1_;
    let _e203 = l1_;
    let _e204 = j;
    let _e207 = k;
    let _e210 = glt_hash11_((_e207 + 400f));
    let _e215 = k;
    let _e218 = glt_hash11_((_e215 + 500f));
    c1_ = (vec2<f32>((_e193 * _e194), ((-0.06f * _e198) * _e200)) + ((_e203 * _e204) * vec2<f32>((0.07f * (_e210 - 0.5f)), (0.05f * (_e218 - 0.5f)))));
    let _e226 = glt_premultiply(glt_backColor);
    col_2 = _e226;
    let _e228 = m0_;
    if (_e228 < 1f) {
        let _e231 = col_2;
        let _e232 = q_4;
        let _e233 = c0_;
        let _e234 = a0_;
        let _e235 = s0_;
        let _e236 = l0_;
        let _e238 = glt_drawCutout(_e231, _e232, _e233, _e234, _e235, _e236, false);
        col_2 = _e238;
    }
    let _e239 = m1_;
    if (_e239 < 1f) {
        let _e242 = col_2;
        let _e243 = q_4;
        let _e244 = c1_;
        let _e245 = a1_;
        let _e246 = s1_;
        let _e247 = l1_;
        let _e249 = glt_drawCutout(_e242, _e243, _e244, _e245, _e246, _e247, true);
        col_2 = _e249;
    }
    let _e250 = col_2;
    if (_e250.w <= 0f) {
        return vec4(0f);
    }
    let _e256 = col_2;
    let _e258 = col_2;
    let _e260 = col_2;
    let _e263 = (_e258.xyz / vec3(_e260.w));
    col_2.x = _e263.x;
    col_2.y = _e263.y;
    col_2.z = _e263.z;
    let _e270 = col_2;
    let _e272 = col_2;
    let _e276 = j;
    let _e278 = k;
    let _e281 = glt_hash11_((_e278 + 600f));
    let _e284 = (_e272.xyz * (1f - ((0.04f * _e276) * _e281)));
    col_2.x = _e284.x;
    col_2.y = _e284.y;
    col_2.z = _e284.z;
    let _e291 = col_2;
    return _e291;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
