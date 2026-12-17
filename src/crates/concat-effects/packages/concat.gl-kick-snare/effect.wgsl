// SPDX-License-Identifier: MIT
// KickSnare from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_punch: f32 = 0.16f;

const glt_spread: f32 = 0.07f;

const glt_TAPS: i32 = 14i;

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
    let _e10 = v_1;
    let _e12 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e10 - (floor((_e10 / _e12)) * _e12)))));
}

fn glt_pm(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e8 = c_1;
    let _e10 = c_1;
    let _e12 = (_e8.xyz * _e10.w);
    let _e13 = c_1;
    return vec4<f32>(_e12.x, _e12.y, _e12.z, _e13.w);
}

fn glt_beat(t: f32) -> f32 {
    var t_1: f32;
    var local: f32;

    t_1 = t;
    let _e8 = t_1;
    if (_e8 < 0f) {
        local = 0f;
    } else {
        let _e12 = t_1;
        let _e16 = t_1;
        local = ((_e12 * 22.2f) * exp((1f - (_e16 * 22f))));
    }
    let _e23 = local;
    return _e23;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: vec2<f32>;
    var low: f32;
    var high: f32;
    var kick: f32;
    var snare: f32;
    var split: f32;
    var pl: vec2<f32>;
    var ph: vec2<f32>;
    var r: vec2<f32>;
    var jit: f32;
    var gain: f32;
    var base: vec4<f32> = vec4(0f);
    var i: i32 = 0i;
    var f: f32;
    var a: f32;
    var d: vec2<f32>;
    var turn: f32;
    var l: f32;
    var h: f32;
    var local_1: vec4<f32>;

    uv_1 = uv;
    let _e8 = uv_1;
    p_4 = (_e8 - vec2(0.5f));
    let _e15 = glt_progress;
    low = smoothstep(0.2f, 0.28f, _e15);
    let _e20 = glt_progress;
    high = smoothstep(0.6f, 0.68f, _e20);
    let _e23 = glt_progress;
    let _e26 = glt_beat((_e23 - 0.2f));
    kick = _e26;
    let _e28 = glt_progress;
    let _e31 = glt_beat((_e28 - 0.6f));
    let _e35 = glt_progress;
    snare = (_e31 * (1f - smoothstep(0.8f, 1f, _e35)));
    let _e42 = glt_progress;
    let _e47 = glt_progress;
    split = (smoothstep(0.02f, 0.24f, _e42) * (1f - smoothstep(0.6f, 0.95f, _e47)));
    let _e52 = p_4;
    let _e54 = kick;
    pl = ((_e52 * (1f - (glt_punch * _e54))) + vec2(0.5f));
    let _e62 = p_4;
    let _e65 = split;
    let _e68 = snare;
    ph = ((_e62 * ((1f - (0.1f * _e65)) - (glt_punch * _e68))) + vec2(0.5f));
    let _e76 = split;
    let _e78 = glt_ratio;
    r = (vec2((glt_spread * _e76)) / vec2<f32>(_e78, 1f));
    let _e85 = uv_1;
    let _e86 = glt_ratio;
    jit = fract((52.982918f * fract(dot(floor((((_e85 * vec2<f32>(_e86, 1f)) * 1080f) + vec2(0.283f))), vec2<f32>(0.06711056f, 0.00583715f)))));
    let _e106 = split;
    gain = (1f + (0.6f * _e106));
    loop {
        let _e115 = i;
        if !((_e115 < glt_TAPS)) {
            break;
        }
        {
            let _e121 = i;
            f = f32(_e121);
            let _e124 = f;
            let _e128 = jit;
            a = ((_e124 * 2.4f) + (0.9f * _e128));
            let _e132 = f;
            let _e133 = jit;
            let _e139 = a;
            let _e141 = a;
            let _e145 = r;
            d = ((sqrt(((_e132 + _e133) / 14f)) * vec2<f32>(cos(_e139), sin(_e141))) * _e145);
            let _e148 = f;
            let _e150 = (_e148 * 5f);
            turn = (_e150 - (floor((_e150 / 14f)) * 14f));
            let _e158 = low;
            let _e162 = turn;
            l = clamp(((_e158 * 14f) - _e162), 0f, 1f);
            let _e168 = high;
            let _e172 = turn;
            let _e177 = gain;
            h = (clamp(((_e168 * 14f) - _e172), 0f, 1f) * _e177);
            let _e180 = l;
            if (_e180 < 1f) {
                let _e183 = base;
                let _e185 = l;
                let _e187 = pl;
                let _e188 = d;
                let _e190 = glt_mirror((_e187 + _e188));
                let _e191 = glt_getFromColor(_e190);
                let _e192 = glt_pm(_e191);
                base = (_e183 + ((1f - _e185) * _e192));
            }
            let _e195 = l;
            if (_e195 > 0f) {
                let _e198 = base;
                let _e199 = l;
                let _e200 = pl;
                let _e201 = d;
                let _e203 = glt_mirror((_e200 + _e201));
                let _e204 = glt_getToColor(_e203);
                let _e205 = glt_pm(_e204);
                base = (_e198 + (_e199 * _e205));
            }
            let _e208 = h;
            let _e209 = gain;
            if (_e208 < _e209) {
                let _e211 = base;
                let _e212 = gain;
                let _e213 = h;
                let _e215 = ph;
                let _e216 = d;
                let _e218 = glt_mirror((_e215 + _e216));
                let _e219 = glt_getFromColor(_e218);
                let _e220 = glt_pm(_e219);
                base = (_e211 - ((_e212 - _e213) * _e220));
            }
            let _e223 = h;
            if (_e223 > 0f) {
                let _e226 = base;
                let _e227 = h;
                let _e228 = ph;
                let _e229 = d;
                let _e231 = glt_mirror((_e228 + _e229));
                let _e232 = glt_getToColor(_e231);
                let _e233 = glt_pm(_e232);
                base = (_e226 - (_e227 * _e233));
            }
        }
        continuing {
            let _e118 = i;
            i = (_e118 + 1i);
        }
    }
    let _e236 = base;
    base = (_e236 / vec4(14f));
    let _e241 = base;
    let _e242 = gain;
    let _e243 = ph;
    let _e244 = glt_mirror(_e243);
    let _e245 = glt_getFromColor(_e244);
    let _e246 = glt_pm(_e245);
    let _e247 = ph;
    let _e248 = glt_mirror(_e247);
    let _e249 = glt_getToColor(_e248);
    let _e250 = glt_pm(_e249);
    let _e251 = high;
    base = (_e241 + (_e242 * mix(_e246, _e250, vec4(_e251))));
    let _e256 = base;
    let _e258 = base;
    let _e262 = kick;
    let _e263 = snare;
    let _e267 = (_e258.xyz * (1f + (0.3f * (_e262 + _e263))));
    base.x = _e267.x;
    base.y = _e267.y;
    base.z = _e267.z;
    let _e274 = base;
    base = clamp(_e274, vec4(0f), vec4(1f));
    let _e280 = base;
    if (_e280.w > 0f) {
        let _e284 = base;
        let _e286 = base;
        let _e292 = min((_e284.xyz / vec3(_e286.w)), vec3(1f));
        let _e293 = base;
        local_1 = vec4<f32>(_e292.x, _e292.y, _e292.z, _e293.w);
    } else {
        local_1 = vec4(0f);
    }
    let _e302 = local_1;
    return _e302;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
