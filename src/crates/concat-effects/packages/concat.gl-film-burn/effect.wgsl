// SPDX-License-Identifier: MIT
// FilmBurn from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Anastasia Dunbar; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_Seed: f32 = 2.31f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_sigmoid(x: f32, a: f32) -> f32 {
    var x_1: f32;
    var a_1: f32;
    var b: f32;

    x_1 = x;
    a_1 = a;
    let _e8 = x_1;
    let _e11 = a_1;
    b = (pow((_e8 * 2f), _e11) / 2f);
    let _e16 = x_1;
    if (_e16 > 0.5f) {
        {
            let _e21 = x_1;
            let _e25 = a_1;
            b = (1f - (pow((2f - (_e21 * 2f)), _e25) / 2f));
        }
    }
    let _e30 = b;
    return _e30;
}

fn glt_rand(co: f32) -> f32 {
    var co_1: f32;

    co_1 = co;
    let _e6 = co_1;
    return fract((sin(((_e6 * 24.9898f) + glt_Seed)) * 43758.547f));
}

fn glt_rand_1(co_2: vec2<f32>) -> f32 {
    var co_3: vec2<f32>;

    co_3 = co_2;
    let _e6 = co_3;
    return fract((sin(dot(_e6.xy, vec2<f32>(12.9898f, 78.233f))) * 43758.547f));
}

fn glt_apow(a_2: f32, b_1: f32) -> f32 {
    var a_3: f32;
    var b_2: f32;

    a_3 = a_2;
    b_2 = b_1;
    let _e8 = a_3;
    let _e10 = b_2;
    let _e12 = b_2;
    return (pow(abs(_e8), _e10) * sign(_e12));
}

fn glt_pow3_(a_4: vec3<f32>, b_3: vec3<f32>) -> vec3<f32> {
    var a_5: vec3<f32>;
    var b_4: vec3<f32>;

    a_5 = a_4;
    b_4 = b_3;
    let _e8 = a_5;
    let _e10 = b_4;
    let _e12 = glt_apow(_e8.x, _e10.x);
    let _e13 = a_5;
    let _e15 = b_4;
    let _e17 = glt_apow(_e13.y, _e15.y);
    let _e18 = a_5;
    let _e20 = b_4;
    let _e22 = glt_apow(_e18.z, _e20.z);
    return vec3<f32>(_e12, _e17, _e22);
}

fn glt_ease(x_2: f32) -> f32 {
    var x_3: f32;
    var local: f32;

    x_3 = x_2;
    let _e6 = x_3;
    if (_e6 > 0.5f) {
        let _e12 = x_3;
        let _e16 = x_3;
        local = (1f - ((2f * (1f - _e12)) * (1f - _e16)));
    } else {
        let _e21 = x_3;
        let _e23 = x_3;
        local = ((2f * _e21) * _e23);
    }
    let _e26 = local;
    return _e26;
}

fn glt_random(co_4: vec2<f32>, k: f32) -> f32 {
    var co_5: vec2<f32>;
    var k_1: f32;

    co_5 = co_4;
    k_1 = k;
    let _e8 = co_5;
    let _e13 = k_1;
    return fract((sin(dot((_e8 + vec2(10f)), vec2<f32>((12.9898f + (_e13 * 0.5f)), 80.543f))) * 43758.547f));
}

fn glt_corners(co_6: vec2<f32>, k_2: f32) -> vec4<f32> {
    var co_7: vec2<f32>;
    var k_3: f32;
    var c: vec2<f32>;

    co_7 = co_6;
    k_3 = k_2;
    let _e8 = co_7;
    c = floor(_e8);
    let _e11 = c;
    let _e12 = k_3;
    let _e13 = glt_random(_e11, _e12);
    let _e14 = c;
    let _e19 = k_3;
    let _e20 = glt_random((_e14 + vec2<f32>(1f, 0f)), _e19);
    let _e21 = c;
    let _e26 = k_3;
    let _e27 = glt_random((_e21 + vec2<f32>(0f, 1f)), _e26);
    let _e28 = c;
    let _e33 = k_3;
    let _e34 = glt_random((_e28 + vec2<f32>(1f, 1f)), _e33);
    return vec4<f32>(_e13, _e20, _e27, _e34);
}

fn glt_bilinear(v: vec4<f32>, co_8: vec2<f32>) -> f32 {
    var v_1: vec4<f32>;
    var co_9: vec2<f32>;
    var x_4: f32;

    v_1 = v;
    co_9 = co_8;
    let _e8 = co_9;
    let _e11 = glt_ease(fract(_e8.x));
    x_4 = _e11;
    let _e13 = v_1;
    let _e15 = v_1;
    let _e17 = x_4;
    let _e19 = v_1;
    let _e21 = v_1;
    let _e23 = x_4;
    let _e25 = co_9;
    let _e28 = glt_ease(fract(_e25.y));
    return mix(mix(_e13.x, _e15.y, _e17), mix(_e19.z, _e21.w, _e23), _e28);
}

fn glt_smooth_random(co_10: vec2<f32>, shft: f32) -> f32 {
    var co_11: vec2<f32>;
    var shft_1: f32;

    co_11 = co_10;
    shft_1 = shft;
    let _e8 = co_11;
    let _e9 = shft_1;
    let _e11 = glt_corners(_e8, floor(_e9));
    let _e12 = co_11;
    let _e13 = shft_1;
    let _e17 = glt_corners(_e12, floor((_e13 + 1f)));
    let _e18 = shft_1;
    let _e20 = glt_ease(fract(_e18));
    let _e23 = co_11;
    let _e24 = glt_bilinear(mix(_e11, _e17, vec4(_e20)), _e23);
    return _e24;
}

fn glt_transition(p_4: vec2<f32>) -> vec4<f32> {
    var p_5: vec2<f32>;
    var f: vec3<f32> = vec3(0f);
    var i: f32 = 0f;
    var x_5: f32;
    var sharp: f32;
    var bluramount: f32;
    var turned: f32;
    var blurred_image: vec4<f32> = vec4(0f);
    var dir: vec2<f32> = vec2<f32>(1f, 0f);
    var turn: vec2<f32> = vec2<f32>(-0.5562213f, -0.8310342f);
    var i_1: f32 = 0f;
    var q: vec2<f32>;
    var uv2_: vec2<f32>;

    p_5 = p_4;
    loop {
        let _e11 = i;
        if !((_e11 < 13f)) {
            break;
        }
        {
            let _e18 = f;
            let _e19 = p_5;
            let _e21 = i;
            let _e22 = glt_rand(_e21);
            let _e26 = glt_progress;
            let _e30 = i;
            let _e33 = glt_rand((_e30 + 1.43f));
            let _e36 = p_5;
            let _e38 = i;
            let _e41 = glt_rand((_e38 + 4.4f));
            let _e45 = glt_progress;
            let _e49 = i;
            let _e52 = glt_rand((_e49 + 2.4f));
            f = (_e18 + vec3((sin(((((_e19.x * _e22) * 6f) + (_e26 * 8f)) + _e33)) * sin(((((_e36.y * _e41) * 6f) + (_e45 * 6f)) + _e52)))));
            let _e58 = p_5;
            let _e60 = glt_progress;
            let _e64 = i;
            let _e67 = glt_corners(vec2((_e60 * 1.3f)), (_e64 + 1f));
            let _e68 = glt_progress;
            let _e72 = glt_bilinear(_e67, vec2((_e68 * 1.3f)));
            x_5 = (_e58.x - _e72);
            let _e77 = i;
            let _e78 = glt_rand(_e77);
            sharp = mix(20f, 70f, _e78);
            let _e81 = x_5;
            let _e83 = sharp;
            if ((abs(_e81) * _e83) < 1f) {
                let _e87 = f;
                let _e89 = x_5;
                let _e90 = p_5;
                let _e92 = glt_progress;
                let _e96 = i;
                let _e99 = glt_smooth_random(vec2((_e92 * 0.5f)), (_e96 + 6.25f));
                let _e103 = sharp;
                f = (_e87 + vec3((1f - clamp((length(vec2<f32>(_e89, (_e90.y - _e99))) * _e103), 0f, 1f))));
            }
        }
        continuing {
            let _e15 = i;
            i = (_e15 + 1f);
        }
    }
    let _e111 = f;
    f = (_e111 + vec3(4f));
    let _e115 = f;
    f = (_e115 / vec3(11f));
    let _e119 = f;
    let _e127 = glt_progress;
    let _e134 = glt_pow3_((_e119 * vec3<f32>(1f, 0.7f, 0.6f)), vec3<f32>(1f, (2f - sin((_e127 * 3.1415927f))), 1.3f));
    f = _e134;
    let _e135 = f;
    let _e136 = glt_progress;
    f = (_e135 * sin((_e136 * 3.1415927f)));
    let _e141 = p_5;
    p_5 = (_e141 - vec2(0.5f));
    let _e145 = p_5;
    let _e147 = glt_progress;
    let _e152 = glt_smooth_random(vec2((_e147 * 5f)), 6.3f);
    let _e153 = glt_progress;
    p_5 = (_e145 * (1f + ((_e152 * sin((_e153 * 3.1415927f))) * 0.05f)));
    let _e162 = p_5;
    p_5 = (_e162 + vec2(0.5f));
    let _e166 = glt_progress;
    bluramount = (sin((_e166 * 3.1415927f)) * 0.03f);
    let _e173 = glt_progress;
    let _e175 = glt_sigmoid(_e173, 10f);
    turned = _e175;
    loop {
        let _e192 = i_1;
        if !((_e192 < 50f)) {
            break;
        }
        {
            let _e199 = dir;
            let _e200 = i_1;
            let _e201 = p_5;
            let _e203 = p_5;
            let _e207 = glt_rand_1(vec2<f32>(_e200, (_e201.x + _e203.y)));
            let _e208 = bluramount;
            q = (_e199 * (_e207 + _e208));
            let _e212 = p_5;
            let _e213 = q;
            let _e214 = bluramount;
            uv2_ = (_e212 + (_e213 * _e214));
            let _e218 = blurred_image;
            let _e219 = uv2_;
            let _e220 = glt_getFromColor(_e219);
            let _e221 = uv2_;
            let _e222 = glt_getToColor(_e221);
            let _e223 = turned;
            blurred_image = (_e218 + mix(_e220, _e222, vec4(_e223)));
            let _e227 = dir;
            let _e229 = turn;
            let _e232 = dir;
            let _e234 = turn;
            let _e238 = dir;
            let _e240 = turn;
            let _e243 = dir;
            let _e245 = turn;
            dir = vec2<f32>(((_e227.x * _e229.x) - (_e232.y * _e234.y)), ((_e238.x * _e240.y) + (_e243.y * _e245.x)));
        }
        continuing {
            let _e196 = i_1;
            i_1 = (_e196 + 1f);
        }
    }
    let _e250 = blurred_image;
    blurred_image = (_e250 / vec4(50f));
    let _e254 = blurred_image;
    let _e255 = f;
    return (_e254 + vec4<f32>(_e255.x, _e255.y, _e255.z, 0f));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
