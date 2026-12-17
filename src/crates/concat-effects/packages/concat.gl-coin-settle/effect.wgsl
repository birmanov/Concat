// SPDX-License-Identifier: MIT
// CoinSettle from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_whirls: f32 = 4.5f;

const glt_twist: f32 = 0.6f;

const glt_shading: f32 = 0.7f;

const glt_PI: f32 = 3.1415927f;

const glt_D: f32 = 6f;

const glt_START_SCALE: f32 = 0.72f;

const glt_AA: f32 = 0.0015f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_rotAxis(v: vec3<f32>, a: vec3<f32>, t: f32) -> vec3<f32> {
    var v_1: vec3<f32>;
    var a_1: vec3<f32>;
    var t_1: f32;

    v_1 = v;
    a_1 = a;
    t_1 = t;
    let _e16 = v_1;
    let _e17 = t_1;
    let _e20 = a_1;
    let _e21 = v_1;
    let _e23 = t_1;
    let _e27 = a_1;
    let _e28 = a_1;
    let _e29 = v_1;
    let _e33 = t_1;
    return (((_e16 * cos(_e17)) + (cross(_e20, _e21) * sin(_e23))) + ((_e27 * dot(_e28, _e29)) * (1f - cos(_e33))));
}

fn glt_nonZero(x: f32) -> f32 {
    var x_1: f32;
    var local: f32;

    x_1 = x;
    let _e12 = x_1;
    if (_e12 < 0f) {
        let _e15 = x_1;
        local = min(_e15, -0.00001f);
    } else {
        let _e19 = x_1;
        local = max(_e19, 0.00001f);
    }
    let _e23 = local;
    return _e23;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var s: f32;
    var tilt: f32;
    var K: f32 = 0.04f;
    var phi: f32;
    var psi: f32;
    var axis: vec3<f32>;
    var e1_: vec3<f32>;
    var e2_: vec3<f32>;
    var n: vec3<f32>;
    var sc: f32;
    var hs: vec2<f32>;
    var h: f32;
    var C: vec3<f32>;
    var p_4: vec2<f32>;
    var d: vec3<f32>;
    var dn: f32;
    var t_2: f32;
    var g: vec3<f32>;
    var q: vec2<f32>;
    var eq: vec2<f32>;
    var g1_: vec2<f32>;
    var g2_: vec2<f32>;
    var ex: vec2<f32>;
    var m: f32;
    var L: vec3<f32> = vec3<f32>(-0.33686078f, 0.42107597f, -0.84215194f);
    var P: vec3<f32>;
    var ln: f32;
    var ts: f32;
    var gs: vec3<f32>;
    var es: vec2<f32>;
    var soft: f32;
    var shadow: f32;
    var bg: vec4<f32>;
    var img: vec4<f32>;
    var lit: f32;
    var spec: f32;
    var rim: vec2<f32>;

    uv_1 = uv;
    let _e13 = glt_progress;
    s = (1f - _e13);
    let _e19 = s;
    tilt = (1.5707964f * pow(_e19, 1.2f));
    let _e32 = K;
    let _e35 = s;
    let _e36 = K;
    let _e42 = K;
    let _e45 = K;
    phi = (((28.274334f * (sqrt((1f + _e32)) - sqrt((_e35 + _e36)))) / (sqrt((1f + _e42)) - sqrt(_e45))) - 0.4f);
    let _e52 = s;
    let _e54 = s;
    psi = ((glt_twist * _e52) * _e54);
    let _e57 = phi;
    let _e60 = phi;
    axis = vec3<f32>(-(sin(_e57)), cos(_e60), 0f);
    let _e65 = psi;
    let _e67 = psi;
    let _e71 = axis;
    let _e72 = tilt;
    let _e73 = glt_rotAxis(vec3<f32>(cos(_e65), sin(_e67), 0f), _e71, _e72);
    e1_ = _e73;
    let _e75 = psi;
    let _e78 = psi;
    let _e82 = axis;
    let _e83 = tilt;
    let _e84 = glt_rotAxis(vec3<f32>(-(sin(_e75)), cos(_e78), 0f), _e82, _e83);
    e2_ = _e84;
    let _e86 = e1_;
    let _e87 = e2_;
    n = cross(_e86, _e87);
    let _e92 = tilt;
    sc = mix(1f, glt_START_SCALE, (1f - cos(_e92)));
    let _e98 = glt_ratio;
    let _e102 = sc;
    hs = (vec2<f32>((0.5f * _e98), 0.5f) * _e102);
    let _e105 = hs;
    let _e107 = e1_;
    let _e111 = hs;
    let _e113 = e2_;
    h = (abs((_e105.x * _e107.z)) + abs((_e111.y * _e113.z)));
    let _e121 = h;
    C = vec3<f32>(0f, 0f, -(_e121));
    let _e125 = uv_1;
    let _e129 = glt_ratio;
    let _e131 = uv_1;
    p_4 = vec2<f32>(((_e125.x - 0.5f) * _e129), (_e131.y - 0.5f));
    let _e137 = p_4;
    d = vec3<f32>(_e137.x, _e137.y, glt_D);
    let _e142 = d;
    let _e143 = n;
    let _e145 = glt_nonZero(dot(_e142, _e143));
    dn = _e145;
    let _e147 = h;
    let _e149 = n;
    let _e152 = dn;
    t_2 = (((glt_D - _e147) * _e149.z) / _e152);
    let _e160 = d;
    let _e161 = t_2;
    let _e164 = C;
    g = ((vec3<f32>(0f, 0f, -6f) + (_e160 * _e161)) - _e164);
    let _e167 = g;
    let _e168 = e1_;
    let _e170 = g;
    let _e171 = e2_;
    q = vec2<f32>(dot(_e167, _e168), dot(_e170, _e171));
    let _e175 = q;
    let _e177 = hs;
    eq = (abs(_e175) - _e177);
    let _e180 = t_2;
    let _e181 = e1_;
    let _e183 = d;
    let _e184 = e1_;
    let _e186 = dn;
    let _e188 = n;
    g1_ = (_e180 * (_e181.xy - ((dot(_e183, _e184) / _e186) * _e188.xy)));
    let _e194 = t_2;
    let _e195 = e2_;
    let _e197 = d;
    let _e198 = e2_;
    let _e200 = dn;
    let _e202 = n;
    g2_ = (_e194 * (_e195.xy - ((dot(_e197, _e198) / _e200) * _e202.xy)));
    let _e208 = eq;
    let _e209 = g1_;
    let _e211 = g2_;
    ex = (_e208 / clamp(vec2<f32>(length(_e209), length(_e211)), vec2(0.001f), vec2(40f)));
    let _e223 = ex;
    let _e225 = ex;
    m = (1f - smoothstep(0f, glt_AA, max(_e223.x, _e225.y)));
    let _e231 = m;
    let _e234 = n;
    m = (_e231 * smoothstep(0.001f, 0.02f, abs(_e234.z)));
    let _e251 = p_4;
    P = vec3<f32>(_e251.x, _e251.y, 0f);
    let _e257 = L;
    let _e258 = n;
    ln = dot(_e257, _e258);
    let _e261 = C;
    let _e262 = P;
    let _e264 = n;
    let _e266 = ln;
    let _e267 = glt_nonZero(_e266);
    ts = (dot((_e261 - _e262), _e264) / _e267);
    let _e270 = P;
    let _e271 = L;
    let _e272 = ts;
    let _e275 = C;
    gs = ((_e270 + (_e271 * _e272)) - _e275);
    let _e278 = gs;
    let _e279 = e1_;
    let _e281 = gs;
    let _e282 = e2_;
    let _e286 = hs;
    es = (abs(vec2<f32>(dot(_e278, _e279), dot(_e281, _e282))) - _e286);
    let _e291 = ts;
    soft = (0.01f + (0.15f * clamp(_e291, 0f, 2f)));
    let _e299 = soft;
    let _e301 = soft;
    let _e302 = es;
    let _e304 = es;
    let _e311 = h;
    let _e316 = glt_progress;
    let _e321 = ts;
    shadow = ((((1f - smoothstep(-(_e299), _e301, max(_e302.x, _e304.y))) * smoothstep(0f, 0.15f, _e311)) * smoothstep(0f, 0.06f, _e316)) * smoothstep(0f, 0.02f, _e321));
    let _e325 = shadow;
    let _e328 = ln;
    shadow = (_e325 * smoothstep(0.03f, 0.15f, abs(_e328)));
    let _e332 = uv_1;
    let _e333 = glt_getFromColor(_e332);
    bg = _e333;
    let _e335 = bg;
    let _e337 = bg;
    let _e343 = shadow;
    let _e346 = (_e337.xyz * (1f - (0.42000002f * _e343)));
    bg.x = _e346.x;
    bg.y = _e346.y;
    bg.z = _e346.z;
    let _e353 = q;
    let _e355 = glt_ratio;
    let _e357 = q;
    let _e360 = sc;
    let _e371 = glt_getToColor(clamp(((vec2<f32>((_e353.x / _e355), _e357.y) / vec2(_e360)) + vec2(0.5f)), vec2(0f), vec2(1f)));
    img = _e371;
    let _e373 = L;
    let _e375 = n;
    let _e376 = L;
    lit = (_e373.z - dot(_e375, _e376));
    let _e380 = n;
    let _e381 = L;
    let _e395 = tilt;
    spec = (pow(max(-(dot(_e380, normalize((_e381 + vec3<f32>(0f, 0f, -1f))))), 0f), 30f) * sin(_e395));
    let _e402 = hs;
    let _e405 = eq;
    rim = (vec2(1f) - smoothstep(vec2(0f), vec2((0.025f * _e402.y)), -(_e405)));
    let _e413 = img;
    let _e415 = img;
    let _e419 = lit;
    let _e428 = spec;
    let _e431 = tilt;
    let _e434 = rim;
    let _e436 = rim;
    let _e443 = ((_e415.xyz * (1f + (glt_shading * max((1.2f * _e419), -0.45f)))) + vec3((glt_shading * ((0.3f * _e428) + ((0.25f * sin(_e431)) * max(_e434.x, _e436.y))))));
    img.x = _e443.x;
    img.y = _e443.y;
    img.z = _e443.z;
    let _e450 = bg;
    let _e451 = img;
    let _e452 = m;
    return mix(_e450, _e451, vec4(_e452));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
