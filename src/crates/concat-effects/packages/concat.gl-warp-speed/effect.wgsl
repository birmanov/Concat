// SPDX-License-Identifier: MIT
// WarpSpeed from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_center: vec2<f32> = vec2<f32>(0.5f, 0.5f);

const glt_streaks: f32 = 160f;

const glt_streakColor: vec4<f32> = vec4<f32>(0.78f, 0.88f, 1f, 1f);

const glt_strength: f32 = 0.6f;

const glt_flash: f32 = 0.5f;

const glt_PI: f32 = 3.1415927f;

const glt_TAPS: i32 = 12i;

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
    let _e12 = p_5;
    p3_ = fract((vec3<f32>(_e12.xyx) * 0.1031f));
    let _e19 = p3_;
    let _e20 = p3_;
    let _e21 = p3_;
    p3_ = (_e19 + vec3(dot(_e20, (_e21.yzx + vec3(33.33f)))));
    let _e29 = p3_;
    let _e31 = p3_;
    let _e34 = p3_;
    return fract(((_e29.x + _e31.y) * _e34.z));
}

fn glt_stars(a: f32, r: f32, n: f32, layer: f32, travel: f32, speed: f32, reach: f32) -> f32 {
    var a_1: f32;
    var r_1: f32;
    var n_1: f32;
    var layer_1: f32;
    var travel_1: f32;
    var speed_1: f32;
    var reach_1: f32;
    var cell: f32;
    var h1_: f32;
    var h2_: f32;
    var h3_: f32;
    var life: f32;
    var head: f32;
    var tail: f32;
    var along: f32;
    var inside: f32;
    var profile: f32;
    var f: f32;
    var cellWidth: f32;
    var offset: f32;
    var across: f32;
    var width: f32;
    var x: f32;
    var line: f32;
    var fade: f32;

    a_1 = a;
    r_1 = r;
    n_1 = n;
    layer_1 = layer;
    travel_1 = travel;
    speed_1 = speed;
    reach_1 = reach;
    let _e24 = a_1;
    let _e25 = n_1;
    cell = floor((_e24 * _e25));
    let _e29 = cell;
    let _e30 = layer_1;
    let _e32 = glt_hash(vec2<f32>(_e29, _e30));
    h1_ = _e32;
    let _e34 = cell;
    let _e35 = layer_1;
    let _e39 = glt_hash(vec2<f32>(_e34, (_e35 + 17f)));
    h2_ = _e39;
    let _e41 = cell;
    let _e42 = layer_1;
    let _e46 = glt_hash(vec2<f32>(_e41, (_e42 + 31f)));
    h3_ = _e46;
    let _e48 = h1_;
    let _e49 = travel_1;
    let _e52 = h2_;
    life = fract((_e48 + (_e49 * (0.6f + (0.8f * _e52)))));
    let _e59 = reach_1;
    let _e62 = life;
    head = (_e59 * (0.05f + (1.05f * pow(_e62, 1.4f))));
    let _e69 = head;
    let _e72 = speed_1;
    let _e75 = h3_;
    tail = (_e69 * (1f - min(0.9f, (_e72 * (0.15f + (0.5f * _e75))))));
    let _e83 = r_1;
    let _e84 = tail;
    let _e86 = head;
    let _e87 = tail;
    along = clamp(((_e83 - _e84) / max((_e86 - _e87), 0.0001f)), 0f, 1f);
    let _e96 = tail;
    let _e97 = r_1;
    let _e100 = head;
    let _e103 = head;
    let _e104 = r_1;
    inside = (step(_e96, _e97) * (1f - smoothstep((_e100 - 0.006f), _e103, _e104)));
    let _e109 = inside;
    let _e110 = along;
    let _e112 = along;
    profile = ((_e109 * _e110) * _e112);
    let _e115 = a_1;
    let _e116 = n_1;
    f = fract((_e115 * _e116));
    let _e123 = r_1;
    let _e125 = n_1;
    cellWidth = ((6.2831855f * _e123) / _e125);
    let _e130 = h3_;
    offset = (0.3f + (0.4f * _e130));
    let _e134 = f;
    let _e135 = offset;
    let _e137 = cellWidth;
    across = ((_e134 - _e135) * _e137);
    let _e142 = r_1;
    let _e144 = reach_1;
    let _e148 = cellWidth;
    width = min((0.0014f + ((0.002f * _e142) / _e144)), (0.15f * _e148));
    let _e152 = across;
    let _e153 = across;
    let _e155 = width;
    let _e156 = width;
    x = ((_e152 * _e153) / (_e155 * _e156));
    let _e160 = x;
    let _e164 = x;
    let _e173 = f;
    let _e175 = f;
    line = ((exp(-(_e160)) + (0.25f * exp((-(_e164) / 9f)))) * smoothstep(0f, 0.2f, min(_e173, (1f - _e175))));
    let _e183 = life;
    let _e188 = life;
    fade = (smoothstep(0f, 0.2f, _e183) * (1f - smoothstep(0.9f, 1f, _e188)));
    let _e193 = profile;
    let _e194 = line;
    let _e196 = fade;
    let _e200 = h2_;
    let _e205 = cell;
    let _e206 = layer_1;
    let _e210 = glt_hash(vec2<f32>(_e205, (_e206 + 43f)));
    return ((((_e193 * _e194) * _e196) * (0.4f + (0.6f * _e200))) * step(0.25f, _e210));
}

fn glt_smear(uv: vec2<f32>, k: f32, b: f32, jitter: f32, incoming: bool) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var k_1: f32;
    var b_1: f32;
    var jitter_1: f32;
    var incoming_1: bool;
    var local: vec4<f32>;
    var c: vec4<f32>;
    var sum: vec4<f32> = vec4(0f);
    var i: i32 = 0i;
    var s: f32;
    var q: vec2<f32>;
    var local_1: vec4<f32>;
    var c_1: vec4<f32>;

    uv_1 = uv;
    k_1 = k;
    b_1 = b;
    jitter_1 = jitter;
    incoming_1 = incoming;
    let _e20 = b_1;
    let _e23 = k_1;
    if ((_e20 <= 0f) && (_e23 >= 1f)) {
        {
            let _e27 = incoming_1;
            if _e27 {
                let _e28 = uv_1;
                let _e29 = glt_getToColor(_e28);
                local = _e29;
            } else {
                let _e30 = uv_1;
                let _e31 = glt_getFromColor(_e30);
                local = _e31;
            }
            let _e33 = local;
            c = _e33;
            let _e35 = c;
            let _e37 = c;
            let _e39 = (_e35.xyz * _e37.w);
            let _e40 = c;
            return vec4<f32>(_e39.x, _e39.y, _e39.z, _e40.w);
        }
    }
    loop {
        let _e51 = i;
        if !((_e51 < glt_TAPS)) {
            break;
        }
        {
            let _e57 = k_1;
            let _e59 = b_1;
            let _e60 = i;
            let _e62 = jitter_1;
            s = (_e57 * (1f - ((_e59 * (f32(_e60) + _e62)) / 12f)));
            let _e71 = uv_1;
            let _e73 = s;
            q = (glt_center + ((_e71 - glt_center) * _e73));
            let _e77 = incoming_1;
            if _e77 {
                let _e78 = q;
                let _e79 = glt_getToColor(_e78);
                local_1 = _e79;
            } else {
                let _e80 = q;
                let _e81 = glt_getFromColor(_e80);
                local_1 = _e81;
            }
            let _e83 = local_1;
            c_1 = _e83;
            let _e85 = sum;
            let _e86 = c_1;
            let _e88 = c_1;
            let _e90 = (_e86.xyz * _e88.w);
            let _e91 = c_1;
            sum = (_e85 + vec4<f32>(_e90.x, _e90.y, _e90.z, _e91.w));
        }
        continuing {
            let _e54 = i;
            i = (_e54 + 1i);
        }
    }
    let _e98 = sum;
    return (_e98 / vec4(12f));
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var p_6: f32;
    var aspect: vec2<f32>;
    var d: vec2<f32>;
    var r_2: f32;
    var a_2: f32;
    var far: vec2<f32>;
    var reach_2: f32;
    var speed_2: f32;
    var travel_2: f32;
    var jitter_2: f32;
    var goOut: f32;
    var goIn: f32;
    var soft: f32;
    var edge: f32;
    var m: f32;
    var before: vec4<f32> = vec4(0f);
    var after: vec4<f32> = vec4(0f);
    var c_2: vec4<f32>;
    var local_2: f32;
    var dark: f32;
    var n_2: f32 = 160f;
    var len: f32;
    var s_1: f32;
    var core: f32;
    var peak: f32;
    var glow: f32;
    var light: vec3<f32>;
    var local_3: vec4<f32>;

    uv_3 = uv_2;
    let _e12 = glt_progress;
    p_6 = _e12;
    let _e14 = glt_ratio;
    aspect = vec2<f32>(_e14, 1f);
    let _e18 = uv_3;
    let _e20 = aspect;
    d = ((_e18 - glt_center) * _e20);
    let _e23 = d;
    r_2 = length(_e23);
    let _e26 = d;
    let _e28 = d;
    a_2 = ((atan2(_e26.y, (_e28.x + 0.000001f)) / 6.2831855f) + 0.5f);
    let _e58 = aspect;
    far = (vec2<f32>(0.5f, 0.5f) * _e58);
    let _e61 = far;
    reach_2 = length(_e61);
    let _e64 = p_6;
    speed_2 = sin((glt_PI * _e64));
    let _e68 = speed_2;
    let _e69 = speed_2;
    speed_2 = (_e68 * _e69);
    let _e72 = p_6;
    let _e76 = p_6;
    travel_2 = (3f * (_e72 - (sin((6.2831855f * _e76)) / 6.2831855f)));
    let _e86 = uv_3;
    let _e87 = aspect;
    let _e92 = glt_hash(floor(((_e86 * _e87) * 997f)));
    jitter_2 = _e92;
    let _e96 = p_6;
    goOut = smoothstep(0f, 0.55f, _e96);
    let _e102 = p_6;
    goIn = (1f - smoothstep(0.45f, 1f, _e102));
    let _e107 = reach_2;
    soft = (0.35f * _e107);
    let _e110 = soft;
    let _e112 = reach_2;
    let _e113 = soft;
    let _e117 = p_6;
    edge = mix(-(_e110), (_e112 + _e113), smoothstep(0.42f, 0.78f, _e117));
    let _e122 = edge;
    let _e123 = soft;
    let _e125 = edge;
    let _e126 = r_2;
    m = (1f - smoothstep((_e122 - _e123), _e125, _e126));
    let _e136 = m;
    if (_e136 < 1f) {
        let _e139 = uv_3;
        let _e144 = goOut;
        let _e146 = goOut;
        let _e152 = goOut;
        let _e154 = jitter_2;
        let _e156 = glt_smear(_e139, (1f - ((0.18f * _e144) * _e146)), (0.36f * _e152), _e154, false);
        before = _e156;
    }
    let _e157 = m;
    if (_e157 > 0f) {
        let _e160 = uv_3;
        let _e165 = goIn;
        let _e167 = goIn;
        let _e173 = goIn;
        let _e175 = jitter_2;
        let _e177 = glt_smear(_e160, (1f - ((0.18f * _e165) * _e167)), (0.36f * _e173), _e175, true);
        after = _e177;
    }
    let _e178 = before;
    let _e179 = after;
    let _e180 = m;
    c_2 = mix(_e178, _e179, vec4(_e180));
    let _e184 = p_6;
    if (_e184 < 0.5f) {
        let _e187 = speed_2;
        local_2 = _e187;
    } else {
        let _e188 = speed_2;
        let _e189 = speed_2;
        let _e191 = speed_2;
        local_2 = ((_e188 * _e189) * _e191);
    }
    let _e194 = local_2;
    dark = _e194;
    let _e196 = c_2;
    let _e198 = c_2;
    let _e208 = dark;
    let _e211 = (_e198.xyz * (1f - (0.52f * _e208)));
    c_2.x = _e211.x;
    c_2.y = _e211.y;
    c_2.z = _e211.z;
    let _e223 = speed_2;
    len = (_e223 * 1.4000001f);
    let _e231 = a_2;
    let _e232 = r_2;
    let _e233 = n_2;
    let _e235 = travel_2;
    let _e236 = len;
    let _e237 = reach_2;
    let _e238 = glt_stars(_e231, _e232, _e233, 1f, _e235, _e236, _e237);
    s_1 = _e238;
    let _e240 = s_1;
    let _e241 = a_2;
    let _e245 = r_2;
    let _e246 = n_2;
    let _e253 = travel_2;
    let _e256 = len;
    let _e257 = reach_2;
    let _e258 = glt_stars(fract((_e241 + 0.37f)), _e245, max(floor((_e246 * 0.71f)), 1f), 2f, (_e253 * 1.3f), _e256, _e257);
    s_1 = (_e240 + _e258);
    let _e260 = r_2;
    let _e262 = reach_2;
    core = (_e260 / (0.35f * _e262));
    let _e266 = p_6;
    peak = ((_e266 - 0.5f) * 9f);
    let _e272 = peak;
    let _e274 = peak;
    let _e278 = speed_2;
    let _e282 = core;
    let _e284 = core;
    glow = (((glt_flash * exp((-(_e272) * _e274))) * _e278) * (0.35f + (0.9f * exp((-(_e282) * _e284)))));
    let _e308 = s_1;
    let _e310 = speed_2;
    let _e312 = glow;
    light = (vec3<f32>(0.78f, 0.88f, 1f) * (((2.2f * _e308) * _e310) + _e312));
    let _e316 = c_2;
    if (_e316.w > 0f) {
        let _e320 = c_2;
        let _e322 = c_2;
        let _e326 = light;
        let _e332 = clamp(((_e320.xyz / vec3(_e322.w)) + _e326), vec3(0f), vec3(1f));
        let _e333 = c_2;
        local_3 = vec4<f32>(_e332.x, _e332.y, _e332.z, _e333.w);
    } else {
        local_3 = vec4(0f);
    }
    let _e342 = local_3;
    return _e342;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
