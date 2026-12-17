// SPDX-License-Identifier: MIT
// HueDepth from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_span: f32 = 1.6f;

const glt_STEPS: i32 = 4i;

const glt_CELLS: f32 = 14f;

const glt_ZOOM: f32 = 2.2f;

const glt_FIRST: f32 = 0.08f;

const glt_FADE: f32 = 0.1f;

const glt_LAG: f32 = 0.25f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hueDepth(c: vec3<f32>) -> f32 {
    var c_1: vec3<f32>;
    var mx: f32;
    var mn: f32;
    var d: f32;
    var h: f32;
    var local: f32;
    var z: f32;
    var luma: f32;

    c_1 = c;
    let _e12 = c_1;
    let _e14 = c_1;
    let _e16 = c_1;
    mx = max(_e12.x, max(_e14.y, _e16.z));
    let _e21 = c_1;
    let _e23 = c_1;
    let _e25 = c_1;
    mn = min(_e21.x, min(_e23.y, _e25.z));
    let _e30 = mx;
    let _e31 = mn;
    d = (_e30 - _e31);
    let _e35 = mx;
    let _e36 = c_1;
    if (_e35 == _e36.x) {
        let _e39 = c_1;
        let _e41 = c_1;
        let _e44 = d;
        h = ((_e39.y - _e41.z) / (_e44 + 0.0001f));
    } else {
        let _e48 = mx;
        let _e49 = c_1;
        if (_e48 == _e49.y) {
            let _e52 = c_1;
            let _e54 = c_1;
            let _e57 = d;
            h = (((_e52.z - _e54.x) / (_e57 + 0.0001f)) + 2f);
        } else {
            let _e63 = c_1;
            let _e65 = c_1;
            let _e68 = d;
            h = (((_e63.x - _e65.y) / (_e68 + 0.0001f)) + 4f);
        }
    }
    let _e74 = h;
    h = fract(((_e74 / 6f) + 0.06f));
    let _e80 = h;
    if (_e80 < 0.72f) {
        let _e83 = h;
        local = (_e83 / 0.72f);
    } else {
        let _e87 = h;
        local = ((1f - _e87) / 0.28f);
    }
    let _e92 = local;
    z = _e92;
    let _e94 = c_1;
    luma = dot(_e94, vec3<f32>(0.299f, 0.587f, 0.114f));
    let _e102 = z;
    let _e105 = d;
    let _e106 = mx;
    let _e114 = luma;
    return (mix(0.5f, _e102, smoothstep(0.06f, 0.3f, (_e105 / (_e106 + 0.1f)))) + (0.2f * (0.5f - _e114)));
}

fn glt_rawDepth(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e12 = p_5;
    let _e18 = glt_getFromColor(clamp(_e12, vec2(0f), vec2(1f)));
    let _e20 = glt_hueDepth(_e18.xyz);
    return _e20;
}

fn glt_latticeDepth(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var R: vec2<f32>;
    var x: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e12 = glt_ratio;
    R = (vec2<f32>(_e12, 1f) * glt_CELLS);
    let _e17 = p_7;
    let _e18 = R;
    x = ((_e17 * _e18) - vec2(0.5f));
    let _e24 = x;
    i = floor(_e24);
    let _e27 = x;
    let _e28 = i;
    f = (_e27 - _e28);
    let _e31 = f;
    let _e32 = f;
    let _e36 = f;
    f = ((_e31 * _e32) * (vec2(3f) - (2f * _e36)));
    let _e41 = i;
    let _e45 = R;
    let _e47 = glt_rawDepth(((_e41 + vec2(0.5f)) / _e45));
    let _e48 = i;
    let _e53 = R;
    let _e55 = glt_rawDepth(((_e48 + vec2<f32>(1.5f, 0.5f)) / _e53));
    let _e56 = f;
    let _e59 = i;
    let _e64 = R;
    let _e66 = glt_rawDepth(((_e59 + vec2<f32>(0.5f, 1.5f)) / _e64));
    let _e67 = i;
    let _e71 = R;
    let _e73 = glt_rawDepth(((_e67 + vec2(1.5f)) / _e71));
    let _e74 = f;
    let _e77 = f;
    return mix(mix(_e47, _e55, _e56.x), mix(_e66, _e73, _e74.x), _e77.y);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var lo: f32 = 10f;
    var hi: f32 = -10f;
    var mean: f32 = 0f;
    var k: i32 = 0i;
    var z_1: f32;
    var rng: f32;
    var tmax: f32 = 2.65f;
    var t: f32;
    var q: vec2<f32>;
    var lag: f32;
    var cam: f32;
    var pace: f32 = 0.57f;
    var t0_: f32;
    var u0_: f32;
    var u1_: f32;
    var col: vec3<f32> = vec3(0f);
    var a: f32 = 0f;
    var acc: f32 = 0f;
    var uPrev: f32;
    var fPrev: f32 = 0f;
    var i_1: i32 = 0i;
    var u: f32;
    var p_8: vec2<f32>;
    var z_2: f32;
    var f_1: f32;
    var uh: f32;
    var leave: f32;
    var w: f32;
    var c_2: vec4<f32>;
    var m: vec2<f32>;
    var b: vec4<f32>;

    uv_1 = uv;
    loop {
        let _e21 = k;
        if !((_e21 < 9i)) {
            break;
        }
        {
            let _e28 = k;
            let _e29 = f32(_e28);
            let _e35 = k;
            let _e47 = glt_rawDepth(((vec2<f32>((_e29 - (floor((_e29 / 3f)) * 3f)), floor((f32(_e35) / 3f))) + vec2(0.5f)) / vec2(3f)));
            z_1 = _e47;
            let _e49 = lo;
            let _e50 = z_1;
            lo = min(_e49, _e50);
            let _e52 = hi;
            let _e53 = z_1;
            hi = max(_e52, _e53);
            let _e55 = mean;
            let _e56 = z_1;
            mean = (_e55 + (_e56 / 9f));
        }
        continuing {
            let _e25 = k;
            k = (_e25 + 1i);
        }
    }
    let _e60 = mean;
    let _e61 = lo;
    lo = mix(_e60, _e61, 0.9f);
    let _e64 = mean;
    let _e65 = hi;
    hi = mix(_e64, _e65, 0.9f);
    let _e68 = hi;
    let _e69 = lo;
    rng = max((_e68 - _e69), 0.15f);
    let _e75 = lo;
    let _e76 = hi;
    let _e78 = rng;
    lo = (0.5f * ((_e75 + _e76) - _e78));
    let _e85 = glt_progress;
    t = _e85;
    let _e87 = uv_1;
    q = (_e87 - vec2(0.5f));
    let _e92 = q;
    let _e93 = glt_ratio;
    let _e100 = glt_ratio;
    lag = ((glt_LAG * length((_e92 * vec2<f32>(_e93, 1f)))) / length(vec2<f32>((0.5f * _e100), 0.5f)));
    let _e107 = tmax;
    let _e114 = t;
    let _e118 = t;
    cam = (((_e107 * 0.54545456f) * _e114) * (0.65f + (0.35f * _e118)));
    let _e132 = t;
    let _e135 = lag;
    let _e137 = pace;
    let _e144 = tmax;
    t0_ = min((1f + (glt_span * clamp(((((_e132 - glt_FIRST) - glt_FADE) - _e135) / _e137), 0f, 1f))), _e144);
    let _e148 = t0_;
    u0_ = (1f / _e148);
    let _e152 = tmax;
    u1_ = (1f / _e152);
    let _e162 = u0_;
    uPrev = _e162;
    loop {
        let _e168 = i_1;
        if !((_e168 <= glt_STEPS)) {
            break;
        }
        {
            let _e174 = u0_;
            let _e175 = u1_;
            let _e176 = i_1;
            u = mix(_e174, _e175, (f32(_e176) / 4f));
            let _e184 = q;
            let _e186 = cam;
            let _e187 = u;
            p_8 = (vec2(0.5f) + (_e184 * (1f - (_e186 * _e187))));
            let _e194 = p_8;
            let _e195 = glt_latticeDepth(_e194);
            let _e196 = lo;
            let _e198 = rng;
            z_2 = clamp(((_e195 - _e196) / _e198), 0f, 1f);
            let _e205 = u;
            let _e208 = z_2;
            f_1 = ((1f / _e205) - (1f + (_e208 * glt_span)));
            let _e213 = i_1;
            let _e216 = fPrev;
            let _e220 = f_1;
            if (((_e213 > 0i) && (_e216 <= 0f)) && (_e220 > 0f)) {
                {
                    let _e224 = uPrev;
                    let _e225 = u;
                    let _e226 = fPrev;
                    let _e227 = fPrev;
                    let _e228 = f_1;
                    uh = mix(_e224, _e225, (_e226 / (_e227 - _e228)));
                    let _e233 = pace;
                    let _e235 = uh;
                    let _e245 = lag;
                    leave = ((glt_FIRST + (_e233 * clamp((((1f / _e235) - 1f) / glt_span), 0f, 1f))) + _e245);
                    let _e249 = leave;
                    let _e250 = leave;
                    let _e252 = t;
                    let _e256 = acc;
                    w = ((1f - smoothstep(_e249, (_e250 + glt_FADE), _e252)) * (1f - _e256));
                    let _e261 = q;
                    let _e263 = cam;
                    let _e264 = uh;
                    let _e270 = glt_getFromColor((vec2(0.5f) + (_e261 * (1f - (_e263 * _e264)))));
                    c_2 = _e270;
                    let _e272 = col;
                    let _e273 = w;
                    let _e274 = c_2;
                    col = (_e272 + (_e273 * _e274.xyz));
                    let _e278 = a;
                    let _e279 = w;
                    let _e280 = c_2;
                    a = (_e278 + (_e279 * _e280.w));
                    let _e284 = acc;
                    let _e285 = w;
                    acc = (_e284 + _e285);
                }
            }
            let _e287 = u;
            uPrev = _e287;
            let _e288 = f_1;
            fPrev = _e288;
        }
        continuing {
            let _e171 = i_1;
            i_1 = (_e171 + 1i);
        }
    }
    let _e290 = q;
    let _e295 = t;
    let _e298 = t;
    m = (vec2(0.5f) + (_e290 * mix(1.2f, 1f, (1f - ((1f - _e295) * (1f - _e298))))));
    let _e309 = m;
    let _e311 = vec2(2f);
    let _e321 = glt_getToColor((vec2(1f) - abs((vec2(1f) - (_e309 - (floor((_e309 / _e311)) * _e311))))));
    b = _e321;
    let _e323 = col;
    let _e325 = acc;
    let _e327 = b;
    let _e330 = (_e323 + ((1f - _e325) * _e327.xyz));
    let _e331 = a;
    let _e333 = acc;
    let _e335 = b;
    return vec4<f32>(_e330.x, _e330.y, _e330.z, (_e331 + ((1f - _e333) * _e335.w)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
