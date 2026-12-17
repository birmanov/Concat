// SPDX-License-Identifier: MIT
// Quicksilver from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_chrome: f32 = 0.85f;

const glt_beadSize: f32 = 1f;

const glt_shadow: f32 = 0.5f;

const glt_BEADS: i32 = 15i;

const glt_K: f32 = 22f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e12 = v_1;
    let _e14 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e12 - (floor((_e12 / _e14)) * _e14)))));
}

fn glt_hash(i: f32) -> vec2<f32> {
    var i_1: f32;
    var q: vec3<f32>;

    i_1 = i;
    let _e10 = i_1;
    q = fract((vec3((_e10 + 3.7f)) * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e21 = q;
    let _e22 = q;
    let _e23 = q;
    q = (_e21 + vec3(dot(_e22, (_e23.yzx + vec3(33.33f)))));
    let _e31 = q;
    let _e33 = q;
    let _e36 = q;
    return fract(((_e31.xx + _e33.yz) * _e36.zy));
}

fn glt_pm(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e10 = c_1;
    let _e12 = c_1;
    let _e14 = (_e10.xyz * _e12.w);
    let _e15 = c_1;
    return vec4<f32>(_e14.x, _e14.y, _e14.z, _e15.w);
}

fn glt_mercury(q_1: vec2<f32>, asp: vec2<f32>) -> vec4<f32> {
    var q_2: vec2<f32>;
    var asp_1: vec2<f32>;
    var p_4: f32;
    var sum: f32 = 0.000000001f;
    var acc: vec3<f32> = vec3(0f);
    var i_2: i32 = 0i;
    var fi: f32;
    var h: vec2<f32>;
    var a: f32;
    var home: vec2<f32>;
    var at: f32;
    var g: f32;
    var twist: f32;
    var c_2: vec2<f32>;
    var born: f32;
    var r: f32;
    var s: f32;
    var d: vec2<f32>;
    var l: f32;
    var w: f32;

    q_2 = q_1;
    asp_1 = asp;
    let _e12 = glt_progress;
    p_4 = _e12;
    loop {
        let _e21 = i_2;
        if !((_e21 < glt_BEADS)) {
            break;
        }
        {
            let _e27 = i_2;
            fi = f32(_e27);
            let _e30 = fi;
            let _e31 = glt_hash(_e30);
            h = _e31;
            let _e34 = fi;
            a = ((2.39996f * _e34) + 0.8f);
            let _e40 = asp_1;
            let _e42 = fi;
            let _e50 = a;
            let _e52 = a;
            home = (((0.53f * _e40) * sqrt(((_e42 + 0.4f) / 15f))) * vec2<f32>(cos(_e50), sin(_e52)));
            let _e59 = home;
            let _e64 = h;
            at = ((0.2f + (0.3f * length(_e59))) + (0.12f * _e64.y));
            let _e69 = p_4;
            let _e70 = at;
            g = clamp(((_e69 - _e70) / 0.42f), 0f, 1f);
            let _e78 = g;
            let _e79 = g;
            let _e82 = g;
            g = (_e78 * (_e79 * (1.5f - (0.5f * _e82))));
            let _e88 = g;
            let _e91 = g;
            twist = ((0.9f * _e88) * (1f - _e91));
            let _e95 = home;
            let _e97 = g;
            let _e100 = twist;
            let _e101 = home;
            let _e104 = home;
            c_2 = ((_e95 * (1f - _e97)) + (_e100 * vec2<f32>(-(_e101.y), _e104.x)));
            let _e110 = c_2;
            let _e112 = p_4;
            let _e116 = h;
            let _e121 = p_4;
            let _e125 = h;
            c_2 = (_e110 + (0.012f * vec2<f32>(sin(((_e112 * 21f) + (6.28f * _e116.x))), cos(((_e121 * 17f) + (6.28f * _e125.y))))));
            let _e133 = p_4;
            let _e135 = h;
            born = clamp(((_e133 - (0.12f * _e135.x)) / 0.2f), 0f, 1f);
            let _e145 = born;
            let _e147 = born;
            born = (_e145 * (2f - _e147));
            let _e154 = h;
            let _e159 = born;
            r = mix(-0.06f, ((0.065f + (0.06f * _e154.y)) * glt_beadSize), _e159);
            let _e162 = i_2;
            if (_e162 == 0i) {
                {
                    let _e165 = c_2;
                    let _e169 = p_4;
                    c_2 = (_e165 * (1f - smoothstep(0.1f, 0.4f, _e169)));
                    let _e173 = p_4;
                    s = clamp(((_e173 - 0.2f) / 0.72f), 0f, 1f);
                    let _e182 = r;
                    let _e184 = asp_1;
                    let _e189 = s;
                    let _e191 = s;
                    let _e195 = s;
                    r = (_e182 + (((((0.5f * length(_e184)) + 0.5f) * _e189) * _e191) * (0.45f + (0.55f * _e195))));
                }
            }
            let _e200 = q_2;
            let _e201 = c_2;
            d = (_e200 - _e201);
            let _e204 = d;
            let _e205 = d;
            l = sqrt((dot(_e204, _e205) + 0.0004f));
            let _e211 = r;
            let _e214 = p_4;
            let _e219 = d;
            let _e222 = l;
            let _e225 = fi;
            let _e229 = born;
            let _e232 = p_4;
            r = (_e211 + (((0.004f * sin(((((3f * _e214) * 14f) + ((5f * _e219.x) / _e222)) + _e225))) * _e229) * (1f - _e232)));
            let _e236 = r;
            let _e237 = l;
            w = exp(clamp((glt_K * (_e236 - _e237)), -60f, 60f));
            let _e246 = sum;
            let _e247 = w;
            sum = (_e246 + _e247);
            let _e249 = acc;
            let _e250 = w;
            let _e251 = d;
            let _e252 = l;
            let _e254 = (_e251 / vec2(_e252));
            let _e255 = r;
            acc = (_e249 + (_e250 * vec3<f32>(_e254.x, _e254.y, max(_e255, 0f))));
        }
        continuing {
            let _e24 = i_2;
            i_2 = (_e24 + 1i);
        }
    }
    let _e263 = acc;
    let _e265 = sum;
    let _e267 = (_e263.xy / vec2(_e265));
    let _e268 = sum;
    let _e272 = acc;
    let _e274 = sum;
    return vec4<f32>(_e267.x, _e267.y, (-(log(_e268)) / glt_K), (_e272.z / _e274));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_5: f32;
    var asp_2: vec2<f32>;
    var q_3: vec2<f32>;
    var f: vec4<f32>;
    var d_1: f32;
    var m: f32;
    var calm: f32;
    var dome: f32;
    var s_1: f32;
    var slope: vec2<f32>;
    var lr: f32;
    var ring: vec2<f32>;
    var sl: f32;
    var n: vec3<f32>;
    var base: vec2<f32>;
    var at_1: vec2<f32>;
    var px: f32;
    var b: vec4<f32>;
    var bent: f32;
    var lum: f32;
    var sky: f32;
    var metal: vec3<f32>;
    var spec: f32;
    var a_1: vec4<f32>;
    var sd: f32;
    var c_3: vec4<f32>;
    var local: vec4<f32>;

    uv_1 = uv;
    let _e10 = glt_progress;
    p_5 = _e10;
    let _e12 = glt_ratio;
    let _e15 = glt_ratio;
    asp_2 = (vec2<f32>(_e12, 1f) / vec2(sqrt((_e15 / 1.6f))));
    let _e22 = uv_1;
    let _e26 = asp_2;
    q_3 = ((_e22 - vec2(0.5f)) * _e26);
    let _e29 = q_3;
    let _e30 = asp_2;
    let _e31 = glt_mercury(_e29, _e30);
    f = _e31;
    let _e33 = f;
    d_1 = _e33.z;
    let _e40 = d_1;
    m = (1f - smoothstep(-0.0015f, 0.0015f, _e40));
    let _e47 = p_5;
    calm = (1f - smoothstep(0.6f, 1f, _e47));
    let _e51 = f;
    dome = clamp(_e51.w, 0.03f, 0.2f);
    let _e58 = d_1;
    let _e59 = dome;
    s_1 = clamp((1f + (_e58 / _e59)), 0f, 1f);
    let _e66 = f;
    let _e68 = s_1;
    let _e70 = s_1;
    let _e74 = s_1;
    slope = ((((_e66.xy * _e68) * _e70) * (0.6f + (0.4f * _e74))) * 0.97f);
    let _e81 = q_3;
    lr = length(_e81);
    let _e84 = q_3;
    let _e85 = lr;
    ring = (_e84 / vec2(max(_e85, 0.001f)));
    let _e91 = slope;
    let _e92 = calm;
    let _e95 = f;
    let _e100 = s_1;
    let _e105 = ring;
    let _e106 = lr;
    let _e109 = p_5;
    let _e117 = lr;
    let _e121 = q_3;
    let _e125 = p_5;
    let _e130 = q_3;
    let _e134 = p_5;
    slope = (_e91 + ((((_e92 * smoothstep(0.1f, 0.4f, _e95.w)) * (1f - _e100)) * 0.13f) * (((_e105 * sin(((_e106 * 34f) - (_e109 * 60f)))) * smoothstep(0f, 0.3f, _e117)) + (0.5f * vec2<f32>(sin(((_e121.y * 13f) + (_e125 * 25f))), sin(((_e130.x * 11f) - (_e134 * 22f))))))));
    let _e144 = slope;
    let _e148 = p_5;
    slope = (_e144 * smoothstep(0f, 0.15f, (1f - _e148)));
    let _e152 = slope;
    let _e153 = slope;
    sl = dot(_e152, _e153);
    let _e156 = slope;
    let _e159 = sl;
    slope = (_e156 * min(1f, (0.97f / sqrt(max(_e159, 0.000001f)))));
    let _e166 = slope;
    let _e168 = slope;
    let _e169 = slope;
    n = vec3<f32>(_e166.x, _e166.y, sqrt(max((1f - dot(_e168, _e169)), 0f)));
    let _e181 = uv_1;
    let _e184 = f;
    base = mix(vec2(0.5f), _e181, vec2(smoothstep(0.1f, 0.3f, _e184.w)));
    let _e190 = base;
    let _e191 = n;
    let _e195 = n;
    at_1 = (_e190 + (_e191.xy * (0.4f + (0.16f * _e195.z))));
    let _e203 = n;
    px = (0.02f * length(_e203.xy));
    let _e209 = at_1;
    let _e210 = glt_mirror(_e209);
    let _e211 = glt_getToColor(_e210);
    let _e212 = glt_pm(_e211);
    let _e213 = at_1;
    let _e214 = px;
    let _e217 = glt_mirror((_e213 + vec2(_e214)));
    let _e218 = glt_getToColor(_e217);
    let _e219 = glt_pm(_e218);
    let _e221 = at_1;
    let _e222 = px;
    let _e225 = glt_mirror((_e221 - vec2(_e222)));
    let _e226 = glt_getToColor(_e225);
    let _e227 = glt_pm(_e226);
    let _e229 = at_1;
    let _e230 = px;
    let _e231 = px;
    let _e235 = glt_mirror((_e229 + vec2<f32>(_e230, -(_e231))));
    let _e236 = glt_getToColor(_e235);
    let _e237 = glt_pm(_e236);
    let _e239 = at_1;
    let _e240 = px;
    let _e242 = px;
    let _e245 = glt_mirror((_e239 + vec2<f32>(-(_e240), _e242)));
    let _e246 = glt_getToColor(_e245);
    let _e247 = glt_pm(_e246);
    b = (0.2f * ((((_e212 + _e219) + _e227) + _e237) + _e247));
    let _e253 = n;
    bent = smoothstep(0.1f, 0.75f, length(_e253.xy));
    let _e258 = b;
    lum = dot(_e258.xyz, vec3<f32>(0.3f, 0.59f, 0.11f));
    let _e267 = n;
    let _e270 = n;
    sky = ((2f * _e267.y) * _e270.z);
    let _e285 = lum;
    let _e287 = sky;
    let _e293 = b;
    metal = (mix(vec3<f32>(0.1f, 0.12f, 0.16f), vec3<f32>(0.96f, 0.98f, 1f), vec3(smoothstep(-0.1f, 1f, (_e285 + (0.35f * _e287))))) * _e293.w);
    let _e297 = b;
    let _e299 = b;
    let _e301 = metal;
    let _e304 = b;
    let _e309 = bent;
    let _e312 = mix(_e299.xyz, ((_e301 * 0.8f) + (_e304.xyz * 0.3f)), vec3((glt_chrome * _e309)));
    b.x = _e312.x;
    b.y = _e312.y;
    b.z = _e312.z;
    let _e319 = b;
    let _e321 = b;
    let _e327 = n;
    let _e333 = (_e321.xyz * (1f - (0.6f * smoothstep(0.85f, 0.97f, length(_e327.xy)))));
    b.x = _e333.x;
    b.y = _e333.y;
    b.z = _e333.z;
    let _e340 = n;
    spec = pow(max(dot(_e340, vec3<f32>(-0.4056161f, 0.5070201f, 0.7605302f)), 0f), 70f);
    let _e357 = b;
    let _e359 = b;
    let _e361 = spec;
    let _e366 = n;
    let _e371 = b;
    let _e375 = (_e359.xyz + vec3((((_e361 * 0.9f) * smoothstep(0.05f, 0.3f, length(_e366.xy))) * _e371.w)));
    b.x = _e375.x;
    b.y = _e375.y;
    b.z = _e375.z;
    let _e382 = uv_1;
    let _e383 = glt_getFromColor(_e382);
    let _e384 = glt_pm(_e383);
    a_1 = _e384;
    let _e386 = q_3;
    let _e392 = asp_2;
    let _e393 = glt_mercury((_e386 + vec2<f32>(-0.01f, 0.018f)), _e392);
    sd = _e393.z;
    let _e396 = a_1;
    let _e398 = a_1;
    let _e403 = f;
    let _e411 = sd;
    let _e416 = (_e398.xyz * (1f - ((glt_shadow * smoothstep(0.03f, 0.07f, _e403.w)) * (1f - smoothstep(-0.02f, 0.07f, _e411)))));
    a_1.x = _e416.x;
    a_1.y = _e416.y;
    a_1.z = _e416.z;
    let _e423 = a_1;
    let _e424 = b;
    let _e425 = m;
    c_3 = mix(_e423, _e424, vec4(_e425));
    let _e429 = c_3;
    if (_e429.w > 0f) {
        let _e433 = c_3;
        let _e435 = c_3;
        let _e441 = min((_e433.xyz / vec3(_e435.w)), vec3(1f));
        let _e442 = c_3;
        local = vec4<f32>(_e441.x, _e441.y, _e441.z, _e442.w);
    } else {
        local = vec4(0f);
    }
    let _e451 = local;
    return _e451;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
