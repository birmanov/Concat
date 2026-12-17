// SPDX-License-Identifier: MIT
// Spectrum from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_saturation: f32 = 0.85f;

const glt_slit: f32 = 0.2f;

const glt_bow: f32 = 0.6f;

const glt_TAPS: i32 = 30i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_wavelength(l: f32) -> vec3<f32> {
    var l_1: f32;
    var a: vec3<f32>;
    var c: vec3<f32>;
    var v: f32;

    l_1 = l;
    let _e9 = l_1;
    a = ((vec3(_e9) - vec3<f32>(0.16f, 0.47f, 0.78f)) / vec3<f32>(0.25f, 0.22f, 0.21f));
    let _e22 = a;
    let _e24 = a;
    c = exp((-(_e22) * _e24));
    let _e28 = l_1;
    v = ((_e28 - 1f) / 0.12f);
    let _e35 = c;
    let _e38 = v;
    let _e40 = v;
    c.x = (_e35.x + (0.4f * exp((-(_e38) * _e40))));
    let _e45 = c;
    return (_e45 + vec3(0.004f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var e: f32;
    var d: f32;
    var w: f32;
    var dy: f32;
    var x: f32;
    var reach: f32;
    var D: f32;
    var lo: f32;
    var hi: f32;
    var m: f32;
    var cell: vec2<f32>;
    var jit: f32;
    var acc: vec4<f32> = vec4(0f);
    var sum: vec3<f32> = vec3(0f);
    var i: i32 = 0i;
    var l_2: f32;
    var at: vec2<f32>;
    var s: vec3<f32>;
    var c_1: vec4<f32>;
    var n: f32 = 30f;
    var alpha: f32;
    var white: vec3<f32>;
    var ray: vec3<f32>;
    var tint: vec3<f32>;
    var col: vec3<f32>;
    var rgb: vec3<f32>;
    var local: vec4<f32>;

    uv_1 = uv;
    let _e9 = glt_progress;
    p_4 = _e9;
    let _e13 = p_4;
    e = (1f - abs(((2f * _e13) - 1f)));
    let _e20 = e;
    let _e21 = e;
    let _e24 = e;
    e = (_e20 * (_e21 * (3f - (2f * _e24))));
    let _e29 = e;
    d = (pow(_e29, 2.4f) * 0.8f);
    let _e41 = d;
    w = (1f - _e41);
    let _e44 = uv_1;
    dy = (_e44.y - 0.5f);
    let _e49 = uv_1;
    let _e53 = d;
    let _e55 = w;
    let _e57 = dy;
    let _e59 = dy;
    let _e63 = p_4;
    x = ((_e49.x - 0.5f) + ((((glt_bow * _e53) * _e55) * _e57) * (_e59 + (0.8f * (1f - (2f * _e63))))));
    let _e72 = w;
    let _e75 = d;
    let _e80 = d;
    reach = ((0.5f * _e72) + ((0.6f * _e75) * (1f - smoothstep(0.1f, 0.5f, _e80))));
    let _e86 = d;
    D = max(_e86, 0.0001f);
    let _e90 = x;
    let _e91 = reach;
    let _e93 = D;
    lo = clamp((((_e90 - _e91) / _e93) + 0.5f), 0f, 0.97f);
    let _e101 = x;
    let _e102 = reach;
    let _e104 = D;
    hi = clamp((((_e101 + _e102) / _e104) + 0.5f), 0.03f, 1f);
    let _e114 = p_4;
    m = ((smoothstep(0.43f, 0.57f, _e114) * 1.02f) - 0.01f);
    let _e121 = uv_1;
    let _e122 = glt_ratio;
    cell = floor(((_e121 * vec2<f32>(_e122, 1f)) * 720f));
    let _e131 = cell;
    let _e143 = d;
    jit = ((fract((52.982918f * fract(dot(_e131, vec2<f32>(0.06711056f, 0.00583715f))))) - 0.5f) * smoothstep(0f, 0.2f, _e143));
    loop {
        let _e155 = i;
        if !((_e155 < glt_TAPS)) {
            break;
        }
        {
            let _e161 = lo;
            let _e162 = hi;
            let _e163 = i;
            let _e167 = jit;
            l_2 = mix(_e161, _e162, (((f32(_e163) + 0.5f) + _e167) / 30f));
            let _e174 = x;
            let _e175 = d;
            let _e176 = l_2;
            let _e181 = w;
            let _e185 = uv_1;
            at = vec2<f32>((((_e174 - (_e175 * (_e176 - 0.5f))) / _e181) + 0.5f), _e185.y);
            let _e192 = at;
            at.x = (1f - abs((1f - (_e192.x - (floor((_e192.x / 2f)) * 2f)))));
            let _e202 = l_2;
            let _e203 = glt_wavelength(_e202);
            s = _e203;
            let _e206 = i;
            let _e213 = m;
            if (fract(((f32(_e206) * 0.618034f) + 0.31f)) < _e213) {
                let _e215 = at;
                let _e216 = glt_getToColor(_e215);
                c_1 = _e216;
            } else {
                let _e217 = at;
                let _e218 = glt_getFromColor(_e217);
                c_1 = _e218;
            }
            let _e219 = acc;
            let _e220 = c_1;
            let _e222 = c_1;
            let _e225 = s;
            let _e226 = ((_e220.xyz * _e222.w) * _e225);
            let _e227 = c_1;
            acc = (_e219 + vec4<f32>(_e226.x, _e226.y, _e226.z, _e227.w));
            let _e234 = sum;
            let _e235 = s;
            sum = (_e234 + _e235);
        }
        continuing {
            let _e158 = i;
            i = (_e158 + 1i);
        }
    }
    let _e240 = acc;
    let _e242 = n;
    alpha = (_e240.w / _e242);
    let _e245 = acc;
    let _e247 = sum;
    white = (_e245.xyz / _e247);
    let _e250 = white;
    let _e251 = white;
    let _e257 = d;
    let _e259 = d;
    ray = mix(_e250, vec3(dot(_e251, vec3(0.333f))), vec3(((0.7f * _e257) * _e259)));
    let _e264 = sum;
    let _e265 = n;
    tint = (_e264 / vec3(_e265));
    let _e269 = tint;
    let _e270 = tint;
    let _e274 = tint;
    let _e276 = tint;
    let _e279 = tint;
    col = (_e269 / vec3(mix(dot(_e270, vec3(0.333f)), max(max(_e274.x, _e276.y), _e279.z), 0.6f)));
    let _e287 = col;
    let _e292 = hi;
    let _e293 = lo;
    col = mix(_e287, vec3(1f), vec3(smoothstep(0.5f, 1f, (_e292 - _e293))));
    let _e298 = white;
    let _e299 = ray;
    let _e302 = col;
    let _e308 = col;
    let _e310 = d;
    let _e312 = alpha;
    let _e317 = d;
    rgb = mix(_e298, ((_e299 * (vec3(0.2f) + (1.2f * _e302))) + (((0.1f * _e308) * _e310) * _e312)), vec3((glt_saturation * smoothstep(0f, 0.45f, _e317))));
    let _e323 = alpha;
    if (_e323 > 0f) {
        let _e326 = rgb;
        let _e327 = alpha;
        let _e332 = min((_e326 / vec3(_e327)), vec3(1f));
        let _e333 = alpha;
        local = vec4<f32>(_e332.x, _e332.y, _e332.z, _e333);
    } else {
        local = vec4(0f);
    }
    let _e341 = local;
    return _e341;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
