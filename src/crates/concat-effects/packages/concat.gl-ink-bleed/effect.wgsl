// SPDX-License-Identifier: MIT
// InkBleed from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_drops: f32 = 4f;

const glt_tendrils: f32 = 0.7f;

const glt_rim: f32 = 0.5f;

const glt_seed: f32 = 3f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e9 = p_5;
    p3_ = fract((vec3<f32>(_e9.xyx) * 0.1031f));
    let _e16 = p3_;
    let _e17 = p3_;
    let _e18 = p3_;
    p3_ = (_e16 + vec3(dot(_e17, (_e18.yzx + vec3(33.33f)))));
    let _e26 = p3_;
    let _e28 = p3_;
    let _e31 = p3_;
    return fract(((_e26.x + _e28.y) * _e31.z));
}

fn glt_vnoise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e9 = p_7;
    i = floor(_e9);
    let _e12 = p_7;
    f = fract(_e12);
    let _e15 = f;
    let _e16 = f;
    let _e20 = f;
    f = ((_e15 * _e16) * (vec2(3f) - (2f * _e20)));
    let _e25 = i;
    let _e26 = glt_hash(_e25);
    let _e27 = i;
    let _e32 = glt_hash((_e27 + vec2<f32>(1f, 0f)));
    let _e33 = f;
    let _e36 = i;
    let _e41 = glt_hash((_e36 + vec2<f32>(0f, 1f)));
    let _e42 = i;
    let _e47 = glt_hash((_e42 + vec2<f32>(1f, 1f)));
    let _e48 = f;
    let _e51 = f;
    return mix(mix(_e26, _e32, _e33.x), mix(_e41, _e47, _e48.x), _e51.y);
}

fn glt_fbm(p_8: vec2<f32>) -> f32 {
    var p_9: vec2<f32>;
    var v: f32 = 0f;
    var a: f32 = 0.5f;
    var i_1: i32 = 0i;

    p_9 = p_8;
    loop {
        let _e15 = i_1;
        if !((_e15 < 4i)) {
            break;
        }
        {
            let _e22 = v;
            let _e23 = a;
            let _e24 = p_9;
            let _e25 = glt_vnoise(_e24);
            v = (_e22 + (_e23 * _e25));
            let _e36 = p_9;
            p_9 = ((mat2x2<f32>(vec2<f32>(1.6f, 1.2f), vec2<f32>(-1.2f, 1.6f)) * _e36) + vec2(7.3f));
            let _e41 = a;
            a = (_e41 * 0.5f);
        }
        continuing {
            let _e19 = i_1;
            i_1 = (_e19 + 1i);
        }
    }
    let _e44 = v;
    return (_e44 / 0.9375f);
}

fn glt_fold(p_10: vec2<f32>) -> vec2<f32> {
    var p_11: vec2<f32>;

    p_11 = p_10;
    let _e11 = p_11;
    let _e13 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e11 - (floor((_e11 / _e13)) * _e13)))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_12: f32;
    var q: vec2<f32>;
    var o: vec2<f32> = vec2<f32>(9.299999f, 5.1000004f);
    var sq: vec2<f32>;
    var w1_: vec2<f32>;
    var w2_: vec2<f32>;
    var swirl: f32;
    var flow: vec2<f32>;
    var amp: f32 = 0.295f;
    var n: f32 = 4f;
    var rimW: f32 = 0.1f;
    var feather: f32 = 0.05f;
    var margin: f32;
    var f_1: f32 = -1000f;
    var fs: f32 = -1000f;
    var i_2: i32 = 0i;
    var fi: f32;
    var hs: vec2<f32>;
    var c: vec2<f32>;
    var start: f32;
    var s: f32;
    var m: vec2<f32>;
    var far: f32;
    var s3_: f32;
    var r: f32;
    var reach: f32;
    var g: f32;
    var aa: f32 = 0.003f;
    var inside: f32;
    var wisp: f32;
    var soft: f32;
    var haze: f32;
    var cover: f32;
    var edge: f32;
    var to: vec4<f32>;

    uv_1 = uv;
    let _e9 = glt_progress;
    p_12 = _e9;
    let _e11 = uv_1;
    let _e13 = glt_ratio;
    let _e15 = uv_1;
    q = vec2<f32>((_e11.x * _e13), _e15.y);
    let _e27 = q;
    let _e30 = o;
    sq = ((_e27 * 2.2f) + _e30);
    let _e33 = sq;
    let _e36 = p_12;
    let _e40 = glt_fbm((_e33 + vec2<f32>(0f, (0.6f * _e36))));
    let _e41 = sq;
    let _e47 = p_12;
    let _e52 = glt_fbm(((_e41 + vec2<f32>(5.2f, 1.3f)) - vec2<f32>((0.5f * _e47), 0f)));
    w1_ = vec2<f32>(_e40, _e52);
    let _e55 = sq;
    let _e57 = w1_;
    let _e64 = glt_fbm(((_e55 + (3f * _e57)) + vec2<f32>(1.7f, 9.2f)));
    let _e65 = sq;
    let _e67 = w1_;
    let _e74 = glt_fbm(((_e65 + (3f * _e67)) + vec2<f32>(8.3f, 2.8f)));
    w2_ = vec2<f32>(_e64, _e74);
    let _e77 = sq;
    let _e81 = w2_;
    let _e84 = glt_fbm(((_e77 * 0.8f) + (2.5f * _e81)));
    swirl = (_e84 - 0.5f);
    let _e88 = w2_;
    flow = (_e88 - vec2(0.5f));
    let _e112 = amp;
    let _e114 = rimW;
    margin = (((1.2f * _e112) + _e114) + 0.08f);
    loop {
        let _e127 = i_2;
        if !((_e127 < 8i)) {
            break;
        }
        {
            let _e134 = i_2;
            fi = f32(_e134);
            let _e137 = fi;
            let _e138 = n;
            if (_e137 < _e138) {
                {
                    let _e140 = fi;
                    let _e144 = fi;
                    hs = vec2<f32>(((_e140 * 7.13f) + glt_seed), ((_e144 * 3.71f) - glt_seed));
                    let _e152 = hs;
                    let _e153 = glt_hash(_e152);
                    let _e155 = glt_ratio;
                    let _e159 = hs;
                    let _e163 = glt_hash((_e159 + vec2(19.7f)));
                    c = vec2<f32>((mix(0.15f, 0.85f, _e153) * _e155), mix(0.15f, 0.85f, _e163));
                    let _e168 = fi;
                    let _e170 = n;
                    start = ((0.2f * _e168) / _e170);
                    let _e173 = p_12;
                    let _e174 = start;
                    let _e177 = start;
                    s = clamp(((_e173 - _e174) / (1f - _e177)), 0f, 1f);
                    let _e184 = c;
                    let _e185 = glt_ratio;
                    let _e188 = c;
                    m = max(_e184, (vec2<f32>(_e185, 1f) - _e188));
                    let _e192 = m;
                    let _e194 = margin;
                    far = (length(_e192) + _e194);
                    let _e197 = s;
                    let _e198 = s;
                    let _e200 = s;
                    s3_ = ((_e197 * _e198) * _e200);
                    let _e203 = far;
                    let _e206 = s;
                    let _e210 = s3_;
                    let _e212 = s3_;
                    r = ((((_e203 + 0.02f) * _e206) * (0.35f + ((0.65f * _e210) * _e212))) - 0.02f);
                    let _e219 = amp;
                    let _e221 = r;
                    reach = (_e219 * min(1f, (max(_e221, 0f) * 5f)));
                    let _e229 = r;
                    let _e230 = q;
                    let _e231 = c;
                    let _e234 = reach;
                    let _e236 = flow;
                    let _e241 = reach;
                    let _e244 = swirl;
                    g = ((_e229 - length(((_e230 - _e231) + ((1.3f * _e234) * _e236)))) + ((_e241 * 0.9f) * _e244));
                    let _e248 = f_1;
                    let _e249 = g;
                    f_1 = max(_e248, _e249);
                    let _e251 = fs;
                    let _e252 = g;
                    let _e256 = s;
                    fs = max(_e251, (_e252 - (0.15f * (1f - min(1f, (_e256 * 12f))))));
                }
            }
        }
        continuing {
            let _e131 = i_2;
            i_2 = (_e131 + 1i);
        }
    }
    let _e266 = aa;
    let _e268 = aa;
    let _e269 = f_1;
    inside = smoothstep(-(_e266), _e268, _e269);
    let _e275 = sq;
    let _e279 = w2_;
    let _e282 = glt_fbm(((_e275 * 2f) + (5f * _e279)));
    wisp = (1f - smoothstep(0f, 0.08f, abs((_e282 - 0.5f))));
    let _e289 = feather;
    let _e292 = fs;
    let _e296 = wisp;
    soft = (smoothstep(-(_e289), 0f, _e292) * (0.35f + (0.4f * _e296)));
    let _e302 = wisp;
    let _e307 = fs;
    haze = ((0.35f * _e302) * (1f - smoothstep(0f, 0.1f, -(_e307))));
    let _e313 = inside;
    let _e314 = soft;
    let _e315 = haze;
    cover = max(_e313, max(_e314, _e315));
    let _e321 = rimW;
    let _e322 = f_1;
    edge = (1f - smoothstep(0f, _e321, _e322));
    let _e326 = uv_1;
    let _e328 = edge;
    let _e330 = flow;
    let _e332 = glt_ratio;
    let _e337 = glt_fold((_e326 - (((0.015f * _e328) * _e330) / vec2<f32>(_e332, 1f))));
    let _e338 = glt_getToColor(_e337);
    to = _e338;
    let _e340 = to;
    let _e342 = to;
    let _e344 = to;
    let _e346 = to;
    let _e351 = edge;
    let _e354 = mix(_e342.xyz, ((_e344.xyz * _e346.xyz) * 0.7f), vec3((glt_rim * _e351)));
    to.x = _e354.x;
    to.y = _e354.y;
    to.z = _e354.z;
    let _e361 = uv_1;
    let _e362 = glt_getFromColor(_e361);
    let _e363 = to;
    let _e364 = cover;
    return mix(_e362, _e363, vec4(_e364));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
