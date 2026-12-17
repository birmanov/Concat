// SPDX-License-Identifier: MIT
// Globe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_size: f32 = 0.42f;

const glt_shading: f32 = 0.7f;

const glt_PI: f32 = 3.1415927f;

const glt_D: f32 = 2f;

const glt_LIGHT: vec3<f32> = vec3<f32>(-0.44997752f, 0.49997503f, -0.73996305f);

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

fn glt_arc(y: f32, x: f32) -> f32 {
    var y_1: f32;
    var x_1: f32;
    var q: f32;
    var q2_: f32;
    var local: f32;

    y_1 = y;
    x_1 = x;
    let _e12 = y_1;
    let _e13 = x_1;
    q = (_e12 / max(_e13, 0.0000001f));
    let _e18 = q;
    let _e19 = q;
    q2_ = (_e18 * _e19);
    let _e22 = q;
    if (abs(_e22) < 0.25f) {
        let _e26 = q;
        let _e28 = q2_;
        let _e32 = q2_;
        let _e34 = q2_;
        local = (_e26 * (1f - (_e28 * (0.33333334f - (_e32 * (0.2f - (_e34 / 7f)))))));
    } else {
        let _e43 = y_1;
        let _e44 = x_1;
        local = atan2(_e43, max(_e44, 0.0000001f));
    }
    let _e49 = local;
    return _e49;
}

fn glt_lat(s: f32) -> f32 {
    var s_1: f32;
    var s2_: f32;
    var local_1: f32;

    s_1 = s;
    let _e10 = s_1;
    let _e11 = s_1;
    s2_ = (_e10 * _e11);
    let _e14 = s_1;
    if (abs(_e14) < 0.25f) {
        let _e18 = s_1;
        let _e20 = s2_;
        let _e24 = s2_;
        let _e26 = s2_;
        local_1 = (_e18 * (1f + (_e20 * (0.16666667f + (_e24 * (0.075f + (_e26 * 0.0446429f)))))));
    } else {
        let _e35 = s_1;
        local_1 = asin(clamp(_e35, -1f, 1f));
    }
    let _e42 = local_1;
    return _e42;
}

fn glt_backdrop(uv: vec2<f32>, w: f32, s_2: f32) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var w_1: f32;
    var s_3: f32;
    var q_1: vec2<f32>;
    var c: vec4<f32> = vec4(0f);
    var g: vec2<f32> = vec2<f32>(1f, 0f);
    var turn: mat2x2<f32> = mat2x2<f32>(vec2<f32>(-0.7373689f, 0.6754903f), vec2<f32>(-0.6754903f, -0.7373689f));
    var i: i32 = 0i;
    var o: vec2<f32>;
    var x_2: vec4<f32>;

    uv_1 = uv;
    w_1 = w;
    s_3 = s_2;
    let _e15 = uv_1;
    let _e21 = w_1;
    q_1 = (vec2(0.5f) + ((_e15 - vec2(0.5f)) * (1f - (0.1f * _e21))));
    loop {
        let _e48 = i;
        if !((_e48 < 24i)) {
            break;
        }
        {
            let _e56 = w_1;
            let _e58 = i;
            let _e66 = g;
            let _e69 = glt_ratio;
            o = ((((0.04f * _e56) * sqrt(((f32(_e58) + 0.5f) / 24f))) * _e66) * vec2<f32>((1f / _e69), 1f));
            let _e75 = q_1;
            let _e76 = o;
            let _e78 = glt_mirror((_e75 + _e76));
            let _e79 = glt_getFromColor(_e78);
            let _e80 = q_1;
            let _e81 = o;
            let _e83 = glt_mirror((_e80 + _e81));
            let _e84 = glt_getToColor(_e83);
            let _e85 = s_3;
            x_2 = mix(_e79, _e84, vec4(_e85));
            let _e89 = c;
            let _e90 = x_2;
            let _e92 = x_2;
            let _e94 = (_e90.xyz * _e92.w);
            let _e95 = x_2;
            c = (_e89 + vec4<f32>(_e94.x, _e94.y, _e94.z, _e95.w));
            let _e102 = turn;
            let _e103 = g;
            g = (_e102 * _e103);
        }
        continuing {
            let _e52 = i;
            i = (_e52 + 1i);
        }
    }
    let _e105 = c;
    let _e107 = c;
    let _e115 = w_1;
    let _e118 = ((_e105.xyz / vec3(max(_e107.w, 0.000001f))) * (1f - (0.4f * _e115)));
    let _e119 = c;
    return vec4<f32>(_e118.x, _e118.y, _e118.z, (_e119.w / 24f));
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var p_4: f32;
    var w_2: f32;
    var spin: f32;
    var r1_: f32;
    var wc: f32;
    var R: f32;
    var ax: f32;
    var a: f32;
    var closed: f32;
    var L: f32;
    var ay: f32;
    var sc: vec2<f32>;
    var d: vec3<f32>;
    var b: f32;
    var cc: f32;
    var disc: f32;
    var t: f32;
    var h: vec3<f32>;
    var n: vec3<f32>;
    var cs: f32;
    var sn: f32;
    var m: vec3<f32>;
    var back: bool;
    var local_2: f32;
    var lon: f32;
    var tuv: vec2<f32>;
    var rs: f32;
    var ds: f32;
    var aa: f32;
    var e: vec2<f32>;
    var cov: f32;
    var local_3: vec4<f32>;
    var bg: vec4<f32>;
    var shadow: f32;
    var local_4: vec4<f32>;
    var col: vec4<f32>;
    var diff: f32;
    var k: f32;
    var seam: f32;
    var spec: f32;
    var o_1: vec4<f32>;

    uv_3 = uv_2;
    let _e10 = glt_progress;
    p_4 = _e10;
    let _e14 = p_4;
    let _e19 = p_4;
    w_2 = min(smoothstep(0f, 0.48f, _e14), (1f - smoothstep(0.52f, 1f, _e19)));
    let _e26 = p_4;
    spin = smoothstep(0.2f, 0.8f, _e26);
    let _e29 = glt_ratio;
    r1_ = (glt_size * min(_e29, 1f));
    let _e34 = w_2;
    wc = max(_e34, 0.0001f);
    let _e38 = r1_;
    let _e39 = wc;
    R = (_e38 / _e39);
    let _e43 = glt_ratio;
    let _e44 = r1_;
    let _e47 = w_2;
    ax = mix(1f, (_e43 / (glt_PI * _e44)), _e47);
    let _e50 = spin;
    a = (glt_PI * _e50);
    let _e55 = a;
    let _e56 = a;
    closed = smoothstep(0f, 0.6f, min(_e55, (glt_PI - _e56)));
    let _e62 = glt_ratio;
    let _e64 = wc;
    let _e66 = r1_;
    let _e67 = ax;
    let _e73 = closed;
    L = mix((((0.5f * _e62) * _e64) / (_e66 * _e67)), 1.5707964f, _e73);
    let _e78 = r1_;
    let _e81 = w_2;
    ay = mix(1f, (1f / (glt_PI * _e78)), _e81);
    let _e84 = uv_3;
    let _e88 = glt_ratio;
    sc = ((_e84 - vec2(0.5f)) * vec2<f32>(_e88, 1f));
    let _e93 = sc;
    d = normalize(vec3<f32>(_e93.x, _e93.y, glt_D));
    let _e99 = R;
    let _e102 = d;
    b = (-((glt_D + _e99)) * _e102.z);
    let _e112 = R;
    cc = (4f + (4f * _e112));
    let _e116 = b;
    let _e117 = b;
    let _e119 = cc;
    disc = max(((_e116 * _e117) - _e119), 0f);
    let _e124 = cc;
    let _e125 = b;
    let _e127 = disc;
    t = (_e124 / (-(_e125) + sqrt(_e127)));
    let _e132 = d;
    let _e133 = t;
    h = (_e132 * _e133);
    let _e136 = h;
    let _e137 = _e136.xy;
    let _e138 = h;
    let _e141 = R;
    let _e146 = R;
    n = (vec3<f32>(_e137.x, _e137.y, ((_e138.z - glt_D) - _e141)) / vec3(_e146));
    let _e150 = a;
    cs = cos(_e150);
    let _e153 = a;
    sn = sin(_e153);
    let _e156 = cs;
    let _e157 = n;
    let _e160 = sn;
    let _e161 = n;
    let _e165 = n;
    let _e167 = sn;
    let _e169 = n;
    let _e172 = cs;
    let _e173 = n;
    m = vec3<f32>(((_e156 * _e157.x) + (_e160 * _e161.z)), _e165.y, ((-(_e167) * _e169.x) + (_e172 * _e173.z)));
    let _e179 = m;
    back = (_e179.z > 0f);
    let _e184 = back;
    if _e184 {
        let _e185 = m;
        let _e187 = m;
        let _e189 = glt_arc(_e185.x, _e187.z);
        local_2 = -(_e189);
    } else {
        let _e191 = m;
        let _e193 = m;
        let _e196 = glt_arc(_e191.x, -(_e193.z));
        local_2 = _e196;
    }
    let _e198 = local_2;
    lon = _e198;
    let _e201 = lon;
    let _e203 = L;
    let _e205 = R;
    let _e206 = m;
    let _e208 = glt_lat(_e206.y);
    let _e210 = ay;
    tuv = (vec2<f32>(((0.5f * _e201) / _e203), ((_e205 * _e208) * _e210)) + vec2(0.5f));
    let _e217 = R;
    let _e219 = cc;
    rs = ((glt_D * _e217) / sqrt(_e219));
    let _e223 = sc;
    ds = length(_e223);
    let _e229 = w_2;
    aa = ((0.003f * min(1f, (20f * _e229))) + 0.000001f);
    let _e236 = tuv;
    let _e238 = tuv;
    let _e242 = glt_ratio;
    let _e246 = closed;
    let _e247 = aa;
    e = ((min(_e236, (vec2(1f) - _e238)) * vec2<f32>(_e242, 1f)) + vec2<f32>((_e246 * _e247), 0f));
    let _e254 = e;
    let _e256 = e;
    let _e259 = aa;
    let _e266 = rs;
    let _e267 = ds;
    let _e269 = aa;
    cov = (clamp((0.5f + (min(_e254.x, _e256.y) / _e259)), 0f, 1f) * clamp((0.5f + ((_e266 - _e267) / _e269)), 0f, 1f));
    let _e277 = cov;
    if (_e277 < 1f) {
        let _e280 = uv_3;
        let _e281 = w_2;
        let _e282 = spin;
        let _e283 = glt_backdrop(_e280, _e281, _e282);
        local_3 = _e283;
    } else {
        local_3 = vec4(0f);
    }
    let _e287 = local_3;
    bg = _e287;
    let _e291 = rs;
    let _e294 = rs;
    let _e296 = sc;
    let _e301 = rs;
    shadow = (1f - smoothstep((0.85f * _e291), (1.3f * _e294), length((_e296 - (vec2<f32>(0.03f, -0.05f) * _e301)))));
    let _e308 = bg;
    let _e310 = bg;
    let _e314 = w_2;
    let _e316 = shadow;
    let _e319 = (_e310.xyz * (1f - ((0.45f * _e314) * _e316)));
    bg.x = _e319.x;
    bg.y = _e319.y;
    bg.z = _e319.z;
    let _e326 = back;
    if _e326 {
        let _e327 = tuv;
        let _e333 = glt_getToColor(clamp(_e327, vec2(0f), vec2(1f)));
        local_4 = _e333;
    } else {
        let _e334 = tuv;
        let _e340 = glt_getFromColor(clamp(_e334, vec2(0f), vec2(1f)));
        local_4 = _e340;
    }
    let _e342 = local_4;
    col = _e342;
    let _e344 = n;
    diff = (max(dot(_e344, glt_LIGHT), 0f) / 0.73996305f);
    let _e355 = w_2;
    k = (glt_shading * _e355);
    let _e360 = k;
    let _e365 = m;
    seam = (1f - ((0.6f * _e360) * (1f - smoothstep(0f, 0.03f, abs(_e365.z)))));
    let _e382 = n;
    let _e384 = d;
    spec = pow(max(dot(reflect(vec3<f32>(0.44997752f, -0.49997503f, 0.73996305f), _e382), -(_e384)), 0f), 30f);
    let _e392 = col;
    let _e394 = col;
    let _e399 = diff;
    let _e402 = k;
    let _e405 = seam;
    let _e408 = k;
    let _e410 = spec;
    let _e413 = (((_e394.xyz * mix(1f, (0.2f + (0.85f * _e399)), _e402)) * _e405) + vec3(((0.3f * _e408) * _e410)));
    col.x = _e413.x;
    col.y = _e413.y;
    col.z = _e413.z;
    let _e420 = bg;
    let _e422 = bg;
    let _e424 = (_e420.xyz * _e422.w);
    let _e425 = bg;
    let _e431 = col;
    let _e433 = col;
    let _e435 = (_e431.xyz * _e433.w);
    let _e436 = col;
    let _e442 = cov;
    o_1 = mix(vec4<f32>(_e424.x, _e424.y, _e424.z, _e425.w), vec4<f32>(_e435.x, _e435.y, _e435.z, _e436.w), vec4(_e442));
    let _e446 = o_1;
    let _e448 = o_1;
    let _e453 = (_e446.xyz / vec3(max(_e448.w, 0.000001f)));
    let _e454 = o_1;
    return vec4<f32>(_e453.x, _e453.y, _e453.z, _e454.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
