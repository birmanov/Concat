// SPDX-License-Identifier: MIT
// SlitStretch from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_size: f32 = 0.16f;

const glt_stretch: f32 = 1.6f;

const glt_shading: f32 = 0.7f;

const glt_neck: f32 = 0.8f;

const glt_horizontal: bool = false;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t: f32;
    var q: f32;
    var asp: vec2<f32>;
    var p_4: vec2<f32>;
    var Sy: f32;
    var local: f32;
    var ys: f32;
    var local_1: f32;
    var hw: f32;
    var wf: f32;
    var side: f32;
    var a: f32 = 0.08f;
    var b: f32;
    var j: f32;
    var xo: f32;
    var i: f32;
    var c: vec2<f32>;
    var d: vec2<f32>;
    var local_2: f32;
    var local_3: f32;
    var d2_: vec2<f32>;
    var grow: f32;
    var A: f32;
    var H: f32;
    var f: f32;
    var dist: f32;
    var e: f32 = 0.004f;
    var hole: f32;
    var img: vec4<f32> = vec4(0f);
    var sp: vec2<f32>;
    var facet: f32;
    var rim: f32;
    var bg: vec4<f32>;
    var sh: f32;

    uv_1 = uv;
    let _e10 = glt_progress;
    t = _e10;
    let _e12 = t;
    let _e13 = t;
    let _e17 = t;
    q = ((_e12 * _e13) * (3f - (2f * _e17)));
    let _e22 = q;
    if (_e22 <= 0f) {
        let _e25 = uv_1;
        let _e26 = glt_getFromColor(_e25);
        return _e26;
    }
    let _e27 = glt_ratio;
    asp = vec2<f32>(_e27, 1f);
    let _e31 = uv_1;
    let _e35 = asp;
    p_4 = ((_e31 - vec2(0.5f)) * _e35);
    if glt_horizontal {
        let _e38 = p_4;
        p_4 = _e38.yx;
    }
    let _e41 = q;
    Sy = (1f + (glt_stretch * _e41));
    let _e45 = p_4;
    let _e47 = Sy;
    if glt_horizontal {
        let _e48 = glt_ratio;
        local = _e48;
    } else {
        local = 1f;
    }
    let _e51 = local;
    ys = clamp((_e45.y / (_e47 * _e51)), -0.5f, 0.5f);
    if glt_horizontal {
        local_1 = 1f;
    } else {
        let _e61 = glt_ratio;
        local_1 = _e61;
    }
    let _e63 = local_1;
    hw = (0.5f * _e63);
    let _e70 = q;
    let _e74 = ys;
    let _e76 = ys;
    wf = (1f - ((0.56f * _e70) * (1f - ((4f * _e74) * _e76))));
    let _e82 = hw;
    let _e83 = wf;
    let _e85 = p_4;
    let _e92 = q;
    side = (((_e82 * _e83) - abs(_e85.x)) / ((0.003f * min(1f, (200f * _e92))) + 0.0000001f));
    let _e101 = p_4;
    let _e103 = wf;
    p_4.x = (_e101.x / _e103);
    let _e112 = Sy;
    b = (0.0352f * _e112);
    let _e115 = p_4;
    let _e117 = b;
    j = floor(((_e115.y / _e117) + 0.5f));
    let _e123 = j;
    let _e129 = a;
    xo = ((_e123 - (floor((_e123 / 2f)) * 2f)) * _e129);
    let _e132 = p_4;
    let _e134 = xo;
    let _e137 = a;
    i = floor((((_e132.x - _e134) / (2f * _e137)) + 0.5f));
    let _e144 = i;
    let _e147 = a;
    let _e149 = xo;
    let _e151 = j;
    let _e152 = b;
    c = vec2<f32>((((_e144 * 2f) * _e147) + _e149), (_e151 * _e152));
    let _e156 = p_4;
    let _e157 = c;
    d = (_e156 - _e157);
    let _e160 = p_4;
    let _e161 = c;
    let _e163 = p_4;
    let _e165 = c;
    if (_e163.x > _e165.x) {
        let _e168 = a;
        local_2 = _e168;
    } else {
        let _e169 = a;
        local_2 = -(_e169);
    }
    let _e172 = local_2;
    let _e174 = c;
    let _e176 = p_4;
    let _e178 = c;
    if (_e176.y > _e178.y) {
        let _e181 = b;
        local_3 = _e181;
    } else {
        let _e182 = b;
        local_3 = -(_e182);
    }
    let _e185 = local_3;
    d2_ = (_e160 - vec2<f32>((_e161.x + _e172), (_e174.y + _e185)));
    let _e190 = d2_;
    let _e193 = a;
    let _e195 = d2_;
    let _e198 = b;
    let _e201 = d;
    let _e204 = a;
    let _e206 = d;
    let _e209 = b;
    if (((abs(_e190.x) / _e193) + (abs(_e195.y) / _e198)) < ((abs(_e201.x) / _e204) + (abs(_e206.y) / _e209))) {
        let _e213 = d2_;
        d = _e213;
    }
    let _e216 = q;
    grow = (1f + (0.12f * _e216));
    let _e220 = a;
    let _e223 = q;
    let _e226 = grow;
    A = max(((_e220 * mix(0.72f, 1f, _e223)) * _e226), 0.0001f);
    let _e231 = b;
    let _e232 = q;
    let _e235 = grow;
    H = max(((_e231 * sqrt(_e232)) * _e235), 0.00001f);
    let _e240 = d;
    let _e243 = A;
    let _e245 = d;
    let _e248 = H;
    f = (((abs(_e240.x) / _e243) + (abs(_e245.y) / _e248)) - 1f);
    let _e254 = f;
    let _e256 = A;
    let _e257 = A;
    let _e261 = H;
    let _e262 = H;
    dist = (_e254 / sqrt(((1f / (_e256 * _e257)) + (1f / (_e261 * _e262)))));
    let _e272 = e;
    let _e273 = e;
    let _e274 = q;
    let _e276 = q;
    let _e278 = q;
    let _e280 = q;
    let _e282 = dist;
    let _e286 = side;
    hole = max(smoothstep(0f, _e272, (((((_e273 * _e274) * _e276) * _e278) * _e280) - _e282)), clamp((0.5f - _e286), 0f, 1f));
    let _e296 = hole;
    if (_e296 < 1f) {
        {
            let _e299 = p_4;
            let _e301 = p_4;
            let _e303 = Sy;
            sp = vec2<f32>(_e299.x, (_e301.y / _e303));
            if glt_horizontal {
                let _e307 = sp;
                sp = _e307.yx;
            }
            let _e309 = sp;
            let _e310 = asp;
            let _e320 = glt_getFromColor(clamp(((_e309 / _e310) + vec2(0.5f)), vec2(0f), vec2(1f)));
            img = _e320;
            let _e321 = d;
            let _e323 = d;
            let _e327 = a;
            let _e329 = b;
            facet = clamp(((_e321.x * _e323.y) / (((0.25f * _e327) * _e329) + 0.000001f)), -1f, 1f);
            let _e340 = dist;
            let _e342 = b;
            rim = clamp((1f - (_e340 / ((0.25f * _e342) + 0.00001f))), 0f, 1f);
            let _e352 = img;
            let _e354 = img;
            let _e357 = q;
            let _e360 = facet;
            let _e363 = rim;
            let _e368 = (_e354.xyz * (1f + ((glt_shading * _e357) * ((0.35f * _e360) - (0.25f * _e363)))));
            img.x = _e368.x;
            img.y = _e368.y;
            img.z = _e368.z;
            let _e375 = hole;
            if (_e375 <= 0f) {
                let _e378 = img;
                return _e378;
            }
        }
    }
    let _e379 = uv_1;
    let _e380 = glt_getToColor(_e379);
    bg = _e380;
    let _e385 = b;
    let _e387 = e;
    let _e389 = dist;
    let _e394 = side;
    sh = ((1f - smoothstep(0f, ((0.25f * _e385) + _e387), -(_e389))) * clamp((0.5f + _e394), 0f, 1f));
    let _e401 = bg;
    let _e403 = bg;
    let _e409 = sh;
    let _e412 = q;
    let _e416 = (_e403.xyz * (1f - ((0.315f * _e409) * (1f - _e412))));
    bg.x = _e416.x;
    bg.y = _e416.y;
    bg.z = _e416.z;
    let _e423 = img;
    let _e424 = bg;
    let _e425 = hole;
    return mix(_e423, _e424, vec4(_e425));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
