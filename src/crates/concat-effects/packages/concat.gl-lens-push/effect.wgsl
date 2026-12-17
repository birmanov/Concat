// SPDX-License-Identifier: MIT
// LensPush from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: vec2<f32> = vec2<f32>(-1f, 0f);

const glt_strength: f32 = 0.7f;

const glt_fringe: f32 = 0.5f;

const glt_blur: f32 = 0.35f;

const glt_SAMPLES: i32 = 24i;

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
    let _e10 = p_5;
    p3_ = fract((vec3<f32>(_e10.xyx) * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e20 = p3_;
    let _e21 = p3_;
    let _e22 = p3_;
    p3_ = (_e20 + vec3(dot(_e21, (_e22.yzx + vec3(33.33f)))));
    let _e30 = p3_;
    let _e32 = p3_;
    let _e35 = p3_;
    return fract(((_e30.x + _e32.y) * _e35.z));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e12 = v_1;
    let _e14 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e12 - (floor((_e12 / _e14)) * _e14)))));
}

fn glt_strip(q: vec2<f32>, d: vec2<f32>) -> vec4<f32> {
    var q_1: vec2<f32>;
    var d_1: vec2<f32>;

    q_1 = q;
    d_1 = d;
    let _e12 = q_1;
    let _e16 = q_1;
    let _e21 = q_1;
    let _e26 = q_1;
    if ((((_e12.x >= 0f) && (_e16.x <= 1f)) && (_e21.y >= 0f)) && (_e26.y <= 1f)) {
        {
            let _e31 = q_1;
            let _e32 = glt_getFromColor(_e31);
            return _e32;
        }
    }
    let _e33 = q_1;
    let _e34 = d_1;
    let _e36 = glt_mirror((_e33 + _e34));
    let _e37 = glt_getToColor(_e36);
    return _e37;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var ad: vec2<f32> = vec2<f32>(1f, 0f);
    var d_2: vec2<f32>;
    var p_6: f32;
    var pos: f32;
    var speed: f32;
    var len: f32;
    var h: f32;
    var hs: f32;
    var k: f32;
    var ca: f32;
    var aspect: vec2<f32>;
    var r: f32;
    var r2_: f32;
    var jitter: f32;
    var col: vec3<f32> = vec3(0f);
    var wsum: vec3<f32> = vec3(0f);
    var alpha: f32 = 0f;
    var i: i32 = 0i;
    var t: f32;
    var w: vec3<f32>;
    var q_2: vec2<f32>;
    var b: f32;
    var c: vec4<f32>;

    uv_1 = uv;
    let _e26 = ad;
    let _e28 = ad;
    let _e32 = ad;
    d_2 = (vec2<f32>(-1f, 0f) * step(vec2((0.4142f * max(_e26.x, _e28.y))), _e32));
    let _e37 = d_2;
    let _e38 = d_2;
    if (dot(_e37, _e38) == 0f) {
        d_2 = vec2<f32>(-1f, 0f);
    }
    let _e46 = glt_progress;
    p_6 = _e46;
    let _e48 = p_6;
    let _e49 = p_6;
    let _e51 = p_6;
    let _e53 = p_6;
    let _e54 = p_6;
    pos = (((_e48 * _e49) * _e51) * ((_e53 * ((_e54 * 6f) - 15f)) + 10f));
    let _e65 = p_6;
    let _e67 = p_6;
    let _e70 = p_6;
    let _e74 = p_6;
    speed = (((((30f * _e65) * _e67) * (1f - _e70)) * (1f - _e74)) / 1.875f);
    let _e86 = speed;
    len = (0.0875f * _e86);
    let _e91 = p_6;
    h = (1f - abs(((2f * _e91) - 1f)));
    let _e98 = h;
    let _e99 = h;
    let _e103 = h;
    hs = ((_e98 * _e99) * (3f - (2f * _e103)));
    let _e114 = hs;
    k = (0.525f * _e114);
    let _e123 = hs;
    ca = (0.03f * _e123);
    let _e126 = glt_ratio;
    aspect = vec2<f32>(_e126, 1f);
    let _e130 = uv_1;
    let _e134 = aspect;
    let _e138 = aspect;
    r = (length(((_e130 - vec2(0.5f)) * _e134)) / length((0.5f * _e138)));
    let _e143 = r;
    let _e144 = r;
    r2_ = (_e143 * _e144);
    let _e147 = uv_1;
    let _e148 = aspect;
    let _e152 = glt_hash(((_e147 * _e148) * 731f));
    jitter = _e152;
    loop {
        let _e164 = i;
        if !((_e164 < glt_SAMPLES)) {
            break;
        }
        {
            let _e170 = i;
            t = ((f32(_e170) + 0.5f) / 24f);
            let _e178 = t;
            let _e181 = t;
            let _e188 = t;
            w = vec3<f32>(_e178, (1f - abs(((2f * _e181) - 1f))), (1f - _e188));
            let _e193 = uv_1;
            let _e198 = k;
            let _e200 = k;
            let _e201 = r2_;
            let _e206 = ca;
            let _e208 = t;
            let _e211 = r2_;
            q_2 = (vec2(0.5f) + (((_e193 - vec2(0.5f)) * ((1f - _e198) + (_e200 * _e201))) * (1f - ((_e206 * (1f - _e208)) * _e211))));
            let _e218 = i;
            let _e222 = jitter;
            b = (fract((((f32(_e218) * 7f) + _e222) / 24f)) - 0.5f);
            let _e231 = q_2;
            let _e232 = d_2;
            let _e233 = pos;
            let _e234 = len;
            let _e235 = b;
            let _e243 = d_2;
            let _e244 = glt_strip((_e231 - (_e232 * clamp((_e233 + (_e234 * _e235)), 0f, 1f))), _e243);
            c = _e244;
            let _e246 = col;
            let _e247 = w;
            let _e248 = c;
            let _e251 = c;
            col = (_e246 + ((_e247 * _e248.xyz) * _e251.w));
            let _e255 = wsum;
            let _e256 = w;
            let _e257 = c;
            wsum = (_e255 + (_e256 * _e257.w));
            let _e261 = alpha;
            let _e262 = c;
            alpha = (_e261 + _e262.w);
        }
        continuing {
            let _e167 = i;
            i = (_e167 + 1i);
        }
    }
    let _e265 = col;
    let _e266 = wsum;
    col = (_e265 / max(_e266, vec3(0.00001f)));
    let _e271 = col;
    let _e274 = k;
    let _e276 = r2_;
    col = (_e271 * (1f - ((0.45f * _e274) * _e276)));
    let _e280 = col;
    let _e281 = alpha;
    return vec4<f32>(_e280.x, _e280.y, _e280.z, (_e281 / 24f));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
