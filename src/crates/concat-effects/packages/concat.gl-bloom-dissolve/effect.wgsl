// SPDX-License-Identifier: MIT
// BloomDissolve from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_spread: f32 = 0.25f;

const glt_threshold: f32 = 0.6f;

const glt_intensity: f32 = 1.5f;

const glt_tint: vec3<f32> = vec3<f32>(1f, 0.9f, 0.75f);

const glt_PAIRS: i32 = 10i;

const glt_GOLDEN_ANGLE: f32 = 2.399963f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash12_(v: vec2<f32>) -> f32 {
    var v_1: vec2<f32>;
    var v3_: vec3<f32>;

    v_1 = v;
    let _e11 = v_1;
    v3_ = fract((vec3<f32>(_e11.xyx) * 0.1031f));
    let _e18 = v3_;
    let _e19 = v3_;
    let _e20 = v3_;
    v3_ = (_e18 + vec3(dot(_e19, (_e20.yzx + vec3(33.33f)))));
    let _e28 = v3_;
    let _e30 = v3_;
    let _e33 = v3_;
    return fract(((_e28.x + _e30.y) * _e33.z));
}

fn glt_mirror(v_2: vec2<f32>) -> vec2<f32> {
    var v_3: vec2<f32>;

    v_3 = v_2;
    let _e13 = v_3;
    let _e15 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e13 - (floor((_e13 / _e15)) * _e15)))));
}

fn glt_image(st: vec2<f32>, m: f32) -> vec4<f32> {
    var st_1: vec2<f32>;
    var m_1: f32;
    var c: vec4<f32>;
    var c_1: vec4<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;

    st_1 = st;
    m_1 = m;
    let _e13 = m_1;
    if (_e13 <= 0f) {
        {
            let _e16 = st_1;
            let _e17 = glt_getFromColor(_e16);
            c = _e17;
            let _e19 = c;
            let _e21 = c;
            let _e23 = (_e19.xyz * _e21.w);
            let _e24 = c;
            return vec4<f32>(_e23.x, _e23.y, _e23.z, _e24.w);
        }
    }
    let _e30 = m_1;
    if (_e30 >= 1f) {
        {
            let _e33 = st_1;
            let _e34 = glt_getToColor(_e33);
            c_1 = _e34;
            let _e36 = c_1;
            let _e38 = c_1;
            let _e40 = (_e36.xyz * _e38.w);
            let _e41 = c_1;
            return vec4<f32>(_e40.x, _e40.y, _e40.z, _e41.w);
        }
    }
    let _e47 = st_1;
    let _e48 = glt_getFromColor(_e47);
    a = _e48;
    let _e50 = st_1;
    let _e51 = glt_getToColor(_e50);
    b = _e51;
    let _e53 = a;
    let _e55 = a;
    let _e57 = (_e53.xyz * _e55.w);
    let _e58 = a;
    let _e64 = b;
    let _e66 = b;
    let _e68 = (_e64.xyz * _e66.w);
    let _e69 = b;
    let _e75 = m_1;
    return mix(vec4<f32>(_e57.x, _e57.y, _e57.z, _e58.w), vec4<f32>(_e68.x, _e68.y, _e68.z, _e69.w), vec4(_e75));
}

fn glt_glow(c_2: vec4<f32>, knee: f32) -> vec3<f32> {
    var c_3: vec4<f32>;
    var knee_1: f32;
    var lum: f32;

    c_3 = c_2;
    knee_1 = knee;
    let _e13 = c_3;
    lum = dot(_e13.xyz, vec3<f32>(0.2126f, 0.7152f, 0.0722f));
    let _e21 = c_3;
    let _e23 = knee_1;
    let _e24 = knee_1;
    let _e27 = knee_1;
    let _e33 = lum;
    return (_e21.xyz * smoothstep(_e23, (_e24 + max((0.3f * (1f - _e27)), 0.001f)), _e33));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var amount: f32;
    var peak: f32;
    var flood: f32;
    var m_2: f32;
    var local: vec4<f32>;
    var c_4: vec4<f32>;
    var knee_2: f32;
    var radius: f32;
    var cell: vec2<f32>;
    var spin: f32;
    var shift: f32;
    var bloom: vec3<f32> = vec3(0f);
    var soft: vec4<f32> = vec4(0f);
    var total: f32 = 0f;
    var i: i32 = 0i;
    var s: f32;
    var r: f32;
    var a_1: f32;
    var offset: vec2<f32>;
    var i0_: vec4<f32>;
    var i1_: vec4<f32>;
    var l: vec3<f32>;
    var w: f32;
    var sw: f32;
    var local_1: vec3<f32>;
    var blurred: vec3<f32>;
    var base: vec3<f32>;

    uv_1 = uv;
    let _e11 = glt_progress;
    p_4 = _e11;
    let _e14 = p_4;
    let _e17 = p_4;
    amount = ((4f * _e14) * (1f - _e17));
    let _e21 = amount;
    let _e22 = amount;
    peak = (_e21 * _e22);
    let _e25 = peak;
    let _e26 = peak;
    let _e28 = peak;
    flood = ((_e25 * _e26) * _e28);
    let _e33 = p_4;
    m_2 = smoothstep(0.44f, 0.56f, _e33);
    let _e36 = amount;
    if (_e36 <= 0f) {
        let _e39 = m_2;
        if (_e39 < 0.5f) {
            let _e42 = uv_1;
            let _e43 = glt_getFromColor(_e42);
            local = _e43;
        } else {
            let _e44 = uv_1;
            let _e45 = glt_getToColor(_e44);
            local = _e45;
        }
        let _e47 = local;
        return _e47;
    }
    let _e48 = uv_1;
    let _e49 = m_2;
    let _e50 = glt_image(_e48, _e49);
    c_4 = _e50;
    let _e52 = c_4;
    if (_e52.w <= 0f) {
        return vec4(0f);
    }
    let _e58 = c_4;
    let _e60 = c_4;
    let _e62 = c_4;
    let _e65 = (_e60.xyz / vec3(_e62.w));
    c_4.x = _e65.x;
    c_4.y = _e65.y;
    c_4.z = _e65.z;
    let _e74 = peak;
    let _e79 = flood;
    knee_2 = ((glt_threshold * (1f - (0.3f * _e74))) * (1f - _e79));
    let _e83 = amount;
    radius = (glt_spread * _e83);
    let _e86 = uv_1;
    let _e87 = glt_ratio;
    cell = floor(((_e86 * vec2<f32>(_e87, 1f)) * 997f));
    let _e96 = cell;
    let _e97 = glt_hash12_(_e96);
    spin = (6.2831855f * _e97);
    let _e100 = cell;
    let _e104 = glt_hash12_((_e100 + vec2(71f)));
    shift = _e104;
    loop {
        let _e116 = i;
        if !((_e116 < glt_PAIRS)) {
            break;
        }
        {
            let _e122 = i;
            let _e124 = shift;
            s = ((f32(_e122) + _e124) / 10f);
            let _e130 = s;
            let _e131 = s;
            r = (_e130 * _e131);
            let _e134 = i;
            let _e137 = spin;
            a_1 = ((f32(_e134) * glt_GOLDEN_ANGLE) + _e137);
            let _e140 = radius;
            let _e141 = r;
            let _e143 = a_1;
            let _e145 = glt_ratio;
            let _e147 = a_1;
            offset = ((_e140 * _e141) * vec2<f32>((cos(_e143) / _e145), sin(_e147)));
            let _e152 = uv_1;
            let _e153 = offset;
            let _e155 = glt_mirror((_e152 + _e153));
            let _e156 = m_2;
            let _e157 = glt_image(_e155, _e156);
            i0_ = _e157;
            let _e159 = uv_1;
            let _e160 = offset;
            let _e162 = glt_mirror((_e159 - _e160));
            let _e163 = m_2;
            let _e164 = glt_image(_e162, _e163);
            i1_ = _e164;
            let _e166 = i0_;
            let _e167 = knee_2;
            let _e168 = glt_glow(_e166, _e167);
            let _e169 = i1_;
            let _e170 = knee_2;
            let _e171 = glt_glow(_e169, _e170);
            l = (_e168 + _e171);
            let _e176 = s;
            w = (1f - (0.75f * _e176));
            let _e180 = bloom;
            let _e181 = w;
            let _e186 = r;
            let _e191 = l;
            bloom = (_e180 + ((_e181 * mix(vec3(1f), glt_tint, vec3(smoothstep(0f, 0.5f, _e186)))) * _e191));
            let _e194 = total;
            let _e195 = w;
            total = (_e194 + _e195);
            let _e198 = s;
            let _e201 = s;
            sw = ((1f - _e198) * (1f - _e201));
            let _e205 = soft;
            let _e206 = sw;
            let _e207 = i0_;
            let _e208 = i1_;
            soft = (_e205 + (_e206 * (_e207 + _e208)));
        }
        continuing {
            let _e119 = i;
            i = (_e119 + 1i);
        }
    }
    let _e212 = bloom;
    let _e214 = total;
    bloom = (_e212 / vec3((2f * _e214)));
    let _e218 = soft;
    if (_e218.w > 0f) {
        let _e222 = soft;
        let _e224 = soft;
        local_1 = (_e222.xyz / vec3(_e224.w));
    } else {
        let _e228 = c_4;
        local_1 = _e228.xyz;
    }
    let _e231 = local_1;
    blurred = _e231;
    let _e233 = c_4;
    let _e235 = blurred;
    let _e237 = flood;
    base = mix(_e233.xyz, _e235, vec3((0.7f * _e237)));
    let _e242 = bloom;
    let _e243 = peak;
    let _e247 = flood;
    bloom = (_e242 * ((glt_intensity * _e243) * (1f + (2f * _e247))));
    let _e254 = bloom;
    bloom = (0.92f * (vec3(1f) - exp(-(_e254))));
    let _e260 = base;
    let _e263 = peak;
    base = min((_e260 * (1f + (0.25f * _e263))), vec3(1f));
    let _e270 = base;
    let _e271 = bloom;
    let _e273 = base;
    let _e274 = bloom;
    let _e276 = ((_e270 + _e271) - (_e273 * _e274));
    let _e277 = c_4;
    return vec4<f32>(_e276.x, _e276.y, _e276.z, _e277.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
