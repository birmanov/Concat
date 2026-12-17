// SPDX-License-Identifier: MIT
// BokehDissolve from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_radius: f32 = 0.05f;

const glt_blades: i32 = 0i;

const glt_threshold: f32 = 0.7f;

const glt_intensity: f32 = 1f;

const glt_TAPS: i32 = 16i;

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

fn glt_hash12_(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e10 = p_5;
    p3_ = fract((vec3<f32>(_e10.xyx) * 0.1031f));
    let _e17 = p3_;
    let _e18 = p3_;
    let _e19 = p3_;
    p3_ = (_e17 + vec3(dot(_e18, (_e19.yzx + vec3(33.33f)))));
    let _e27 = p3_;
    let _e29 = p3_;
    let _e32 = p3_;
    return fract(((_e27.x + _e29.y) * _e32.z));
}

fn glt_highlight(c: vec4<f32>, t: f32) -> f32 {
    var c_1: vec4<f32>;
    var t_1: f32;
    var lum: f32;
    var h: f32;

    c_1 = c;
    t_1 = t;
    let _e12 = c_1;
    lum = dot(_e12.xyz, vec3<f32>(0.2126f, 0.7152f, 0.0722f));
    let _e20 = t_1;
    if (_e20 >= 1f) {
        return 0f;
    }
    let _e24 = t_1;
    let _e26 = lum;
    h = smoothstep(_e24, 1f, _e26);
    let _e29 = h;
    let _e30 = h;
    let _e32 = c_1;
    return ((_e29 * _e30) * _e32.w);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t_2: f32;
    var k: f32;
    var w: f32;
    var r: f32;
    var boost: f32;
    var local: f32;
    var n: f32;
    var local_1: f32;
    var sector: f32;
    var apothem: f32;
    var cell: vec2<f32>;
    var spin: f32;
    var jitter: f32;
    var useFrom: bool;
    var useTo: bool;
    var s0_: vec4<f32> = vec4(0f);
    var s1_: vec4<f32> = vec4(0f);
    var t0_: f32 = 0f;
    var t1_: f32 = 0f;
    var l0_: vec3<f32> = vec3(0f);
    var l1_: vec3<f32> = vec3(0f);
    var c_2: vec4<f32>;
    var h_1: f32;
    var wt: f32;
    var c_3: vec4<f32>;
    var h_2: f32;
    var wt_1: f32;
    var i: i32 = 0i;
    var fi: f32;
    var a: f32;
    var d: f32;
    var s: f32;
    var st: vec2<f32>;
    var c_4: vec4<f32>;
    var h_3: f32;
    var wt_2: f32;
    var c_5: vec4<f32>;
    var h_4: f32;
    var wt_3: f32;
    var local_2: vec4<f32>;
    var local_3: vec4<f32>;
    var b: vec4<f32>;
    var rgb: vec3<f32>;
    var light: vec3<f32>;

    uv_1 = uv;
    let _e12 = glt_progress;
    t_2 = (1f - abs(((2f * _e12) - 1f)));
    let _e19 = t_2;
    let _e20 = t_2;
    let _e24 = t_2;
    k = ((_e19 * _e20) * (3f - (2f * _e24)));
    let _e31 = glt_progress;
    w = smoothstep(0.35f, 0.65f, _e31);
    let _e34 = k;
    r = (glt_radius * _e34);
    let _e40 = k;
    boost = (12f * _e40);
    if false {
        local = 0f;
    } else {
        local = 0f;
    }
    let _e50 = local;
    n = _e50;
    let _e52 = n;
    if (_e52 > 0f) {
        let _e58 = n;
        local_1 = (6.2831855f / _e58);
    } else {
        local_1 = 1f;
    }
    let _e62 = local_1;
    sector = _e62;
    let _e65 = sector;
    apothem = cos((0.5f * _e65));
    let _e69 = uv_1;
    let _e70 = glt_ratio;
    cell = floor(((_e69 * vec2<f32>(_e70, 1f)) * 997f));
    let _e81 = cell;
    let _e82 = glt_hash12_(_e81);
    spin = (6.2831855f * _e82);
    let _e85 = cell;
    let _e89 = glt_hash12_((_e85 + vec2(17f)));
    jitter = _e89;
    let _e91 = w;
    useFrom = (_e91 < 1f);
    let _e95 = w;
    useTo = (_e95 > 0f);
    let _e115 = useFrom;
    if _e115 {
        {
            let _e116 = uv_1;
            let _e117 = glt_getFromColor(_e116);
            c_2 = _e117;
            let _e119 = c_2;
            let _e120 = glt_highlight(_e119, glt_threshold);
            h_1 = _e120;
            let _e123 = boost;
            let _e124 = h_1;
            wt = (1f + (_e123 * _e124));
            let _e128 = wt;
            let _e129 = c_2;
            let _e131 = c_2;
            let _e133 = (_e129.xyz * _e131.w);
            let _e134 = c_2;
            s0_ = (_e128 * vec4<f32>(_e133.x, _e133.y, _e133.z, _e134.w));
            let _e141 = wt;
            t0_ = _e141;
            let _e142 = h_1;
            let _e143 = c_2;
            l0_ = (_e142 * _e143.xyz);
        }
    }
    let _e146 = useTo;
    if _e146 {
        {
            let _e147 = uv_1;
            let _e148 = glt_getToColor(_e147);
            c_3 = _e148;
            let _e150 = c_3;
            let _e151 = glt_highlight(_e150, glt_threshold);
            h_2 = _e151;
            let _e154 = boost;
            let _e155 = h_2;
            wt_1 = (1f + (_e154 * _e155));
            let _e159 = wt_1;
            let _e160 = c_3;
            let _e162 = c_3;
            let _e164 = (_e160.xyz * _e162.w);
            let _e165 = c_3;
            s1_ = (_e159 * vec4<f32>(_e164.x, _e164.y, _e164.z, _e165.w));
            let _e172 = wt_1;
            t1_ = _e172;
            let _e173 = h_2;
            let _e174 = c_3;
            l1_ = (_e173 * _e174.xyz);
        }
    }
    loop {
        let _e179 = i;
        if !((_e179 < glt_TAPS)) {
            break;
        }
        {
            let _e185 = i;
            fi = f32(_e185);
            let _e188 = fi;
            let _e191 = spin;
            a = ((_e188 * 2.3999631f) + _e191);
            let _e194 = fi;
            let _e195 = jitter;
            d = sqrt(((_e194 + _e195) / 16f));
            let _e202 = n;
            if (_e202 > 0f) {
                {
                    let _e205 = a;
                    let _e206 = sector;
                    let _e212 = sector;
                    s = ((_e205 - (floor((_e205 / _e206)) * _e206)) - (0.5f * _e212));
                    let _e216 = d;
                    let _e217 = apothem;
                    let _e218 = s;
                    d = (_e216 * (_e217 / cos(_e218)));
                }
            }
            let _e222 = uv_1;
            let _e223 = r;
            let _e224 = d;
            let _e226 = a;
            let _e228 = glt_ratio;
            let _e230 = a;
            let _e235 = glt_mirror((_e222 + ((_e223 * _e224) * vec2<f32>((cos(_e226) / _e228), sin(_e230)))));
            st = _e235;
            let _e237 = useFrom;
            if _e237 {
                {
                    let _e238 = st;
                    let _e239 = glt_getFromColor(_e238);
                    c_4 = _e239;
                    let _e241 = c_4;
                    let _e242 = glt_highlight(_e241, glt_threshold);
                    h_3 = _e242;
                    let _e245 = boost;
                    let _e246 = h_3;
                    wt_2 = (1f + (_e245 * _e246));
                    let _e250 = s0_;
                    let _e251 = wt_2;
                    let _e252 = c_4;
                    let _e254 = c_4;
                    let _e256 = (_e252.xyz * _e254.w);
                    let _e257 = c_4;
                    s0_ = (_e250 + (_e251 * vec4<f32>(_e256.x, _e256.y, _e256.z, _e257.w)));
                    let _e265 = t0_;
                    let _e266 = wt_2;
                    t0_ = (_e265 + _e266);
                    let _e268 = l0_;
                    let _e269 = h_3;
                    let _e270 = c_4;
                    l0_ = (_e268 + (_e269 * _e270.xyz));
                }
            }
            let _e274 = useTo;
            if _e274 {
                {
                    let _e275 = st;
                    let _e276 = glt_getToColor(_e275);
                    c_5 = _e276;
                    let _e278 = c_5;
                    let _e279 = glt_highlight(_e278, glt_threshold);
                    h_4 = _e279;
                    let _e282 = boost;
                    let _e283 = h_4;
                    wt_3 = (1f + (_e282 * _e283));
                    let _e287 = s1_;
                    let _e288 = wt_3;
                    let _e289 = c_5;
                    let _e291 = c_5;
                    let _e293 = (_e289.xyz * _e291.w);
                    let _e294 = c_5;
                    s1_ = (_e287 + (_e288 * vec4<f32>(_e293.x, _e293.y, _e293.z, _e294.w)));
                    let _e302 = t1_;
                    let _e303 = wt_3;
                    t1_ = (_e302 + _e303);
                    let _e305 = l1_;
                    let _e306 = h_4;
                    let _e307 = c_5;
                    l1_ = (_e305 + (_e306 * _e307.xyz));
                }
            }
        }
        continuing {
            let _e182 = i;
            i = (_e182 + 1i);
        }
    }
    let _e311 = useFrom;
    if _e311 {
        let _e312 = s0_;
        let _e313 = t0_;
        local_2 = (_e312 / vec4(_e313));
    } else {
        local_2 = vec4(0f);
    }
    let _e319 = local_2;
    let _e320 = useTo;
    if _e320 {
        let _e321 = s1_;
        let _e322 = t1_;
        local_3 = (_e321 / vec4(_e322));
    } else {
        local_3 = vec4(0f);
    }
    let _e328 = local_3;
    let _e329 = w;
    b = mix(_e319, _e328, vec4(_e329));
    let _e333 = b;
    if (_e333.w <= 0f) {
        {
            return vec4(0f);
        }
    }
    let _e339 = b;
    let _e341 = b;
    rgb = (_e339.xyz / vec3(_e341.w));
    let _e346 = l0_;
    let _e347 = l1_;
    let _e348 = w;
    let _e351 = k;
    light = (mix(_e346, _e347, vec3(_e348)) * (((glt_intensity * _e351) * 4f) / 17f));
    let _e364 = rgb;
    let _e372 = light;
    rgb = (vec3(1f) - ((vec3(1f) - clamp(_e364, vec3(0f), vec3(1f))) * exp(-(_e372))));
    let _e378 = rgb;
    let _e379 = b;
    return vec4<f32>(_e378.x, _e378.y, _e378.z, _e379.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
