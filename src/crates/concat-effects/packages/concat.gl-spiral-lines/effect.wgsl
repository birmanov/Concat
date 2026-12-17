// SPDX-License-Identifier: MIT
// SpiralLines from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_strokes: f32 = 44f;

const glt_winding: f32 = 4f;

const glt_ink: vec4<f32> = vec4<f32>(0.09f, 0.1f, 0.17f, 1f);

const glt_paper: vec4<f32> = vec4<f32>(0.96f, 0.94f, 0.89f, 1f);

const glt_TAU: f32 = 6.2831855f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_weighted(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e10 = c_1;
    let _e12 = c_1;
    let _e14 = (_e10.xyz * _e12.w);
    let _e15 = c_1;
    return vec4<f32>(_e14.x, _e14.y, _e14.z, _e15.w);
}

fn glt_shade(c_2: vec4<f32>) -> f32 {
    var c_3: vec4<f32>;

    c_3 = c_2;
    let _e12 = c_3;
    let _e26 = c_3;
    return (clamp(((1.1f * (1f - dot(_e12.xyz, vec3<f32>(0.299f, 0.587f, 0.114f)))) - 0.04f), 0f, 1f) * _e26.w);
}

fn glt_strokeWidth(dir: vec2<f32>, rc: f32, n: f32, style: f32, aa: f32) -> f32 {
    var dir_1: vec2<f32>;
    var rc_1: f32;
    var n_1: f32;
    var style_1: f32;
    var aa_1: f32;
    var asp: vec2<f32>;
    var t: f32;
    var dark: f32 = 0f;
    var i: i32 = 0i;
    var a: f32;
    var local: vec2<f32>;
    var o: vec2<f32>;
    var cuv: vec2<f32>;
    var local_1: f32;
    var k: f32;

    dir_1 = dir;
    rc_1 = rc;
    n_1 = n;
    style_1 = style;
    aa_1 = aa;
    let _e18 = glt_ratio;
    asp = vec2<f32>(_e18, 1f);
    let _e22 = glt_progress;
    let _e24 = rc_1;
    let _e26 = asp;
    t = (_e22 - (0.1f * ((_e24 / (0.5f * length(_e26))) - 0.5f)));
    loop {
        let _e39 = i;
        if !((_e39 < 5i)) {
            break;
        }
        {
            let _e46 = i;
            a = (f32(_e46) - 2f);
            let _e51 = a;
            if (abs(_e51) > 1.5f) {
                let _e55 = dir_1;
                let _e56 = a;
                local = ((_e55 * _e56) * 0.1f);
            } else {
                let _e60 = dir_1;
                let _e63 = dir_1;
                let _e66 = a;
                local = ((vec2<f32>(-(_e60.y), _e63.x) * _e66) * 0.3f);
            }
            let _e71 = local;
            o = _e71;
            let _e73 = dir_1;
            let _e74 = rc_1;
            let _e78 = o;
            let _e79 = n_1;
            let _e83 = asp;
            cuv = clamp(((((_e73 * max(_e74, 0f)) + (_e78 / vec2(_e79))) / _e83) + vec2(0.5f)), vec2(0f), vec2(1f));
            let _e94 = dark;
            let _e96 = t;
            if (_e96 < 0.5f) {
                let _e99 = cuv;
                let _e100 = glt_getFromColor(_e99);
                let _e101 = glt_shade(_e100);
                local_1 = _e101;
            } else {
                let _e102 = cuv;
                let _e103 = glt_getToColor(_e102);
                let _e104 = glt_shade(_e103);
                local_1 = _e104;
            }
            let _e106 = local_1;
            dark = (_e94 + (0.2f * _e106));
        }
        continuing {
            let _e43 = i;
            i = (_e43 + 1i);
        }
    }
    let _e111 = t;
    k = smoothstep(0.02f, 0.21f, abs((_e111 - 0.5f)));
    let _e118 = aa_1;
    let _e123 = dark;
    let _e126 = k;
    let _e128 = style_1;
    return mix((1f + _e118), mix(0.13f, (0.1f + (0.8f * _e123)), _e126), _e128);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var q: vec2<f32>;
    var n_2: f32 = 44f;
    var r: f32;
    var local_2: f32;
    var th: f32;
    var f: f32;
    var d: f32;
    var style_2: f32;
    var aa_2: f32;
    var rc_2: f32;
    var w: f32;
    var local_3: f32;
    var w2_: f32;
    var line: f32;
    var local_4: vec4<f32>;
    var photo: vec4<f32>;
    var stroke: vec4<f32>;
    var o_1: vec4<f32>;
    var local_5: vec4<f32>;

    uv_1 = uv;
    let _e10 = uv_1;
    let _e14 = glt_ratio;
    q = ((_e10 - vec2(0.5f)) * vec2<f32>(_e14, 1f));
    let _e23 = q;
    r = max(length(_e23), 0.0001f);
    let _e28 = q;
    let _e31 = q;
    if ((abs(_e28.x) + abs(_e31.y)) < 0.00001f) {
        local_2 = 0f;
    } else {
        let _e38 = q;
        let _e40 = q;
        local_2 = atan2(_e38.y, _e40.x);
    }
    let _e44 = local_2;
    th = _e44;
    let _e46 = r;
    let _e47 = n_2;
    let _e49 = th;
    let _e54 = glt_progress;
    f = (fract((((_e46 * _e47) - (_e49 / glt_TAU)) + (glt_winding * smoothstep(0f, 1f, _e54)))) - 0.5f);
    let _e63 = f;
    d = (2f * abs(_e63));
    let _e68 = glt_progress;
    let _e70 = glt_progress;
    style_2 = min(1f, (min(_e68, (1f - _e70)) / 0.24f));
    let _e77 = style_2;
    let _e79 = style_2;
    style_2 = (_e77 * (2f - _e79));
    let _e82 = n_2;
    aa_2 = (_e82 / 420f);
    let _e86 = r;
    let _e87 = f;
    let _e88 = n_2;
    rc_2 = (_e86 - (_e87 / _e88));
    let _e92 = q;
    let _e93 = r;
    let _e96 = rc_2;
    let _e97 = n_2;
    let _e98 = style_2;
    let _e99 = aa_2;
    let _e100 = glt_strokeWidth((_e92 / vec2(_e93)), _e96, _e97, _e98, _e99);
    w = _e100;
    let _e102 = q;
    let _e103 = r;
    let _e106 = rc_2;
    let _e107 = f;
    if (_e107 < 0f) {
        local_3 = -1f;
    } else {
        local_3 = 1f;
    }
    let _e114 = local_3;
    let _e115 = n_2;
    let _e118 = n_2;
    let _e119 = style_2;
    let _e120 = aa_2;
    let _e121 = glt_strokeWidth((_e102 / vec2(_e103)), (_e106 + (_e114 / _e115)), _e118, _e119, _e120);
    w2_ = _e121;
    let _e124 = w;
    let _e125 = aa_2;
    let _e127 = w;
    let _e128 = aa_2;
    let _e130 = d;
    let _e132 = w2_;
    let _e133 = aa_2;
    let _e135 = w2_;
    let _e136 = aa_2;
    let _e139 = d;
    line = (1f - min(smoothstep((_e124 - _e125), (_e127 + _e128), _e130), smoothstep((_e132 - _e133), (_e135 + _e136), (2f - _e139))));
    let _e145 = glt_progress;
    if (_e145 < 0.5f) {
        let _e148 = uv_1;
        let _e149 = glt_getFromColor(_e148);
        local_4 = _e149;
    } else {
        let _e150 = uv_1;
        let _e151 = glt_getToColor(_e150);
        local_4 = _e151;
    }
    let _e153 = local_4;
    let _e154 = glt_weighted(_e153);
    photo = _e154;
    let _e156 = photo;
    let _e157 = glt_weighted(glt_ink);
    let _e160 = style_2;
    stroke = mix(_e156, _e157, vec4(smoothstep(0.1f, 0.9f, _e160)));
    let _e165 = glt_weighted(glt_paper);
    let _e166 = stroke;
    let _e167 = line;
    o_1 = mix(_e165, _e166, vec4(_e167));
    let _e171 = o_1;
    if (_e171.w > 0f) {
        let _e175 = o_1;
        let _e177 = o_1;
        let _e180 = (_e175.xyz / vec3(_e177.w));
        let _e181 = o_1;
        local_5 = vec4<f32>(_e180.x, _e180.y, _e180.z, _e181.w);
    } else {
        local_5 = vec4(0f);
    }
    let _e190 = local_5;
    return _e190;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
