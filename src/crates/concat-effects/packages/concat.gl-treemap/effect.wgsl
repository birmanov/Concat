// SPDX-License-Identifier: MIT
// Treemap from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_gutter: f32 = 0.016f;

const glt_gutterColor: vec4<f32> = vec4<f32>(0.97f, 0.96f, 0.93f, 1f);

const glt_LEVELS: i32 = 3i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(n: f32) -> f32 {
    var n_1: f32;
    var p_4: vec3<f32>;

    n_1 = n;
    let _e8 = n_1;
    p_4 = fract((vec3(_e8) * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e17 = p_4;
    let _e18 = p_4;
    let _e19 = p_4;
    p_4 = (_e17 + vec3(dot(_e18, (_e19.yzx + vec3(33.33f)))));
    let _e27 = p_4;
    let _e29 = p_4;
    let _e32 = p_4;
    return fract(((_e27.x + _e29.y) * _e32.z));
}

fn glt_ease(t: f32) -> f32 {
    var t_1: f32;

    t_1 = t;
    let _e8 = t_1;
    t_1 = clamp(_e8, 0f, 1f);
    let _e12 = t_1;
    let _e13 = t_1;
    let _e17 = t_1;
    return ((_e12 * _e13) * (3f - (2f * _e17)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t_2: f32;
    var p_5: vec2<f32>;
    var lo: vec2<f32> = vec2(0f);
    var hi: vec2<f32>;
    var lo0_: vec2<f32>;
    var hi0_: vec2<f32>;
    var lo1_: vec2<f32>;
    var hi1_: vec2<f32>;
    var node: f32 = 1f;
    var edge: f32 = 1000f;
    var local: f32;
    var alongX: f32;
    var l: i32 = 0i;
    var ax: vec2<f32>;
    var r0_: f32;
    var r1_: f32;
    var k: f32;
    var r: f32;
    var c: f32;
    var c0_: f32;
    var c1_: f32;
    var d: f32;
    var ax_1: vec2<f32>;
    var start: f32;
    var s: f32;
    var flip: f32;
    var q: vec2<f32>;
    var a: f32;
    var d_1: f32;
    var af: f32;
    var at: f32;
    var qf: vec2<f32>;
    var qt: vec2<f32>;
    var local_1: vec4<f32>;
    var c_1: vec4<f32>;
    var env: f32;
    var g: f32;
    var aa: f32 = 0.0025f;
    var m: f32;

    uv_1 = uv;
    let _e8 = glt_progress;
    t_2 = _e8;
    let _e10 = uv_1;
    let _e11 = glt_ratio;
    p_5 = (_e10 * vec2<f32>(_e11, 1f));
    let _e19 = glt_ratio;
    hi = vec2<f32>(_e19, 1f);
    let _e23 = lo;
    lo0_ = _e23;
    let _e25 = hi;
    hi0_ = _e25;
    let _e27 = lo;
    lo1_ = _e27;
    let _e29 = hi;
    hi1_ = _e29;
    let _e35 = glt_ratio;
    if (_e35 >= 1f) {
        local = 0f;
    } else {
        local = 1f;
    }
    let _e41 = local;
    alongX = _e41;
    loop {
        let _e45 = l;
        if !((_e45 < glt_LEVELS)) {
            break;
        }
        {
            let _e52 = alongX;
            alongX = (1f - _e52);
            let _e54 = alongX;
            let _e56 = alongX;
            ax = vec2<f32>(_e54, (1f - _e56));
            let _e62 = node;
            let _e63 = glt_hash(_e62);
            r0_ = (0.22f + (0.56f * _e63));
            let _e69 = node;
            let _e72 = glt_hash((_e69 + 71f));
            r1_ = (0.22f + (0.56f * _e72));
            let _e78 = node;
            let _e81 = glt_hash((_e78 + 13f));
            k = (0.02f + (0.18f * _e81));
            let _e85 = r0_;
            let _e86 = r1_;
            let _e87 = t_2;
            let _e88 = k;
            let _e92 = glt_ease(((_e87 - _e88) / 0.78f));
            r = mix(_e85, _e86, _e92);
            let _e95 = lo;
            let _e96 = hi;
            let _e97 = r;
            let _e100 = ax;
            c = dot(mix(_e95, _e96, vec2(_e97)), _e100);
            let _e103 = lo0_;
            let _e104 = hi0_;
            let _e105 = r0_;
            let _e108 = ax;
            c0_ = dot(mix(_e103, _e104, vec2(_e105)), _e108);
            let _e111 = lo1_;
            let _e112 = hi1_;
            let _e113 = r1_;
            let _e116 = ax;
            c1_ = dot(mix(_e111, _e112, vec2(_e113)), _e116);
            let _e119 = p_5;
            let _e120 = ax;
            let _e122 = c;
            d = (dot(_e119, _e120) - _e122);
            let _e125 = edge;
            let _e126 = d;
            edge = min(_e125, abs(_e126));
            let _e129 = d;
            if (_e129 < 0f) {
                {
                    let _e132 = hi;
                    let _e133 = c;
                    let _e135 = ax;
                    hi = mix(_e132, vec2(_e133), _e135);
                    let _e137 = hi0_;
                    let _e138 = c0_;
                    let _e140 = ax;
                    hi0_ = mix(_e137, vec2(_e138), _e140);
                    let _e142 = hi1_;
                    let _e143 = c1_;
                    let _e145 = ax;
                    hi1_ = mix(_e142, vec2(_e143), _e145);
                    let _e148 = node;
                    node = (2f * _e148);
                }
            } else {
                {
                    let _e150 = lo;
                    let _e151 = c;
                    let _e153 = ax;
                    lo = mix(_e150, vec2(_e151), _e153);
                    let _e155 = lo0_;
                    let _e156 = c0_;
                    let _e158 = ax;
                    lo0_ = mix(_e155, vec2(_e156), _e158);
                    let _e160 = lo1_;
                    let _e161 = c1_;
                    let _e163 = ax;
                    lo1_ = mix(_e160, vec2(_e161), _e163);
                    let _e166 = node;
                    node = ((2f * _e166) + 1f);
                }
            }
        }
        continuing {
            let _e48 = l;
            l = (_e48 + 1i);
        }
    }
    let _e171 = alongX;
    alongX = (1f - _e171);
    let _e173 = alongX;
    let _e175 = alongX;
    ax_1 = vec2<f32>(_e173, (1f - _e175));
    let _e182 = node;
    let _e183 = (5f * _e182);
    start = (0.06f + (0.075f * (_e183 - (floor((_e183 / 8f)) * 8f))));
    let _e192 = t_2;
    let _e193 = start;
    let _e197 = glt_ease(((_e192 - _e193) / 0.3f));
    s = _e197;
    let _e200 = node;
    let _e203 = glt_hash((_e200 + 31f));
    flip = step(0.5f, _e203);
    let _e206 = p_5;
    let _e207 = lo;
    let _e209 = hi;
    let _e210 = lo;
    q = ((_e206 - _e207) / (_e209 - _e210));
    let _e214 = q;
    let _e215 = ax_1;
    a = dot(_e214, _e215);
    let _e218 = a;
    let _e220 = a;
    let _e222 = flip;
    a = mix(_e218, (1f - _e220), _e222);
    let _e224 = a;
    let _e226 = s;
    d_1 = (_e224 - (1f - _e226));
    let _e230 = edge;
    let _e231 = d_1;
    let _e233 = hi;
    let _e234 = lo;
    let _e236 = ax_1;
    edge = min(_e230, (abs(_e231) * dot((_e233 - _e234), _e236)));
    let _e240 = a;
    let _e242 = s;
    af = (_e240 / max((1f - _e242), 0.0001f));
    let _e248 = a;
    let _e251 = s;
    let _e253 = s;
    at = (((_e248 - 1f) + _e251) / max(_e253, 0.0001f));
    let _e258 = af;
    let _e260 = af;
    let _e262 = flip;
    af = mix(_e258, (1f - _e260), _e262);
    let _e264 = at;
    let _e266 = at;
    let _e268 = flip;
    at = mix(_e264, (1f - _e266), _e268);
    let _e270 = q;
    let _e271 = af;
    let _e273 = ax_1;
    qf = mix(_e270, vec2(_e271), _e273);
    let _e276 = q;
    let _e277 = at;
    let _e279 = ax_1;
    qt = mix(_e276, vec2(_e277), _e279);
    let _e282 = d_1;
    if (_e282 < 0f) {
        let _e285 = lo0_;
        let _e286 = qf;
        let _e287 = hi0_;
        let _e288 = lo0_;
        let _e292 = glt_ratio;
        let _e296 = glt_getFromColor(((_e285 + (_e286 * (_e287 - _e288))) / vec2<f32>(_e292, 1f)));
        local_1 = _e296;
    } else {
        let _e297 = lo1_;
        let _e298 = qt;
        let _e299 = hi1_;
        let _e300 = lo1_;
        let _e304 = glt_ratio;
        let _e308 = glt_getToColor(((_e297 + (_e298 * (_e299 - _e300))) / vec2<f32>(_e304, 1f)));
        local_1 = _e308;
    }
    let _e310 = local_1;
    c_1 = _e310;
    let _e312 = t_2;
    let _e315 = glt_ease((_e312 / 0.2f));
    let _e317 = t_2;
    let _e321 = glt_ease(((1f - _e317) / 0.2f));
    env = (_e315 * _e321);
    let _e327 = env;
    g = (0.008f * _e327);
    let _e332 = g;
    let _e333 = aa;
    let _e335 = g;
    let _e336 = aa;
    let _e338 = edge;
    let _e343 = aa;
    let _e344 = g;
    m = ((smoothstep((_e332 - _e333), (_e335 + _e336), _e338) + 1f) - smoothstep(0f, _e343, _e344));
    let _e348 = c_1;
    let _e349 = m;
    return mix(glt_gutterColor, _e348, vec4(clamp(_e349, 0f, 1f)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
