// SPDX-License-Identifier: MIT
// HandPlane from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_lanes: f32 = 4f;

const glt_seed: f32 = 3f;

const glt_PI: f32 = 3.1415927f;

const glt_AA: f32 = 0.00375f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_stride(n: f32) -> f32 {
    var n_1: f32;
    var local: f32;

    n_1 = n;
    let _e9 = n_1;
    if ((_e9 - (floor((_e9 / 3f)) * 3f)) == 0f) {
        local = 5f;
    } else {
        local = 3f;
    }
    let _e20 = local;
    return _e20;
}

fn glt_progressOf(lane: f32, n_2: f32) -> f32 {
    var lane_1: f32;
    var n_3: f32;
    var start: f32;
    var f: f32;

    lane_1 = lane;
    n_3 = n_2;
    let _e11 = lane_1;
    let _e12 = n_3;
    let _e13 = glt_stride(_e12);
    let _e15 = ((_e11 * _e13) + glt_seed);
    let _e16 = n_3;
    let _e21 = n_3;
    start = (((_e15 - (floor((_e15 / _e16)) * _e16)) / max((_e21 - 1f), 1f)) * 0.42f);
    let _e30 = glt_progress;
    let _e31 = start;
    f = clamp(((_e30 - _e31) / 0.58f), 0f, 1f);
    let _e39 = f;
    let _e40 = f;
    let _e41 = f;
    let _e45 = f;
    return mix(_e39, ((_e40 * _e41) * (3f - (2f * _e45))), 0.5f);
}

fn glt_bandOf(lane_2: f32, uv: vec2<f32>, n_4: f32) -> f32 {
    var lane_3: f32;
    var uv_1: vec2<f32>;
    var n_5: f32;
    var by: f32;
    var m: f32;

    lane_3 = lane_2;
    uv_1 = uv;
    n_5 = n_4;
    let _e13 = uv_1;
    let _e15 = n_5;
    let _e17 = lane_3;
    by = (((((_e13.y * _e15) - _e17) - 0.5f) / 1.2f) + 0.5f);
    let _e27 = uv_1;
    let _e29 = glt_ratio;
    let _e33 = lane_3;
    m = (0.03f * sin((((_e27.x * _e29) * 23f) + (_e33 * 5f))));
    let _e40 = m;
    let _e43 = m;
    let _e44 = by;
    let _e46 = m;
    let _e49 = m;
    let _e51 = by;
    return (smoothstep((_e40 - 0.03f), _e43, _e44) * smoothstep((_e46 - 0.03f), _e49, (1f - _e51)));
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var n_6: f32 = 4f;
    var own: f32;
    var local_1: f32;
    var nb: f32;
    var lo: f32;
    var hi: f32;
    var s: f32;
    var px: f32;
    var rmax: f32;
    var cut: f32 = 0f;
    var col: vec4<f32> = vec4(0f);
    var cv: f32 = 0f;
    var shadow: f32 = 0f;
    var k: i32 = 0i;
    var local_2: f32;
    var lane_4: f32;
    var e: f32;
    var X: f32;
    var r: f32;
    var band: f32;
    var live: f32;
    var d: f32;
    var u: f32;
    var a: f32;
    var sx: f32;
    var c: vec4<f32>;
    var cov: f32;
    var local_3: vec4<f32>;
    var back: vec4<f32>;

    uv_3 = uv_2;
    let _e14 = uv_3;
    let _e16 = n_6;
    let _e19 = n_6;
    own = min(floor((_e14.y * _e16)), (_e19 - 1f));
    let _e24 = own;
    let _e25 = uv_3;
    let _e27 = n_6;
    if (fract((_e25.y * _e27)) < 0.5f) {
        local_1 = -1f;
    } else {
        local_1 = 1f;
    }
    let _e36 = local_1;
    nb = (_e24 + _e36);
    let _e39 = own;
    let _e40 = nb;
    lo = min(_e39, _e40);
    let _e43 = own;
    let _e44 = nb;
    hi = max(_e43, _e44);
    let _e47 = lo;
    let _e48 = n_6;
    let _e49 = glt_stride(_e48);
    let _e51 = ((_e47 * _e49) + glt_seed);
    let _e52 = n_6;
    let _e57 = hi;
    let _e58 = n_6;
    let _e59 = glt_stride(_e58);
    let _e61 = ((_e57 * _e59) + glt_seed);
    let _e62 = n_6;
    if ((_e51 - (floor((_e51 / _e52)) * _e52)) > (_e61 - (floor((_e61 / _e62)) * _e62))) {
        {
            let _e68 = lo;
            s = _e68;
            let _e70 = hi;
            lo = _e70;
            let _e71 = s;
            hi = _e71;
        }
    }
    let _e72 = uv_3;
    let _e74 = glt_ratio;
    px = (_e72.x * _e74);
    let _e78 = n_6;
    rmax = (0.6f / _e78);
    loop {
        let _e92 = k;
        if !((_e92 < 2i)) {
            break;
        }
        {
            let _e99 = k;
            if (_e99 == 0i) {
                let _e102 = lo;
                local_2 = _e102;
            } else {
                let _e103 = hi;
                local_2 = _e103;
            }
            let _e105 = local_2;
            lane_4 = _e105;
            let _e107 = lane_4;
            let _e110 = lane_4;
            let _e111 = n_6;
            if ((_e107 < 0f) || (_e110 > (_e111 - 1f))) {
                continue;
            }
            let _e116 = lane_4;
            let _e117 = n_6;
            let _e118 = glt_progressOf(_e116, _e117);
            e = _e118;
            let _e122 = rmax;
            let _e124 = glt_ratio;
            let _e126 = rmax;
            let _e131 = e;
            X = mix((-0.9f * _e122), ((_e124 + (2f * _e126)) + 0.01f), _e131);
            let _e134 = rmax;
            let _e137 = X;
            let _e138 = glt_ratio;
            r = (_e134 * (0.4f + (0.6f * sqrt(clamp((_e137 / _e138), 0f, 1f)))));
            let _e148 = lane_4;
            let _e149 = uv_3;
            let _e150 = n_6;
            let _e151 = glt_bandOf(_e148, _e149, _e150);
            band = _e151;
            let _e153 = cut;
            let _e154 = band;
            let _e157 = X;
            let _e158 = r;
            let _e160 = px;
            cut = max(_e153, (_e154 * smoothstep(-0.00375f, glt_AA, ((_e157 - _e158) - _e160))));
            let _e165 = e;
            let _e167 = e;
            live = ((_e165 * (1f - _e167)) * 4f);
            let _e173 = px;
            let _e174 = X;
            d = (_e173 - _e174);
            let _e177 = shadow;
            let _e178 = band;
            let _e179 = live;
            let _e183 = d;
            let _e189 = d;
            shadow = max(_e177, ((((_e178 * _e179) * smoothstep(0.08f, 0f, _e183)) * smoothstep(-0.02f, 0f, _e189)) * 0.45f));
            let _e195 = px;
            let _e196 = X;
            let _e197 = r;
            let _e200 = r;
            u = ((_e195 - (_e196 - _e197)) / _e200);
            let _e203 = u;
            a = asin(clamp(_e203, -1f, 1f));
            let _e210 = X;
            let _e211 = r;
            let _e213 = r;
            let _e214 = a;
            let _e223 = glt_ratio;
            sx = abs((((_e210 - _e211) - ((_e213 * (_e214 + 1.5707964f)) * 2.2f)) / _e223));
            let _e229 = sx;
            let _e233 = uv_3;
            let _e236 = glt_getFromColor(vec2<f32>((1f - abs((1f - _e229))), _e233.y));
            c = _e236;
            let _e238 = c;
            let _e240 = c;
            let _e245 = u;
            let _e246 = u;
            let _e254 = (_e240.xyz * (0.35f + (0.8f * sqrt(max((1f - (_e245 * _e246)), 0f)))));
            c.x = _e254.x;
            c.y = _e254.y;
            c.z = _e254.z;
            let _e261 = c;
            let _e263 = c;
            let _e267 = u;
            let _e280 = (_e263.xyz + vec3((0.25f * pow(max((1f - (abs((_e267 + 0.4f)) * 2.5f)), 0f), 2f))));
            c.x = _e280.x;
            c.y = _e280.y;
            c.z = _e280.z;
            let _e292 = r;
            let _e296 = u;
            let _e300 = band;
            cov = ((1f - smoothstep((1f - (0.0075f / _e292)), 1f, abs(_e296))) * _e300);
            let _e303 = cv;
            if (_e303 > 0f) {
                let _e306 = col;
                let _e307 = c;
                let _e308 = cov;
                local_3 = mix(_e306, _e307, vec4(_e308));
            } else {
                let _e311 = c;
                local_3 = _e311;
            }
            let _e313 = local_3;
            col = _e313;
            let _e314 = cv;
            let _e315 = cov;
            cv = max(_e314, _e315);
        }
        continuing {
            let _e96 = k;
            k = (_e96 + 1i);
        }
    }
    let _e317 = uv_3;
    let _e318 = glt_getFromColor(_e317);
    let _e319 = uv_3;
    let _e320 = glt_getToColor(_e319);
    let _e321 = cut;
    back = mix(_e318, _e320, vec4(_e321));
    let _e325 = back;
    let _e327 = back;
    let _e330 = shadow;
    let _e332 = (_e327.xyz * (1f - _e330));
    back.x = _e332.x;
    back.y = _e332.y;
    back.z = _e332.z;
    let _e339 = back;
    let _e340 = col;
    let _e341 = cv;
    return mix(_e339, _e340, vec4(_e341));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
