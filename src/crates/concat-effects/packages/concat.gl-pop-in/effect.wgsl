// SPDX-License-Identifier: MIT
// PopIn from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_center: vec2<f32> = vec2<f32>(0.5f, 0.5f);

const glt_bounce: f32 = 1f;

const glt_corner: f32 = 0.12f;

const glt_shadow: f32 = 0.5f;

const glt_PI: f32 = 3.1415927f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_roundedBox(p_4: vec2<f32>, b: vec2<f32>, r: f32) -> f32 {
    var p_5: vec2<f32>;
    var b_1: vec2<f32>;
    var r_1: f32;
    var q: vec2<f32>;

    p_5 = p_4;
    b_1 = b;
    r_1 = r;
    let _e14 = p_5;
    let _e16 = b_1;
    let _e18 = r_1;
    q = ((abs(_e14) - _e16) + vec2(_e18));
    let _e22 = q;
    let _e27 = q;
    let _e29 = q;
    let _e35 = r_1;
    return ((length(max(_e22, vec2(0f))) + min(max(_e27.x, _e29.y), 0f)) - _e35);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t: f32;
    var easeOut: f32;
    var spring: f32;
    var s: f32;
    var asp: vec2<f32>;
    var side: f32;
    var cardCenter: vec2<f32>;
    var halfSize: vec2<f32>;
    var r_2: f32;
    var aa: f32 = 0.002f;
    var d: f32;
    var cover: f32;
    var k: f32;
    var blur: f32;
    var offset: vec2<f32>;
    var ds: f32;
    var shade: f32;
    var a: vec4<f32>;
    var b_2: vec4<f32>;
    var c: vec4<f32>;
    var local: vec4<f32>;

    uv_1 = uv;
    let _e10 = glt_progress;
    t = _e10;
    let _e14 = t;
    let _e17 = t;
    let _e21 = t;
    easeOut = (1f - (((1f - _e14) * (1f - _e17)) * (1f - _e21)));
    let _e29 = t;
    let _e35 = t;
    let _e40 = t;
    spring = (1f - ((exp((-1.5f * _e29)) * cos((7.853982f * _e35))) * (1f - _e40)));
    let _e45 = easeOut;
    let _e46 = spring;
    s = mix(_e45, _e46, glt_bounce);
    let _e49 = glt_ratio;
    asp = vec2<f32>(_e49, 1f);
    let _e53 = glt_ratio;
    side = min(_e53, 1f);
    let _e67 = s;
    cardCenter = (glt_center + (vec2<f32>(0f, 0f) * _e67));
    let _e72 = s;
    let _e74 = asp;
    halfSize = ((0.5f * _e72) * _e74);
    let _e77 = s;
    let _e79 = side;
    let _e82 = t;
    r_2 = (((glt_corner * _e77) * _e79) * (1f - _e82));
    let _e88 = uv_1;
    let _e89 = cardCenter;
    let _e91 = asp;
    let _e93 = halfSize;
    let _e94 = r_2;
    let _e95 = glt_roundedBox(((_e88 - _e89) * _e91), _e93, _e94);
    let _e96 = aa;
    d = (_e95 - _e96);
    let _e100 = d;
    let _e101 = aa;
    let _e109 = t;
    cover = (clamp((0.5f - (_e100 / _e101)), 0f, 1f) * smoothstep(0f, 0.08f, _e109));
    let _e113 = s;
    let _e116 = side;
    k = (min(_e113, 1f) * _e116);
    let _e120 = k;
    blur = ((0.05f * _e120) + 0.0001f);
    let _e128 = k;
    offset = vec2<f32>(0f, (-0.03f * _e128));
    let _e132 = uv_1;
    let _e133 = cardCenter;
    let _e135 = offset;
    let _e137 = asp;
    let _e139 = halfSize;
    let _e140 = r_2;
    let _e141 = glt_roundedBox((((_e132 - _e133) - _e135) * _e137), _e139, _e140);
    ds = _e141;
    let _e144 = blur;
    let _e146 = blur;
    let _e147 = ds;
    let _e153 = t;
    shade = ((glt_shadow * (1f - smoothstep(-(_e144), _e146, _e147))) * smoothstep(0f, 0.15f, _e153));
    let _e157 = uv_1;
    let _e158 = glt_getFromColor(_e157);
    a = _e158;
    let _e160 = a;
    let _e162 = a;
    let _e165 = shade;
    let _e167 = (_e162.xyz * (1f - _e165));
    a.x = _e167.x;
    a.y = _e167.y;
    a.z = _e167.z;
    let _e174 = uv_1;
    let _e176 = s;
    let _e187 = glt_getToColor(clamp((((_e174 - glt_center) / vec2(max(_e176, 0.0001f))) + glt_center), vec2(0f), vec2(1f)));
    b_2 = _e187;
    let _e189 = a;
    let _e191 = a;
    let _e193 = (_e189.xyz * _e191.w);
    let _e194 = a;
    let _e200 = b_2;
    let _e202 = b_2;
    let _e204 = (_e200.xyz * _e202.w);
    let _e205 = b_2;
    let _e211 = cover;
    c = mix(vec4<f32>(_e193.x, _e193.y, _e193.z, _e194.w), vec4<f32>(_e204.x, _e204.y, _e204.z, _e205.w), vec4(_e211));
    let _e215 = c;
    if (_e215.w > 0f) {
        let _e219 = c;
        let _e221 = c;
        let _e224 = (_e219.xyz / vec3(_e221.w));
        let _e225 = c;
        local = vec4<f32>(_e224.x, _e224.y, _e224.z, _e225.w);
    } else {
        local = vec4(0f);
    }
    let _e234 = local;
    return _e234;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
