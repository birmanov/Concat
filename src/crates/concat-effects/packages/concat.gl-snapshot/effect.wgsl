// SPDX-License-Identifier: MIT
// Snapshot from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_tilt: f32 = 0.35f;

const glt_border: f32 = 0.04f;

const glt_flash: f32 = 0.85f;

const glt_shadow: f32 = 0.45f;

const glt_borderColor: vec4<f32> = vec4<f32>(0.96f, 0.94f, 0.89f, 1f);

const glt_SHRINK: f32 = 0.24f;

const glt_RADIUS: f32 = 0.008f;

const glt_AA: f32 = 0.0015f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_roundedBox(q: vec2<f32>, b: vec2<f32>, r: f32) -> f32 {
    var q_1: vec2<f32>;
    var b_1: vec2<f32>;
    var r_1: f32;
    var d: vec2<f32>;

    q_1 = q;
    b_1 = b;
    r_1 = r;
    let _e17 = q_1;
    let _e19 = b_1;
    let _e21 = r_1;
    d = ((abs(_e17) - _e19) + vec2(_e21));
    let _e25 = d;
    let _e30 = d;
    let _e32 = d;
    let _e38 = r_1;
    return ((length(max(_e25, vec2(0f))) + min(max(_e30.x, _e32.y), 0f)) - _e38);
}

fn glt_premultiply(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e13 = c_1;
    let _e15 = c_1;
    let _e17 = (_e13.xyz * _e15.w);
    let _e18 = c_1;
    return vec4<f32>(_e17.x, _e17.y, _e17.z, _e18.w);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var asp: vec2<f32>;
    var q_2: vec2<f32>;
    var halfImage: vec2<f32>;
    var halfCard: vec2<f32>;
    var k: f32;
    var t: f32;
    var fall: f32;
    var s: f32;
    var a: f32;
    var bound: f32;
    var lift: f32;
    var center: vec2<f32>;
    var rad: f32;
    var ca: f32;
    var sa: f32;
    var unrotate: mat2x2<f32>;
    var col: vec4<f32>;
    var sh: f32;
    var rs: vec2<f32>;
    var ds: f32;
    var blur: f32;
    var r_2: vec2<f32>;
    var dCard: f32;
    var dImage: f32;
    var cardCover: f32;
    var imageCover: f32;
    var photo: vec4<f32>;
    var paper: vec4<f32>;
    var card: vec4<f32>;
    var f: f32;

    uv_1 = uv;
    let _e13 = glt_progress;
    p_4 = _e13;
    let _e15 = glt_ratio;
    asp = vec2<f32>(_e15, 1f);
    let _e19 = uv_1;
    let _e23 = asp;
    q_2 = ((_e19 - vec2(0.5f)) * _e23);
    let _e27 = asp;
    halfImage = (0.5f * _e27);
    let _e30 = halfImage;
    halfCard = (_e30 + vec2(0.04f));
    let _e37 = p_4;
    k = smoothstep(0.05f, 0.4f, _e37);
    let _e40 = p_4;
    t = clamp(((_e40 - 0.3f) / 0.7f), 0f, 1f);
    let _e49 = t;
    let _e50 = t;
    fall = (_e49 * _e50);
    let _e54 = k;
    s = (1f - (glt_SHRINK * _e54));
    let _e61 = k;
    let _e64 = fall;
    a = (-0.35f * ((0.12f * _e61) + (0.88f * _e64)));
    let _e72 = halfCard;
    let _e78 = halfCard;
    bound = (((0.3428978f * _e72.x) + (0.9393727f * _e78.y)) * 0.76f);
    let _e88 = k;
    let _e91 = fall;
    lift = ((0.035f * _e88) * (1f - _e91));
    let _e96 = fall;
    let _e98 = lift;
    let _e100 = bound;
    let _e104 = fall;
    center = vec2<f32>((0.08f * _e96), (_e98 - (((0.5f + _e100) + 0.1f) * _e104)));
    let _e109 = k;
    rad = (glt_RADIUS * _e109);
    let _e112 = a;
    ca = cos(_e112);
    let _e115 = a;
    sa = sin(_e115);
    let _e118 = ca;
    let _e119 = sa;
    let _e121 = sa;
    let _e122 = ca;
    unrotate = mat2x2<f32>(vec2<f32>(_e118, -(_e119)), vec2<f32>(_e121, _e122));
    let _e127 = uv_1;
    let _e128 = glt_getToColor(_e127);
    col = _e128;
    let _e130 = k;
    sh = (glt_shadow * _e130);
    let _e133 = sh;
    if (_e133 > 0f) {
        {
            let _e136 = unrotate;
            let _e137 = q_2;
            let _e138 = center;
            let _e144 = k;
            let _e148 = s;
            rs = ((_e136 * ((_e137 - _e138) - (vec2<f32>(0.012f, -0.022f) * _e144))) / vec2(_e148));
            let _e152 = rs;
            let _e153 = halfCard;
            let _e154 = rad;
            let _e155 = glt_roundedBox(_e152, _e153, _e154);
            let _e156 = s;
            ds = (_e155 * _e156);
            let _e160 = s;
            blur = (0.035f * _e160);
            let _e163 = col;
            let _e165 = col;
            let _e168 = sh;
            let _e170 = blur;
            let _e172 = blur;
            let _e173 = ds;
            let _e178 = (_e165.xyz * (1f - (_e168 * (1f - smoothstep(-(_e170), _e172, _e173)))));
            col.x = _e178.x;
            col.y = _e178.y;
            col.z = _e178.z;
        }
    }
    let _e185 = col;
    let _e186 = glt_premultiply(_e185);
    col = _e186;
    let _e187 = unrotate;
    let _e188 = q_2;
    let _e189 = center;
    let _e192 = s;
    r_2 = ((_e187 * (_e188 - _e189)) / vec2(_e192));
    let _e196 = r_2;
    let _e197 = halfCard;
    let _e198 = rad;
    let _e199 = glt_roundedBox(_e196, _e197, _e198);
    let _e200 = s;
    dCard = (_e199 * _e200);
    let _e203 = r_2;
    let _e204 = halfImage;
    let _e206 = glt_roundedBox(_e203, _e204, 0f);
    let _e207 = s;
    dImage = (_e206 * _e207);
    let _e211 = dCard;
    cardCover = clamp((1.5f - (_e211 / glt_AA)), 0f, 1f);
    let _e219 = dImage;
    imageCover = clamp((1.5f - (_e219 / glt_AA)), 0f, 1f);
    let _e226 = r_2;
    let _e227 = asp;
    let _e237 = glt_getFromColor(clamp(((_e226 / _e227) + vec2(0.5f)), vec2(0f), vec2(1f)));
    let _e238 = glt_premultiply(_e237);
    photo = _e238;
    let _e240 = glt_premultiply(glt_borderColor);
    paper = _e240;
    let _e242 = paper;
    let _e243 = col;
    let _e245 = paper;
    let _e250 = photo;
    let _e251 = imageCover;
    card = mix((_e242 + (_e243 * (1f - _e245.w))), _e250, vec4(_e251));
    let _e255 = col;
    let _e256 = card;
    let _e257 = cardCover;
    col = mix(_e255, _e256, vec4(_e257));
    let _e260 = col;
    if (_e260.w <= 0f) {
        return vec4(0f);
    }
    let _e266 = col;
    let _e268 = col;
    let _e270 = col;
    let _e273 = (_e268.xyz / vec3(_e270.w));
    col.x = _e273.x;
    col.y = _e273.y;
    col.z = _e273.z;
    let _e282 = p_4;
    let _e288 = p_4;
    f = ((glt_flash * smoothstep(0f, 0.05f, _e282)) * (1f - smoothstep(0.05f, 0.3f, _e288)));
    let _e293 = col;
    let _e297 = col;
    let _e302 = f;
    let _e306 = (vec3(1f) - ((vec3(1f) - _e297.xyz) * (1f - _e302)));
    col.x = _e306.x;
    col.y = _e306.y;
    col.z = _e306.z;
    let _e313 = col;
    return _e313;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
