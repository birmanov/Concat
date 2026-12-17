// SPDX-License-Identifier: MIT
// SpectralTrails from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_lag: f32 = 0.38f;

const glt_turn: f32 = 0.5f;

const glt_zoom: f32 = 1.5f;

const glt_vividness: f32 = 0.7f;

const glt_TAU: f32 = 6.2831855f;

const glt_TAPS: i32 = 32i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_fold(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e13 = p_5;
    let _e15 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e13 - (floor((_e13 / _e15)) * _e15)))));
}

fn glt_hash(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var q: vec3<f32>;

    p_7 = p_6;
    let _e11 = p_7;
    q = fract((_e11.xyx * 0.1031f));
    let _e17 = q;
    let _e18 = q;
    let _e19 = q;
    q = (_e17 + vec3(dot(_e18, (_e19.yzx + vec3(33.33f)))));
    let _e27 = q;
    let _e29 = q;
    let _e32 = q;
    return fract(((_e27.x + _e29.y) * _e32.z));
}

fn glt_grain(p_8: vec2<f32>) -> f32 {
    var p_9: vec2<f32>;
    var c: vec2<f32>;
    var f: vec2<f32>;

    p_9 = p_8;
    let _e11 = p_9;
    c = floor(_e11);
    let _e14 = p_9;
    let _e15 = c;
    f = (_e14 - _e15);
    let _e18 = c;
    let _e19 = glt_hash(_e18);
    let _e20 = c;
    let _e25 = glt_hash((_e20 + vec2<f32>(1f, 0f)));
    let _e26 = f;
    let _e29 = c;
    let _e34 = glt_hash((_e29 + vec2<f32>(0f, 1f)));
    let _e35 = c;
    let _e39 = glt_hash((_e35 + vec2(1f)));
    let _e40 = f;
    let _e43 = f;
    return mix(mix(_e19, _e25, _e26.x), mix(_e34, _e39, _e40.x), _e43.y);
}

fn glt_spectrum(x: f32) -> vec3<f32> {
    var x_1: f32;

    x_1 = x;
    let _e14 = x_1;
    return max(vec3(0f), (vec3(1f) - (abs((vec3(_e14) - vec3<f32>(0.12f, 0.5f, 0.88f))) / vec3<f32>(0.4f, 0.36f, 0.4f))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var asp: vec2<f32>;
    var p_10: vec2<f32>;
    var jitter: f32;
    var lz: f32 = 1.169925f;
    var sum: vec3<f32> = vec3(0f);
    var norm: vec3<f32> = vec3(0f);
    var alpha: f32 = 0f;
    var i: i32 = 0i;
    var x_2: f32;
    var t: f32;
    var e: f32;
    var late: f32;
    var a: f32;
    var c_1: f32;
    var s: f32;
    var q_1: vec2<f32>;
    var local: vec4<f32>;
    var tap: vec4<f32>;
    var w: vec3<f32>;
    var col: vec3<f32>;
    var l: f32;
    var act: f32;

    uv_1 = uv;
    let _e11 = glt_ratio;
    asp = vec2<f32>(_e11, 1f);
    let _e15 = uv_1;
    let _e19 = asp;
    p_10 = ((_e15 - vec2(0.5f)) * _e19);
    let _e22 = uv_1;
    let _e23 = asp;
    let _e27 = glt_grain(((_e22 * _e23) * 360f));
    jitter = _e27;
    loop {
        let _e46 = i;
        if !((_e46 < glt_TAPS)) {
            break;
        }
        {
            let _e52 = i;
            let _e54 = jitter;
            x_2 = ((f32(_e52) + _e54) / 32f);
            let _e60 = glt_progress;
            let _e61 = glt_progress;
            let _e62 = x_2;
            t = clamp((_e60 + (glt_lag * (_e61 - _e62))), 0f, 1f);
            let _e70 = t;
            let _e71 = t;
            let _e75 = t;
            e = ((_e70 * _e71) * (3f - (2f * _e75)));
            let _e81 = e;
            late = step(0.5f, _e81);
            let _e87 = e;
            let _e88 = late;
            a = (3.1415927f * (_e87 - _e88));
            let _e92 = a;
            c_1 = cos(_e92);
            let _e95 = a;
            s = sin(_e95);
            let _e98 = c_1;
            let _e99 = p_10;
            let _e102 = s;
            let _e103 = p_10;
            let _e107 = s;
            let _e108 = p_10;
            let _e111 = c_1;
            let _e112 = p_10;
            let _e117 = lz;
            let _e119 = e;
            let _e120 = late;
            q_1 = (vec2<f32>(((_e98 * _e99.x) - (_e102 * _e103.y)), ((_e107 * _e108.x) + (_e111 * _e112.y))) * exp2((-(_e117) * (_e119 - _e120))));
            let _e126 = q_1;
            let _e127 = asp;
            let _e132 = glt_fold(((_e126 / _e127) + vec2(0.5f)));
            q_1 = _e132;
            let _e133 = late;
            if (_e133 > 0.5f) {
                let _e136 = q_1;
                let _e137 = glt_getToColor(_e136);
                local = _e137;
            } else {
                let _e138 = q_1;
                let _e139 = glt_getFromColor(_e138);
                local = _e139;
            }
            let _e141 = local;
            tap = _e141;
            let _e143 = x_2;
            let _e144 = glt_spectrum(_e143);
            let _e145 = tap;
            w = (_e144 * _e145.w);
            let _e149 = sum;
            let _e150 = tap;
            let _e152 = w;
            sum = (_e149 + (_e150.xyz * _e152));
            let _e155 = norm;
            let _e156 = w;
            norm = (_e155 + _e156);
            let _e158 = alpha;
            let _e159 = tap;
            alpha = (_e158 + _e159.w);
        }
        continuing {
            let _e49 = i;
            i = (_e49 + 1i);
        }
    }
    let _e162 = sum;
    let _e163 = norm;
    col = (_e162 / max(_e163, vec3(0.00001f)));
    let _e169 = col;
    l = dot(_e169, vec3<f32>(0.299f, 0.587f, 0.114f));
    let _e178 = glt_progress;
    let _e183 = glt_progress;
    act = (smoothstep(0.05f, 0.4f, _e178) * (1f - smoothstep(0.6f, 0.95f, _e183)));
    let _e188 = l;
    let _e190 = col;
    let _e192 = act;
    let _e201 = clamp(mix(vec3(_e188), _e190, vec3((1f + (glt_vividness * _e192)))), vec3(0f), vec3(1f));
    let _e202 = alpha;
    return vec4<f32>(_e201.x, _e201.y, _e201.z, (_e202 / 32f));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
