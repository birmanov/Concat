// SPDX-License-Identifier: MIT
// Lichen from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_colonies: f32 = 3f;

const glt_lichenColor: vec4<f32> = vec4<f32>(0.74f, 0.8f, 0.62f, 1f);

const glt_accentColor: vec4<f32> = vec4<f32>(0.94f, 0.64f, 0.2f, 1f);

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
    let _e8 = p_5;
    p3_ = fract((vec3<f32>(_e8.xyx) * 0.1031f));
    let _e15 = p3_;
    let _e16 = p3_;
    let _e17 = p3_;
    p3_ = (_e15 + vec3(dot(_e16, (_e17.yzx + vec3(33.33f)))));
    let _e25 = p3_;
    let _e27 = p3_;
    let _e30 = p3_;
    return fract(((_e25.x + _e27.y) * _e30.z));
}

fn glt_noise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e8 = p_7;
    i = floor(_e8);
    let _e11 = p_7;
    let _e12 = i;
    f = (_e11 - _e12);
    let _e15 = f;
    let _e16 = f;
    let _e20 = f;
    f = ((_e15 * _e16) * (vec2(3f) - (2f * _e20)));
    let _e25 = i;
    let _e26 = glt_hash(_e25);
    let _e27 = i;
    let _e32 = glt_hash((_e27 + vec2<f32>(1f, 0f)));
    let _e33 = f;
    let _e36 = i;
    let _e41 = glt_hash((_e36 + vec2<f32>(0f, 1f)));
    let _e42 = i;
    let _e47 = glt_hash((_e42 + vec2<f32>(1f, 1f)));
    let _e48 = f;
    let _e51 = f;
    return mix(mix(_e26, _e32, _e33.x), mix(_e41, _e47, _e48.x), _e51.y);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var g: vec2<f32>;
    var c: vec2<f32>;
    var A: f32 = 9f;
    var R: f32 = 0f;
    var cid: f32 = 0f;
    var dirw: vec2<f32> = vec2<f32>(1f, 0f);
    var j: i32 = -1i;
    var i_1: i32;
    var id: vec2<f32>;
    var d: vec2<f32>;
    var r: f32;
    var dir: vec2<f32>;
    var lobes: f32;
    var rr: f32;
    var a: f32;
    var late: f32;
    var crust: f32;
    var AMAX: f32 = 0.61f;
    var W: f32 = 0.26f;
    var age: f32;
    var from_: vec4<f32>;
    var to: vec4<f32>;
    var lag: f32;
    var k: f32;
    var orange: f32;
    var base: vec4<f32>;
    var streak: f32;
    var crevice: f32;
    var tex: f32;
    var thallus: vec3<f32>;
    var margin: f32;
    var ac: vec2<f32>;
    var ai: vec2<f32>;
    var cd: f32;
    var cupR: f32;
    var cup: f32;
    var f_1: f32;
    var flake: f32;
    var under: vec3<f32>;
    var col: vec3<f32>;
    var lichen: f32;
    var shadow: f32;

    uv_1 = uv;
    let _e8 = uv_1;
    let _e9 = glt_ratio;
    g = ((_e8 * vec2<f32>(_e9, 1f)) * glt_colonies);
    let _e15 = g;
    c = floor(_e15);
    loop {
        let _e31 = j;
        if !((_e31 <= 1i)) {
            break;
        }
        i_1 = -1i;
        loop {
            let _e41 = i_1;
            if !((_e41 <= 1i)) {
                break;
            }
            {
                let _e48 = c;
                let _e49 = i_1;
                let _e51 = j;
                id = (_e48 + vec2<f32>(f32(_e49), f32(_e51)));
                let _e56 = g;
                let _e57 = id;
                let _e63 = id;
                let _e64 = glt_hash(_e63);
                let _e65 = id;
                let _e69 = glt_hash((_e65 + vec2(17.3f)));
                d = (((_e56 - _e57) - vec2(0.2f)) - (0.6f * vec2<f32>(_e64, _e69)));
                let _e74 = d;
                r = length(_e74);
                let _e77 = d;
                let _e78 = r;
                dir = (_e77 / vec2(max(_e78, 0.0001f)));
                let _e85 = dir;
                let _e88 = id;
                let _e92 = glt_noise(((_e85 * 2.5f) + (_e88 * 3.1f)));
                let _e95 = dir;
                let _e98 = id;
                let _e102 = glt_noise(((_e95 * 6f) + (_e98 * 5.7f)));
                lobes = ((0.65f * _e92) + (0.35f * _e102));
                let _e106 = r;
                let _e109 = lobes;
                rr = (_e106 / (0.7f + (0.6f * _e109)));
                let _e115 = id;
                let _e119 = glt_hash((_e115 + vec2(5.1f)));
                let _e121 = rr;
                a = ((0.3f * _e119) + _e121);
                let _e124 = a;
                let _e125 = A;
                if (_e124 < _e125) {
                    {
                        let _e127 = a;
                        A = _e127;
                        let _e128 = rr;
                        R = _e128;
                        let _e129 = id;
                        let _e136 = glt_hash(((_e129.yx * 1.37f) + vec2(9.7f)));
                        cid = _e136;
                        let _e137 = dir;
                        dirw = _e137;
                    }
                }
            }
            continuing {
                let _e45 = i_1;
                i_1 = (_e45 + 1i);
            }
        }
        continuing {
            let _e35 = j;
            j = (_e35 + 1i);
        }
    }
    let _e138 = A;
    let _e139 = A;
    A = (_e138 * _e139);
    let _e141 = A;
    late = max((_e141 - 0.45f), 0f);
    let _e147 = A;
    let _e150 = late;
    let _e153 = late;
    A = (min(_e147, 0.45f) + (_e150 / (1f + (8f * _e153))));
    let _e158 = g;
    let _e161 = glt_noise((_e158 * 22f));
    crust = _e161;
    let _e166 = A;
    let _e169 = crust;
    let _e174 = AMAX;
    A = min(((0.03f + _e166) + (0.03f * (_e169 - 0.5f))), _e174);
    let _e178 = AMAX;
    let _e180 = W;
    let _e185 = glt_progress;
    let _e188 = glt_progress;
    let _e194 = A;
    age = ((((_e178 + (0.25f * _e180)) + 0.01f) * (_e185 + (0.035f * sin((6.2831855f * _e188))))) - _e194);
    let _e197 = uv_1;
    let _e198 = glt_getFromColor(_e197);
    from_ = _e198;
    let _e200 = uv_1;
    let _e201 = glt_getToColor(_e200);
    to = _e201;
    let _e203 = W;
    let _e206 = A;
    let _e208 = AMAX;
    lag = (_e203 * (1f - ((0.75f * _e206) / _e208)));
    let _e213 = age;
    let _e214 = lag;
    k = (_e213 / _e214);
    let _e218 = cid;
    orange = step(0.68f, _e218);
    let _e221 = orange;
    base = mix(glt_lichenColor, glt_accentColor, vec4(_e221));
    let _e225 = dirw;
    let _e228 = R;
    let _e231 = cid;
    let _e236 = glt_noise(((_e225 * 16f) + vec2<f32>((_e228 * 2.5f), (_e231 * 40f))));
    streak = _e236;
    let _e241 = streak;
    crevice = (1f - smoothstep(0.03f, 0.12f, abs((_e241 - 0.5f))));
    let _e250 = streak;
    let _e254 = crust;
    let _e259 = crevice;
    tex = (((0.8f + (0.28f * _e250)) + (0.12f * _e254)) * (1f - (0.18f * _e259)));
    let _e264 = base;
    let _e268 = from_;
    let _e278 = tex;
    thallus = ((_e264.xyz * (0.62f + (0.45f * dot(_e268.xyz, vec3<f32>(0.3f, 0.55f, 0.15f))))) * _e278);
    let _e284 = age;
    margin = (1f - smoothstep(0.01f, 0.045f, _e284));
    let _e288 = thallus;
    let _e289 = base;
    let _e298 = crust;
    let _e303 = margin;
    thallus = mix(_e288, (min((_e289.xyz * 1.3f), vec3(1f)) * (0.85f + (0.2f * _e298))), vec3((0.6f * _e303)));
    let _e307 = g;
    ac = (_e307 * 9f);
    let _e311 = ac;
    ai = floor(_e311);
    let _e314 = ac;
    let _e315 = ai;
    let _e321 = ai;
    let _e325 = glt_hash((_e321 + vec2(3.3f)));
    let _e326 = ai;
    let _e330 = glt_hash((_e326 + vec2(8.1f)));
    cd = length((((_e314 - _e315) - vec2(0.25f)) - (0.5f * vec2<f32>(_e325, _e330))));
    let _e338 = ai;
    let _e342 = glt_hash((_e338 + vec2(1.7f)));
    cupR = (0.1f + (0.1f * _e342));
    let _e347 = cupR;
    let _e350 = cupR;
    let _e351 = cd;
    let _e354 = ai;
    let _e355 = glt_hash(_e354);
    let _e361 = age;
    cup = (((1f - smoothstep((_e347 - 0.04f), _e350, _e351)) * step(_e355, 0.3f)) * smoothstep(0.03f, 0.06f, _e361));
    let _e365 = thallus;
    let _e390 = orange;
    let _e395 = cupR;
    let _e398 = cupR;
    let _e401 = cd;
    let _e405 = cup;
    thallus = mix(_e365, (mix(vec3<f32>(0.94f, 0.64f, 0.2f), vec3<f32>(0.8836f, 0.4096f, 0.040000003f), vec3(_e390)) * mix(0.65f, 1.1f, smoothstep((_e395 - 0.08f), (_e398 - 0.03f), _e401))), vec3(_e405));
    let _e409 = k;
    let _e413 = g;
    let _e419 = glt_noise(((_e413 * 10f) + vec2(7f)));
    f_1 = (((1.4f * _e409) - 0.25f) - _e419);
    let _e426 = f_1;
    flake = (1f - smoothstep(-0.08f, 0.08f, _e426));
    let _e430 = to;
    let _e437 = f_1;
    let _e444 = k;
    under = (_e430.xyz * (1f - ((0.22f * (1f - smoothstep(0.08f, 0.3f, _e437))) * (1f - smoothstep(0.7f, 1f, _e444)))));
    let _e451 = under;
    let _e452 = thallus;
    let _e453 = flake;
    col = mix(_e451, _e452, vec3(_e453));
    let _e459 = age;
    lichen = smoothstep(0f, 0.012f, _e459);
    let _e465 = age;
    let _e468 = lichen;
    shadow = (smoothstep(-0.012f, 0f, _e465) * (1f - _e468));
    let _e472 = from_;
    let _e476 = shadow;
    let _e479 = (_e472.xyz * (1f - (0.3f * _e476)));
    let _e480 = from_;
    let _e486 = col;
    let _e487 = to;
    let _e489 = base;
    let _e491 = from_;
    let _e493 = to;
    let _e497 = flake;
    let _e503 = lichen;
    return mix(vec4<f32>(_e479.x, _e479.y, _e479.z, _e480.w), vec4<f32>(_e486.x, _e486.y, _e486.z, mix(_e487.w, (_e489.w * max(_e491.w, _e493.w)), _e497)), vec4(_e503));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
