// SPDX-License-Identifier: MIT
// PinchLift from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_center: vec2<f32> = vec2<f32>(0.5f, 0.8f);

const glt_pleats: f32 = 9f;

const glt_depth: f32 = 0.8f;

const glt_swing: f32 = 0.5f;

const glt_shadow: f32 = 0.6f;

const glt_PI: f32 = 3.1415927f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_fanWidth(t: f32, r: f32) -> f32 {
    var t_1: f32;
    var r_1: f32;
    var a: f32;
    var s: f32;
    var m: f32;

    t_1 = t;
    r_1 = r;
    let _e13 = t_1;
    let _e17 = r_1;
    a = clamp((((_e13 - 0.03f) - (0.1f * _e17)) / 0.45f), 0f, 1f);
    let _e26 = a;
    let _e27 = a;
    let _e31 = a;
    let _e36 = a;
    let _e40 = a;
    let _e42 = a;
    s = (((_e26 * _e27) * (3f - (2f * _e31))) + (((0.15f * sin((glt_PI * _e36))) * _e40) * _e42));
    let _e48 = t_1;
    m = smoothstep(0.5f, 1f, _e48);
    let _e53 = s;
    let _e56 = m;
    let _e58 = r_1;
    return (mix(1f, 0.3f, _e53) + ((0.12f * _e56) * min(_e58, 1f)));
}

fn glt_pleatPhase(th: f32) -> f32 {
    var th_1: f32;

    th_1 = th;
    let _e15 = th_1;
    let _e19 = th_1;
    let _e28 = th_1;
    return (((9f * _e15) + (0.8f * sin(((3f * _e19) + 1f)))) + (0.5f * sin(((5f * _e28) + 2f))));
}

fn glt_hangAngle(d: vec2<f32>, sway: f32) -> f32 {
    var d_1: vec2<f32>;
    var sway_1: f32;
    var local: f32;
    var th_2: f32;

    d_1 = d;
    sway_1 = sway;
    let _e13 = d_1;
    let _e16 = d_1;
    if ((abs(_e13.x) + abs(_e16.y)) > 0f) {
        let _e22 = d_1;
        let _e24 = d_1;
        local = atan2(_e22.x, -(_e24.y));
    } else {
        local = 0f;
    }
    let _e30 = local;
    th_2 = _e30;
    let _e32 = th_2;
    let _e33 = sway_1;
    let _e35 = ((_e32 - _e33) + glt_PI);
    return ((_e35 - (floor((_e35 / 6.2831855f)) * 6.2831855f)) - glt_PI);
}

fn glt_cloth(d_2: vec2<f32>, t_2: f32, P: vec2<f32>, sway_2: f32) -> vec4<f32> {
    var d_3: vec2<f32>;
    var t_3: f32;
    var P_1: vec2<f32>;
    var sway_3: f32;
    var r_2: f32;
    var th_3: f32;
    var w: f32;
    var th0_: f32;
    var A: f32;
    var k: f32;
    var th1_: f32;
    var r0_: f32;
    var o: vec2<f32>;

    d_3 = d_2;
    t_3 = t_2;
    P_1 = P;
    sway_3 = sway_2;
    let _e17 = d_3;
    r_2 = length(_e17);
    let _e20 = d_3;
    let _e21 = sway_3;
    let _e22 = glt_hangAngle(_e20, _e21);
    th_3 = _e22;
    let _e24 = t_3;
    let _e25 = r_2;
    let _e26 = glt_fanWidth(_e24, _e25);
    w = _e26;
    let _e28 = th_3;
    let _e29 = w;
    th0_ = (_e28 / _e29);
    let _e33 = w;
    A = clamp(((1f - _e33) / 0.7f), 0f, 1f);
    let _e41 = th0_;
    let _e42 = glt_pleatPhase(_e41);
    k = _e42;
    let _e44 = th0_;
    let _e46 = A;
    let _e48 = k;
    let _e53 = th0_;
    th1_ = (_e44 + ((((0.9f * _e46) * sin(_e48)) * smoothstep(0f, 0.3f, (glt_PI - abs(_e53)))) / 9f));
    let _e65 = r_2;
    let _e68 = A;
    let _e72 = k;
    r0_ = (_e65 * (1f + ((0.12f * _e68) * (0.5f - (0.5f * cos(_e72))))));
    let _e80 = P_1;
    let _e81 = r0_;
    let _e82 = th1_;
    let _e84 = th1_;
    o = (_e80 + (_e81 * vec2<f32>(sin(_e82), -(cos(_e84)))));
    let _e91 = o;
    let _e92 = A;
    let _e93 = w;
    let _e95 = th_3;
    let _e98 = r_2;
    return vec4<f32>(_e91.x, _e91.y, _e92, (((glt_PI * _e93) - abs(_e95)) * _e98));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t_4: f32;
    var asp: vec2<f32>;
    var P_2: vec2<f32>;
    var m_1: f32;
    var C: vec2<f32>;
    var a_1: f32;
    var sway_4: f32;
    var d_4: vec2<f32>;
    var r_3: f32;
    var c: vec4<f32>;
    var src: vec2<f32>;
    var bd: vec2<f32>;
    var e: f32;
    var cov: f32;
    var w_1: f32;
    var h: f32;
    var x: f32;
    var img: vec4<f32> = vec4(0f);
    var th_4: f32;
    var N: f32 = 9f;
    var k_1: f32;
    var amp: f32;
    var A_1: f32;
    var aw: f32;
    var face: f32;
    var valley: f32;
    var shade: f32;
    var bg: vec4<f32>;
    var lift: f32;
    var cs: vec4<f32>;
    var ss: vec2<f32>;
    var sb: vec2<f32>;
    var sh: f32;
    var local_1: f32;
    var edge: f32;
    var es: vec2<f32>;
    var eb: vec2<f32>;
    var gap: f32;

    uv_1 = uv;
    let _e11 = glt_progress;
    t_4 = _e11;
    let _e13 = glt_ratio;
    asp = vec2<f32>(_e13, 1f);
    let _e17 = asp;
    P_2 = (glt_center * _e17);
    let _e20 = t_4;
    m_1 = clamp(((_e20 - 0.52f) / 0.48f), 0f, 1f);
    let _e29 = P_2;
    let _e31 = m_1;
    let _e32 = m_1;
    let _e34 = P_2;
    C = (_e29 - vec2<f32>(0f, ((_e31 * _e32) * (_e34.y + 0.25f))));
    let _e42 = t_4;
    a_1 = clamp(((_e42 - 0.1f) / 0.45f), 0f, 1f);
    let _e55 = a_1;
    let _e60 = a_1;
    let _e63 = a_1;
    let _e68 = m_1;
    sway_4 = (glt_swing * (((((0.22f * sin((8.16814f * _e55))) * (1f - _e60)) * _e63) * 3f) - (0.08f * _e68)));
    let _e73 = uv_1;
    let _e74 = asp;
    let _e76 = C;
    d_4 = ((_e73 * _e74) - _e76);
    let _e79 = d_4;
    r_3 = length(_e79);
    let _e82 = d_4;
    let _e83 = t_4;
    let _e84 = P_2;
    let _e85 = sway_4;
    let _e86 = glt_cloth(_e82, _e83, _e84, _e85);
    c = _e86;
    let _e88 = c;
    let _e90 = asp;
    src = (_e88.xy / _e90);
    let _e93 = src;
    let _e95 = src;
    let _e99 = asp;
    bd = (min(_e93, (vec2(1f) - _e95)) * _e99);
    let _e105 = c;
    let _e112 = t_4;
    e = (((0.002f * (1f + (2f * _e105.z))) * min(1f, (30f * _e112))) + 0.00001f);
    let _e119 = bd;
    let _e121 = bd;
    let _e124 = e;
    cov = clamp(((min(_e119.x, _e121.y) / _e124) + 0.5f), 0f, 1f);
    let _e132 = t_4;
    let _e133 = r_3;
    let _e134 = glt_fanWidth(_e132, _e133);
    w_1 = _e134;
    let _e137 = w_1;
    let _e140 = r_3;
    h = ((glt_PI * (1f - _e137)) * _e140);
    let _e143 = c;
    let _e145 = h;
    x = (_e143.w + _e145);
    let _e148 = cov;
    let _e150 = x;
    let _e152 = e;
    let _e155 = h;
    let _e157 = x;
    let _e159 = e;
    let _e162 = h;
    let _e166 = e;
    cov = (_e148 * (1f - clamp(((min((_e150 + (0.5f * _e152)), _e155) - max((_e157 - (0.5f * _e159)), -(_e162))) / _e166), 0f, 1f)));
    let _e176 = cov;
    if (_e176 > 0f) {
        {
            let _e179 = src;
            let _e185 = glt_getFromColor(clamp(_e179, vec2(0f), vec2(1f)));
            img = _e185;
            let _e186 = d_4;
            let _e187 = sway_4;
            let _e188 = glt_hangAngle(_e186, _e187);
            let _e189 = w_1;
            th_4 = (_e188 / _e189);
            let _e197 = th_4;
            let _e198 = glt_pleatPhase(_e197);
            k_1 = _e198;
            let _e203 = th_4;
            let _e210 = th_4;
            amp = (0.6f + ((0.4f * sin(((2f * _e203) + 2.5f))) * sin(((3f * _e210) + 0.7f))));
            let _e218 = c;
            let _e222 = amp;
            let _e226 = r_3;
            A_1 = (((sqrt(_e218.z) * glt_depth) * _e222) * smoothstep(0f, 0.25f, _e226));
            let _e231 = N;
            let _e233 = r_3;
            let _e234 = w_1;
            aw = (((0.003f * _e231) / max((_e233 * _e234), 0.001f)) + 0.05f);
            let _e242 = k_1;
            let _e244 = aw;
            face = clamp((sin(_e242) / _e244), -1f, 1f);
            let _e253 = k_1;
            valley = pow((0.5f - (0.5f * cos(_e253))), 3f);
            let _e261 = A_1;
            let _e263 = face;
            let _e267 = k_1;
            let _e274 = valley;
            shade = (1f + (_e261 * (((0.45f * _e263) * (0.4f + (0.6f * abs(sin(_e267))))) - (0.55f * _e274))));
            let _e280 = shade;
            let _e284 = c;
            let _e290 = r_3;
            shade = (_e280 + ((0.16000001f * _e284.z) * (1f - smoothstep(0f, 0.06f, _e290))));
            let _e295 = shade;
            let _e299 = c;
            let _e304 = r_3;
            shade = (_e295 - ((0.120000005f * _e299.z) * smoothstep(0.2f, 1f, _e304)));
            let _e308 = shade;
            let _e312 = c;
            let _e316 = c;
            shade = (_e308 - ((0.28f * sqrt(_e312.z)) * exp((-(_e316.w) / 0.025f))));
            let _e324 = img;
            let _e326 = img;
            let _e328 = shade;
            let _e331 = (_e326.xyz * max(_e328, 0f));
            img.x = _e331.x;
            img.y = _e331.y;
            img.z = _e331.z;
            let _e338 = cov;
            if (_e338 >= 1f) {
                let _e341 = img;
                return _e341;
            }
        }
    }
    let _e342 = uv_1;
    let _e343 = glt_getToColor(_e342);
    bg = _e343;
    let _e345 = t_4;
    lift = sin((glt_PI * _e345));
    let _e349 = lift;
    if (_e349 > 0f) {
        {
            let _e352 = d_4;
            let _e358 = t_4;
            let _e359 = P_2;
            let _e360 = sway_4;
            let _e361 = glt_cloth((_e352 - vec2<f32>(0.03f, -0.035f)), _e358, _e359, _e360);
            cs = _e361;
            let _e363 = cs;
            let _e365 = asp;
            ss = (_e363.xy / _e365);
            let _e368 = ss;
            let _e370 = ss;
            let _e374 = asp;
            sb = (min(_e368, (vec2(1f) - _e370)) * _e374);
            let _e380 = sb;
            let _e382 = sb;
            let _e385 = cs;
            sh = smoothstep(-0.05f, 0.04f, min(min(_e380.x, _e382.y), _e385.w));
            let _e390 = d_4;
            let _e391 = sway_4;
            let _e392 = glt_hangAngle(_e390, _e391);
            if (_e392 < 0f) {
                local_1 = -3.1415927f;
            } else {
                local_1 = glt_PI;
            }
            let _e398 = local_1;
            let _e399 = w_1;
            let _e403 = sway_4;
            edge = (((_e398 * _e399) * 0.999f) + _e403);
            let _e406 = r_3;
            let _e407 = edge;
            let _e409 = edge;
            let _e414 = t_4;
            let _e415 = P_2;
            let _e416 = sway_4;
            let _e417 = glt_cloth((_e406 * vec2<f32>(sin(_e407), -(cos(_e409)))), _e414, _e415, _e416);
            let _e419 = asp;
            es = (_e417.xy / _e419);
            let _e422 = es;
            let _e424 = es;
            let _e428 = asp;
            eb = (min(_e422, (vec2(1f) - _e424)) * _e428);
            let _e432 = m_1;
            let _e433 = m_1;
            let _e439 = c;
            let _e447 = c;
            gap = (((1f - (_e432 * _e433)) * smoothstep(-0.01f, 0f, -(_e439.w))) * (1f - smoothstep(0f, 0.05f, -(_e447.w))));
            let _e454 = gap;
            let _e458 = eb;
            let _e460 = eb;
            gap = (_e454 * smoothstep(-0.01f, 0.01f, min(_e458.x, _e460.y)));
            let _e465 = bg;
            let _e467 = bg;
            let _e473 = sh;
            let _e475 = lift;
            let _e482 = gap;
            let _e486 = (_e467.xyz * ((1f - ((0.33f * _e473) * _e475)) * (1f - (0.33f * _e482))));
            bg.x = _e486.x;
            bg.y = _e486.y;
            bg.z = _e486.z;
        }
    }
    let _e493 = bg;
    let _e494 = img;
    let _e495 = cov;
    return mix(_e493, _e494, vec4(_e495));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
