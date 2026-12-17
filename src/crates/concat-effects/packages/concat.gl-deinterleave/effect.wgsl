// SPDX-License-Identifier: MIT
// Deinterleave from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_stages: i32 = 3i;

const glt_gap: vec4<f32> = vec4<f32>(0.08f, 0.08f, 0.09f, 1f);

const glt_PI: f32 = 3.1415927f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_ease3_(x: f32) -> f32 {
    var x_1: f32;
    var y: f32;
    var local: f32;

    x_1 = x;
    let _e8 = x_1;
    x_1 = clamp(_e8, 0f, 1f);
    let _e14 = x_1;
    y = (2f - (2f * _e14));
    let _e18 = x_1;
    if (_e18 < 0.5f) {
        let _e22 = x_1;
        let _e24 = x_1;
        let _e26 = x_1;
        local = (((4f * _e22) * _e24) * _e26);
    } else {
        let _e30 = y;
        let _e32 = y;
        let _e34 = y;
        local = (1f - (((0.5f * _e30) * _e32) * _e34));
    }
    let _e38 = local;
    return _e38;
}

fn glt_unweave(z: f32, B: f32, a: f32, lit: ptr<function, f32>) -> f32 {
    var z_1: f32;
    var B_1: f32;
    var a_1: f32;
    var bo: f32;
    var lz: f32;
    var c: f32;
    var off: f32;
    var io: f32;
    var ko: f32;
    var f: f32;
    var ie: f32;
    var ke: f32;

    z_1 = z;
    B_1 = B;
    a_1 = a;
    let _e13 = z_1;
    let _e14 = B_1;
    let _e17 = B_1;
    bo = (floor((_e13 / _e14)) * _e17);
    let _e20 = z_1;
    let _e21 = bo;
    lz = (_e20 - _e21);
    let _e26 = a_1;
    c = (1f - (0.5f * _e26));
    let _e30 = a_1;
    let _e31 = B_1;
    off = ((_e30 * (_e31 - 1f)) * 0.5f);
    let _e38 = lz;
    let _e39 = off;
    let _e41 = c;
    io = floor(((_e38 - _e39) / _e41));
    let _e45 = io;
    let _e46 = io;
    let _e48 = (_e46 + 1f);
    ko = (_e45 - (_e48 - (floor((_e48 / 2f)) * 2f)));
    let _e56 = lz;
    let _e57 = ko;
    let _e58 = c;
    let _e61 = off;
    f = ((_e56 - (_e57 * _e58)) - _e61);
    let _e64 = ko;
    let _e67 = ko;
    let _e68 = B_1;
    let _e71 = f;
    if (((_e64 >= 1f) && (_e67 < _e68)) && (_e71 < 1f)) {
        let _e75 = bo;
        let _e76 = ko;
        let _e78 = f;
        return ((_e75 + _e76) + _e78);
    }
    let _e80 = lz;
    let _e81 = c;
    ie = floor((_e80 / _e81));
    let _e85 = ie;
    let _e86 = ie;
    ke = (_e85 - (_e86 - (floor((_e86 / 2f)) * 2f)));
    let _e94 = lz;
    let _e95 = ke;
    let _e96 = c;
    f = (_e94 - (_e95 * _e96));
    let _e99 = ke;
    let _e102 = ke;
    let _e103 = B_1;
    let _e106 = f;
    if (((_e99 >= 0f) && (_e102 < _e103)) && (_e106 < 1f)) {
        {
            let _e110 = (*lit);
            let _e113 = a_1;
            (*lit) = (_e110 * (1f - (0.25f * sin((glt_PI * _e113)))));
            let _e119 = bo;
            let _e120 = ke;
            let _e122 = f;
            return ((_e119 + _e120) + _e122);
        }
    }
    (*lit) = -1f;
    let _e126 = z_1;
    return _e126;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var S: f32 = 3f;
    var copies: f32 = 1f;
    var i: i32 = 0i;
    var rows: f32;
    var M: f32;
    var z_2: f32;
    var band: f32;
    var th: f32;
    var ca: f32;
    var inc: bool;
    var kp: f32;
    var ys: f32;
    var v: f32;
    var x_2: f32;
    var local_1: f32;
    var q: f32;
    var w: f32;
    var lit_1: f32 = 1f;
    var B_2: f32;
    var i_1: i32 = 4i;
    var p_4: vec2<f32>;
    var local_2: vec4<f32>;
    var c_1: vec4<f32>;
    var aa: f32;
    var edge: f32;

    uv_1 = uv;
    loop {
        let _e18 = i;
        if !((_e18 < 4i)) {
            break;
        }
        {
            let _e25 = i;
            let _e27 = S;
            if (f32(_e25) < _e27) {
                let _e29 = copies;
                copies = (_e29 * 2f);
            }
        }
        continuing {
            let _e22 = i;
            i = (_e22 + 1i);
        }
    }
    let _e34 = copies;
    rows = max(6f, (48f / _e34));
    let _e38 = rows;
    let _e39 = copies;
    M = (_e38 * _e39);
    let _e43 = uv_1;
    let _e46 = M;
    z_2 = ((1f - _e43.y) * _e46);
    let _e49 = z_2;
    let _e50 = rows;
    band = floor((_e49 / _e50));
    let _e54 = glt_progress;
    let _e58 = band;
    let _e60 = copies;
    let _e67 = glt_ease3_((((_e54 - 0.43f) - ((0.07f * _e58) / (_e60 - 1f))) / 0.07f));
    th = (glt_PI * _e67);
    let _e70 = th;
    ca = cos(_e70);
    let _e73 = ca;
    inc = (_e73 < 0f);
    let _e77 = th;
    let _e79 = ca;
    let _e83 = copies;
    kp = ((sin(_e77) * sign(_e79)) / (2.5f * _e83));
    let _e87 = z_2;
    let _e88 = rows;
    ys = (fract((_e87 / _e88)) - 0.5f);
    let _e94 = ys;
    let _e95 = ca;
    let _e97 = ys;
    let _e98 = kp;
    v = (_e94 / max((abs(_e95) - (_e97 * _e98)), 0.0001f));
    let _e106 = uv_1;
    let _e111 = v;
    let _e112 = kp;
    x_2 = (0.5f + ((_e106.x - 0.5f) * (1f + (_e111 * _e112))));
    let _e118 = band;
    let _e121 = v;
    let _e127 = rows;
    z_2 = (((_e118 + 0.5f) + clamp(_e121, -0.5f, 0.4999f)) * _e127);
    let _e129 = inc;
    if _e129 {
        let _e131 = glt_progress;
        local_1 = (1f - _e131);
    } else {
        let _e133 = glt_progress;
        local_1 = _e133;
    }
    let _e135 = local_1;
    q = clamp((_e135 / 0.43f), 0f, 1f);
    let _e144 = S;
    w = (1f / ((0.6f * (_e144 - 1f)) + 1f));
    let _e155 = rows;
    B_2 = (2f * _e155);
    loop {
        let _e160 = i_1;
        if !((_e160 >= 1i)) {
            break;
        }
        {
            let _e167 = i_1;
            let _e169 = S;
            if (f32(_e167) > _e169) {
                continue;
            }
            let _e171 = z_2;
            let _e172 = B_2;
            let _e173 = q;
            let _e175 = w;
            let _e177 = i_1;
            let _e183 = w;
            let _e185 = glt_ease3_(((_e173 - ((0.6f * _e175) * f32((_e177 - 1i)))) / _e183));
            let _e188 = glt_unweave(_e171, _e172, _e185, (&lit_1));
            z_2 = _e188;
            let _e189 = lit_1;
            if (_e189 < 0f) {
                break;
            }
            let _e192 = B_2;
            B_2 = (_e192 * 2f);
        }
        continuing {
            let _e164 = i_1;
            i_1 = (_e164 - 1i);
        }
    }
    let _e195 = x_2;
    let _e197 = z_2;
    let _e198 = M;
    p_4 = vec2<f32>(_e195, (1f - (_e197 / _e198)));
    let _e203 = inc;
    if _e203 {
        let _e204 = p_4;
        let _e205 = glt_getToColor(_e204);
        local_2 = _e205;
    } else {
        let _e206 = p_4;
        let _e207 = glt_getFromColor(_e206);
        local_2 = _e207;
    }
    let _e209 = local_2;
    c_1 = _e209;
    let _e211 = c_1;
    let _e213 = c_1;
    let _e215 = lit_1;
    let _e220 = ca;
    let _e225 = (_e213.xyz * (max(_e215, 0f) * (0.55f + (0.45f * abs(_e220)))));
    c_1.x = _e225.x;
    c_1.y = _e225.y;
    c_1.z = _e225.z;
    let _e233 = copies;
    aa = (400f / _e233);
    let _e237 = v;
    let _e240 = aa;
    let _e248 = x_2;
    let _e255 = glt_ratio;
    edge = (clamp((((0.5f - abs(_e237)) * _e240) + 1f), 0f, 1f) * clamp(((((0.5f - abs((_e248 - 0.5f))) * 400f) * _e255) + 1f), 0f, 1f));
    let _e264 = c_1;
    let _e266 = lit_1;
    let _e268 = edge;
    return mix(glt_gap, _e264, vec4((step(0f, _e266) * _e268)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
