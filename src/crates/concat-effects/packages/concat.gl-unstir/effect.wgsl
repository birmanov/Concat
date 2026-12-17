// SPDX-License-Identifier: MIT
// Unstir from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_stir: f32 = 7f;

const glt_size: f32 = 0.28f;

const glt_TAPS: i32 = 12i;

const glt_WHIRLS: i32 = 6i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_mirrorUv(u: vec2<f32>) -> vec2<f32> {
    var u_1: vec2<f32>;

    u_1 = u;
    let _e11 = u_1;
    let _e13 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e11 - (floor((_e11 / _e13)) * _e13)))));
}

fn glt_pm(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e9 = c_1;
    let _e11 = c_1;
    let _e13 = (_e9.xyz * _e11.w);
    let _e14 = c_1;
    return vec4<f32>(_e13.x, _e13.y, _e13.z, _e14.w);
}

fn glt_dye(x: vec2<f32>) -> f32 {
    var x_1: vec2<f32>;

    x_1 = x;
    let _e12 = x_1;
    let _e17 = x_1;
    let _e28 = x_1;
    let _e33 = x_1;
    return ((0.5f + (0.25f * sin(((9f * _e12.x) + (2f * sin((5f * _e17.y))))))) + (0.25f * sin(((8f * _e28.y) - (2f * sin((6f * _e33.x)))))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var s: vec2<f32>;
    var r2_: f32;
    var th: f32;
    var env: f32;
    var pos: array<vec2<f32>, 12>;
    var i: i32 = 0i;
    var fi: f32;
    var j: i32 = 0i;
    var k: f32;
    var peak: f32;
    var t: f32;
    var g0_: f32;
    var a: f32;
    var c_2: vec2<f32>;
    var i_1: i32;
    var d: vec2<f32>;
    var g: f32;
    var cg: f32;
    var sg: f32;
    var sum: vec4<f32> = vec4(0f);
    var i_2: i32 = 0i;
    var u_2: vec2<f32>;
    var local: vec4<f32>;

    uv_1 = uv;
    let _e9 = glt_ratio;
    let _e12 = glt_ratio;
    s = (vec2<f32>(_e9, 1f) / vec2(min(_e12, 1f)));
    let _e21 = s;
    let _e23 = s;
    r2_ = (0.0784f * max(_e21.x, _e23.y));
    let _e32 = glt_progress;
    th = (1.12f - (1.24f * smoothstep(0.32f, 0.68f, _e32)));
    let _e39 = glt_progress;
    let _e44 = glt_progress;
    env = (smoothstep(0f, 0.2f, _e39) * (1f - smoothstep(0.85f, 1f, _e44)));
    loop {
        let _e52 = i;
        if !((_e52 < glt_TAPS)) {
            break;
        }
        {
            let _e58 = i;
            fi = f32(_e58);
            let _e61 = i;
            let _e63 = uv_1;
            let _e67 = s;
            let _e69 = fi;
            let _e77 = fi;
            let _e88 = env;
            pos[_e61] = (((_e63 - vec2(0.5f)) * _e67) + ((vec2<f32>((fract(((_e69 * 0.618f) + 0.3f)) - 0.5f), (((_e77 + 0.5f) / 12f) - 0.5f)) * 0.0035f) * _e88));
        }
        continuing {
            let _e55 = i;
            i = (_e55 + 1i);
        }
    }
    loop {
        let _e93 = j;
        if !((_e93 < glt_WHIRLS)) {
            break;
        }
        {
            let _e102 = j;
            k = f32((5i - _e102));
            let _e108 = k;
            peak = (0.37f + (0.05f * _e108));
            let _e113 = k;
            let _e115 = peak;
            let _e116 = glt_progress;
            let _e119 = peak;
            let _e122 = k;
            let _e125 = glt_progress;
            t = (smoothstep((0.02f * _e113), _e115, _e116) * (1f - smoothstep(_e119, (0.9f + (0.02f * _e122)), _e125)));
            let _e130 = t;
            let _e132 = k;
            g0_ = ((glt_stir * _e130) * (((_e132 - (floor((_e132 / 2f)) * 2f)) * 2f) - 1f));
            let _e145 = k;
            a = ((2.4f * _e145) + 0.6f);
            let _e151 = s;
            let _e153 = a;
            let _e155 = a;
            c_2 = ((0.34f * _e151) * vec2<f32>(cos(_e153), sin(_e155)));
            i_1 = 0i;
            loop {
                let _e162 = i_1;
                if !((_e162 < glt_TAPS)) {
                    break;
                }
                {
                    let _e168 = i_1;
                    let _e170 = pos[_e168];
                    let _e171 = c_2;
                    d = (_e170 - _e171);
                    let _e174 = g0_;
                    let _e175 = d;
                    let _e176 = d;
                    let _e179 = r2_;
                    g = (_e174 * exp((-(dot(_e175, _e176)) / _e179)));
                    let _e184 = g;
                    cg = (cos(_e184) - 1f);
                    let _e189 = g;
                    sg = sin(_e189);
                    let _e192 = i_1;
                    let _e194 = i_1;
                    let _e196 = pos[_e194];
                    let _e197 = cg;
                    let _e198 = d;
                    let _e201 = sg;
                    let _e202 = d;
                    let _e206 = sg;
                    let _e207 = d;
                    let _e210 = cg;
                    let _e211 = d;
                    pos[_e192] = (_e196 + vec2<f32>(((_e197 * _e198.x) - (_e201 * _e202.y)), ((_e206 * _e207.x) + (_e210 * _e211.y))));
                }
                continuing {
                    let _e165 = i_1;
                    i_1 = (_e165 + 1i);
                }
            }
        }
        continuing {
            let _e96 = j;
            j = (_e96 + 1i);
        }
    }
    loop {
        let _e222 = i_2;
        if !((_e222 < glt_TAPS)) {
            break;
        }
        {
            let _e228 = i_2;
            let _e230 = pos[_e228];
            let _e231 = s;
            let _e236 = glt_mirrorUv(((_e230 / _e231) + vec2(0.5f)));
            u_2 = _e236;
            let _e238 = sum;
            let _e239 = u_2;
            let _e240 = glt_getFromColor(_e239);
            let _e241 = glt_pm(_e240);
            let _e242 = u_2;
            let _e243 = glt_getToColor(_e242);
            let _e244 = glt_pm(_e243);
            let _e248 = i_2;
            let _e250 = pos[_e248];
            let _e251 = glt_dye(_e250);
            let _e252 = th;
            sum = (_e238 + mix(_e241, _e244, vec4(smoothstep(-0.1f, 0.1f, (_e251 - _e252)))));
        }
        continuing {
            let _e225 = i_2;
            i_2 = (_e225 + 1i);
        }
    }
    let _e258 = sum;
    if (_e258.w > 0f) {
        let _e262 = sum;
        let _e264 = sum;
        let _e267 = (_e262.xyz / vec3(_e264.w));
        let _e268 = sum;
        local = vec4<f32>(_e267.x, _e267.y, _e267.z, (_e268.w / 12f));
    } else {
        local = vec4(0f);
    }
    let _e280 = local;
    return _e280;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
