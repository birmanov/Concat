// SPDX-License-Identifier: MIT
// BrushWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_strokes: f32 = 4f;

const glt_angle: f32 = -7f;

const glt_roughness: f32 = 0.6f;

const glt_waviness: f32 = 0.5f;

const glt_PI: f32 = 3.1415927f;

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

fn glt_vnoise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e10 = p_7;
    i = floor(_e10);
    let _e13 = p_7;
    f = fract(_e13);
    let _e16 = f;
    let _e17 = f;
    let _e21 = f;
    f = ((_e16 * _e17) * (vec2(3f) - (2f * _e21)));
    let _e26 = i;
    let _e27 = glt_hash(_e26);
    let _e28 = i;
    let _e33 = glt_hash((_e28 + vec2<f32>(1f, 0f)));
    let _e34 = f;
    let _e37 = i;
    let _e42 = glt_hash((_e37 + vec2<f32>(0f, 1f)));
    let _e43 = i;
    let _e48 = glt_hash((_e43 + vec2<f32>(1f, 1f)));
    let _e49 = f;
    let _e52 = f;
    return mix(mix(_e27, _e33, _e34.x), mix(_e42, _e48, _e49.x), _e52.y);
}

fn glt_bristles(t: f32, u: f32, seed: f32) -> f32 {
    var t_1: f32;
    var u_1: f32;
    var seed_1: f32;

    t_1 = t;
    u_1 = u;
    seed_1 = seed;
    let _e15 = t_1;
    let _e18 = seed_1;
    let _e20 = u_1;
    let _e23 = seed_1;
    let _e26 = glt_vnoise(vec2<f32>(((_e15 * 26f) + _e18), ((_e20 * 1.3f) + _e23)));
    let _e29 = t_1;
    let _e32 = seed_1;
    let _e34 = u_1;
    let _e38 = glt_vnoise(vec2<f32>(((_e29 * 8f) - _e32), (_e34 * 0.7f)));
    return ((0.6f * _e26) + (0.4f * _e38));
}

fn glt_stroke(k: f32, t_2: f32, u_2: f32, U: f32, n: f32, h: f32) -> vec2<f32> {
    var k_1: f32;
    var t_3: f32;
    var u_3: f32;
    var U_1: f32;
    var n_1: f32;
    var h_1: f32;
    var local: f32;
    var dir: f32;
    var x: f32;
    var dur: f32;
    var local_1: f32;
    var start: f32;
    var s: f32;
    var r: f32 = glt_roughness;
    var lag: f32;
    var dry: f32;
    var head: f32;
    var b: f32;
    var front: f32;
    var streak: f32;
    var along: f32;
    var fringe: f32;
    var e: f32;
    var local_2: f32;
    var reach: f32;
    var hair: f32;
    var side: f32;
    var cover: f32;
    var wet: f32;

    k_1 = k;
    t_3 = t_2;
    u_3 = u_2;
    U_1 = U;
    n_1 = n;
    h_1 = h;
    let _e20 = k_1;
    if ((_e20 - (floor((_e20 / 2f)) * 2f)) < 0.5f) {
        local = 1f;
    } else {
        local = -1f;
    }
    let _e32 = local;
    dir = _e32;
    let _e34 = u_3;
    let _e35 = dir;
    x = (_e34 * _e35);
    let _e40 = n_1;
    dur = min(1f, (1.8f / (_e40 + 0.8f)));
    let _e46 = n_1;
    if (_e46 > 1f) {
        let _e49 = k_1;
        let _e51 = dur;
        let _e54 = n_1;
        local_1 = ((_e49 * (1f - _e51)) / (_e54 - 1f));
    } else {
        local_1 = 0f;
    }
    let _e60 = local_1;
    start = _e60;
    let _e62 = glt_progress;
    let _e63 = start;
    let _e65 = dur;
    s = clamp(((_e62 - _e63) / _e65), 0f, 1f);
    let _e71 = s;
    let _e72 = s;
    let _e73 = s;
    let _e77 = s;
    s = mix(_e71, ((_e72 * _e73) * (3f - (2f * _e77))), 0.7f);
    let _e86 = r;
    let _e89 = h_1;
    lag = ((0.15f + (0.6f * _e86)) * _e89);
    let _e94 = r;
    let _e97 = h_1;
    dry = ((0.1f + (0.9f * _e94)) * _e97);
    let _e100 = U_1;
    let _e102 = U_1;
    let _e103 = lag;
    let _e106 = h_1;
    let _e110 = dry;
    let _e115 = s;
    head = mix(-(_e100), ((((_e102 + _e103) + (0.3f * _e106)) + (1.15f * _e110)) + 0.01f), _e115);
    let _e118 = t_3;
    let _e119 = k_1;
    let _e122 = k_1;
    let _e125 = glt_bristles(_e118, (_e119 * 3.7f), (_e122 * 17f));
    b = _e125;
    let _e127 = head;
    let _e128 = lag;
    let _e130 = b;
    let _e135 = h_1;
    let _e137 = t_3;
    let _e139 = t_3;
    front = ((_e127 - (_e128 * (1f - _e130))) - (((0.3f * _e135) * _e137) * _e139));
    let _e143 = t_3;
    let _e146 = x;
    let _e149 = h_1;
    let _e151 = k_1;
    let _e156 = glt_bristles((_e143 * 1.7f), ((_e146 * 2f) / _e149), ((_e151 * 5f) + 9f));
    streak = _e156;
    let _e158 = front;
    let _e159 = x;
    let _e161 = dry;
    let _e168 = streak;
    along = clamp((((((_e158 - _e159) / (_e161 + 0.001f)) - 0.1f) - (0.8f * _e168)) * 6f), 0f, 1f);
    let _e179 = r;
    fringe = (0.1f + (0.7f * _e179));
    let _e183 = t_3;
    let _e187 = fringe;
    e = ((abs(_e183) - 1f) / _e187);
    let _e192 = x;
    let _e195 = h_1;
    let _e197 = k_1;
    let _e200 = t_3;
    if (_e200 > 0f) {
        local_2 = 3f;
    } else {
        local_2 = 0f;
    }
    let _e206 = local_2;
    let _e209 = glt_vnoise(vec2<f32>(((_e192 * 2.5f) / _e195), ((_e197 * 7f) + _e206)));
    reach = (0.5f + (0.5f * _e209));
    let _e213 = t_3;
    let _e216 = x;
    let _e219 = h_1;
    let _e221 = k_1;
    let _e226 = glt_bristles((_e213 * 1.4f), ((_e216 * 3f) / _e219), ((_e221 * 11f) + 3f));
    hair = clamp(((_e226 * 2f) - 0.5f), 0f, 1f);
    let _e235 = reach;
    let _e236 = hair;
    let _e238 = e;
    side = clamp(((((_e235 * _e236) - _e238) * 12f) + 1f), 0f, 1f);
    let _e248 = along;
    let _e249 = side;
    cover = (_e248 * _e249);
    let _e253 = glt_progress;
    let _e254 = start;
    let _e256 = dur;
    let _e266 = glt_progress;
    wet = ((1f - clamp((((_e253 - _e254) - _e256) / 0.25f), 0f, 1f)) * min(1f, ((1f - _e266) * 6f)));
    let _e273 = cover;
    let _e274 = cover;
    let _e275 = wet;
    let _e277 = t_3;
    let _e280 = x;
    let _e283 = h_1;
    let _e285 = k_1;
    let _e286 = glt_bristles((_e277 * 2f), ((_e280 * 2f) / _e283), _e285);
    return vec2<f32>(_e273, ((_e274 * _e275) * (_e286 - 0.5f)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a: f32 = -0.122173056f;
    var c: f32;
    var sn: f32;
    var q: vec2<f32>;
    var u_4: f32;
    var v: f32;
    var U_2: f32;
    var V: f32;
    var n_2: f32 = 4f;
    var h_2: f32;
    var A: f32;
    var w: f32;
    var y: f32;
    var hh: f32;
    var k_2: f32;
    var cover_1: f32 = 0f;
    var shade: f32 = 0f;
    var i_1: i32 = -1i;
    var j: f32;
    var s_1: vec2<f32>;
    var from_: vec4<f32>;
    var to: vec4<f32>;

    uv_1 = uv;
    let _e16 = a;
    c = cos(_e16);
    let _e19 = a;
    sn = sin(_e19);
    let _e22 = uv_1;
    let _e26 = glt_ratio;
    q = ((_e22 - vec2(0.5f)) * vec2<f32>(_e26, 1f));
    let _e31 = c;
    let _e32 = q;
    let _e35 = sn;
    let _e36 = q;
    u_4 = ((_e31 * _e32.x) + (_e35 * _e36.y));
    let _e41 = sn;
    let _e43 = q;
    let _e46 = c;
    let _e47 = q;
    v = ((-(_e41) * _e43.x) + (_e46 * _e47.y));
    let _e53 = c;
    let _e55 = glt_ratio;
    let _e57 = sn;
    U_2 = (0.5f * ((abs(_e53) * _e55) + abs(_e57)));
    let _e63 = sn;
    let _e65 = glt_ratio;
    let _e67 = c;
    V = (0.5f * ((abs(_e63) * _e65) + abs(_e67)));
    let _e80 = V;
    let _e82 = n_2;
    h_2 = ((2f * _e80) / _e82);
    let _e88 = h_2;
    A = (0.06f * _e88);
    let _e91 = v;
    let _e92 = A;
    let _e93 = u_4;
    let _e96 = U_2;
    let _e98 = v;
    let _e101 = h_2;
    let _e110 = A;
    let _e112 = u_4;
    let _e115 = U_2;
    let _e117 = v;
    let _e120 = h_2;
    w = ((_e91 + (_e92 * sin(((((_e93 * 5f) / _e96) + ((_e98 * 2f) / _e101)) + 1.3f)))) + ((0.5f * _e110) * sin((((_e112 * 11f) / _e115) - ((_e117 * 3f) / _e120)))));
    let _e127 = V;
    let _e129 = A;
    let _e132 = w;
    let _e135 = V;
    let _e138 = A;
    let _e142 = n_2;
    y = ((((_e127 + (1.5f * _e129)) - _e132) / ((2f * _e135) + (3f * _e138))) * _e142);
    let _e146 = V;
    let _e149 = A;
    let _e152 = n_2;
    hh = (((2f * _e146) + (3f * _e149)) / _e152);
    let _e155 = y;
    let _e158 = n_2;
    k_2 = clamp(floor(_e155), 0f, (_e158 - 1f));
    loop {
        let _e170 = i_1;
        if !((_e170 <= 1i)) {
            break;
        }
        {
            let _e177 = k_2;
            let _e178 = i_1;
            j = (_e177 + f32(_e178));
            let _e182 = j;
            let _e185 = j;
            let _e186 = n_2;
            if ((_e182 >= 0f) && (_e185 <= (_e186 - 1f))) {
                {
                    let _e191 = j;
                    let _e192 = y;
                    let _e193 = j;
                    let _e199 = u_4;
                    let _e200 = U_2;
                    let _e201 = n_2;
                    let _e202 = hh;
                    let _e203 = glt_stroke(_e191, (((_e192 - _e193) - 0.5f) * 2f), _e199, _e200, _e201, _e202);
                    s_1 = _e203;
                    let _e205 = cover_1;
                    let _e206 = s_1;
                    cover_1 = max(_e205, _e206.x);
                    let _e209 = shade;
                    let _e210 = s_1;
                    let _e212 = s_1;
                    shade = mix(_e209, _e210.y, _e212.x);
                }
            }
        }
        continuing {
            let _e174 = i_1;
            i_1 = (_e174 + 1i);
        }
    }
    let _e215 = uv_1;
    let _e216 = glt_getFromColor(_e215);
    from_ = _e216;
    let _e218 = uv_1;
    let _e219 = glt_getToColor(_e218);
    to = _e219;
    let _e221 = to;
    let _e223 = to;
    let _e227 = shade;
    let _e233 = min((_e223.xyz * (1f + (0.2f * _e227))), vec3(1f));
    to.x = _e233.x;
    to.y = _e233.y;
    to.z = _e233.z;
    let _e240 = from_;
    let _e241 = to;
    let _e242 = cover_1;
    return mix(_e240, _e241, vec4(_e242));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
