// SPDX-License-Identifier: MIT
// Knead from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_kneads: i32 = 3i;

const glt_shadow: f32 = 0.5f;

const glt_backColor: vec4<f32> = vec4<f32>(0.1f, 0.1f, 0.1f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_img(q: vec2<f32>, incoming: bool) -> vec4<f32> {
    var q_1: vec2<f32>;
    var incoming_1: bool;
    var local: vec4<f32>;

    q_1 = q;
    incoming_1 = incoming;
    let _e10 = incoming_1;
    if _e10 {
        let _e11 = q_1;
        let _e12 = glt_getToColor(_e11);
        local = _e12;
    } else {
        let _e13 = q_1;
        let _e14 = glt_getFromColor(_e13);
        local = _e14;
    }
    let _e16 = local;
    return _e16;
}

fn glt_unknead(q_2: vec2<f32>, n: i32) -> vec2<f32> {
    var q_3: vec2<f32>;
    var n_1: i32;
    var i: i32 = 0i;
    var local_1: vec2<f32>;

    q_3 = q_2;
    n_1 = n;
    loop {
        let _e12 = i;
        if !((_e12 < 5i)) {
            break;
        }
        {
            let _e19 = i;
            let _e20 = n_1;
            if (_e19 >= _e20) {
                break;
            }
            let _e22 = q_3;
            if (_e22.y < 0.5f) {
                let _e27 = q_3;
                let _e31 = q_3;
                local_1 = vec2<f32>((0.5f * _e27.x), (2f * _e31.y));
            } else {
                let _e37 = q_3;
                let _e42 = q_3;
                local_1 = vec2<f32>((0.5f + (0.5f * _e37.x)), ((2f * _e42.y) - 1f));
            }
            let _e49 = local_1;
            q_3 = _e49;
        }
        continuing {
            let _e16 = i;
            i = (_e16 + 1i);
        }
    }
    let _e50 = q_3;
    return _e50;
}

fn glt_unkneadRow(x: f32, row: f32, t: f32, n_2: i32) -> vec2<f32> {
    var x_1: f32;
    var row_1: f32;
    var t_1: f32;
    var n_3: i32;
    var h: f32;
    var i_1: i32 = 0i;
    var hi: f32;

    x_1 = x;
    row_1 = row;
    t_1 = t;
    n_3 = n_2;
    let _e14 = n_3;
    h = exp2(f32(_e14));
    loop {
        let _e20 = i_1;
        if !((_e20 < 5i)) {
            break;
        }
        {
            let _e27 = i_1;
            let _e28 = n_3;
            if (_e27 >= _e28) {
                break;
            }
            let _e30 = h;
            h = (_e30 * 0.5f);
            let _e33 = h;
            let _e34 = row_1;
            hi = step(_e33, _e34);
            let _e37 = row_1;
            let _e38 = hi;
            let _e39 = h;
            row_1 = (_e37 - (_e38 * _e39));
            let _e43 = x_1;
            let _e46 = hi;
            x_1 = ((0.5f * _e43) + (0.5f * _e46));
        }
        continuing {
            let _e24 = i_1;
            i_1 = (_e24 + 1i);
        }
    }
    let _e49 = x_1;
    let _e50 = t_1;
    return vec2<f32>(_e49, _e50);
}

fn glt_box(p_4: vec2<f32>, lo: vec2<f32>, hi_1: vec2<f32>, soft: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var lo_1: vec2<f32>;
    var hi_2: vec2<f32>;
    var soft_1: vec2<f32>;
    var d: vec2<f32>;

    p_5 = p_4;
    lo_1 = lo;
    hi_2 = hi_1;
    soft_1 = soft;
    let _e14 = p_5;
    let _e15 = lo_1;
    let _e17 = hi_2;
    let _e18 = p_5;
    let _e21 = soft_1;
    d = (min((_e14 - _e15), (_e17 - _e18)) / _e21);
    let _e24 = d;
    let _e26 = d;
    return clamp(min(_e24.x, _e26.y), 0f, 1f);
}

fn glt_layerShade(t_2: f32, amount: f32) -> f32 {
    var t_3: f32;
    var amount_1: f32;
    var c: f32;
    var c2_: f32;

    t_3 = t_2;
    amount_1 = amount;
    let _e11 = t_3;
    c = ((2f * _e11) - 1f);
    let _e16 = c;
    let _e17 = c;
    c2_ = (_e16 * _e17);
    let _e21 = amount_1;
    let _e23 = c;
    let _e26 = c2_;
    let _e30 = c2_;
    let _e32 = c2_;
    return (1f + (_e21 * (((0.25f * _e23) * (1f - _e26)) - ((0.55f * _e30) * _e32))));
}

fn glt_creases(y: f32, rows: f32, amount_2: f32) -> f32 {
    var y_1: f32;
    var rows_1: f32;
    var amount_3: f32;

    y_1 = y;
    rows_1 = rows;
    amount_3 = amount_2;
    let _e12 = y_1;
    let _e13 = rows_1;
    let _e16 = amount_3;
    let _e17 = glt_layerShade(fract((_e12 * _e13)), _e16);
    return _e17;
}

fn glt_kneaded(uv: vec2<f32>, n_4: i32, s: f32, incoming_2: bool, g: f32) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var n_5: i32;
    var s_1: f32;
    var incoming_3: bool;
    var g_1: f32;
    var env: f32;
    var rows_2: f32;
    var amount_4: f32;
    var st: vec2<f32>;
    var soft_2: vec2<f32>;
    var hiL: vec2<f32>;
    var loR: vec2<f32>;
    var l: vec2<f32>;
    var r: vec2<f32>;
    var xs: vec2<f32>;
    var lift: f32;
    var bottom: vec4<f32>;
    var c_1: vec4<f32>;
    var off: vec2<f32>;
    var sh: f32;
    var top: vec4<f32>;

    uv_1 = uv;
    n_5 = n_4;
    s_1 = s;
    incoming_3 = incoming_2;
    g_1 = g;
    let _e17 = s_1;
    let _e20 = s_1;
    env = ((4f * _e17) * (1f - _e20));
    let _e24 = n_5;
    rows_2 = exp2(f32(_e24));
    let _e28 = g_1;
    amount_4 = (glt_shadow * _e28);
    let _e33 = s_1;
    let _e37 = s_1;
    st = vec2<f32>(smoothstep(0f, 0.75f, _e33), smoothstep(0.25f, 1f, _e37));
    let _e42 = glt_ratio;
    let _e48 = st;
    let _e55 = st;
    soft_2 = (((vec2<f32>((0.004f / _e42), 0.004f) * smoothstep(0f, 0.3f, _e48.x)) * smoothstep(0f, 0.3f, (1f - _e55.y))) + vec2(0.000001f));
    let _e66 = st;
    let _e72 = st;
    hiL = vec2<f32>((0.5f + (0.5f * _e66.x)), (1f - (0.5f * _e72.y)));
    let _e80 = st;
    let _e85 = st;
    loR = vec2<f32>((0.5f - (0.5f * _e80.x)), (0.5f * _e85.y));
    let _e90 = uv_1;
    let _e91 = hiL;
    l = (_e90 / _e91);
    let _e94 = uv_1;
    let _e95 = loR;
    let _e98 = loR;
    r = ((_e94 - _e95) / (vec2(1f) - _e98));
    let _e104 = glt_ratio;
    xs = vec2<f32>((0.1f / _e104), 0.1f);
    let _e109 = env;
    let _e112 = st;
    lift = (_e109 * smoothstep(0f, 0.3f, _e112.x));
    let _e118 = l;
    let _e121 = l;
    let _e124 = n_5;
    let _e125 = glt_unknead(vec2<f32>((0.5f * _e118.x), _e121.y), _e124);
    let _e126 = incoming_3;
    let _e127 = glt_img(_e125, _e126);
    bottom = _e127;
    let _e129 = bottom;
    let _e131 = bottom;
    let _e133 = l;
    let _e135 = rows_2;
    let _e136 = amount_4;
    let _e137 = glt_creases(_e133.y, _e135, _e136);
    let _e142 = lift;
    let _e146 = xs;
    let _e148 = hiL;
    let _e150 = uv_1;
    let _e158 = (_e131.xyz * (_e137 * (1f - ((0.35f * _e142) * (1f - smoothstep(0f, _e146.x, (_e148.x - _e150.x)))))));
    bottom.x = _e158.x;
    bottom.y = _e158.y;
    bottom.z = _e158.z;
    let _e165 = bottom;
    let _e166 = uv_1;
    let _e170 = hiL;
    let _e171 = soft_2;
    let _e173 = soft_2;
    let _e174 = glt_box(_e166, vec2(-1f), (_e170 + _e171), _e173);
    c_1 = mix(glt_backColor, _e165, vec4(_e174));
    let _e179 = glt_ratio;
    let _e184 = lift;
    off = (vec2<f32>((0.02f / _e179), -0.03f) * _e184);
    let _e190 = glt_ratio;
    let _e191 = uv_1;
    let _e193 = off;
    let _e196 = loR;
    let _e200 = uv_1;
    let _e203 = off;
    let _e208 = uv_1;
    let _e210 = off;
    let _e213 = loR;
    let _e217 = uv_1;
    let _e220 = off;
    sh = (1f - smoothstep(0f, 0.05f, -(min((_e190 * min(((_e191.x - _e193.x) - _e196.x), ((1f - _e200.x) + _e203.x))), min(((_e208.y - _e210.y) - _e213.y), ((1f - _e217.y) + _e220.y))))));
    let _e229 = c_1;
    let _e231 = c_1;
    let _e237 = lift;
    let _e239 = sh;
    let _e242 = (_e231.xyz * (1f - ((0.3f * _e237) * _e239)));
    c_1.x = _e242.x;
    c_1.y = _e242.y;
    c_1.z = _e242.z;
    let _e251 = r;
    let _e255 = r;
    let _e258 = n_5;
    let _e259 = glt_unknead(vec2<f32>((0.5f + (0.5f * _e251.x)), _e255.y), _e258);
    let _e260 = incoming_3;
    let _e261 = glt_img(_e259, _e260);
    top = _e261;
    let _e263 = top;
    let _e265 = top;
    let _e267 = r;
    let _e269 = rows_2;
    let _e270 = amount_4;
    let _e271 = glt_creases(_e267.y, _e269, _e270);
    let _e274 = lift;
    let _e282 = lift;
    let _e286 = xs;
    let _e288 = uv_1;
    let _e290 = loR;
    let _e298 = (_e265.xyz * ((_e271 * (1f + (0.08f * _e274))) * (1f - ((0.35f * _e282) * (1f - smoothstep(0f, _e286.x, (_e288.x - _e290.x)))))));
    top.x = _e298.x;
    top.y = _e298.y;
    top.z = _e298.z;
    let _e305 = c_1;
    let _e306 = top;
    let _e307 = uv_1;
    let _e308 = loR;
    let _e311 = soft_2;
    let _e312 = glt_box(_e307, _e308, vec2(2f), _e311);
    return mix(_e305, _e306, vec4(_e312));
}

fn glt_interleave(uv_2: vec2<f32>, n_6: i32, w: f32, g_2: f32) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var n_7: i32;
    var w_1: f32;
    var g_3: f32;
    var rows_3: f32;
    var amount_5: f32;
    var y_2: f32;
    var row_2: f32;
    var t_4: f32;
    var local_2: f32;
    var side: f32;
    var f: f32;
    var tIn: f32;
    var tOut: f32;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var edge: f32;

    uv_3 = uv_2;
    n_7 = n_6;
    w_1 = w;
    g_3 = g_2;
    let _e14 = n_7;
    rows_3 = exp2(f32(_e14));
    let _e18 = g_3;
    amount_5 = (glt_shadow * _e18);
    let _e21 = uv_3;
    let _e23 = rows_3;
    y_2 = (_e21.y * _e23);
    let _e26 = y_2;
    row_2 = floor(_e26);
    let _e29 = y_2;
    let _e30 = row_2;
    t_4 = (_e29 - _e30);
    let _e33 = row_2;
    if ((_e33 - (floor((_e33 / 2f)) * 2f)) < 1f) {
        let _e41 = uv_3;
        local_2 = _e41.x;
    } else {
        let _e44 = uv_3;
        local_2 = (1f - _e44.x);
    }
    let _e48 = local_2;
    side = _e48;
    let _e53 = w_1;
    let _e56 = side;
    f = smoothstep(0f, 1f, clamp(((1.7f * _e53) - (0.7f * _e56)), 0f, 1f));
    let _e64 = t_4;
    let _e65 = f;
    tIn = clamp((_e64 / max(_e65, 0.0001f)), 0f, 1f);
    let _e73 = t_4;
    let _e74 = f;
    let _e77 = f;
    tOut = clamp(((_e73 - _e74) / max((1f - _e77), 0.0001f)), 0f, 1f);
    let _e86 = uv_3;
    let _e88 = row_2;
    let _e89 = tIn;
    let _e90 = n_7;
    let _e91 = glt_unkneadRow(_e86.x, _e88, _e89, _e90);
    let _e92 = glt_getToColor(_e91);
    a = _e92;
    let _e94 = uv_3;
    let _e96 = row_2;
    let _e97 = tOut;
    let _e98 = n_7;
    let _e99 = glt_unkneadRow(_e94.x, _e96, _e97, _e98);
    let _e100 = glt_getFromColor(_e99);
    b = _e100;
    let _e102 = a;
    let _e104 = a;
    let _e106 = tIn;
    let _e107 = amount_5;
    let _e108 = glt_layerShade(_e106, _e107);
    let _e109 = (_e104.xyz * _e108);
    a.x = _e109.x;
    a.y = _e109.y;
    a.z = _e109.z;
    let _e116 = b;
    let _e118 = b;
    let _e120 = tOut;
    let _e121 = amount_5;
    let _e122 = glt_layerShade(_e120, _e121);
    let _e123 = (_e118.xyz * _e122);
    b.x = _e123.x;
    b.y = _e123.y;
    b.z = _e123.z;
    let _e130 = a;
    let _e132 = a;
    let _e141 = f;
    let _e146 = (_e132.xyz * (1f - (0.2f * (1f - smoothstep(0f, 0.5f, _e141)))));
    a.x = _e146.x;
    a.y = _e146.y;
    a.z = _e146.z;
    let _e153 = b;
    let _e155 = b;
    let _e165 = f;
    let _e171 = (_e155.xyz * (1f - (0.2f * (1f - smoothstep(0f, 0.5f, (1f - _e165))))));
    b.x = _e171.x;
    b.y = _e171.y;
    b.z = _e171.z;
    let _e181 = f;
    let _e184 = f;
    edge = ((0.0015f * min(1f, ((8f * _e181) * (1f - _e184)))) + 0.000001f);
    let _e192 = a;
    let _e193 = b;
    let _e194 = edge;
    let _e196 = edge;
    let _e197 = t_4;
    let _e198 = f;
    let _e200 = rows_3;
    let _e202 = edge;
    let _e205 = f;
    return mix(_e192, _e193, vec4(smoothstep(-(_e194), _e196, (((_e197 - _e198) / _e200) + (_e202 * (1f - (2f * _e205)))))));
}

fn glt_transition(uv_4: vec2<f32>) -> vec4<f32> {
    var uv_5: vec2<f32>;
    var kn: i32 = 3i;
    var n_8: f32;
    var SWAP: f32 = 1.2f;
    var g_4: f32;
    var u: f32;
    var k: f32;
    var v: f32;
    var k_1: f32;

    uv_5 = uv_4;
    let _e15 = kn;
    n_8 = f32(_e15);
    let _e22 = glt_progress;
    let _e27 = glt_progress;
    g_4 = (smoothstep(0f, 0.12f, _e22) * smoothstep(0f, 0.12f, (1f - _e27)));
    let _e32 = glt_progress;
    let _e34 = n_8;
    let _e36 = SWAP;
    u = (_e32 * ((2f * _e34) + _e36));
    let _e40 = u;
    let _e41 = n_8;
    if (_e40 < _e41) {
        {
            let _e43 = u;
            k = floor(_e43);
            let _e46 = uv_5;
            let _e47 = k;
            let _e51 = u;
            let _e52 = k;
            let _e56 = g_4;
            let _e57 = glt_kneaded(_e46, i32(_e47), smoothstep(0f, 1f, (_e51 - _e52)), false, _e56);
            return _e57;
        }
    }
    let _e59 = n_8;
    let _e61 = SWAP;
    let _e63 = u;
    v = (((2f * _e59) + _e61) - _e63);
    let _e66 = v;
    let _e67 = n_8;
    if (_e66 < _e67) {
        {
            let _e69 = v;
            k_1 = floor(_e69);
            let _e72 = uv_5;
            let _e73 = k_1;
            let _e77 = v;
            let _e78 = k_1;
            let _e82 = g_4;
            let _e83 = glt_kneaded(_e72, i32(_e73), smoothstep(0f, 1f, (_e77 - _e78)), true, _e82);
            return _e83;
        }
    }
    let _e84 = uv_5;
    let _e85 = kn;
    let _e86 = u;
    let _e87 = n_8;
    let _e89 = SWAP;
    let _e91 = g_4;
    let _e92 = glt_interleave(_e84, _e85, ((_e86 - _e87) / _e89), _e91);
    return _e92;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
