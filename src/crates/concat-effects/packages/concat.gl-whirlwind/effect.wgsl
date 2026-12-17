// SPDX-License-Identifier: MIT
// Whirlwind from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_turns: f32 = 1.6f;

const glt_size: f32 = 0.32f;

const glt_PI: f32 = 3.1415927f;

const glt_TAPS: i32 = 16i;

const glt_LEAN: f32 = 0.35f;

const glt_PX: f32 = 0.004f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_mirrored(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;
    var m: vec2<f32>;

    v_1 = v;
    let _e11 = v_1;
    let _e13 = vec2(2f);
    m = (_e11 - (floor((_e11 / _e13)) * _e13));
    let _e19 = m;
    let _e21 = m;
    let _e25 = m;
    return mix(_e19, (vec2(2f) - _e21), step(vec2(1f), _e25));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t: f32;
    var R: f32;
    var Q: vec2<f32>;
    var S: f32;
    var reach: f32 = 0.185f;
    var x: f32;
    var c: vec2<f32>;
    var ramp: f32;
    var g: f32;
    var d: vec2<f32>;
    var s2_: f32;
    var k: f32;
    var k3_: f32;
    var kp: f32;
    var A: f32 = 10.053097f;
    var th: f32;
    var inflow: f32;
    var spread: f32;
    var col: vec4<f32> = vec4(0f);
    var wsum: f32 = 0f;
    var i: i32 = 0i;
    var u: f32;
    var a: f32;
    var w: f32;
    var ca: f32;
    var sa: f32;
    var s: vec2<f32>;
    var f: f32;
    var su: vec2<f32>;
    var v_2: vec4<f32>;

    uv_1 = uv;
    let _e11 = glt_progress;
    t = _e11;
    let _e13 = glt_ratio;
    R = _e13;
    let _e15 = uv_1;
    let _e17 = R;
    let _e19 = uv_1;
    Q = vec2<f32>((_e15.x * _e17), _e19.y);
    let _e23 = R;
    S = (glt_size * min(_e23, 1f));
    let _e34 = t;
    let _e39 = t;
    x = (_e34 + ((0.3f * sin((6.2831855f * _e39))) / 6.2831855f));
    let _e49 = reach;
    let _e51 = R;
    let _e52 = reach;
    let _e54 = x;
    let _e58 = t;
    c = vec2<f32>(mix(-(_e49), (_e51 + _e52), _e54), (0.5f + (0.08f * sin((_e58 * 6f)))));
    let _e67 = S;
    let _e70 = R;
    ramp = min((2f * _e67), (0.7f * _e70));
    let _e75 = ramp;
    let _e76 = c;
    let _e80 = ramp;
    let _e81 = R;
    let _e82 = c;
    g = (smoothstep(0f, _e75, _e76.x) * smoothstep(0f, _e80, (_e81 - _e82.x)));
    let _e88 = Q;
    let _e89 = c;
    d = (_e88 - _e89);
    let _e92 = S;
    let _e93 = S;
    s2_ = (_e92 * _e93);
    let _e96 = s2_;
    let _e97 = d;
    let _e98 = d;
    let _e100 = s2_;
    k = (_e96 / (dot(_e97, _e98) + _e100));
    let _e104 = k;
    let _e105 = k;
    let _e107 = k;
    k3_ = ((_e104 * _e105) * _e107);
    let _e110 = k3_;
    let _e111 = g;
    kp = (_e110 * _e111);
    let _e120 = A;
    let _e121 = kp;
    th = (_e120 * _e121);
    let _e126 = kp;
    inflow = (1f + (0.5f * _e126));
    let _e131 = th;
    let _e133 = k;
    let _e138 = A;
    let _e140 = g;
    let _e142 = d;
    let _e145 = k3_;
    let _e147 = k;
    let _e149 = s2_;
    spread = min((((0.15f * _e131) * _e133) + ((((((0.024f * _e138) * _e140) * length(_e142)) * _e145) * _e147) / _e149)), 1f);
    loop {
        let _e162 = i;
        if !((_e162 < glt_TAPS)) {
            break;
        }
        {
            let _e168 = i;
            u = ((f32(_e168) / 15f) - 0.5f);
            let _e178 = th;
            let _e179 = spread;
            let _e180 = u;
            a = (_e178 + (_e179 * _e180));
            let _e185 = u;
            w = (1f - abs(_e185));
            let _e189 = a;
            ca = cos(_e189);
            let _e192 = a;
            sa = sin(_e192);
            let _e195 = c;
            let _e196 = ca;
            let _e197 = sa;
            let _e199 = sa;
            let _e200 = ca;
            let _e204 = d;
            let _e206 = inflow;
            s = (_e195 + ((mat2x2<f32>(vec2<f32>(_e196, -(_e197)), vec2<f32>(_e199, _e200)) * _e204) * _e206));
            let _e210 = s;
            let _e212 = c;
            let _e215 = s;
            f = ((_e210.x - _e212.x) + (glt_LEAN * (_e215.y - 0.5f)));
            let _e222 = s;
            let _e224 = R;
            let _e226 = s;
            let _e229 = glt_mirrored(vec2<f32>((_e222.x / _e224), _e226.y));
            su = _e229;
            let _e231 = su;
            let _e232 = glt_getToColor(_e231);
            let _e233 = su;
            let _e234 = glt_getFromColor(_e233);
            let _e238 = f;
            v_2 = mix(_e232, _e234, vec4(smoothstep(-0.004f, 0.004f, _e238)));
            let _e243 = col;
            let _e244 = w;
            let _e245 = v_2;
            let _e247 = v_2;
            let _e249 = (_e245.xyz * _e247.w);
            let _e250 = v_2;
            col = (_e243 + (_e244 * vec4<f32>(_e249.x, _e249.y, _e249.z, _e250.w)));
            let _e258 = wsum;
            let _e259 = w;
            wsum = (_e258 + _e259);
        }
        continuing {
            let _e165 = i;
            i = (_e165 + 1i);
        }
    }
    let _e261 = col;
    let _e262 = wsum;
    col = (_e261 / vec4(_e262));
    let _e265 = col;
    let _e267 = col;
    let _e275 = kp;
    let _e277 = k;
    let _e280 = ((_e265.xyz / vec3(max(_e267.w, 0.00001f))) * (1f - ((0.3f * _e275) * _e277)));
    let _e281 = col;
    return vec4<f32>(_e280.x, _e280.y, _e280.z, _e281.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
