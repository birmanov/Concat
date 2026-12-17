// SPDX-License-Identifier: MIT
// Atom from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_laps: f32 = 1.75f;

const glt_flatness: f32 = 0.34f;

const glt_rim: vec4<f32> = vec4<f32>(1f, 1f, 1f, 1f);

const glt_electron: vec4<f32> = vec4<f32>(0.85f, 0.95f, 1f, 1f);

const glt_PI: f32 = 3.1415927f;

const glt_TAU: f32 = 6.2831855f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_atomSmin(a: f32, b: f32, r: f32) -> f32 {
    var a_1: f32;
    var b_1: f32;
    var r_1: f32;
    var h: f32;

    a_1 = a;
    b_1 = b;
    r_1 = r;
    let _e15 = r_1;
    let _e16 = a_1;
    let _e17 = b_1;
    let _e23 = r_1;
    h = (max((_e15 - abs((_e16 - _e17))), 0f) / _e23);
    let _e26 = a_1;
    let _e27 = b_1;
    let _e29 = h;
    let _e30 = h;
    let _e32 = r_1;
    return (min(_e26, _e27) - (((_e29 * _e30) * _e32) * 0.25f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t: f32;
    var p_4: vec2<f32>;
    var k: f32 = 0.34f;
    var g: f32;
    var fit: f32;
    var far: f32;
    var size: f32;
    var lane: f32;
    var run: f32;
    var grow: f32;
    var aa: f32 = 0.0016666667f;
    var sk: f32;
    var edge: f32 = 1f;
    var spark: f32 = 0f;
    var spin: f32;
    var i: i32 = 0i;
    var a_2: f32;
    var q: vec2<f32>;
    var f: f32;
    var grad: f32;
    var d: f32;
    var start: f32;
    var local: f32;
    var phi: f32;
    var age: f32;
    var w: f32;
    var head: f32;
    var r_2: f32;
    var nr: f32;
    var m: f32;
    var on: f32;
    var c: vec4<f32>;

    uv_1 = uv;
    let _e11 = glt_progress;
    t = _e11;
    let _e13 = uv_1;
    let _e17 = glt_ratio;
    p_4 = ((_e13 - vec2(0.5f)) * vec2<f32>(_e17, 1f));
    let _e27 = t;
    g = pow(clamp(((_e27 - 0.15f) / 0.85f), 0f, 1f), 1.4f);
    let _e40 = glt_ratio;
    fit = mix(0.4f, 1f, clamp(_e40, 0f, 1f));
    let _e47 = glt_ratio;
    far = (0.5f * length(vec2<f32>(_e47, 1f)));
    let _e54 = fit;
    let _e56 = far;
    let _e57 = g;
    size = mix((0.28f * _e54), _e56, _e57);
    let _e61 = size;
    let _e63 = k;
    lane = ((0.42f * _e61) * _e63);
    let _e73 = t;
    let _e76 = t;
    run = (10.995575f * (1f - ((1f - _e73) * (1f - _e76))));
    let _e84 = k;
    let _e89 = far;
    let _e91 = g;
    grow = ((max((0.42f - (0.8f * _e84)), 0.03f) * _e89) * _e91);
    let _e100 = far;
    let _e102 = g;
    sk = (0.004f + ((0.2f * _e100) * _e102));
    let _e111 = t;
    spin = (0.6f * _e111);
    loop {
        let _e116 = i;
        if !((_e116 < 3i)) {
            break;
        }
        {
            let _e123 = spin;
            let _e124 = i;
            a_2 = (_e123 + ((f32(_e124) * glt_PI) / 3f));
            let _e131 = a_2;
            let _e133 = a_2;
            let _e136 = a_2;
            let _e138 = a_2;
            let _e143 = p_4;
            q = (mat2x2<f32>(vec2<f32>(cos(_e131), -(sin(_e133))), vec2<f32>(sin(_e136), cos(_e138))) * _e143);
            let _e146 = q;
            let _e148 = q;
            let _e150 = k;
            f = length(vec2<f32>(_e146.x, (_e148.y / _e150)));
            let _e155 = q;
            let _e157 = q;
            let _e159 = k;
            let _e160 = k;
            let _e165 = f;
            grad = (length(vec2<f32>(_e155.x, (_e157.y / (_e159 * _e160)))) / max(_e165, 0.0001f));
            let _e170 = f;
            let _e171 = size;
            let _e174 = grad;
            d = (abs((_e170 - _e171)) / max(_e174, 0.0001f));
            let _e179 = i;
            start = ((f32(_e179) * glt_TAU) / 3f);
            let _e185 = q;
            let _e187 = k;
            let _e189 = q;
            if (abs(_e189.x) < 0.000001f) {
                local = 0.000001f;
            } else {
                let _e195 = q;
                local = _e195.x;
            }
            let _e198 = local;
            let _e200 = start;
            let _e201 = (atan2((_e185.y / _e187), _e198) - _e200);
            phi = (_e201 - (floor((_e201 / glt_TAU)) * glt_TAU));
            let _e207 = run;
            let _e208 = phi;
            let _e210 = run;
            let _e214 = phi;
            age = min((_e207 - _e208), (max((_e210 - glt_TAU), 0f) + _e214));
            let _e218 = lane;
            let _e222 = age;
            let _e224 = g;
            let _e229 = grow;
            w = ((_e218 * (0.12f + (0.5f * max(smoothstep(0f, glt_TAU, _e222), _e224)))) + _e229);
            let _e232 = edge;
            let _e234 = d;
            let _e235 = w;
            let _e239 = age;
            let _e242 = sk;
            let _e243 = glt_atomSmin(_e232, mix(1f, (_e234 - _e235), smoothstep(0f, 0.2f, _e239)), _e242);
            edge = _e243;
            let _e244 = start;
            let _e245 = run;
            head = (_e244 + _e245);
            let _e248 = q;
            let _e249 = head;
            let _e251 = head;
            let _e253 = k;
            let _e256 = size;
            r_2 = length((_e248 - (vec2<f32>(cos(_e249), (sin(_e251) * _e253)) * _e256)));
            let _e261 = spark;
            let _e262 = r_2;
            let _e268 = r_2;
            spark = (_e261 + (exp((-(_e262) / 0.014f)) + (0.6f * exp((-(_e268) / 0.045f)))));
        }
        continuing {
            let _e120 = i;
            i = (_e120 + 1i);
        }
    }
    let _e277 = fit;
    let _e280 = aa;
    let _e285 = t;
    let _e289 = aa;
    let _e292 = grow;
    let _e295 = size;
    let _e297 = k;
    let _e299 = g;
    nr = ((((((0.06f * _e277) + (2f * _e280)) * smoothstep(0f, 0.25f, _e285)) - (2f * _e289)) + _e292) + (((0.8f * _e295) * _e297) * _e299));
    let _e303 = edge;
    let _e304 = p_4;
    let _e306 = nr;
    let _e308 = sk;
    let _e309 = glt_atomSmin(_e303, (length(_e304) - _e306), _e308);
    edge = _e309;
    let _e311 = aa;
    let _e313 = aa;
    let _e314 = edge;
    m = (1f - smoothstep(-(_e311), _e313, _e314));
    let _e320 = t;
    let _e325 = t;
    on = (smoothstep(0f, 0.06f, _e320) * (1f - smoothstep(0.75f, 1f, _e325)));
    let _e330 = uv_1;
    let _e331 = glt_getFromColor(_e330);
    let _e332 = uv_1;
    let _e333 = glt_getToColor(_e332);
    let _e334 = m;
    c = mix(_e331, _e333, vec4(_e334));
    let _e338 = c;
    let _e345 = c;
    let _e348 = edge;
    let _e356 = m;
    let _e362 = on;
    c = mix(_e338, vec4<f32>(1f, 1f, 1f, _e345.w), vec4(((((exp((-(abs(_e348)) / 0.003f)) * min((2f * (1f - _e356)), 1f)) * _e362) * 0.7f) * 1f)));
    let _e374 = c;
    let _e381 = c;
    let _e390 = spark;
    let _e391 = on;
    return mix(_e374, vec4<f32>(0.85f, 0.95f, 1f, max(_e381.w, 1f)), vec4((clamp((_e390 * _e391), 0f, 1f) * 1f)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
