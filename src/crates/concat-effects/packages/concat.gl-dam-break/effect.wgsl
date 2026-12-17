// SPDX-License-Identifier: MIT
// DamBreak from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_gloss: f32 = 0.6f;

const glt_foam: f32 = 0.6f;

const glt_leftward: bool = false;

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
    let _e8 = v_1;
    v3_ = fract((vec3<f32>(_e8.xyx) * 0.1031f));
    let _e15 = v3_;
    let _e16 = v3_;
    let _e17 = v3_;
    v3_ = (_e15 + vec3(dot(_e16, (_e17.yzx + vec3(33.33f)))));
    let _e25 = v3_;
    let _e27 = v3_;
    let _e30 = v3_;
    return fract(((_e25.x + _e27.y) * _e30.z));
}

fn glt_vnoise(v_2: vec2<f32>) -> f32 {
    var v_3: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    v_3 = v_2;
    let _e8 = v_3;
    i = floor(_e8);
    let _e11 = v_3;
    f = fract(_e11);
    let _e14 = f;
    let _e15 = f;
    let _e19 = f;
    f = ((_e14 * _e15) * (vec2(3f) - (2f * _e19)));
    let _e24 = i;
    let _e25 = glt_hash12_(_e24);
    let _e26 = i;
    let _e31 = glt_hash12_((_e26 + vec2<f32>(1f, 0f)));
    let _e32 = f;
    let _e35 = i;
    let _e40 = glt_hash12_((_e35 + vec2<f32>(0f, 1f)));
    let _e41 = i;
    let _e46 = glt_hash12_((_e41 + vec2<f32>(1f, 1f)));
    let _e47 = f;
    let _e50 = f;
    return mix(mix(_e25, _e31, _e32.x), mix(_e40, _e46, _e47.x), _e50.y);
}

fn glt_flowArea(a: f32, x: f32, tau: f32) -> f32 {
    var a_1: f32;
    var x_1: f32;
    var tau_1: f32;
    var p_4: f32;
    var q: f32;

    a_1 = a;
    x_1 = x;
    tau_1 = tau;
    let _e13 = a_1;
    let _e14 = tau_1;
    p_4 = (2f - (_e13 / _e14));
    let _e19 = x_1;
    let _e20 = tau_1;
    q = (2f - (_e19 / _e20));
    let _e24 = tau_1;
    let _e25 = p_4;
    let _e26 = p_4;
    let _e28 = p_4;
    let _e30 = q;
    let _e31 = q;
    let _e33 = q;
    return ((_e24 * (((_e25 * _e26) * _e28) - ((_e30 * _e31) * _e33))) / 27f);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t: f32;
    var L: f32;
    var local: f32;
    var u: f32;
    var x_2: f32;
    var tau_2: f32;
    var drain: f32;
    var a_2: f32;
    var xc: f32;
    var local_1: f32;
    var M: f32;
    var Mt: f32;
    var r: f32;
    var k: f32 = 0.12f;
    var sk: f32;
    var hs: f32;
    var dhs: f32;
    var e: f32;
    var moving: f32;
    var ramp: f32;
    var ph: f32;
    var ph2_: f32;
    var wave: f32;
    var dwave: f32;
    var h: f32;
    var slope: f32;
    var d: f32;
    var inside: f32;
    var src: vec2<f32>;
    var local_2: vec2<f32>;
    var img: vec4<f32>;
    var steep: f32;
    var lit: f32;
    var dd: f32;
    var near: f32;
    var fast: f32;
    var fq: vec2<f32>;
    var froth: f32;
    var foamDepth: f32;
    var fm: f32;
    var streak: f32;
    var spec: f32;
    var band: f32;
    var bg: vec4<f32>;
    var above: f32;
    var shadow: f32;

    uv_1 = uv;
    let _e8 = glt_progress;
    t = _e8;
    let _e10 = glt_ratio;
    L = _e10;
    if glt_leftward {
        let _e13 = uv_1;
        local = (1f - _e13.x);
    } else {
        let _e16 = uv_1;
        local = _e16.x;
    }
    let _e19 = local;
    u = _e19;
    let _e21 = u;
    let _e24 = L;
    x_2 = ((_e21 - 1f) * _e24);
    let _e28 = L;
    let _e32 = t;
    tau_2 = max(((1.6f * max(_e28, 0.8f)) * pow(_e32, 1.4f)), 0.0001f);
    let _e42 = t;
    drain = (1f - smoothstep(0.45f, 1f, _e42));
    let _e46 = L;
    let _e48 = tau_2;
    a_2 = max(-(_e46), -(_e48));
    let _e52 = x_2;
    let _e54 = tau_2;
    xc = min(_e52, (2f * _e54));
    let _e58 = xc;
    let _e59 = a_2;
    let _e61 = L;
    let _e65 = xc;
    let _e66 = a_2;
    if (_e65 > _e66) {
        let _e68 = a_2;
        let _e69 = xc;
        let _e70 = tau_2;
        let _e71 = glt_flowArea(_e68, _e69, _e70);
        local_1 = _e71;
    } else {
        local_1 = 0f;
    }
    let _e74 = local_1;
    M = (max((min(_e58, _e59) + _e61), 0f) + _e74);
    let _e77 = a_2;
    let _e78 = L;
    let _e80 = a_2;
    let _e82 = tau_2;
    let _e84 = tau_2;
    let _e85 = glt_flowArea(_e80, (2f * _e82), _e84);
    Mt = ((_e77 + _e78) + _e85);
    let _e89 = tau_2;
    let _e91 = x_2;
    let _e96 = tau_2;
    let _e100 = tau_2;
    r = (min(max(((2f * _e89) - _e91), 0f), (6f * _e96)) / (3f * _e100));
    let _e108 = r;
    let _e109 = r;
    let _e114 = k;
    sk = clamp((0.5f + ((0.5f * ((_e108 * _e109) - 1f)) / _e114)), 0f, 1f);
    let _e121 = r;
    let _e122 = r;
    let _e125 = sk;
    let _e127 = k;
    let _e128 = sk;
    let _e131 = sk;
    hs = (mix((_e121 * _e122), 1f, _e125) - ((_e127 * _e128) * (1f - _e131)));
    let _e137 = sk;
    let _e142 = r;
    let _e145 = tau_2;
    dhs = (((-((1f - _e137)) * 2f) * _e142) / (3f * _e145));
    let _e151 = t;
    e = smoothstep(0f, 0.02f, _e151);
    let _e155 = hs;
    let _e156 = e;
    hs = mix(1f, _e155, _e156);
    let _e158 = dhs;
    let _e159 = e;
    dhs = (_e158 * _e159);
    let _e162 = hs;
    moving = clamp((1f - _e162), 0f, 1f);
    let _e168 = moving;
    let _e174 = t;
    ramp = (min((_e168 * 4f), 1f) * (1f - _e174));
    let _e179 = x_2;
    let _e182 = t;
    ph = ((34f * _e179) - (60f * _e182));
    let _e187 = x_2;
    let _e190 = t;
    ph2_ = (((71f * _e187) - (115f * _e190)) + 1.7f);
    let _e197 = ph;
    let _e201 = ph2_;
    let _e205 = ramp;
    wave = (((0.014f * sin(_e197)) + (0.005f * sin(_e201))) * _e205);
    let _e211 = ph;
    let _e217 = ph2_;
    let _e221 = ramp;
    dwave = (((0.476f * cos(_e211)) + (0.355f * cos(_e217))) * _e221);
    let _e224 = hs;
    let _e225 = wave;
    let _e227 = drain;
    h = ((_e224 + _e225) * _e227);
    let _e230 = dhs;
    let _e231 = dwave;
    let _e233 = drain;
    slope = ((_e230 + _e231) * _e233);
    let _e236 = h;
    let _e237 = uv_1;
    d = (_e236 - _e237.y);
    let _e244 = t;
    let _e252 = d;
    inside = smoothstep(-0.00001f, ((0.003f * min((_e244 * 20f), 1f)) + 0.00001f), _e252);
    let _e255 = u;
    let _e256 = M;
    let _e257 = Mt;
    let _e259 = e;
    let _e261 = uv_1;
    let _e263 = h;
    src = vec2<f32>(mix(_e255, (_e256 / _e257), _e259), (_e261.y / max(_e263, 0.0001f)));
    if glt_leftward {
        let _e270 = src;
        let _e273 = src;
        local_2 = vec2<f32>((1f - _e270.x), _e273.y);
    } else {
        let _e276 = src;
        local_2 = _e276;
    }
    let _e278 = local_2;
    let _e284 = glt_getFromColor(clamp(_e278, vec2(0f), vec2(1f)));
    img = _e284;
    let _e286 = dhs;
    let _e288 = drain;
    steep = clamp(((-(_e286) * _e288) * 1.5f), 0f, 1f);
    let _e296 = slope;
    lit = clamp(((_e296 * 2.5f) + 0.6f), 0f, 1f);
    let _e305 = d;
    dd = max(_e305, 0f);
    let _e309 = dd;
    near = exp((-(_e309) / 0.08f));
    let _e315 = img;
    let _e317 = img;
    let _e320 = moving;
    let _e323 = src;
    let _e328 = steep;
    let _e334 = moving;
    let _e336 = near;
    let _e339 = lit;
    let _e343 = (_e317.xyz * ((1f - (_e320 * ((0.3f * (1f - _e323.y)) + (0.2f * _e328)))) - (((0.25f * _e334) * _e336) * (1f - _e339))));
    img.x = _e343.x;
    img.y = _e343.y;
    img.z = _e343.z;
    let _e350 = moving;
    fast = min((_e350 * 2f), 1f);
    let _e356 = x_2;
    let _e358 = t;
    let _e363 = d;
    fq = vec2<f32>(((_e356 - (0.9f * _e358)) * 16f), (_e363 * 30f));
    let _e368 = fq;
    let _e369 = glt_vnoise(_e368);
    let _e372 = fq;
    let _e380 = glt_vnoise(((_e372 * vec2<f32>(2.3f, 2.7f)) + vec2(5.1f)));
    froth = ((_e369 * 0.6f) + (_e380 * 0.4f));
    let _e387 = fast;
    let _e391 = froth;
    foamDepth = ((0.006f + (0.05f * _e387)) * (0.5f + _e391));
    let _e395 = fast;
    let _e399 = d;
    let _e405 = d;
    let _e406 = foamDepth;
    fm = (((glt_foam * _e395) * smoothstep(0f, 0.003f, _e399)) * (1f - smoothstep(0.6f, 1f, (_e405 / _e406))));
    let _e412 = fm;
    let _e415 = froth;
    let _e417 = fast;
    fm = (_e412 * smoothstep(0.25f, 0.55f, ((_e415 + (0.3f * _e417)) - 0.15f)));
    let _e424 = img;
    let _e426 = img;
    let _e432 = fm;
    let _e434 = mix(_e426.xyz, vec3<f32>(0.94f, 0.97f, 1f), vec3(_e432));
    img.x = _e434.x;
    img.y = _e434.y;
    img.z = _e434.z;
    let _e443 = x_2;
    let _e445 = t;
    let _e452 = glt_vnoise(vec2<f32>(((_e443 - (1.2f * _e445)) * 8f), 0.5f));
    streak = (0.5f + (0.5f * _e452));
    let _e456 = fast;
    let _e460 = lit;
    let _e464 = streak;
    spec = (((glt_gloss * _e456) * (0.2f + (0.8f * _e460))) * _e464);
    let _e467 = d;
    let _e471 = fast;
    band = exp((-(abs(((_e467 - 0.03f) - (0.03f * _e471)))) / 0.012f));
    let _e480 = img;
    let _e482 = img;
    let _e484 = spec;
    let _e486 = dd;
    let _e494 = d;
    let _e498 = band;
    let _e501 = fm;
    let _e506 = near;
    let _e511 = (_e482.xyz + vec3((_e484 * ((((0.8f * exp((-(_e486) / 0.008f))) * smoothstep(0f, 0.003f, _e494)) + ((0.35f * _e498) * (1f - _e501))) + (0.1f * _e506)))));
    img.x = _e511.x;
    img.y = _e511.y;
    img.z = _e511.z;
    let _e518 = img;
    let _e520 = img;
    let _e524 = min(_e520.xyz, vec3(1f));
    img.x = _e524.x;
    img.y = _e524.y;
    img.z = _e524.z;
    let _e531 = uv_1;
    let _e532 = glt_getToColor(_e531);
    bg = _e532;
    let _e534 = d;
    above = -(_e534);
    let _e537 = above;
    let _e547 = above;
    let _e550 = moving;
    shadow = ((exp((-(max(_e537, 0f)) / 0.05f)) * smoothstep(-0.002f, 0f, _e547)) * min((_e550 * 3f), 1f));
    let _e557 = bg;
    let _e559 = bg;
    let _e563 = shadow;
    let _e567 = drain;
    let _e572 = t;
    let _e576 = (_e559.xyz * (1f - (((0.35f * _e563) * smoothstep(0f, 0.3f, _e567)) * smoothstep(0f, 0.05f, _e572))));
    bg.x = _e576.x;
    bg.y = _e576.y;
    bg.z = _e576.z;
    let _e583 = bg;
    let _e584 = img;
    let _e585 = inside;
    return mix(_e583, _e584, vec4(_e585));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
