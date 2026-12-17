// SPDX-License-Identifier: MIT
// Runway from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_lift: f32 = 0.7f;

const glt_reflection: f32 = 0.35f;

const glt_F: f32 = 1.5f;

const glt_PI: f32 = 3.1415927f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_haze(d: vec3<f32>, w: f32) -> vec4<f32> {
    var d_1: vec3<f32>;
    var w_1: f32;
    var ca: vec4<f32> = vec4(0f);
    var cb: vec4<f32> = vec4(0f);
    var i: i32 = 0i;
    var k: f32;
    var q: vec2<f32>;
    var fa: vec4<f32>;
    var fb: vec4<f32>;
    var c: vec4<f32>;
    var e: f32;

    d_1 = d;
    w_1 = w;
    loop {
        let _e19 = i;
        if !((_e19 < 4i)) {
            break;
        }
        {
            let _e26 = i;
            k = f32(_e26);
            let _e32 = k;
            let _e35 = k;
            let _e39 = k;
            q = (vec2(0.5f) + ((0.15f + (0.07f * _e32)) * vec2<f32>(cos((_e35 * 2.4f)), sin((_e39 * 2.4f)))));
            let _e48 = q;
            let _e49 = glt_getFromColor(_e48);
            fa = _e49;
            let _e51 = q;
            let _e52 = glt_getToColor(_e51);
            fb = _e52;
            let _e54 = ca;
            let _e55 = fa;
            let _e57 = fa;
            let _e59 = (_e55.xyz * _e57.w);
            let _e60 = fa;
            ca = (_e54 + vec4<f32>(_e59.x, _e59.y, _e59.z, _e60.w));
            let _e67 = cb;
            let _e68 = fb;
            let _e70 = fb;
            let _e72 = (_e68.xyz * _e70.w);
            let _e73 = fb;
            cb = (_e67 + vec4<f32>(_e72.x, _e72.y, _e72.z, _e73.w));
        }
        continuing {
            let _e23 = i;
            i = (_e23 + 1i);
        }
    }
    let _e80 = ca;
    let _e81 = cb;
    let _e82 = w_1;
    c = mix(_e80, _e81, vec4(_e82));
    let _e86 = d_1;
    let _e88 = d_1;
    e = (_e86.y / length(_e88));
    let _e92 = c;
    let _e94 = c;
    let _e104 = e;
    let _e106 = e;
    let _e111 = ((_e92.xyz / vec3(max(_e94.w, 0.0001f))) * (0.36f + (0.42f * exp(((-8f * _e104) * _e106)))));
    let _e112 = c;
    return vec4<f32>(_e111.x, _e111.y, _e111.z, (_e112.w / 4f));
}

fn glt_hitTo(o: vec3<f32>, d_2: vec3<f32>) -> vec3<f32> {
    var o_1: vec3<f32>;
    var d_3: vec3<f32>;
    var t: f32;
    var h: vec3<f32>;
    var local: f32;

    o_1 = o;
    d_3 = d_2;
    let _e12 = o_1;
    let _e15 = d_3;
    t = ((1f - _e12.z) / _e15.z);
    let _e19 = o_1;
    let _e20 = d_3;
    let _e21 = t;
    h = (_e19 + (_e20 * _e21));
    let _e25 = h;
    let _e27 = glt_ratio;
    let _e31 = h;
    let _e33 = d_3;
    if (_e33.z > 0f) {
        let _e37 = t;
        local = _e37;
    } else {
        local = -1f;
    }
    let _e41 = local;
    return vec3<f32>(((_e25.x / _e27) + 0.5f), _e31.y, _e41);
}

fn glt_cover(q_1: vec2<f32>, t_1: f32, aa: f32) -> f32 {
    var q_2: vec2<f32>;
    var t_2: f32;
    var aa_1: f32;
    var e_1: vec2<f32>;
    var local_1: f32;

    q_2 = q_1;
    t_2 = t_1;
    aa_1 = aa;
    let _e13 = q_2;
    let _e15 = q_2;
    let _e19 = glt_ratio;
    e_1 = (min(_e13, (vec2(1f) - _e15)) * vec2<f32>(_e19, 1f));
    let _e24 = t_2;
    if (_e24 > 0f) {
        let _e28 = e_1;
        let _e30 = e_1;
        let _e34 = t_2;
        let _e35 = aa_1;
        local_1 = clamp((0.5f + ((min(_e28.x, _e30.y) * glt_F) / (_e34 * _e35))), 0f, 1f);
    } else {
        local_1 = 0f;
    }
    let _e44 = local_1;
    return _e44;
}

fn glt_mirrored(o_2: vec3<f32>, r: vec3<f32>) -> vec3<f32> {
    var o_3: vec3<f32>;
    var r_1: vec3<f32>;
    var h_1: vec3<f32>;
    var c_1: vec4<f32>;

    o_3 = o_2;
    r_1 = r;
    let _e11 = o_3;
    let _e12 = r_1;
    let _e13 = glt_hitTo(_e11, _e12);
    h_1 = _e13;
    let _e15 = h_1;
    let _e19 = h_1;
    let _e24 = h_1;
    let _e29 = h_1;
    let _e34 = h_1;
    if (((((_e15.z <= 0f) || (_e19.x < 0f)) || (_e24.x > 1f)) || (_e29.y < 0f)) || (_e34.y > 1f)) {
        return vec3(0f);
    }
    let _e41 = h_1;
    let _e43 = glt_getToColor(_e41.xy);
    c_1 = _e43;
    let _e45 = c_1;
    let _e47 = c_1;
    let _e51 = h_1;
    return ((_e45.xyz * _e47.w) * (1f - _e51.y));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var s: f32;
    var b: f32;
    var a: f32;
    var x: f32;
    var env: f32;
    var m: f32;
    var pitch: f32;
    var o_4: vec3<f32>;
    var fw: vec3<f32>;
    var up: vec3<f32>;
    var d_4: vec3<f32>;
    var aa_2: f32;
    var w_2: f32;
    var c_2: vec4<f32>;
    var hg: vec3<f32>;
    var ht: vec3<f32>;
    var along: vec3<f32>;
    var n: vec3<f32>;
    var dn: f32;
    var local_2: f32;
    var local_3: f32;
    var tf: f32;
    var hf: vec3<f32>;
    var qf: vec2<f32>;
    var f: vec4<f32>;
    var lie: f32;

    uv_1 = uv;
    let _e9 = glt_progress;
    p_4 = _e9;
    let _e11 = p_4;
    s = clamp((_e11 / 0.4f), 0f, 1f);
    let _e18 = p_4;
    b = clamp(((_e18 - 0.4f) / 0.14f), 0f, 1f);
    let _e30 = s;
    let _e32 = s;
    let _e35 = b;
    let _e38 = b;
    a = (((1.5707964f * _e30) * _e32) - ((0.24f * _e35) * (1f - _e38)));
    let _e45 = p_4;
    let _e48 = p_4;
    x = (1f - ((1f - _e45) * sqrt((1f - _e48))));
    let _e54 = x;
    env = sin((glt_PI * _e54));
    let _e58 = env;
    let _e59 = env;
    env = (_e58 * _e59);
    let _e63 = p_4;
    m = smoothstep(0.05f, 1f, _e63);
    let _e69 = env;
    pitch = (0.525f * _e69);
    let _e77 = env;
    let _e82 = m;
    o_4 = vec3<f32>(0f, (0.5f + (0.77f * _e77)), (-1.5f + _e82));
    let _e87 = pitch;
    let _e90 = pitch;
    fw = vec3<f32>(0f, -(sin(_e87)), cos(_e90));
    let _e95 = pitch;
    let _e97 = pitch;
    up = vec3<f32>(0f, cos(_e95), sin(_e97));
    let _e101 = uv_1;
    let _e105 = glt_ratio;
    let _e110 = up;
    let _e111 = uv_1;
    let _e117 = fw;
    d_4 = ((vec3<f32>(((_e101.x - 0.5f) * _e105), 0f, 0f) + (_e110 * (_e111.y - 0.5f))) + (_e117 * glt_F));
    let _e124 = p_4;
    let _e127 = p_4;
    aa_2 = max((0.0025f * min(1f, ((120f * _e124) * (1f - _e127)))), 0.0001f);
    let _e137 = p_4;
    w_2 = smoothstep(0.2f, 0.8f, _e137);
    let _e140 = d_4;
    let _e141 = w_2;
    let _e142 = glt_haze(_e140, _e141);
    c_2 = _e142;
    let _e144 = d_4;
    if (_e144.y < 0f) {
        {
            let _e148 = o_4;
            let _e149 = d_4;
            let _e150 = o_4;
            let _e152 = d_4;
            hg = (_e148 - (_e149 * (_e150.y / _e152.y)));
            let _e158 = c_2;
            let _e160 = c_2;
            let _e167 = a;
            let _e170 = hg;
            let _e171 = d_4;
            let _e173 = d_4;
            let _e176 = d_4;
            let _e179 = glt_mirrored(_e170, vec3<f32>(_e171.x, -(_e173.y), _e176.z));
            let _e181 = ((_e160.xyz * 0.55f) + ((0.175f * sin(_e167)) * _e179));
            c_2.x = _e181.x;
            c_2.y = _e181.y;
            c_2.z = _e181.z;
        }
    }
    let _e188 = o_4;
    let _e189 = d_4;
    let _e190 = glt_hitTo(_e188, _e189);
    ht = _e190;
    let _e192 = c_2;
    let _e193 = ht;
    let _e195 = glt_getToColor(_e193.xy);
    let _e196 = ht;
    let _e198 = ht;
    let _e200 = aa_2;
    let _e201 = glt_cover(_e196.xy, _e198.z, _e200);
    c_2 = mix(_e192, _e195, vec4(_e201));
    let _e205 = a;
    let _e207 = a;
    along = vec3<f32>(0f, cos(_e205), sin(_e207));
    let _e212 = a;
    let _e215 = a;
    n = vec3<f32>(0f, -(sin(_e212)), cos(_e215));
    let _e219 = d_4;
    let _e220 = n;
    dn = dot(_e219, _e220);
    let _e223 = o_4;
    let _e224 = n;
    let _e227 = dn;
    if (abs(_e227) < 0.0001f) {
        let _e231 = dn;
        if (_e231 < 0f) {
            local_2 = -0.0001f;
        } else {
            local_2 = 0.0001f;
        }
        let _e238 = local_2;
        local_3 = _e238;
    } else {
        let _e239 = dn;
        local_3 = _e239;
    }
    let _e241 = local_3;
    tf = (-(dot(_e223, _e224)) / _e241);
    let _e244 = o_4;
    let _e245 = d_4;
    let _e246 = tf;
    hf = (_e244 + (_e245 * _e246));
    let _e250 = hf;
    let _e252 = glt_ratio;
    let _e256 = hf;
    let _e257 = along;
    qf = vec2<f32>(((_e250.x / _e252) + 0.5f), dot(_e256, _e257));
    let _e261 = qf;
    let _e262 = glt_getFromColor(_e261);
    f = _e262;
    let _e264 = a;
    lie = sin(_e264);
    let _e267 = f;
    let _e269 = f;
    let _e273 = lie;
    let _e278 = lie;
    let _e283 = qf;
    let _e292 = (_e269.xyz * ((1f - (0.2f * _e273)) * (1f - ((0.5f * _e278) * exp((-10f * abs((1f - _e283.y))))))));
    f.x = _e292.x;
    f.y = _e292.y;
    f.z = _e292.z;
    let _e299 = f;
    let _e301 = f;
    let _e303 = lie;
    let _e307 = hf;
    let _e308 = d_4;
    let _e309 = n;
    let _e311 = glt_mirrored(_e307, reflect(_e308, _e309));
    let _e313 = (_e301.xyz + (((glt_reflection * _e303) * 0.6f) * _e311));
    f.x = _e313.x;
    f.y = _e313.y;
    f.z = _e313.z;
    let _e320 = c_2;
    let _e321 = f;
    let _e322 = qf;
    let _e323 = tf;
    let _e324 = aa_2;
    let _e325 = glt_cover(_e322, _e323, _e324);
    return mix(_e320, _e321, vec4(_e325));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
