// SPDX-License-Identifier: MIT
// GreaseSpots from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_drops: f32 = 6f;

const glt_oil: vec4<f32> = vec4<f32>(0.95f, 0.72f, 0.35f, 1f);

const glt_seed: f32 = 2f;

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
    var q: vec3<f32>;

    p_5 = p_4;
    let _e8 = p_5;
    q = fract((_e8.xyx * 0.1031f));
    let _e14 = q;
    let _e15 = q;
    let _e16 = q;
    q = (_e14 + vec3(dot(_e15, (_e16.yzx + vec3(33.33f)))));
    let _e24 = q;
    let _e26 = q;
    let _e29 = q;
    return fract(((_e24.x + _e26.y) * _e29.z));
}

fn glt_noise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e8 = p_7;
    i = floor(_e8);
    let _e11 = p_7;
    f = fract(_e11);
    let _e14 = f;
    let _e15 = f;
    let _e19 = f;
    f = ((_e14 * _e15) * (vec2(3f) - (2f * _e19)));
    let _e24 = i;
    let _e25 = glt_hash(_e24);
    let _e26 = i;
    let _e31 = glt_hash((_e26 + vec2<f32>(1f, 0f)));
    let _e32 = f;
    let _e35 = i;
    let _e40 = glt_hash((_e35 + vec2<f32>(0f, 1f)));
    let _e41 = i;
    let _e45 = glt_hash((_e41 + vec2(1f)));
    let _e46 = f;
    let _e49 = f;
    return mix(mix(_e25, _e31, _e32.x), mix(_e40, _e45, _e46.x), _e49.y);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var R: vec2<f32>;
    var P: vec2<f32>;
    var fiber: f32;
    var lobes: f32;
    var size: f32;
    var soak: f32 = -1f;
    var depth: f32 = 0f;
    var damp: f32 = 0f;
    var i_1: i32 = 0i;
    var fi: f32;
    var c: vec2<f32>;
    var t0_: f32;
    var r: f32;
    var e: f32;
    var late: f32;
    var edge: f32;
    var wet: f32;
    var clear: f32;
    var rim: f32;
    var deep: f32;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var p_8: f32;
    var k: f32;
    var tone: vec3<f32> = vec3<f32>(1f, 0.75789475f, 0.36842105f);
    var paper: vec3<f32>;
    var lit: vec3<f32>;
    var ghost: f32;
    var soaked: vec3<f32>;

    uv_1 = uv;
    let _e8 = glt_ratio;
    R = vec2<f32>(_e8, 1f);
    let _e12 = uv_1;
    let _e13 = R;
    P = (_e12 * _e13);
    let _e17 = P;
    let _e20 = glt_noise((_e17 * 28f));
    let _e21 = P;
    let _e24 = glt_noise((_e21 * 61f));
    let _e38 = P;
    let _e44 = glt_noise(((mat2x2<f32>(vec2<f32>(0.8f, 0.6f), vec2<f32>(-0.6f, 0.8f)) * _e38) * vec2<f32>(30f, 140f)));
    fiber = ((0.6f * ((_e20 + _e24) - 1f)) + (0.5f * (_e44 - 0.5f)));
    let _e50 = P;
    let _e53 = glt_noise((_e50 * 5f));
    let _e55 = P;
    let _e58 = glt_noise((_e55 * 13f));
    lobes = ((_e53 + (0.5f * _e58)) - 0.75f);
    let _e65 = glt_ratio;
    size = (0.75f * sqrt(min(_e65, 1f)));
    loop {
        let _e80 = i_1;
        if !((_e80 < 8i)) {
            break;
        }
        {
            let _e87 = i_1;
            if (f32(_e87) >= glt_drops) {
                break;
            }
            let _e90 = i_1;
            fi = (f32(_e90) + 14.26f);
            let _e99 = fi;
            let _e102 = glt_hash(vec2<f32>(_e99, 1.3f));
            let _e108 = fi;
            let _e110 = glt_hash(vec2<f32>(2.7f, _e108));
            let _e114 = R;
            c = (vec2<f32>((0.1f + (0.8f * _e102)), (0.1f + (0.8f * _e110))) * _e114);
            let _e118 = i_1;
            let _e123 = fi;
            let _e126 = glt_hash(vec2<f32>(_e123, 5.1f));
            t0_ = (((0.55f * f32(_e118)) / glt_drops) + (0.04f * _e126));
            let _e130 = size;
            let _e131 = glt_progress;
            let _e132 = t0_;
            r = (_e130 * sqrt(max((_e131 - _e132), 0f)));
            let _e139 = r;
            let _e140 = P;
            let _e141 = c;
            let _e146 = r;
            let _e148 = lobes;
            e = ((_e139 - length((_e140 - _e141))) + ((0.25f * _e146) * _e148));
            let _e152 = soak;
            let _e153 = e;
            soak = max(_e152, _e153);
            let _e155 = depth;
            let _e156 = e;
            let _e158 = r;
            depth = max(_e155, (_e156 / ((0.5f * _e158) + 0.02f)));
            let _e164 = damp;
            let _e167 = r;
            let _e172 = e;
            let _e174 = fiber;
            damp = max(_e164, (smoothstep(0f, 0.08f, _e167) * smoothstep(-0.03f, 0f, (_e172 + (0.03f * _e174)))));
        }
        continuing {
            let _e84 = i_1;
            i_1 = (_e84 + 1i);
        }
    }
    let _e182 = glt_progress;
    late = smoothstep(0.6f, 1f, _e182);
    let _e185 = soak;
    let _e186 = late;
    soak = (_e185 + (_e186 * 2f));
    let _e190 = depth;
    let _e191 = late;
    depth = (_e190 + (_e191 * 4f));
    let _e195 = soak;
    let _e197 = damp;
    let _e199 = fiber;
    edge = (_e195 + ((0.004f * _e197) * _e199));
    let _e205 = edge;
    wet = smoothstep(0f, 0.004f, _e205);
    let _e208 = wet;
    let _e210 = damp;
    clear = max(_e208, (0.45f * _e210));
    let _e214 = wet;
    let _e218 = edge;
    rim = (_e214 * (1f - smoothstep(0f, 0.012f, _e218)));
    let _e223 = depth;
    deep = clamp(_e223, 0f, 1f);
    let _e228 = uv_1;
    let _e229 = glt_getFromColor(_e228);
    a = _e229;
    let _e231 = uv_1;
    let _e232 = glt_getToColor(_e231);
    b = _e232;
    let _e234 = glt_progress;
    p_8 = _e234;
    let _e244 = p_8;
    k = (1f * (1f - smoothstep(0.45f, 0.95f, _e244)));
    let _e282 = a;
    let _e286 = k;
    let _e290 = p_8;
    let _e293 = fiber;
    paper = (_e282.xyz * (1f + (((0.035f * _e286) * smoothstep(0f, 0.15f, _e290)) * _e293)));
    let _e298 = b;
    let _e300 = b;
    let _e307 = tone;
    let _e310 = k;
    let _e316 = k;
    let _e318 = fiber;
    lit = (mix(_e298.xyz, (((_e300.xyz * 1.1f) + vec3(0.12f)) * _e307), vec3((0.45f * _e310))) * (1f + ((0.07f * _e316) * _e318)));
    let _e325 = deep;
    let _e329 = p_8;
    ghost = ((0.4f * (1f - _e325)) * (1f - _e329));
    let _e333 = lit;
    let _e335 = lit;
    let _e338 = a;
    let _e341 = ghost;
    soaked = (_e333 + (((vec3(1f) - _e335) * _e338.xyz) * _e341));
    let _e345 = soaked;
    let _e348 = tone;
    let _e352 = rim;
    let _e354 = k;
    soaked = (_e345 * mix(vec3(1f), (_e348 * 0.6f), vec3(((0.5f * _e352) * _e354))));
    let _e359 = paper;
    let _e360 = soaked;
    let _e361 = clear;
    let _e363 = mix(_e359, _e360, vec3(_e361));
    let _e364 = a;
    let _e366 = b;
    let _e368 = clear;
    return vec4<f32>(_e363.x, _e363.y, _e363.z, mix(_e364.w, _e366.w, _e368));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
