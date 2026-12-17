// SPDX-License-Identifier: MIT
// WhipSpin from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_turns: f32 = 1f;

const glt_blur: f32 = 0.5f;

const glt_chroma: f32 = 0.6f;

const glt_zoom: f32 = 0.25f;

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

fn glt_rollAngle(t: f32) -> f32 {
    var t_1: f32;
    var halfTurn: f32 = 3.1415927f;
    var x: f32;
    var x_1: f32;

    t_1 = t;
    let _e15 = t_1;
    if (_e15 < 0.5f) {
        {
            let _e19 = t_1;
            x = (2f * _e19);
            let _e22 = halfTurn;
            let _e23 = x;
            let _e25 = x;
            let _e27 = x;
            return (((_e22 * _e23) * _e25) * _e27);
        }
    }
    let _e31 = t_1;
    x_1 = (2f - (2f * _e31));
    let _e35 = halfTurn;
    let _e37 = x_1;
    let _e39 = x_1;
    let _e41 = x_1;
    return (((-(_e35) * _e37) * _e39) * _e41);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_6: f32;
    var h: f32;
    var shutter: f32;
    var scale: f32;
    var q: vec2<f32>;
    var jitter: f32;
    var color: vec3<f32> = vec3(0f);
    var weight: vec3<f32> = vec3(0f);
    var alpha: f32 = 0f;
    var i: i32 = 0i;
    var s: f32;
    var t_2: f32;
    var a: f32;
    var c: f32;
    var sn: f32;
    var r: vec2<f32>;
    var suv: vec2<f32>;
    var local: vec4<f32>;
    var col: vec4<f32>;
    var w: vec3<f32>;

    uv_1 = uv;
    let _e11 = glt_progress;
    p_6 = _e11;
    let _e15 = p_6;
    h = (1f - abs(((2f * _e15) - 1f)));
    let _e25 = h;
    shutter = (0.05f * _e25);
    let _e29 = h;
    let _e31 = h;
    let _e33 = h;
    scale = (1f + (((glt_zoom * _e29) * _e31) * _e33));
    let _e37 = uv_1;
    let _e41 = glt_ratio;
    q = ((_e37 - vec2(0.5f)) * vec2<f32>(_e41, 1f));
    let _e46 = uv_1;
    let _e47 = glt_ratio;
    let _e53 = glt_hash(((_e46 * vec2<f32>(_e47, 1f)) * 731f));
    jitter = _e53;
    loop {
        let _e65 = i;
        if !((_e65 < glt_SAMPLES)) {
            break;
        }
        {
            let _e71 = i;
            let _e73 = jitter;
            s = (((f32(_e71) + _e73) / 24f) - 0.5f);
            let _e81 = p_6;
            let _e82 = s;
            let _e83 = shutter;
            t_2 = clamp((_e81 + (_e82 * _e83)), 0f, 1f);
            let _e90 = t_2;
            let _e91 = glt_rollAngle(_e90);
            a = _e91;
            let _e93 = a;
            c = cos(_e93);
            let _e96 = a;
            sn = sin(_e96);
            let _e99 = c;
            let _e100 = q;
            let _e103 = sn;
            let _e104 = q;
            let _e108 = sn;
            let _e110 = q;
            let _e113 = c;
            let _e114 = q;
            let _e119 = scale;
            r = (vec2<f32>(((_e99 * _e100.x) + (_e103 * _e104.y)), ((-(_e108) * _e110.x) + (_e113 * _e114.y))) / vec2(_e119));
            let _e123 = r;
            let _e124 = glt_ratio;
            let _e131 = glt_mirror(((_e123 / vec2<f32>(_e124, 1f)) + vec2(0.5f)));
            suv = _e131;
            let _e133 = t_2;
            if (_e133 < 0.5f) {
                let _e136 = suv;
                let _e137 = glt_getFromColor(_e136);
                local = _e137;
            } else {
                let _e138 = suv;
                let _e139 = glt_getToColor(_e138);
                local = _e139;
            }
            let _e141 = local;
            col = _e141;
            let _e147 = s;
            let _e155 = s;
            w = max(vec3<f32>((1f - (2.4f * _e147)), 1f, (1f + (2.4f * _e155))), vec3(0f));
            let _e163 = color;
            let _e164 = col;
            let _e166 = col;
            let _e169 = w;
            color = (_e163 + ((_e164.xyz * _e166.w) * _e169));
            let _e172 = weight;
            let _e173 = col;
            let _e175 = w;
            weight = (_e172 + (_e173.w * _e175));
            let _e178 = alpha;
            let _e179 = col;
            alpha = (_e178 + _e179.w);
        }
        continuing {
            let _e68 = i;
            i = (_e68 + 1i);
        }
    }
    let _e182 = color;
    let _e183 = weight;
    let _e187 = (_e182 / max(_e183, vec3(0.00001f)));
    let _e188 = alpha;
    return vec4<f32>(_e187.x, _e187.y, _e187.z, (_e188 / 24f));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
