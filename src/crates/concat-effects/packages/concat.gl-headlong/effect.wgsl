// SPDX-License-Identifier: MIT
// Headlong from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_depth: f32 = 5f;

const glt_vivid: f32 = 1.5f;

const glt_SPOTS: i32 = 9i;

const glt_TAPS: i32 = 5i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_luma(c: vec3<f32>) -> f32 {
    var c_1: vec3<f32>;

    c_1 = c;
    let _e9 = c_1;
    return dot(_e9, vec3<f32>(0.299f, 0.587f, 0.114f));
}

fn glt_fold(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e11 = p_5;
    let _e13 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e11 - (floor((_e11 / _e13)) * _e13)))));
}

fn glt_ease(a: f32, b: f32, x: f32) -> f32 {
    var a_1: f32;
    var b_1: f32;
    var x_1: f32;

    a_1 = a;
    b_1 = b;
    x_1 = x;
    let _e13 = x_1;
    let _e14 = a_1;
    let _e16 = b_1;
    let _e17 = a_1;
    x_1 = clamp(((_e13 - _e14) / (_e16 - _e17)), 0f, 1f);
    let _e23 = x_1;
    let _e24 = x_1;
    let _e26 = x_1;
    let _e28 = x_1;
    let _e29 = x_1;
    return (((_e23 * _e24) * _e26) * ((_e28 * ((_e29 * 6f) - 15f)) + 10f));
}

fn glt_rim(q: vec2<f32>) -> f32 {
    var q_1: vec2<f32>;
    var d: vec2<f32>;
    var n: f32;

    q_1 = q;
    let _e10 = q_1;
    d = abs(((2f * _e10) - vec2(1f)));
    let _e17 = d;
    let _e18 = d;
    let _e19 = d;
    d = (_e17 * (_e18 * _e19));
    let _e22 = d;
    let _e23 = d;
    d = (_e22 * _e23);
    let _e25 = q_1;
    let _e30 = q_1;
    let _e38 = q_1;
    let _e43 = q_1;
    n = (sin(((_e25.x * 11f) + (2f * sin((_e30.y * 7f))))) + sin(((_e38.y * 13f) - (1.5f * sin((_e43.x * 9f))))));
    let _e55 = d;
    let _e57 = d;
    let _e61 = n;
    return smoothstep(0.35f, 0.95f, ((_e55.x + _e57.y) + (0.09f * _e61)));
}

fn glt_inkOf(sum: vec4<f32>) -> vec3<f32> {
    var sum_1: vec4<f32>;
    var c_2: vec3<f32>;

    sum_1 = sum;
    let _e9 = sum_1;
    let _e11 = sum_1;
    c_2 = (_e9.xyz / vec3(_e11.w));
    let _e17 = c_2;
    let _e18 = glt_luma(_e17);
    let _e20 = c_2;
    let _e21 = c_2;
    let _e22 = glt_luma(_e21);
    return clamp((vec3((0.8f * _e18)) + (glt_vivid * (_e20 - vec3(_e22)))), vec3(0f), vec3(1f));
}

fn glt_pageOf(sum_2: vec4<f32>) -> vec3<f32> {
    var sum_3: vec4<f32>;
    var c_3: vec3<f32>;

    sum_3 = sum_2;
    let _e9 = sum_3;
    let _e11 = sum_3;
    c_3 = (_e9.xyz / vec3(_e11.w));
    let _e18 = c_3;
    let _e19 = glt_luma(_e18);
    let _e25 = c_3;
    let _e26 = c_3;
    let _e27 = glt_luma(_e26);
    return clamp((vec3((0.3f + (0.65f * _e19))) + (1.3050001f * (_e25 - vec3(_e27)))), vec3(0f), vec3(1f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var da: vec4<f32> = vec4(0f);
    var db: vec4<f32>;
    var la: vec4<f32>;
    var lb: vec4<f32>;
    var ga: vec3<f32> = vec3<f32>(0.00005f, 0.00005f, 0.0001f);
    var gb: vec3<f32>;
    var stats: vec4<f32> = vec4(0f);
    var i: i32 = 0i;
    var q_2: vec2<f32>;
    var ca: vec4<f32>;
    var cb: vec4<f32>;
    var ya: f32;
    var yb: f32;
    var d_1: vec2<f32>;
    var l: vec2<f32>;
    var oa: vec2<f32>;
    var ob: vec2<f32>;
    var focus: vec2<f32>;
    var za: f32;
    var zb: f32;
    var pa: vec2<f32>;
    var pb: vec2<f32>;
    var ca_1: vec4<f32>;
    var cb_1: vec4<f32>;
    var own: vec4<f32>;
    var mean: vec2<f32>;
    var soft: f32;
    var y: vec4<f32> = vec4(0.00001f);
    var i_1: i32 = 0i;
    var n_1: f32;
    var o: vec2<f32>;
    var ta: vec4<f32>;
    var tb: vec4<f32>;
    var wa: f32;
    var inkA: f32;
    var edge: f32;
    var d_2: vec2<f32>;
    var outside: f32;
    var inkB: f32;
    var col: vec3<f32>;
    var late: bool;
    var flatness: f32;
    var local: vec3<f32>;

    uv_1 = uv;
    let _e12 = da;
    db = _e12;
    let _e14 = da;
    la = _e14;
    let _e16 = da;
    lb = _e16;
    let _e29 = ga;
    gb = _e29;
    loop {
        let _e36 = i;
        if !((_e36 < glt_SPOTS)) {
            break;
        }
        {
            let _e45 = i;
            q_2 = fract(((vec2<f32>(0.754878f, 0.56984f) * f32(_e45)) + vec2(0.4f)));
            let _e53 = q_2;
            let _e54 = glt_getFromColor(_e53);
            ca = _e54;
            let _e56 = q_2;
            let _e57 = glt_getToColor(_e56);
            cb = _e57;
            let _e59 = ca;
            let _e61 = glt_luma(_e59.xyz);
            ya = _e61;
            let _e63 = cb;
            let _e65 = glt_luma(_e63.xyz);
            yb = _e65;
            let _e67 = stats;
            let _e68 = ya;
            let _e69 = ca;
            let _e72 = ca;
            let _e74 = yb;
            let _e75 = cb;
            let _e78 = cb;
            stats = (_e67 + vec4<f32>((_e68 * _e69.w), _e72.w, (_e74 * _e75.w), _e78.w));
            let _e84 = ya;
            let _e85 = yb;
            let _e89 = ca;
            let _e91 = cb;
            d_1 = (exp((-8f * vec2<f32>(_e84, _e85))) * vec2<f32>(_e89.w, _e91.w));
            let _e97 = ya;
            let _e98 = yb;
            let _e102 = ca;
            let _e104 = cb;
            l = (exp((8f * vec2<f32>(_e97, _e98))) * vec2<f32>(_e102.w, _e104.w));
            let _e109 = da;
            let _e110 = ca;
            let _e111 = _e110.xyz;
            let _e117 = d_1;
            da = (_e109 + (vec4<f32>(_e111.x, _e111.y, _e111.z, 1f) * _e117.x));
            let _e121 = db;
            let _e122 = cb;
            let _e123 = _e122.xyz;
            let _e129 = d_1;
            db = (_e121 + (vec4<f32>(_e123.x, _e123.y, _e123.z, 1f) * _e129.y));
            let _e133 = la;
            let _e134 = ca;
            let _e135 = _e134.xyz;
            let _e141 = l;
            la = (_e133 + (vec4<f32>(_e135.x, _e135.y, _e135.z, 1f) * _e141.x));
            let _e145 = lb;
            let _e146 = cb;
            let _e147 = _e146.xyz;
            let _e153 = l;
            lb = (_e145 + (vec4<f32>(_e147.x, _e147.y, _e147.z, 1f) * _e153.y));
            let _e157 = ga;
            let _e158 = q_2;
            let _e163 = l;
            ga = (_e157 + (vec3<f32>(_e158.x, _e158.y, 1f) * _e163.x));
            let _e167 = gb;
            let _e168 = q_2;
            let _e173 = l;
            gb = (_e167 + (vec3<f32>(_e168.x, _e168.y, 1f) * _e173.y));
        }
        continuing {
            let _e39 = i;
            i = (_e39 + 1i);
        }
    }
    let _e177 = ga;
    let _e179 = ga;
    oa = (_e177.xy / vec2(_e179.z));
    let _e184 = gb;
    let _e186 = gb;
    ob = (_e184.xy / vec2(_e186.z));
    let _e191 = ob;
    focus = mix(_e191, vec2(0.5f), vec2(0.6f));
    let _e200 = glt_progress;
    let _e202 = glt_progress;
    let _e206 = glt_progress;
    za = exp((((-5f * _e200) * _e202) * (3f - (2f * _e206))));
    let _e217 = glt_progress;
    let _e218 = glt_ease(-0.2f, 0.9f, _e217);
    zb = exp((3.2f * (1f - _e218)));
    let _e223 = oa;
    let _e224 = uv_1;
    let _e225 = oa;
    let _e227 = za;
    pa = (_e223 + ((_e224 - _e225) * _e227));
    let _e231 = focus;
    let _e232 = uv_1;
    let _e233 = oa;
    let _e239 = focus;
    let _e242 = glt_progress;
    let _e247 = zb;
    pb = (_e231 + ((_e232 - mix(mix(_e233, vec2(0.5f), vec2(0.35f)), _e239, vec2(smoothstep(0.1f, 0.9f, _e242)))) * _e247));
    let _e251 = pa;
    let _e252 = glt_getFromColor(_e251);
    ca_1 = _e252;
    let _e254 = pb;
    let _e255 = glt_fold(_e254);
    let _e256 = glt_getToColor(_e255);
    cb_1 = _e256;
    let _e259 = ca_1;
    let _e261 = ca_1;
    let _e264 = cb_1;
    let _e266 = cb_1;
    let _e270 = ca_1;
    let _e272 = cb_1;
    let _e278 = (((_e259.xyz * _e261.w) + (_e264.xyz * _e266.w)) / vec3(max((_e270.w + _e272.w), 0.0001f)));
    own = (0.000001f * vec4<f32>(_e278.x, _e278.y, _e278.z, 1f));
    let _e286 = da;
    let _e287 = own;
    da = (_e286 + _e287);
    let _e289 = db;
    let _e290 = own;
    db = (_e289 + _e290);
    let _e292 = la;
    let _e293 = own;
    la = (_e292 + _e293);
    let _e295 = lb;
    let _e296 = own;
    lb = (_e295 + _e296);
    let _e298 = stats;
    let _e299 = own;
    let _e301 = glt_luma(_e299.xyz);
    stats = (_e298 + vec2<f32>(_e301, 0.000001f).xyxy);
    let _e306 = stats;
    let _e308 = stats;
    mean = (_e306.xz / _e308.yw);
    let _e315 = glt_progress;
    let _e321 = glt_progress;
    soft = ((0.02f * smoothstep(0f, 0.2f, _e315)) * (1f - smoothstep(0.8f, 1f, _e321)));
    loop {
        let _e331 = i_1;
        if !((_e331 < glt_TAPS)) {
            break;
        }
        {
            let _e338 = i_1;
            n_1 = (1.25664f * f32(_e338));
            let _e342 = soft;
            let _e343 = n_1;
            let _e345 = n_1;
            let _e349 = glt_ratio;
            o = ((_e342 * vec2<f32>(cos(_e343), sin(_e345))) / vec2<f32>(_e349, 1f));
            let _e354 = pa;
            let _e355 = o;
            let _e357 = glt_fold((_e354 + _e355));
            let _e358 = glt_getFromColor(_e357);
            ta = _e358;
            let _e360 = pb;
            let _e361 = o;
            let _e363 = glt_fold((_e360 + _e361));
            let _e364 = glt_getToColor(_e363);
            tb = _e364;
            let _e366 = y;
            let _e367 = ta;
            let _e369 = glt_luma(_e367.xyz);
            let _e370 = ta;
            let _e373 = ta;
            let _e375 = tb;
            let _e377 = glt_luma(_e375.xyz);
            let _e378 = tb;
            let _e381 = tb;
            y = (_e366 + vec4<f32>((_e369 * _e370.w), _e373.w, (_e377 * _e378.w), _e381.w));
        }
        continuing {
            let _e334 = i_1;
            i_1 = (_e334 + 1i);
        }
    }
    let _e385 = y;
    let _e387 = y;
    let _e389 = y;
    let _e392 = mean;
    let _e393 = ((_e387.xz / _e389.yw) - _e392);
    y.x = _e393.x;
    y.z = _e393.y;
    let _e402 = glt_progress;
    wa = (0.03f + (0.03f * smoothstep(0.2f, 0.5f, _e402)));
    let _e408 = wa;
    let _e410 = wa;
    let _e411 = y;
    let _e416 = glt_progress;
    let _e417 = glt_ease(0.35f, 0.62f, _e416);
    inkA = (1f - smoothstep(-(_e408), _e410, (_e411.x + (0.5f * _e417))));
    let _e426 = glt_progress;
    edge = (1f - smoothstep(0.76f, 0.92f, _e426));
    let _e430 = pb;
    d_2 = abs((_e430 - vec2(0.5f)));
    let _e437 = pb;
    let _e438 = glt_rim(_e437);
    let _e443 = d_2;
    let _e445 = d_2;
    outside = ((0.5f * _e438) + (4f * smoothstep(0.5f, 0.52f, max(_e443.x, _e445.y))));
    let _e456 = y;
    let _e458 = outside;
    let _e459 = edge;
    let _e464 = glt_progress;
    let _e465 = glt_ease(0.4f, 0.2f, _e464);
    inkB = (1f - smoothstep(-0.02f, 0.02f, ((_e456.z + (_e458 * _e459)) + _e465)));
    let _e470 = la;
    let _e471 = glt_pageOf(_e470);
    let _e472 = lb;
    let _e473 = glt_pageOf(_e472);
    let _e476 = glt_progress;
    col = mix(_e471, _e473, vec3(smoothstep(0.35f, 0.65f, _e476)));
    let _e481 = col;
    let _e482 = da;
    let _e483 = glt_inkOf(_e482);
    let _e484 = inkA;
    col = mix(_e481, _e483, vec3(_e484));
    let _e487 = col;
    let _e488 = db;
    let _e489 = glt_inkOf(_e488);
    let _e490 = inkB;
    col = mix(_e487, _e489, vec3(_e490));
    let _e493 = glt_progress;
    late = (_e493 > 0.5f);
    let _e499 = glt_progress;
    let _e504 = glt_progress;
    flatness = (smoothstep(0.02f, 0.2f, _e499) * (1f - smoothstep(0.82f, 0.99f, _e504)));
    let _e509 = late;
    if _e509 {
        let _e510 = cb_1;
        local = _e510.xyz;
    } else {
        let _e512 = ca_1;
        local = _e512.xyz;
    }
    let _e515 = local;
    let _e516 = col;
    let _e517 = flatness;
    let _e519 = mix(_e515, _e516, vec3(_e517));
    let _e520 = ca_1;
    let _e522 = cb_1;
    let _e526 = glt_progress;
    return vec4<f32>(_e519.x, _e519.y, _e519.z, mix(_e520.w, _e522.w, smoothstep(0.35f, 0.65f, _e526)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
