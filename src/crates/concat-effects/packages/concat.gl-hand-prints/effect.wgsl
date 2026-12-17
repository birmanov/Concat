// SPDX-License-Identifier: MIT
// HandPrints from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_size: f32 = 1.35f;

const glt_warmth: vec4<f32> = vec4<f32>(1f, 0.4f, 0.05f, 0.4f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash3_(p_4: vec2<f32>) -> vec3<f32> {
    var p_5: vec2<f32>;
    var q: vec3<f32>;

    p_5 = p_4;
    let _e7 = p_5;
    q = fract((_e7.xyx * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e16 = q;
    let _e17 = q;
    let _e18 = q;
    q = (_e16 + vec3(dot(_e17, (_e18.yxz + vec3(33.33f)))));
    let _e26 = q;
    let _e28 = q;
    let _e31 = q;
    return fract(((_e26.xxy + _e28.yzz) * _e31.zyx));
}

fn glt_noise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e7 = p_7;
    i = floor(_e7);
    let _e10 = p_7;
    let _e11 = i;
    f = (_e10 - _e11);
    let _e14 = f;
    let _e15 = f;
    let _e19 = f;
    f = ((_e14 * _e15) * (vec2(3f) - (2f * _e19)));
    let _e24 = i;
    let _e25 = glt_hash3_(_e24);
    let _e27 = i;
    let _e32 = glt_hash3_((_e27 + vec2<f32>(1f, 0f)));
    let _e34 = f;
    let _e37 = i;
    let _e42 = glt_hash3_((_e37 + vec2<f32>(0f, 1f)));
    let _e44 = i;
    let _e48 = glt_hash3_((_e44 + vec2(1f)));
    let _e50 = f;
    let _e53 = f;
    return mix(mix(_e25.x, _e32.x, _e34.x), mix(_e42.x, _e48.x, _e50.x), _e53.y);
}

fn glt_finger(p_8: vec2<f32>, a: vec2<f32>, b: vec2<f32>, r: f32) -> f32 {
    var p_9: vec2<f32>;
    var a_1: vec2<f32>;
    var b_1: vec2<f32>;
    var r_1: f32;
    var t: f32;

    p_9 = p_8;
    a_1 = a;
    b_1 = b;
    r_1 = r;
    let _e13 = p_9;
    let _e14 = a_1;
    p_9 = (_e13 - _e14);
    let _e16 = p_9;
    let _e17 = b_1;
    let _e19 = b_1;
    let _e20 = b_1;
    t = clamp((dot(_e16, _e17) / dot(_e19, _e20)), 0f, 1f);
    let _e27 = p_9;
    let _e28 = b_1;
    let _e29 = t;
    let _e33 = r_1;
    let _e36 = t;
    return (length((_e27 - (_e28 * _e29))) - (_e33 * (1.08f - (0.22f * _e36))));
}

fn glt_smin(a_2: f32, b_2: f32) -> f32 {
    var a_3: f32;
    var b_3: f32;
    var h: f32;

    a_3 = a_2;
    b_3 = b_2;
    let _e10 = a_3;
    let _e11 = b_3;
    h = (max((0.03f - abs((_e10 - _e11))), 0f) / 0.03f);
    let _e20 = a_3;
    let _e21 = b_3;
    let _e23 = h;
    let _e24 = h;
    return (min(_e20, _e21) - ((_e23 * _e24) * 0.0075f));
}

fn glt_hand(p_10: vec2<f32>, pose: vec3<f32>) -> f32 {
    var p_11: vec2<f32>;
    var pose_1: vec3<f32>;
    var k: vec2<f32>;
    var lean: f32;
    var f_1: f32;

    p_11 = p_10;
    pose_1 = pose;
    let _e11 = pose_1;
    let _e17 = pose_1;
    k = vec2<f32>((0.6f + (0.6f * _e11.x)), (0.92f + (0.16f * _e17.y)));
    let _e24 = pose_1;
    lean = (0.03f * (_e24.z - 0.5f));
    let _e30 = p_11;
    let _e37 = lean;
    let _e41 = k;
    let _e44 = glt_finger(_e30, vec2<f32>(-0.06f, 0.05f), (vec2<f32>((-0.06f + _e37), 0.135f) * _e41), 0.023f);
    f_1 = _e44;
    let _e46 = f_1;
    let _e47 = p_11;
    let _e54 = lean;
    let _e58 = k;
    let _e61 = glt_finger(_e47, vec2<f32>(-0.02f, 0.06f), (vec2<f32>((-0.018f + _e54), 0.185f) * _e58), 0.026f);
    f_1 = min(_e46, _e61);
    let _e63 = f_1;
    let _e64 = p_11;
    let _e69 = lean;
    let _e73 = k;
    let _e76 = glt_finger(_e64, vec2<f32>(0.025f, 0.06f), (vec2<f32>((0.022f + _e69), 0.18f) * _e73), 0.026f);
    f_1 = min(_e63, _e76);
    let _e78 = f_1;
    let _e79 = p_11;
    let _e84 = lean;
    let _e88 = k;
    let _e91 = glt_finger(_e79, vec2<f32>(0.065f, 0.03f), (vec2<f32>((0.06f + _e84), 0.135f) * _e88), 0.022f);
    f_1 = min(_e78, _e91);
    let _e93 = f_1;
    let _e94 = p_11;
    let _e103 = pose_1;
    let _e109 = pose_1;
    let _e115 = glt_finger(_e94, vec2<f32>(-0.05f, -0.08f), vec2<f32>((-0.125f + (0.03f * _e103.y)), (0.095f + (0.04f * _e109.z))), 0.03f);
    let _e116 = glt_smin(_e93, _e115);
    f_1 = _e116;
    let _e117 = f_1;
    let _e118 = p_11;
    let _e128 = glt_finger(_e118, vec2<f32>(-0.015f, -0.085f), vec2<f32>(0.03f, 0.09f), 0.084f);
    let _e129 = glt_smin(_e117, _e128);
    return _e129;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_12: f32;
    var asp: vec2<f32>;
    var q_1: vec2<f32>;
    var s: f32;
    var n: f32;
    var flood: f32;
    var cold: f32 = 1f;
    var halo: f32 = 0f;
    var hot: f32 = 0f;
    var press: f32 = 0f;
    var i_1: i32 = 0i;
    var fi: f32;
    var age: f32;
    var h_1: vec3<f32>;
    var c: vec2<f32>;
    var d: vec2<f32>;
    var old: f32;
    var spread: f32;
    var an: f32;
    var local: f32;
    var f_2: f32;
    var on: f32;
    var edge: f32;
    var w: f32;
    var g: f32;
    var m: f32;
    var a_4: vec4<f32>;
    var b_4: vec4<f32>;
    var o: vec4<f32>;
    var calm: f32;
    var glow: f32;
    var local_1: vec4<f32>;

    uv_1 = uv;
    let _e7 = glt_progress;
    p_12 = _e7;
    let _e9 = glt_ratio;
    asp = vec2<f32>(_e9, 1f);
    let _e13 = uv_1;
    let _e17 = asp;
    q_1 = ((_e13 - vec2(0.5f)) * _e17);
    let _e20 = glt_ratio;
    s = (glt_size * min(_e20, 1f));
    let _e25 = q_1;
    let _e28 = glt_noise((_e25 * 7f));
    let _e30 = q_1;
    let _e33 = glt_noise((_e30 * 16f));
    n = ((_e28 + (0.5f * _e33)) - 0.75f);
    let _e39 = p_12;
    flood = clamp(((_e39 - 0.4f) / 0.6f), 0f, 1f);
    let _e48 = flood;
    let _e49 = flood;
    let _e51 = asp;
    let _e53 = asp;
    let _e59 = s;
    flood = (_e48 * (_e49 * ((0.27f * max(_e51.x, _e53.y)) + (0.25f * max((1.2f - _e59), 0f)))));
    loop {
        let _e77 = i_1;
        if !((_e77 < 9i)) {
            break;
        }
        {
            let _e84 = i_1;
            fi = f32(_e84);
            let _e87 = p_12;
            let _e91 = fi;
            age = (((_e87 - 0.02f) - (0.062f * _e91)) / 0.1f);
            let _e97 = age;
            if (_e97 <= 0f) {
                continue;
            }
            let _e100 = fi;
            let _e103 = glt_hash3_(vec2<f32>(_e100, 3f));
            h_1 = _e103;
            let _e108 = fi;
            let _e118 = asp;
            let _e126 = s;
            c = ((((fract(((vec2<f32>(0.7549f, 0.5698f) * _e108) + vec2<f32>(0.37f, 0.47f))) - vec2(0.5f)) * _e118) * vec2<f32>(0.92f, 0.76f)) - vec2<f32>(0f, (0.03f * _e126)));
            let _e131 = q_1;
            let _e132 = c;
            let _e134 = s;
            d = ((_e131 - _e132) / vec2(_e134));
            let _e138 = age;
            old = max((_e138 - 1.6f), 0f);
            let _e145 = old;
            let _e147 = old;
            let _e149 = flood;
            let _e152 = s;
            let _e156 = age;
            spread = ((((0.004f * _e145) * _e147) + _e149) - ((0.011f * _e152) * exp((-6f * _e156))));
            let _e162 = d;
            let _e166 = s;
            let _e168 = spread;
            if ((((length(_e162) - 0.34f) * _e166) - _e168) > 0.4f) {
                continue;
            }
            let _e172 = h_1;
            let _e179 = c;
            let _e182 = glt_ratio;
            an = (((_e172.x - 0.5f) * 1.1f) - ((0.25f * _e179.x) / max(_e182, 1f)));
            let _e188 = d;
            let _e190 = an;
            let _e193 = d;
            let _e195 = an;
            let _e199 = d;
            let _e201 = an;
            let _e204 = d;
            let _e206 = an;
            d = vec2<f32>(((_e188.x * cos(_e190)) + (_e193.y * sin(_e195))), ((_e199.y * cos(_e201)) - (_e204.x * sin(_e206))));
            let _e212 = d;
            let _e214 = c;
            let _e216 = glt_ratio;
            let _e219 = h_1;
            if ((_e214.x / _e216) < (0.3f * (_e219.y - 0.5f))) {
                local = -1f;
            } else {
                local = 1f;
            }
            let _e229 = local;
            d.x = (_e212.x * _e229);
            let _e231 = d;
            let _e232 = h_1;
            let _e234 = glt_hand(_e231, _e232.yzx);
            let _e235 = s;
            f_2 = (_e234 * _e235);
            let _e240 = age;
            on = smoothstep(0f, 0.55f, _e240);
            let _e243 = f_2;
            let _e244 = spread;
            let _e247 = s;
            let _e249 = n;
            let _e251 = old;
            edge = ((_e243 - _e244) + (((0.037f * _e247) * _e249) * min(_e251, 1f)));
            let _e257 = s;
            let _e260 = old;
            w = (_e257 * (0.006f + (0.0045f * min(_e260, 2.5f))));
            let _e267 = on;
            let _e269 = edge;
            let _e270 = w;
            g = (_e267 / (1f + exp(clamp((_e269 / _e270), -20f, 20f))));
            let _e280 = cold;
            let _e282 = g;
            cold = (_e280 * (1f - _e282));
            let _e285 = halo;
            let _e286 = on;
            let _e287 = edge;
            let _e292 = s;
            let _e301 = age;
            halo = max(_e285, ((_e286 * exp((-(max(_e287, 0f)) / (0.026f * _e292)))) * (0.35f + (0.65f * exp((-0.8f * _e301))))));
            let _e308 = hot;
            let _e309 = g;
            let _e312 = age;
            hot = max(_e308, (_e309 * exp((-0.7f * _e312))));
            let _e317 = press;
            let _e321 = s;
            let _e323 = f_2;
            let _e328 = age;
            let _e334 = age;
            press = max(_e317, (((1f - smoothstep(0f, (0.034f * _e321), _e323)) * smoothstep(0.1f, 0.5f, _e328)) * (1f - smoothstep(0.5f, 1.4f, _e334))));
        }
        continuing {
            let _e81 = i_1;
            i_1 = (_e81 + 1i);
        }
    }
    let _e342 = cold;
    m = smoothstep(0.25f, 0.75f, (1f - _e342));
    let _e346 = uv_1;
    let _e347 = glt_getFromColor(_e346);
    a_4 = _e347;
    let _e349 = uv_1;
    let _e350 = glt_getToColor(_e349);
    b_4 = _e350;
    let _e352 = a_4;
    let _e354 = a_4;
    let _e356 = (_e352.xyz * _e354.w);
    let _e357 = a_4;
    let _e363 = b_4;
    let _e365 = b_4;
    let _e367 = (_e363.xyz * _e365.w);
    let _e368 = b_4;
    let _e374 = m;
    o = mix(vec4<f32>(_e356.x, _e356.y, _e356.z, _e357.w), vec4<f32>(_e367.x, _e367.y, _e367.z, _e368.w), vec4(_e374));
    let _e378 = o;
    let _e380 = o;
    let _e384 = press;
    let _e387 = m;
    let _e391 = (_e380.xyz * (1f - ((0.3f * _e384) * (1f - _e387))));
    o.x = _e391.x;
    o.y = _e391.y;
    o.z = _e391.z;
    let _e401 = p_12;
    calm = (1f - smoothstep(0.8f, 1f, _e401));
    let _e406 = m;
    let _e409 = m;
    let _e413 = halo;
    let _e416 = m;
    let _e421 = hot;
    let _e423 = m;
    let _e425 = calm;
    glow = ((((2.6f * _e406) * (1f - _e409)) + ((0.55f * _e413) * (1f - _e416))) + (((0.45f * _e421) * _e423) * _e425));
    let _e429 = o;
    let _e431 = o;
    let _e433 = o;
    let _e441 = glow;
    let _e450 = (_e431.xyz + (((_e433.w * 0.4f) * _e441) * vec3<f32>(1f, 0.4f, 0.05f)));
    o.x = _e450.x;
    o.y = _e450.y;
    o.z = _e450.z;
    let _e457 = o;
    if (_e457.w > 0f) {
        let _e461 = o;
        let _e463 = o;
        let _e469 = min((_e461.xyz / vec3(_e463.w)), vec3(1f));
        let _e470 = o;
        local_1 = vec4<f32>(_e469.x, _e469.y, _e469.z, _e470.w);
    } else {
        local_1 = vec4(0f);
    }
    let _e479 = local_1;
    return _e479;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
