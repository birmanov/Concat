// SPDX-License-Identifier: MIT
// ParallaxPush from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: vec2<f32> = vec2<f32>(-1f, 0f);

const glt_parallax: f32 = 0.1f;

const glt_width: f32 = 0.45f;

const glt_blur: f32 = 0.5f;

const glt_pillar: vec4<f32> = vec4<f32>(0.2f, 0.17f, 0.15f, 1f);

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
    let _e12 = v_1;
    let _e14 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e12 - (floor((_e12 / _e14)) * _e14)))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var local: f32;
    var local_1: f32;
    var local_2: vec2<f32>;
    var d: vec2<f32>;
    var local_3: f32;
    var len: f32;
    var u: f32;
    var local_4: f32;
    var v_2: f32;
    var p_4: f32;
    var e: f32;
    var speed: f32;
    var drift: f32 = 0.1f;
    var da: f32;
    var db: f32;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var w: f32;
    var bl: f32 = 0.5f;
    var defocus: f32;
    var smear: f32;
    var soft: f32;
    var reach: f32;
    var c: f32;
    var x: f32;
    var edge: f32;
    var cover: f32;
    var local_5: vec4<f32>;
    var bg: vec4<f32>;
    var xs: f32;
    var n: f32;
    var lambert: f32;
    var spec: f32;
    var rim: f32;
    var local_6: vec4<f32>;
    var side: vec4<f32>;
    var lit: vec3<f32>;
    var pa: f32;
    var col: vec4<f32>;
    var local_7: vec4<f32>;

    uv_1 = uv;
    if true {
        if false {
            local = 1f;
        } else {
            local = -1f;
        }
        let _e28 = local;
        local_2 = vec2<f32>(_e28, 0f);
    } else {
        if false {
            local_1 = 1f;
        } else {
            local_1 = -1f;
        }
        let _e41 = local_1;
        local_2 = vec2<f32>(0f, _e41);
    }
    let _e44 = local_2;
    d = _e44;
    let _e46 = d;
    if (_e46.x != 0f) {
        let _e50 = glt_ratio;
        local_3 = _e50;
    } else {
        local_3 = 1f;
    }
    let _e53 = local_3;
    len = _e53;
    let _e55 = uv_1;
    let _e59 = d;
    let _e63 = len;
    u = ((dot((_e55 - vec2(0.5f)), _e59) + 0.5f) * _e63);
    let _e66 = d;
    if (_e66.x != 0f) {
        let _e70 = uv_1;
        local_4 = _e70.y;
    } else {
        let _e72 = uv_1;
        local_4 = _e72.x;
    }
    let _e75 = local_4;
    v_2 = _e75;
    let _e77 = glt_progress;
    p_4 = _e77;
    let _e80 = p_4;
    let _e82 = p_4;
    let _e86 = p_4;
    let _e91 = p_4;
    e = ((((0.7f * _e80) * _e82) * (3f - (2f * _e86))) + (0.3f * _e91));
    let _e98 = p_4;
    let _e101 = p_4;
    speed = (((4.2f * _e98) * (1f - _e101)) + 0.3f);
    let _e112 = drift;
    let _e113 = e;
    da = (_e112 * _e113);
    let _e116 = drift;
    let _e118 = e;
    db = (_e116 * (1f - _e118));
    let _e123 = uv_1;
    let _e129 = da;
    let _e135 = d;
    let _e136 = da;
    let _e139 = glt_mirror(((vec2(0.5f) + ((_e123 - vec2(0.5f)) * (1f - (2f * _e129)))) - (_e135 * _e136)));
    let _e140 = glt_getFromColor(_e139);
    a = _e140;
    let _e143 = uv_1;
    let _e149 = db;
    let _e155 = d;
    let _e156 = db;
    let _e159 = glt_mirror(((vec2(0.5f) + ((_e143 - vec2(0.5f)) * (1f - (2f * _e149)))) + (_e155 * _e156)));
    let _e160 = glt_getToColor(_e159);
    b = _e160;
    let _e166 = glt_ratio;
    w = (0.45f * min(_e166, 1f));
    let _e176 = w;
    let _e179 = bl;
    defocus = (_e176 * (0.02f + (0.08f * _e179)));
    let _e185 = bl;
    let _e187 = len;
    let _e188 = w;
    smear = ((0.035f * _e185) * (_e187 + _e188));
    let _e192 = defocus;
    let _e193 = smear;
    let _e194 = speed;
    let _e198 = w;
    soft = min((_e192 + (_e193 * _e194)), (0.8f * _e198));
    let _e203 = w;
    let _e206 = defocus;
    let _e207 = smear;
    let _e212 = w;
    reach = (((0.5f * _e203) + (0.5f * min((_e206 + (_e207 * 0.3f)), (0.8f * _e212)))) + 0.001f);
    let _e220 = reach;
    let _e222 = len;
    let _e224 = reach;
    let _e227 = e;
    c = (-(_e220) + ((_e222 + (2f * _e224)) * _e227));
    let _e231 = c;
    let _e232 = u;
    let _e235 = w;
    x = ((_e231 - _e232) / (0.5f * _e235));
    let _e239 = soft;
    let _e240 = w;
    edge = (_e239 / _e240);
    let _e245 = edge;
    let _e248 = edge;
    let _e250 = x;
    cover = (1f - smoothstep((1f - _e245), (1f + _e248), abs(_e250)));
    let _e255 = cover;
    if (_e255 <= 0f) {
        let _e258 = u;
        let _e259 = c;
        if (_e258 < _e259) {
            let _e261 = b;
            local_5 = _e261;
        } else {
            let _e262 = a;
            local_5 = _e262;
        }
        let _e264 = local_5;
        return _e264;
    }
    let _e265 = a;
    let _e266 = b;
    let _e270 = x;
    bg = mix(_e265, _e266, vec4(smoothstep(-0.8f, 0.8f, _e270)));
    let _e275 = x;
    xs = clamp(_e275, -1f, 1f);
    let _e282 = xs;
    let _e283 = xs;
    n = sqrt(max((1f - (_e282 * _e283)), 0f));
    let _e291 = n;
    let _e294 = xs;
    lambert = max(((0.5f * _e291) - (0.85f * _e294)), 0f);
    let _e301 = n;
    let _e304 = xs;
    spec = pow(max(((0.6f * _e301) - (0.8f * _e304)), 0f), 12f);
    let _e314 = xs;
    let _e318 = cover;
    rim = (smoothstep(0.6f, 1f, abs(_e314)) * (1f - _e318));
    let _e322 = xs;
    if (_e322 < 0f) {
        let _e325 = a;
        local_6 = _e325;
    } else {
        let _e326 = b;
        local_6 = _e326;
    }
    let _e328 = local_6;
    side = _e328;
    let _e338 = lambert;
    let _e344 = v_2;
    let _e349 = spec;
    lit = (((vec3<f32>(0.2f, 0.17f, 0.15f) * (0.35f + (1.1f * _e338))) * (0.6f + (0.5f * _e344))) + vec3((0.12f * _e349)));
    let _e354 = lit;
    let _e356 = rim;
    let _e358 = side;
    let _e361 = side;
    lit = (_e354 + (((0.25f * _e356) * _e358.xyz) * _e361.w));
    let _e370 = cover;
    pa = (1f * _e370);
    let _e373 = lit;
    let _e374 = pa;
    let _e376 = bg;
    let _e378 = bg;
    let _e382 = pa;
    let _e385 = ((_e373 * _e374) + ((_e376.xyz * _e378.w) * (1f - _e382)));
    let _e386 = pa;
    let _e387 = bg;
    let _e390 = pa;
    col = vec4<f32>(_e385.x, _e385.y, _e385.z, (_e386 + (_e387.w * (1f - _e390))));
    let _e399 = col;
    if (_e399.w > 0f) {
        let _e403 = col;
        let _e405 = col;
        let _e408 = (_e403.xyz / vec3(_e405.w));
        let _e409 = col;
        local_7 = vec4<f32>(_e408.x, _e408.y, _e408.z, _e409.w);
    } else {
        local_7 = vec4(0f);
    }
    let _e418 = local_7;
    return _e418;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
