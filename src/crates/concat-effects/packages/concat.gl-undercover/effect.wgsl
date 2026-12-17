// SPDX-License-Identifier: MIT
// Undercover from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_size: f32 = 0.34f;

const glt_bounce: f32 = 0.5f;

const glt_TAPS: i32 = 14i;

const glt_STEP: vec2<f32> = vec2<f32>(0.9009689f, 0.4338837f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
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

fn glt_inside(q: vec2<f32>) -> vec2<f32> {
    var q_1: vec2<f32>;

    q_1 = q;
    let _e11 = q_1;
    let _e12 = glt_ratio;
    let _e18 = ((_e11 / vec2<f32>(_e12, 1f)) + vec2(0.5f));
    let _e20 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e18 - (floor((_e18 / _e20)) * _e20)))));
}

fn glt_hop(a: f32, b: f32) -> f32 {
    var a_1: f32;
    var b_1: f32;
    var t: f32;

    a_1 = a;
    b_1 = b;
    let _e11 = glt_progress;
    let _e12 = a_1;
    let _e14 = b_1;
    let _e15 = a_1;
    t = clamp(((_e11 - _e12) / (_e14 - _e15)), 0f, 1f);
    let _e22 = t;
    let _e23 = t;
    let _e27 = t;
    return ((_e22 * _e23) * (3f - (2f * _e27)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var asp: vec2<f32>;
    var m: f32;
    var h1_: f32;
    var h2_: f32;
    var h3_: f32;
    var s: f32;
    var c_2: vec2<f32>;
    var down: f32;
    var grow: f32;
    var r: f32;
    var d: vec2<f32>;
    var a_2: vec4<f32>;
    var w: vec2<f32>;
    var rho: f32;
    var k: vec2<f32>;
    var F: vec4<f32> = vec4(0f);
    var T: vec4<f32> = vec4(0f);
    var total: f32 = 0f;
    var sq: f32 = 0f;
    var z: vec2<f32> = vec2<f32>(1f, 0f);
    var i: i32 = 0i;
    var g: vec2<f32>;
    var q_2: f32;
    var t_1: vec4<f32>;
    var b_2: vec4<f32>;
    var spread: f32;
    var e: vec4<f32>;
    var subject: f32;
    var worn: f32;
    var col: vec4<f32>;
    var local: vec4<f32>;

    uv_1 = uv;
    let _e9 = glt_ratio;
    asp = vec2<f32>(_e9, 1f);
    let _e13 = glt_ratio;
    m = min(_e13, 1f);
    let _e19 = glt_hop(0.14f, 0.23f);
    h1_ = _e19;
    let _e23 = glt_hop(0.31f, 0.4f);
    h2_ = _e23;
    let _e27 = glt_hop(0.48f, 0.64f);
    h3_ = _e27;
    let _e33 = h1_;
    let _e36 = h2_;
    let _e40 = h3_;
    s = (glt_size * exp2((1.5563934f * (((0.12f * _e33) + (0.24f * _e36)) + (0.64f * _e40)))));
    let _e51 = asp;
    c_2 = (vec2<f32>(0.25f, -0.08f) * _e51);
    let _e54 = c_2;
    let _e60 = asp;
    let _e62 = h1_;
    c_2 = mix(_e54, (vec2<f32>(-0.23f, -0.1f) * _e60), vec2(_e62));
    let _e65 = c_2;
    let _e70 = asp;
    let _e72 = h2_;
    let _e76 = h3_;
    c_2 = (mix(_e65, (vec2<f32>(0.12f, -0.04f) * _e70), vec2(_e72)) * (1f - _e76));
    let _e81 = glt_hop(0.1f, 0.13f);
    let _e85 = glt_hop(0.13f, 0.15f);
    let _e90 = glt_hop(0.26f, 0.29f);
    let _e94 = glt_hop(0.29f, 0.32f);
    let _e101 = glt_hop(0.42f, 0.46f);
    let _e106 = glt_hop(0.46f, 0.5f);
    down = (((_e81 * (1f - _e85)) + (_e90 * (1f - _e94))) + ((1.5f * _e101) * (1f - _e106)));
    let _e112 = c_2;
    let _e114 = m;
    let _e117 = h1_;
    let _e120 = h1_;
    let _e124 = h2_;
    let _e127 = h2_;
    let _e132 = h3_;
    let _e135 = h3_;
    let _e140 = s;
    let _e142 = down;
    c_2.y = (_e112.y + ((glt_bounce * _e114) * (((((0.6f * _e117) * (1f - _e120)) + ((0.7f * _e124) * (1f - _e127))) + ((0.35f * _e132) * (1f - _e135))) - ((0.06f * _e140) * _e142))));
    let _e149 = glt_hop(0.52f, 0.68f);
    grow = _e149;
    let _e151 = s;
    let _e153 = m;
    let _e157 = glt_hop(0f, 0.09f);
    let _e160 = asp;
    let _e164 = m;
    let _e167 = grow;
    r = (_e151 * (((0.48f * _e153) * _e157) + (((0.53f * length(_e160)) - (0.48f * _e164)) * _e167)));
    let _e172 = uv_1;
    let _e176 = asp;
    let _e178 = c_2;
    d = (((_e172 - vec2(0.5f)) * _e176) - _e178);
    let _e181 = uv_1;
    let _e182 = glt_getFromColor(_e181);
    a_2 = _e182;
    let _e184 = d;
    let _e185 = r;
    w = (_e184 / vec2(max(_e185, 0.0001f)));
    let _e191 = w;
    rho = length(_e191);
    let _e194 = rho;
    if (_e194 >= 1f) {
        let _e197 = a_2;
        return _e197;
    }
    let _e198 = a_2;
    let _e199 = glt_pm(_e198);
    a_2 = _e199;
    let _e204 = down;
    let _e209 = s;
    k = (vec2<f32>(1f, (1f / (1f - (0.16f * _e204)))) / vec2(_e209));
    loop {
        let _e229 = i;
        if !((_e229 < glt_TAPS)) {
            break;
        }
        {
            let _e235 = z;
            let _e236 = w;
            g = (_e235 - _e236);
            let _e240 = g;
            let _e241 = g;
            q_2 = (1f / (dot(_e240, _e241) + 0.02f));
            let _e247 = r;
            let _e248 = z;
            let _e250 = k;
            let _e252 = glt_inside(((_e247 * _e248) * _e250));
            let _e253 = glt_getToColor(_e252);
            let _e254 = glt_pm(_e253);
            t_1 = _e254;
            let _e256 = F;
            let _e257 = q_2;
            let _e258 = c_2;
            let _e259 = r;
            let _e260 = z;
            let _e263 = glt_inside((_e258 + (_e259 * _e260)));
            let _e264 = glt_getFromColor(_e263);
            let _e265 = glt_pm(_e264);
            F = (_e256 + (_e257 * _e265));
            let _e268 = T;
            let _e269 = q_2;
            let _e270 = t_1;
            T = (_e268 + (_e269 * _e270));
            let _e273 = sq;
            let _e274 = q_2;
            let _e275 = t_1;
            let _e276 = t_1;
            sq = (_e273 + (_e274 * dot(_e275, _e276)));
            let _e280 = total;
            let _e281 = q_2;
            total = (_e280 + _e281);
            let _e283 = z;
            let _e289 = z;
            let _e296 = z;
            let _e302 = z;
            z = vec2<f32>(((_e283.x * 0.9009689f) - (_e289.y * 0.4338837f)), ((_e296.x * 0.4338837f) + (_e302.y * 0.9009689f)));
        }
        continuing {
            let _e232 = i;
            i = (_e232 + 1i);
        }
    }
    let _e310 = F;
    let _e311 = total;
    F = (_e310 / vec4(_e311));
    let _e314 = T;
    let _e315 = total;
    T = (_e314 / vec4(_e315));
    let _e318 = d;
    let _e319 = k;
    let _e321 = glt_inside((_e318 * _e319));
    let _e322 = glt_getToColor(_e321);
    let _e323 = glt_pm(_e322);
    b_2 = _e323;
    let _e325 = sq;
    let _e326 = total;
    let _e328 = T;
    let _e329 = T;
    spread = max(((_e325 / _e326) - dot(_e328, _e329)), 0f);
    let _e335 = b_2;
    let _e336 = T;
    e = (_e335 - _e336);
    let _e341 = e;
    let _e342 = e;
    let _e346 = spread;
    subject = smoothstep(0.3f, 1.1f, (dot(_e341, _e342) / (0.012f + (0.7f * _e346))));
    let _e352 = subject;
    let _e356 = spread;
    subject = mix(_e352, 1f, smoothstep(0.04f, 0.11f, _e356));
    let _e359 = subject;
    let _e363 = grow;
    let _e369 = grow;
    let _e372 = rho;
    subject = (mix(_e359, 1f, smoothstep(0.15f, 0.9f, _e363)) * (1f - smoothstep(mix(0.8f, 0.95f, _e369), 1f, _e372)));
    let _e378 = rho;
    let _e384 = glt_hop(0.6f, 1f);
    let _e391 = glt_hop(0.75f, 1f);
    worn = (smoothstep(0f, 0.7f, ((_e378 + 0.7f) - (1.7f * _e384))) * (1f - _e391));
    let _e395 = a_2;
    let _e396 = b_2;
    let _e397 = F;
    let _e398 = T;
    let _e400 = worn;
    let _e403 = subject;
    col = clamp(mix(_e395, (_e396 + ((_e397 - _e398) * _e400)), vec4(_e403)), vec4(0f), vec4(1f));
    let _e412 = col;
    if (_e412.w > 0f) {
        let _e416 = col;
        let _e418 = col;
        let _e424 = min((_e416.xyz / vec3(_e418.w)), vec3(1f));
        let _e425 = col;
        local = vec4<f32>(_e424.x, _e424.y, _e424.z, _e425.w);
    } else {
        local = vec4(0f);
    }
    let _e434 = local;
    return _e434;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
