// SPDX-License-Identifier: MIT
// SandDrift from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_light: vec4<f32> = vec4<f32>(1f, 0.78f, 0.42f, 1f);

const glt_sand: vec4<f32> = vec4<f32>(0.2f, 0.11f, 0.05f, 1f);

const glt_drift: f32 = 0.5f;

const glt_swirl: f32 = 1f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_sdHash(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e9 = p_5;
    p3_ = fract((vec3<f32>(_e9.xyx) * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e19 = p3_;
    let _e20 = p3_;
    let _e21 = p3_;
    p3_ = fract((_e19 + vec3(dot(_e20, (_e21.yzx + vec3(33.33f))))));
    let _e30 = p3_;
    let _e32 = p3_;
    let _e35 = p3_;
    return fract(((_e30.x + _e32.y) * _e35.z));
}

fn glt_sdNoise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e9 = p_7;
    i = floor(_e9);
    let _e12 = p_7;
    f = fract(_e12);
    let _e15 = f;
    let _e16 = f;
    let _e20 = f;
    f = ((_e15 * _e16) * (vec2(3f) - (2f * _e20)));
    let _e25 = i;
    let _e26 = glt_sdHash(_e25);
    let _e27 = i;
    let _e32 = glt_sdHash((_e27 + vec2<f32>(1f, 0f)));
    let _e33 = f;
    let _e36 = i;
    let _e41 = glt_sdHash((_e36 + vec2<f32>(0f, 1f)));
    let _e42 = i;
    let _e47 = glt_sdHash((_e42 + vec2<f32>(1f, 1f)));
    let _e48 = f;
    let _e51 = f;
    return mix(mix(_e26, _e32, _e33.x), mix(_e41, _e47, _e48.x), _e51.y);
}

fn glt_sdEddies(q: vec2<f32>, k: f32, r: mat2x2<f32>, phase: vec2<f32>) -> vec2<f32> {
    var q_1: vec2<f32>;
    var k_1: f32;
    var r_1: mat2x2<f32>;
    var phase_1: vec2<f32>;
    var x: vec2<f32>;

    q_1 = q;
    k_1 = k;
    r_1 = r;
    phase_1 = phase;
    let _e15 = k_1;
    let _e16 = r_1;
    let _e17 = q_1;
    let _e20 = phase_1;
    x = ((_e15 * (_e16 * _e17)) + _e20);
    let _e23 = x;
    let _e26 = x;
    let _e30 = x;
    let _e34 = x;
    let _e39 = r_1;
    return (vec2<f32>((sin(_e23.x) * cos(_e26.y)), (-(cos(_e30.x)) * sin(_e34.y))) * _e39);
}

fn glt_sdWind(q_2: vec2<f32>, time: f32) -> vec2<f32> {
    var q_3: vec2<f32>;
    var time_1: f32;

    q_3 = q_2;
    time_1 = time;
    let _e11 = q_3;
    let _e15 = time_1;
    q_3 = (_e11 - (vec2<f32>(0.55f, 0.23f) * _e15));
    let _e22 = q_3;
    let _e35 = glt_sdEddies(_e22, 4.3f, mat2x2<f32>(vec2<f32>(0.8776f, 0.4794f), vec2<f32>(-0.4794f, 0.8776f)), vec2<f32>(0.7f, 2.1f));
    let _e38 = q_3;
    let _e51 = glt_sdEddies(_e38, 9.1f, mat2x2<f32>(vec2<f32>(0.6967f, -0.7174f), vec2<f32>(0.7174f, 0.6967f)), vec2<f32>(4f, 1.3f));
    return (vec2<f32>(0.92f, 0.38f) + (glt_swirl * ((1.1f * _e35) + (0.45f * _e51))));
}

fn glt_sdFold(q_4: vec2<f32>) -> vec2<f32> {
    var q_5: vec2<f32>;

    q_5 = q_4;
    let _e11 = q_5;
    let _e13 = glt_ratio;
    let _e15 = q_5;
    let _e17 = vec2<f32>((_e11.x / _e13), _e15.y);
    let _e19 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e17 - (floor((_e17 / _e19)) * _e19)))));
}

fn glt_sdLuma(c: vec3<f32>) -> f32 {
    var c_1: vec3<f32>;

    c_1 = c;
    let _e9 = c_1;
    return dot(_e9, vec3<f32>(0.299f, 0.587f, 0.114f));
}

fn glt_sdDark(c_2: vec4<f32>) -> f32 {
    var c_3: vec4<f32>;

    c_3 = c_2;
    let _e13 = c_3;
    let _e15 = glt_sdLuma(_e13.xyz);
    let _e19 = c_3;
    return ((0.03f + (0.97f * smoothstep(0.95f, 0.1f, _e15))) * _e19.w);
}

fn glt_sdSand(q_6: vec2<f32>, t: f32, swap: f32, incoming: bool) -> f32 {
    var q_7: vec2<f32>;
    var t_1: f32;
    var swap_1: f32;
    var incoming_1: bool;
    var sum: f32 = 0f;
    var p_8: vec2<f32>;
    var turn: mat2x2<f32> = mat2x2<f32>(vec2<f32>(-0.1288f, -0.9917f), vec2<f32>(0.9917f, -0.1288f));
    var i_1: i32 = 0i;
    var fi: f32;
    var cells: f32;
    var g: vec2<f32>;
    var local: f32;
    var c_4: vec2<f32>;
    var centre: vec2<f32>;
    var r_2: f32;
    var grain: f32;
    var local_1: vec4<f32>;
    var col: vec4<f32>;
    var local_2: f32;
    var lift: f32;
    var local_3: f32;

    q_7 = q_6;
    t_1 = t;
    swap_1 = swap;
    incoming_1 = incoming;
    let _e17 = q_7;
    p_8 = _e17;
    loop {
        let _e32 = i_1;
        if !((_e32 < 8i)) {
            break;
        }
        {
            let _e39 = p_8;
            let _e40 = p_8;
            let _e41 = t_1;
            let _e44 = i_1;
            let _e49 = glt_sdWind(_e40, (_e41 * (1f - (0.125f * f32(_e44)))));
            let _e50 = t_1;
            p_8 = (_e39 - (_e49 * (_e50 * 0.19f)));
            let _e55 = turn;
            turn = (_e55 * mat2x2<f32>(vec2<f32>(-0.1288f, 0.9917f), vec2<f32>(-0.9917f, -0.1288f)));
            let _e67 = i_1;
            if (_e67 >= 2i) {
                {
                    let _e70 = i_1;
                    fi = f32(_e70);
                    let _e75 = fi;
                    cells = (60f + (16f * _e75));
                    let _e79 = turn;
                    let _e80 = p_8;
                    let _e82 = cells;
                    g = ((_e79 * _e80) * _e82);
                    let _e85 = g;
                    let _e87 = fi;
                    let _e92 = incoming_1;
                    if _e92 {
                        local = 400f;
                    } else {
                        local = 0f;
                    }
                    let _e96 = local;
                    c_4 = ((floor(_e85) + vec2((_e87 * 37f))) + vec2(_e96));
                    let _e100 = g;
                    let _e106 = c_4;
                    let _e107 = glt_sdHash(_e106);
                    let _e108 = c_4;
                    let _e112 = glt_sdHash((_e108 + vec2(17.3f)));
                    centre = ((floor(_e100) + vec2(0.15f)) + (0.7f * vec2<f32>(_e107, _e112)));
                    let _e119 = c_4;
                    let _e123 = glt_sdHash((_e119 + vec2(5.9f)));
                    r_2 = (0.2f + (0.2f * _e123));
                    let _e128 = r_2;
                    let _e131 = r_2;
                    let _e134 = g;
                    let _e135 = centre;
                    grain = (1f - smoothstep((_e128 - 0.12f), (_e131 + 0.04f), length((_e134 - _e135))));
                    let _e141 = incoming_1;
                    if _e141 {
                        let _e142 = p_8;
                        let _e143 = glt_sdFold(_e142);
                        let _e144 = glt_getToColor(_e143);
                        local_1 = _e144;
                    } else {
                        let _e145 = p_8;
                        let _e146 = glt_sdFold(_e145);
                        let _e147 = glt_getFromColor(_e146);
                        local_1 = _e147;
                    }
                    let _e149 = local_1;
                    col = _e149;
                    let _e154 = swap_1;
                    let _e158 = p_8;
                    let _e161 = fi;
                    let _e166 = incoming_1;
                    if _e166 {
                        local_2 = 9f;
                    } else {
                        local_2 = 0f;
                    }
                    let _e170 = local_2;
                    let _e173 = glt_sdNoise((((_e158 * 7f) + vec2((_e161 * 5.3f))) + vec2(_e170)));
                    lift = smoothstep(-0.1f, 0.1f, ((_e154 - 0.15f) - (0.7f * _e173)));
                    let _e178 = sum;
                    let _e179 = col;
                    let _e180 = glt_sdDark(_e179);
                    let _e183 = grain;
                    let _e187 = incoming_1;
                    if _e187 {
                        let _e188 = lift;
                        local_3 = _e188;
                    } else {
                        let _e190 = lift;
                        local_3 = (1f - _e190);
                    }
                    let _e193 = local_3;
                    sum = (_e178 + ((_e180 * (0.6f + (1.6f * _e183))) * _e193));
                }
            }
        }
        continuing {
            let _e36 = i_1;
            i_1 = (_e36 + 1i);
        }
    }
    let _e196 = sum;
    return (_e196 / 6f);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var q_8: vec2<f32>;
    var u: f32;
    var gust: f32;
    var swap_2: f32;
    var th: f32;
    var f_1: f32;
    var m1_: f32;
    var m2_: f32;
    var glow: vec3<f32>;
    var sandImg: vec3<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var sandA: f32;
    var c_5: vec4<f32>;
    var local_4: vec4<f32>;

    uv_1 = uv;
    let _e9 = uv_1;
    let _e11 = glt_ratio;
    let _e13 = uv_1;
    q_8 = vec2<f32>((_e9.x * _e11), _e13.y);
    let _e19 = glt_progress;
    u = smoothstep(0.06f, 0.82f, _e19);
    let _e24 = q_8;
    let _e30 = u;
    let _e37 = glt_sdNoise((((_e24 * 1.6f) - (vec2<f32>(1.4f, 0.6f) * _e30)) + vec2<f32>(3.1f, 7.7f)));
    gust = (0.6f + (0.8f * _e37));
    let _e43 = u;
    let _e45 = q_8;
    let _e51 = glt_sdNoise(((_e45 * 2.3f) + vec2(11f)));
    swap_2 = smoothstep(0.2f, 0.8f, (_e43 + (0.25f * (_e51 - 0.5f))));
    let _e58 = q_8;
    let _e59 = gust;
    let _e61 = u;
    let _e63 = u;
    let _e65 = swap_2;
    let _e67 = glt_sdSand(_e58, (((glt_drift * _e59) * _e61) * _e63), _e65, false);
    let _e68 = q_8;
    let _e71 = gust;
    let _e74 = u;
    let _e78 = u;
    let _e81 = swap_2;
    let _e83 = glt_sdSand(_e68, (((-0.5f * _e71) * (1f - _e74)) * (1f - _e78)), _e81, true);
    th = (_e67 + _e83);
    let _e89 = th;
    f_1 = (1f - exp((-2.2f * _e89)));
    let _e96 = glt_progress;
    let _e99 = f_1;
    m1_ = smoothstep(0f, 0.1f, (_e96 - (0.05f * (1f - _e99))));
    let _e107 = glt_progress;
    let _e111 = f_1;
    m2_ = smoothstep(0f, 1f, (((_e107 - 0.8f) - (0.08f * _e111)) / 0.11f));
    let _e130 = glt_sdLuma(vec3<f32>(1f, 0.78f, 0.42f));
    let _e133 = m2_;
    let _e139 = uv_1;
    let _e143 = uv_1;
    glow = (mix(vec3<f32>(1f, 0.78f, 0.42f), vec3(_e130), vec3((0.7f * _e133))) * (1f - (0.4f * dot((_e139 - vec2(0.5f)), (_e143 - vec2(0.5f))))));
    let _e152 = glow;
    let _e159 = f_1;
    let _e164 = f_1;
    let _e167 = f_1;
    sandImg = (mix(_e152, vec3<f32>(0.2f, 0.11f, 0.05f), vec3(_e159)) * (vec3(1f) + (((0.5f * _e164) * (1f - _e167)) * vec3<f32>(0.25f, -0.05f, -0.35f))));
    let _e181 = uv_1;
    let _e182 = glt_getFromColor(_e181);
    a = _e182;
    let _e184 = uv_1;
    let _e185 = glt_getToColor(_e184);
    b = _e185;
    let _e187 = a;
    let _e189 = b;
    let _e191 = swap_2;
    sandA = mix(_e187.w, _e189.w, _e191);
    let _e194 = a;
    let _e196 = a;
    let _e198 = (_e194.xyz * _e196.w);
    let _e199 = a;
    let _e205 = sandImg;
    let _e206 = sandA;
    let _e207 = (_e205 * _e206);
    let _e208 = sandA;
    let _e213 = m1_;
    let _e216 = b;
    let _e218 = b;
    let _e220 = (_e216.xyz * _e218.w);
    let _e221 = b;
    let _e227 = m2_;
    c_5 = mix(mix(vec4<f32>(_e198.x, _e198.y, _e198.z, _e199.w), vec4<f32>(_e207.x, _e207.y, _e207.z, _e208), vec4(_e213)), vec4<f32>(_e220.x, _e220.y, _e220.z, _e221.w), vec4(_e227));
    let _e231 = c_5;
    if (_e231.w > 0f) {
        let _e235 = c_5;
        let _e237 = c_5;
        let _e240 = (_e235.xyz / vec3(_e237.w));
        let _e241 = c_5;
        local_4 = vec4<f32>(_e240.x, _e240.y, _e240.z, _e241.w);
    } else {
        local_4 = vec4(0f);
    }
    let _e250 = local_4;
    return _e250;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
