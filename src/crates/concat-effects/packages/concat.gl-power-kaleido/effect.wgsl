// SPDX-License-Identifier: MIT
// PowerKaleido from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Boundless; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_rad: f32 = 120f;

const glt_deg: f32 = 2.0943952f;

const glt_scale: f32 = 2f;

const glt_z: f32 = 1.5f;

const glt_speed: f32 = 5f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_refl(p_4: vec2<f32>, o: vec2<f32>, n: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;
    var o_1: vec2<f32>;
    var n_1: vec2<f32>;

    p_5 = p_4;
    o_1 = o;
    n_1 = n;
    let _e15 = o_1;
    let _e18 = n_1;
    let _e20 = p_5;
    let _e21 = o_1;
    let _e23 = n_1;
    let _e27 = p_5;
    return (((2f * _e15) + ((2f * _e18) * dot((_e20 - _e21), _e23))) - _e27);
}

fn glt_rot(p_6: vec2<f32>, o_2: vec2<f32>, a: f32) -> vec2<f32> {
    var p_7: vec2<f32>;
    var o_3: vec2<f32>;
    var a_1: f32;
    var s: f32;
    var c: f32;

    p_7 = p_6;
    o_3 = o_2;
    a_1 = a;
    let _e14 = a_1;
    s = sin(_e14);
    let _e17 = a_1;
    c = cos(_e17);
    let _e20 = o_3;
    let _e21 = c;
    let _e22 = s;
    let _e24 = s;
    let _e25 = c;
    let _e29 = p_7;
    let _e30 = o_3;
    return (_e20 + (mat2x2<f32>(vec2<f32>(_e21, -(_e22)), vec2<f32>(_e24, _e25)) * (_e29 - _e30)));
}

fn glt_mainImage(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var dist: f32 = 0.2f;
    var uv0_: vec2<f32>;
    var theta: f32;
    var iter: i32 = 0i;
    var i: f32;
    var local: f32;
    var ts: f32;
    var uvMix: vec2<f32>;
    var color: vec4<f32>;

    uv_1 = uv;
    let _e14 = uv_1;
    uv0_ = _e14;
    let _e16 = uv_1;
    uv_1 = (_e16 - vec2(0.5f));
    let _e21 = uv_1;
    let _e23 = glt_ratio;
    uv_1.x = (_e21.x * _e23);
    let _e25 = uv_1;
    uv_1 = (_e25 * glt_z);
    let _e27 = uv_1;
    let _e30 = glt_progress;
    let _e32 = glt_rot(_e27, vec2(0f), (_e30 * glt_speed));
    uv_1 = _e32;
    let _e33 = glt_progress;
    theta = ((_e33 * 6f) + 6.2831855f);
    loop {
        let _e43 = iter;
        if !((_e43 < 10i)) {
            break;
        }
        {
            i = 0f;
            loop {
                let _e52 = i;
                if !((_e52 < 6.2831855f)) {
                    break;
                }
                {
                    let _e60 = i;
                    if (sign(asin(cos(_e60))) == 1f) {
                        local = 1f;
                    } else {
                        local = 0f;
                    }
                    let _e69 = local;
                    ts = _e69;
                    let _e71 = ts;
                    let _e74 = uv_1;
                    let _e76 = dist;
                    let _e77 = i;
                    let _e81 = i;
                    let _e83 = uv_1;
                    let _e85 = dist;
                    let _e86 = i;
                    let _e93 = ts;
                    let _e96 = uv_1;
                    let _e98 = dist;
                    let _e99 = i;
                    let _e103 = i;
                    let _e105 = uv_1;
                    let _e107 = dist;
                    let _e108 = i;
                    if (((_e71 == 1f) && ((_e74.y - (_e76 * cos(_e77))) > (tan(_e81) * (_e83.x + (_e85 * sin(_e86)))))) || ((_e93 == 0f) && ((_e96.y - (_e98 * cos(_e99))) < (tan(_e103) * (_e105.x + (_e107 * sin(_e108))))))) {
                        {
                            let _e116 = uv_1;
                            let _e118 = i;
                            let _e120 = dist;
                            let _e125 = uv_1;
                            let _e127 = i;
                            let _e129 = dist;
                            let _e138 = i;
                            let _e140 = i;
                            let _e143 = glt_refl(vec2<f32>((_e116.x + ((sin(_e118) * _e120) * 2f)), (_e125.y - ((cos(_e127) * _e129) * 2f))), vec2<f32>(0f, 0f), vec2<f32>(cos(_e138), sin(_e140)));
                            uv_1 = _e143;
                        }
                    }
                }
                continuing {
                    let _e58 = i;
                    i = (_e58 + glt_deg);
                }
            }
        }
        continuing {
            let _e47 = iter;
            iter = (_e47 + 1i);
        }
    }
    let _e144 = uv_1;
    uv_1 = (_e144 + vec2(0.5f));
    let _e148 = uv_1;
    let _e151 = glt_progress;
    let _e155 = glt_rot(_e148, vec2(0.5f), (_e151 * -5f));
    uv_1 = _e155;
    let _e156 = uv_1;
    uv_1 = (_e156 - vec2(0.5f));
    let _e161 = uv_1;
    let _e163 = glt_ratio;
    uv_1.x = (_e161.x / _e163);
    let _e165 = uv_1;
    uv_1 = (_e165 + vec2(0.5f));
    let _e170 = uv_1;
    let _e174 = uv_1;
    uv_1 = (2f * abs(((_e170 / vec2(2f)) - floor(((_e174 / vec2(2f)) + vec2(0.5f))))));
    let _e185 = uv_1;
    let _e186 = uv0_;
    let _e187 = glt_progress;
    uvMix = mix(_e185, _e186, vec2(((cos(((_e187 * 3.1415927f) * 2f)) / 2f) + 0.5f)));
    let _e200 = uvMix;
    let _e201 = glt_getFromColor(_e200);
    let _e202 = uvMix;
    let _e203 = glt_getToColor(_e202);
    let _e204 = glt_progress;
    color = mix(_e201, _e203, vec4(((cos(((_e204 - 1f) * 3.1415927f)) / 2f) + 0.5f)));
    let _e217 = color;
    return _e217;
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var color_1: vec4<f32>;

    uv_3 = uv_2;
    let _e10 = uv_3;
    let _e11 = glt_mainImage(_e10);
    color_1 = _e11;
    let _e13 = color_1;
    return _e13;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
