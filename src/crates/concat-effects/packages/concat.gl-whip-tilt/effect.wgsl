// SPDX-License-Identifier: MIT
// WhipTilt from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_down: bool = false;

const glt_blur: f32 = 0.5f;

const glt_chroma: f32 = 0.5f;

const glt_perspective: f32 = 0.7f;

const glt_PI: f32 = 3.1415927f;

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
    let _e11 = p_5;
    p3_ = fract((vec3<f32>(_e11.xyx) * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e21 = p3_;
    let _e22 = p3_;
    let _e23 = p3_;
    p3_ = (_e21 + vec3(dot(_e22, (_e23.yzx + vec3(33.33f)))));
    let _e31 = p3_;
    let _e33 = p3_;
    let _e36 = p3_;
    return fract(((_e31.x + _e33.y) * _e36.z));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;
    var m: vec2<f32>;

    v_1 = v;
    let _e11 = v_1;
    let _e13 = vec2(2f);
    m = (_e11 - (floor((_e11 / _e13)) * _e13));
    let _e19 = m;
    let _e21 = m;
    let _e25 = m;
    return mix(_e19, (vec2(2f) - _e21), step(vec2(1f), _e25));
}

fn glt_tilt(t: f32) -> f32 {
    var t_1: f32;
    var h: f32;
    var e: f32;
    var local: f32;

    t_1 = t;
    let _e13 = t_1;
    h = (1f - abs(((2f * _e13) - 1f)));
    let _e21 = h;
    let _e23 = h;
    let _e25 = h;
    let _e27 = h;
    e = ((((0.5f * _e21) * _e23) * _e25) * _e27);
    let _e30 = t_1;
    if (_e30 < 0.5f) {
        let _e33 = e;
        local = _e33;
    } else {
        let _e35 = e;
        local = (1f - _e35);
    }
    let _e38 = local;
    return _e38;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_6: f32;
    var h_1: f32;
    var shutter: f32;
    var halfFov: f32;
    var dist: f32;
    var q: vec2<f32>;
    var jitter: f32;
    var color: vec3<f32> = vec3(0f);
    var weight: vec3<f32> = vec3(0f);
    var alpha: f32 = 0f;
    var i: i32 = 0i;
    var s: f32;
    var t_2: f32;
    var a: f32;
    var r: vec2<f32>;
    var c0_: f32;
    var s0_: f32;
    var d0_: vec2<f32>;
    var b: f32;
    var c1_: f32;
    var s1_: f32;
    var d1_: vec2<f32>;
    var incoming: bool;
    var local_1: vec2<f32>;
    var d: vec2<f32>;
    var hit: vec2<f32>;
    var suv: vec2<f32>;
    var local_2: vec4<f32>;
    var col: vec4<f32>;
    var w: vec3<f32>;

    uv_1 = uv;
    let _e11 = glt_progress;
    p_6 = _e11;
    let _e15 = p_6;
    h_1 = (1f - abs(((2f * _e15) - 1f)));
    let _e25 = h_1;
    let _e27 = h_1;
    shutter = ((0.125f * _e25) * _e27);
    halfFov = ((mix(15f, 45f, glt_perspective) * glt_PI) / 180f);
    let _e39 = halfFov;
    dist = (0.5f / tan(_e39));
    let _e43 = uv_1;
    let _e47 = glt_ratio;
    q = ((_e43 - vec2(0.5f)) * vec2<f32>(_e47, 1f));
    if glt_down {
        let _e53 = q;
        q.y = -(_e53.y);
    }
    let _e56 = uv_1;
    let _e57 = glt_ratio;
    let _e63 = glt_hash(((_e56 * vec2<f32>(_e57, 1f)) * 731f));
    jitter = _e63;
    loop {
        let _e75 = i;
        if !((_e75 < glt_SAMPLES)) {
            break;
        }
        {
            let _e81 = i;
            let _e83 = jitter;
            s = (((f32(_e81) + _e83) / 24f) - 0.5f);
            let _e91 = p_6;
            let _e92 = s;
            let _e93 = shutter;
            t_2 = clamp((_e91 + (_e92 * _e93)), 0f, 1f);
            let _e101 = halfFov;
            let _e103 = t_2;
            let _e104 = glt_tilt(_e103);
            a = ((2f * _e101) * _e104);
            let _e107 = q;
            let _e108 = halfFov;
            let _e111 = halfFov;
            let _e112 = a;
            r = ((_e107 * cos(_e108)) / vec2(cos((_e111 - _e112))));
            let _e118 = a;
            c0_ = cos(_e118);
            let _e121 = a;
            s0_ = sin(_e121);
            let _e124 = r;
            let _e126 = c0_;
            let _e128 = dist;
            let _e129 = s0_;
            let _e132 = dist;
            let _e133 = c0_;
            let _e135 = r;
            let _e137 = s0_;
            d0_ = vec2<f32>(((_e124.y * _e126) + (_e128 * _e129)), ((_e132 * _e133) - (_e135.y * _e137)));
            let _e142 = a;
            let _e144 = halfFov;
            b = (_e142 - (2f * _e144));
            let _e148 = b;
            c1_ = cos(_e148);
            let _e151 = b;
            s1_ = sin(_e151);
            let _e154 = r;
            let _e156 = c1_;
            let _e158 = dist;
            let _e159 = s1_;
            let _e162 = dist;
            let _e163 = c1_;
            let _e165 = r;
            let _e167 = s1_;
            d1_ = vec2<f32>(((_e154.y * _e156) + (_e158 * _e159)), ((_e162 * _e163) - (_e165.y * _e167)));
            let _e172 = d1_;
            let _e174 = d0_;
            incoming = (_e172.y > _e174.y);
            let _e178 = incoming;
            if _e178 {
                let _e179 = d1_;
                local_1 = _e179;
            } else {
                let _e180 = d0_;
                local_1 = _e180;
            }
            let _e182 = local_1;
            d = _e182;
            let _e184 = dist;
            let _e185 = d;
            let _e188 = r;
            let _e190 = d;
            hit = ((_e184 / _e185.y) * vec2<f32>(_e188.x, _e190.x));
            if glt_down {
                let _e196 = hit;
                hit.y = -(_e196.y);
            }
            let _e199 = hit;
            let _e200 = glt_ratio;
            let _e207 = glt_mirror(((_e199 / vec2<f32>(_e200, 1f)) + vec2(0.5f)));
            suv = _e207;
            let _e209 = incoming;
            if _e209 {
                let _e210 = suv;
                let _e211 = glt_getToColor(_e210);
                local_2 = _e211;
            } else {
                let _e212 = suv;
                let _e213 = glt_getFromColor(_e212);
                local_2 = _e213;
            }
            let _e215 = local_2;
            col = _e215;
            let _e221 = s;
            let _e229 = s;
            w = max(vec3<f32>((1f - (2f * _e221)), 1f, (1f + (2f * _e229))), vec3(0f));
            let _e237 = color;
            let _e238 = col;
            let _e240 = col;
            let _e243 = w;
            color = (_e237 + ((_e238.xyz * _e240.w) * _e243));
            let _e246 = weight;
            let _e247 = col;
            let _e249 = w;
            weight = (_e246 + (_e247.w * _e249));
            let _e252 = alpha;
            let _e253 = col;
            alpha = (_e252 + _e253.w);
        }
        continuing {
            let _e78 = i;
            i = (_e78 + 1i);
        }
    }
    let _e256 = color;
    let _e257 = weight;
    let _e261 = (_e256 / max(_e257, vec3(0.00001f)));
    let _e262 = alpha;
    return vec4<f32>(_e261.x, _e261.y, _e261.z, (_e262 / 24f));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
