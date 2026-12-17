// SPDX-License-Identifier: MIT
// Ascii from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_cellSize: f32 = 0.04f;

const glt_colored: bool = true;

const glt_ink: vec4<f32> = vec4<f32>(0.3f, 1f, 0.45f, 1f);

const glt_background: vec4<f32> = vec4<f32>(0f, 0f, 0f, 1f);

const glt_ASPECT: f32 = 0.6f;

const glt_STROKE: f32 = 0.05f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash12_(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e11 = p_5;
    p3_ = fract((vec3<f32>(_e11.xyx) * 0.1031f));
    let _e18 = p3_;
    let _e19 = p3_;
    let _e20 = p3_;
    p3_ = (_e18 + vec3(dot(_e19, (_e20.yzx + vec3(33.33f)))));
    let _e28 = p3_;
    let _e30 = p3_;
    let _e33 = p3_;
    return fract(((_e28.x + _e30.y) * _e33.z));
}

fn glt_segment(q: vec2<f32>, a: vec2<f32>, b: vec2<f32>) -> f32 {
    var q_1: vec2<f32>;
    var a_1: vec2<f32>;
    var b_1: vec2<f32>;
    var pa: vec2<f32>;
    var ba: vec2<f32>;

    q_1 = q;
    a_1 = a;
    b_1 = b;
    let _e15 = q_1;
    let _e16 = a_1;
    pa = (_e15 - _e16);
    let _e19 = b_1;
    let _e20 = a_1;
    ba = (_e19 - _e20);
    let _e23 = pa;
    let _e24 = ba;
    let _e25 = pa;
    let _e26 = ba;
    let _e28 = ba;
    let _e29 = ba;
    return length((_e23 - (_e24 * clamp((dot(_e25, _e26) / dot(_e28, _e29)), 0f, 1f))));
}

fn glt_glyph(g: f32, q_2: vec2<f32>) -> f32 {
    var g_1: f32;
    var q_3: vec2<f32>;
    var d: f32;
    var d_1: f32;
    var d_2: f32;
    var d_3: f32;

    g_1 = g;
    q_3 = q_2;
    let _e13 = g_1;
    if (_e13 < 0.5f) {
        return 1f;
    }
    let _e17 = g_1;
    if (_e17 < 1.5f) {
        let _e20 = q_3;
        return (length((_e20 - vec2<f32>(0f, -0.27f))) - 0.035f);
    }
    let _e29 = g_1;
    if (_e29 < 2.5f) {
        let _e32 = q_3;
        let _e39 = q_3;
        return (min(length((_e32 - vec2<f32>(0f, -0.25f))), length((_e39 - vec2<f32>(0f, 0.1f)))) - 0.035f);
    }
    let _e48 = g_1;
    if (_e48 < 3.5f) {
        let _e51 = q_3;
        let _e59 = glt_segment(_e51, vec2<f32>(-0.17f, 0f), vec2<f32>(0.17f, 0f));
        return (_e59 - glt_STROKE);
    }
    let _e61 = g_1;
    if (_e61 < 4.5f) {
        {
            let _e64 = q_3;
            let _e72 = glt_segment(_e64, vec2<f32>(-0.18f, 0.1f), vec2<f32>(0.18f, 0.1f));
            let _e73 = q_3;
            let _e83 = glt_segment(_e73, vec2<f32>(-0.18f, -0.1f), vec2<f32>(0.18f, -0.1f));
            return (min(_e72, _e83) - glt_STROKE);
        }
    }
    let _e86 = g_1;
    if (_e86 < 5.5f) {
        {
            let _e89 = q_3;
            let _e97 = glt_segment(_e89, vec2<f32>(-0.19f, 0f), vec2<f32>(0.19f, 0f));
            let _e98 = q_3;
            let _e106 = glt_segment(_e98, vec2<f32>(0f, -0.19f), vec2<f32>(0f, 0.19f));
            return (min(_e97, _e106) - glt_STROKE);
        }
    }
    let _e109 = g_1;
    if (_e109 < 6.5f) {
        {
            let _e112 = q_3;
            let _e120 = glt_segment(_e112, vec2<f32>(0f, -0.2f), vec2<f32>(0f, 0.2f));
            d = _e120;
            let _e122 = d;
            let _e123 = q_3;
            let _e132 = glt_segment(_e123, vec2<f32>(-0.18f, -0.11f), vec2<f32>(0.18f, 0.11f));
            d = min(_e122, _e132);
            let _e134 = d;
            let _e135 = q_3;
            let _e144 = glt_segment(_e135, vec2<f32>(-0.18f, 0.11f), vec2<f32>(0.18f, -0.11f));
            d = min(_e134, _e144);
            let _e146 = d;
            return (_e146 - glt_STROKE);
        }
    }
    let _e148 = g_1;
    if (_e148 < 7.5f) {
        {
            let _e151 = q_3;
            let _e161 = glt_segment(_e151, vec2<f32>(-0.06f, -0.3f), vec2<f32>(-0.1f, 0.3f));
            let _e162 = q_3;
            let _e170 = glt_segment(_e162, vec2<f32>(0.12f, -0.3f), vec2<f32>(0.08f, 0.3f));
            d_1 = min(_e161, _e170);
            let _e173 = d_1;
            let _e174 = q_3;
            let _e182 = glt_segment(_e174, vec2<f32>(-0.24f, 0.11f), vec2<f32>(0.24f, 0.11f));
            let _e183 = q_3;
            let _e193 = glt_segment(_e183, vec2<f32>(-0.24f, -0.11f), vec2<f32>(0.24f, -0.11f));
            d_1 = min(_e173, min(_e182, _e193));
            let _e196 = d_1;
            return (_e196 - glt_STROKE);
        }
    }
    let _e198 = g_1;
    if (_e198 < 8.5f) {
        {
            let _e201 = q_3;
            let _e210 = glt_segment(_e201, vec2<f32>(-0.2f, -0.3f), vec2<f32>(0.2f, 0.3f));
            d_2 = _e210;
            let _e212 = d_2;
            let _e213 = q_3;
            d_2 = min(_e212, abs((length((_e213 - vec2<f32>(-0.13f, 0.19f))) - 0.08f)));
            let _e224 = d_2;
            let _e225 = q_3;
            d_2 = min(_e224, abs((length((_e225 - vec2<f32>(0.13f, -0.19f))) - 0.08f)));
            let _e236 = d_2;
            return (_e236 - glt_STROKE);
        }
    }
    let _e238 = q_3;
    d_3 = abs((length(_e238) - 0.25f));
    let _e244 = d_3;
    let _e245 = q_3;
    d_3 = min(_e244, abs((length((_e245 - vec2<f32>(-0.02f, 0f))) - 0.1f)));
    let _e256 = d_3;
    let _e257 = q_3;
    let _e265 = glt_segment(_e257, vec2<f32>(0.08f, 0.1f), vec2<f32>(0.08f, -0.12f));
    d_3 = min(_e256, _e265);
    let _e267 = d_3;
    return (_e267 - 0.040000003f);
}

fn glt_density(c: vec4<f32>) -> f32 {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e11 = c_1;
    let _e18 = c_1;
    return floor((pow(clamp((dot(_e11.xyz, vec3<f32>(0.299f, 0.587f, 0.114f)) * _e18.w), 0f, 1f), 0.75f) * 9.99f));
}

fn glt_cellColor(center: vec2<f32>, dims: vec2<f32>, incoming: bool) -> vec4<f32> {
    var center_1: vec2<f32>;
    var dims_1: vec2<f32>;
    var incoming_1: bool;
    var c_2: vec4<f32> = vec4(0f);
    var i: i32 = 0i;
    var o: vec2<f32>;
    var st: vec2<f32>;
    var local: vec4<f32>;

    center_1 = center;
    dims_1 = dims;
    incoming_1 = incoming;
    loop {
        let _e20 = i;
        if !((_e20 < 4i)) {
            break;
        }
        {
            let _e27 = i;
            let _e28 = f32(_e27);
            let _e34 = i;
            let _e45 = dims_1;
            o = (((vec2<f32>((_e28 - (floor((_e28 / 2f)) * 2f)), floor((f32(_e34) / 2f))) - vec2(0.5f)) * 0.5f) * _e45);
            let _e48 = center_1;
            let _e49 = o;
            let _e51 = glt_ratio;
            st = clamp((((_e48 + _e49) / vec2<f32>(_e51, 1f)) + vec2(0.5f)), vec2(0f), vec2(1f));
            let _e64 = c_2;
            let _e65 = incoming_1;
            if _e65 {
                let _e66 = st;
                let _e67 = glt_getToColor(_e66);
                local = _e67;
            } else {
                let _e68 = st;
                let _e69 = glt_getFromColor(_e68);
                local = _e69;
            }
            let _e71 = local;
            c_2 = (_e64 + _e71);
        }
        continuing {
            let _e24 = i;
            i = (_e24 + 1i);
        }
    }
    let _e73 = c_2;
    return (_e73 * 0.25f);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_6: f32;
    var h: f32 = glt_cellSize;
    var fp: vec2<f32>;
    var dims_2: vec2<f32>;
    var cell: vec2<f32>;
    var center_2: vec2<f32>;
    var q_4: vec2<f32>;
    var r: f32;
    var at: f32;
    var incoming_2: bool;
    var c_3: vec4<f32>;
    var g_2: f32;
    var scramble: f32;
    var cover: f32;
    var local_1: vec3<f32>;
    var tint: vec3<f32>;
    var local_2: f32;
    var alpha: f32;
    var local_3: vec3<f32>;
    var behind: vec3<f32>;
    var back: vec4<f32>;
    var text: vec4<f32>;
    var into: f32;
    var outof: f32;
    var show: f32;
    var local_4: vec4<f32>;
    var image: vec4<f32>;

    uv_1 = uv;
    let _e11 = glt_progress;
    p_6 = _e11;
    let _e14 = uv_1;
    let _e18 = glt_ratio;
    fp = ((_e14 - vec2(0.5f)) * vec2<f32>(_e18, 1f));
    let _e23 = h;
    let _e25 = h;
    dims_2 = vec2<f32>((glt_ASPECT * _e23), _e25);
    let _e28 = fp;
    let _e29 = dims_2;
    cell = floor((_e28 / _e29));
    let _e33 = cell;
    let _e37 = dims_2;
    center_2 = ((_e33 + vec2(0.5f)) * _e37);
    let _e40 = fp;
    let _e41 = center_2;
    let _e43 = h;
    q_4 = ((_e40 - _e41) / vec2(_e43));
    let _e47 = cell;
    let _e51 = glt_hash12_((_e47 + vec2(100f)));
    r = _e51;
    let _e55 = r;
    at = (0.4f + (0.2f * _e55));
    let _e59 = p_6;
    let _e60 = at;
    incoming_2 = (_e59 > _e60);
    let _e63 = center_2;
    let _e64 = dims_2;
    let _e65 = incoming_2;
    let _e66 = glt_cellColor(_e63, _e64, _e65);
    c_3 = _e66;
    let _e68 = c_3;
    let _e69 = glt_density(_e68);
    g_2 = _e69;
    let _e74 = p_6;
    let _e75 = at;
    scramble = (1f - smoothstep(0.02f, 0.045f, abs((_e74 - _e75))));
    let _e81 = cell;
    let _e82 = p_6;
    let _e91 = glt_hash12_((_e81 + (floor((_e82 * 40f)) * vec2<f32>(17f, 31f))));
    let _e92 = scramble;
    if (_e91 < _e92) {
        {
            let _e96 = cell;
            let _e99 = p_6;
            let _e108 = glt_hash12_(((_e96 * 1.7f) + (floor((_e99 * 40f)) * vec2<f32>(5f, 11f))));
            g_2 = (1f + floor((9f * _e108)));
        }
    }
    let _e116 = g_2;
    let _e117 = q_4;
    let _e118 = glt_glyph(_e116, _e117);
    cover = (1f - smoothstep(-0.02f, 0.02f, _e118));
    if glt_colored {
        let _e122 = c_3;
        let _e124 = c_3;
        let _e126 = c_3;
        let _e128 = c_3;
        let _e130 = c_3;
        local_1 = mix(_e122.xyz, (_e124.xyz / vec3(max(max(_e126.x, max(_e128.y, _e130.z)), 0.05f))), vec3(0.7f));
    } else {
        local_1 = vec3<f32>(0.3f, 1f, 0.45f);
    }
    let _e148 = local_1;
    tint = _e148;
    if glt_colored {
        let _e150 = c_3;
        local_2 = _e150.w;
    } else {
        let _e157 = c_3;
        local_2 = (1f * _e157.w);
    }
    let _e161 = local_2;
    alpha = _e161;
    if glt_colored {
        let _e169 = c_3;
        local_3 = mix(vec3<f32>(0f, 0f, 0f), _e169.xyz, vec3(0.3f));
    } else {
        local_3 = vec3<f32>(0f, 0f, 0f);
    }
    let _e181 = local_3;
    behind = _e181;
    let _e183 = behind;
    let _e189 = c_3;
    back = vec4<f32>(_e183.x, _e183.y, _e183.z, (1f * _e189.w));
    let _e197 = back;
    let _e198 = tint;
    let _e203 = clamp(_e198, vec3(0f), vec3(1f));
    let _e204 = alpha;
    let _e209 = cover;
    text = mix(_e197, vec4<f32>(_e203.x, _e203.y, _e203.z, _e204), vec4(_e209));
    let _e215 = cell;
    let _e219 = glt_hash12_((_e215 + vec2(200f)));
    into = (0.05f + (0.22f * _e219));
    let _e225 = cell;
    let _e229 = glt_hash12_((_e225 + vec2(300f)));
    outof = (0.95f - (0.22f * _e229));
    let _e233 = into;
    let _e234 = into;
    let _e237 = p_6;
    let _e240 = outof;
    let _e243 = outof;
    let _e244 = p_6;
    show = (smoothstep(_e233, (_e234 + 0.08f), _e237) * (1f - smoothstep((_e240 - 0.08f), _e243, _e244)));
    let _e249 = p_6;
    if (_e249 < 0.5f) {
        let _e252 = uv_1;
        let _e253 = glt_getFromColor(_e252);
        local_4 = _e253;
    } else {
        let _e254 = uv_1;
        let _e255 = glt_getToColor(_e254);
        local_4 = _e255;
    }
    let _e257 = local_4;
    image = _e257;
    let _e259 = image;
    let _e260 = text;
    let _e261 = show;
    return mix(_e259, _e260, vec4(_e261));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
