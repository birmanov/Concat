// SPDX-License-Identifier: MIT
// Whirl from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_squares: f32 = 7f;

const glt_twist: f32 = 0.3f;

const glt_shadow: f32 = 0.5f;

const glt_MAXN: i32 = 11i;

const glt_SEED: f32 = 0.07f;

const glt_FULL: f32 = 0.5f;

const glt_SOFT: f32 = 0.65f;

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

    v_1 = v;
    let _e14 = v_1;
    let _e16 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e14 - (floor((_e14 / _e16)) * _e16)))));
}

fn glt_premultiplied(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e12 = c_1;
    let _e14 = c_1;
    let _e16 = (_e12.xyz * _e14.w);
    let _e17 = c_1;
    return vec4<f32>(_e16.x, _e16.y, _e16.z, _e17.w);
}

fn glt_picture(spot: vec3<f32>) -> vec4<f32> {
    var spot_1: vec3<f32>;
    var st: vec2<f32>;
    var local: vec4<f32>;

    spot_1 = spot;
    let _e12 = spot_1;
    let _e14 = glt_ratio;
    let _e21 = glt_mirrored(((_e12.xy / vec2<f32>(_e14, 1f)) + vec2(0.5f)));
    st = _e21;
    let _e23 = spot_1;
    if (_e23.z > 0.5f) {
        let _e27 = st;
        let _e28 = glt_getFromColor(_e27);
        local = _e28;
    } else {
        let _e29 = st;
        let _e30 = glt_getToColor(_e29);
        local = _e30;
    }
    let _e32 = local;
    let _e33 = glt_premultiplied(_e32);
    return _e33;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var n: f32 = 7f;
    var P: vec2<f32>;
    var R: f32;
    var bend: f32 = 0.3f;
    var gap: f32;
    var t: f32;
    var z: f32;
    var top: vec3<f32>;
    var under: vec3<f32>;
    var cover: f32 = 1f;
    var shade: f32 = 1f;
    var parent: bool = true;
    var i: i32 = 0i;
    var k: f32;
    var h: f32;
    var u: f32;
    var local_1: f32;
    var local_2: f32;
    var v_2: f32;
    var a: f32;
    var q: vec2<f32>;
    var d: f32;
    var m: f32;
    var col: vec4<f32>;
    var local_3: vec4<f32>;

    uv_1 = uv;
    let _e24 = uv_1;
    let _e28 = glt_ratio;
    P = ((_e24 - vec2(0.5f)) * vec2<f32>(_e28, 1f));
    let _e34 = glt_ratio;
    R = ((0.5f * length(vec2<f32>(_e34, 1f))) + 0.02f);
    let _e48 = bend;
    let _e50 = bend;
    gap = (log((cos(_e48) + abs(sin(_e50)))) + 0.1f);
    let _e58 = glt_progress;
    let _e61 = glt_progress;
    t = (_e58 * (1.5f - (0.5f * _e61)));
    let _e66 = gap;
    let _e67 = n;
    let _e72 = R;
    let _e77 = t;
    z = (((_e66 * (_e67 - 1f)) + log((1f + (_e72 / glt_SEED)))) * _e77);
    let _e80 = P;
    top = vec3<f32>(_e80.x, _e80.y, 1f);
    let _e86 = top;
    under = _e86;
    loop {
        let _e96 = i;
        if !((_e96 < glt_MAXN)) {
            break;
        }
        {
            let _e102 = i;
            k = f32(_e102);
            let _e105 = z;
            let _e106 = gap;
            let _e107 = k;
            h = (glt_SEED * (exp(max((_e105 - (_e106 * _e107)), 0f)) - 1f));
            let _e117 = k;
            let _e118 = n;
            let _e120 = h;
            if ((_e117 >= _e118) || (_e120 <= 0.0001f)) {
                break;
            }
            let _e124 = h;
            let _e125 = R;
            u = log((_e124 / (glt_FULL * _e125)));
            let _e130 = u;
            if (_e130 < -0.65f) {
                let _e134 = u;
                local_2 = _e134;
            } else {
                let _e135 = u;
                if (_e135 < glt_SOFT) {
                    let _e137 = u;
                    let _e140 = u;
                    local_1 = ((-((glt_SOFT - _e137)) * (glt_SOFT - _e140)) / 2.6f);
                } else {
                    local_1 = 0f;
                }
                let _e149 = local_1;
                local_2 = _e149;
            }
            let _e151 = local_2;
            v_2 = _e151;
            let _e153 = bend;
            let _e154 = gap;
            let _e156 = v_2;
            a = ((_e153 / _e154) * _e156);
            let _e159 = a;
            let _e161 = P;
            let _e164 = a;
            let _e166 = P;
            let _e170 = a;
            let _e172 = P;
            let _e175 = a;
            let _e177 = P;
            q = vec2<f32>(((cos(_e159) * _e161.x) + (sin(_e164) * _e166.y)), ((cos(_e170) * _e172.y) - (sin(_e175) * _e177.x)));
            let _e183 = h;
            let _e184 = q;
            let _e187 = q;
            d = (_e183 - max(abs(_e184.x), abs(_e187.y)));
            let _e193 = d;
            m = clamp((_e193 / 0.0025f), 0f, 1f);
            let _e200 = m;
            if (_e200 > 0f) {
                {
                    let _e203 = top;
                    under = _e203;
                    let _e204 = q;
                    let _e205 = v_2;
                    let _e211 = (_e204 * exp(-(max(_e205, -2.2f))));
                    let _e212 = k;
                    top = vec3<f32>(_e211.x, _e211.y, (_e212 - (floor((_e212 / 2f)) * 2f)));
                    let _e221 = m;
                    cover = _e221;
                    shade = 1f;
                }
            }
            let _e223 = parent;
            let _e224 = m;
            if (_e223 || (_e224 > 0f)) {
                let _e228 = shade;
                let _e233 = d;
                let _e237 = h;
                let _e243 = m;
                shade = (_e228 * (1f - ((0.225f * exp((min(_e233, 0f) / (0.22f * _e237)))) * (1f - _e243))));
            }
            let _e248 = m;
            parent = (_e248 > 0f);
        }
        continuing {
            let _e99 = i;
            i = (_e99 + 1i);
        }
    }
    let _e251 = under;
    let _e252 = glt_picture(_e251);
    let _e253 = top;
    let _e254 = glt_picture(_e253);
    let _e255 = cover;
    col = mix(_e252, _e254, vec4(_e255));
    let _e259 = col;
    let _e261 = col;
    let _e263 = shade;
    let _e264 = (_e261.xyz * _e263);
    col.x = _e264.x;
    col.y = _e264.y;
    col.z = _e264.z;
    let _e271 = col;
    if (_e271.w > 0f) {
        let _e275 = col;
        let _e277 = col;
        let _e280 = (_e275.xyz / vec3(_e277.w));
        let _e281 = col;
        local_3 = vec4<f32>(_e280.x, _e280.y, _e280.z, _e281.w);
    } else {
        local_3 = vec4(0f);
    }
    let _e290 = local_3;
    return _e290;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
