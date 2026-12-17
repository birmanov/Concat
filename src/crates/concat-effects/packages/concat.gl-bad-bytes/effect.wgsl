// SPDX-License-Identifier: MIT
// BadBytes from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_rows: f32 = 30f;

const glt_tint: f32 = 0.55f;

const glt_EVENTS: i32 = 9i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(n: f32) -> f32 {
    var n_1: f32;
    var q: f32;

    n_1 = n;
    let _e8 = n_1;
    q = fract(((_e8 * 0.1031f) + 0.37f));
    let _e15 = q;
    let _e16 = q;
    q = (_e15 * (_e16 + 33.33f));
    let _e20 = q;
    let _e21 = q;
    let _e22 = q;
    return fract((_e20 * (_e21 + _e22)));
}

fn glt_luma(c: vec3<f32>) -> f32 {
    var c_1: vec3<f32>;

    c_1 = c;
    let _e8 = c_1;
    return dot(_e8, vec3<f32>(0.299f, 0.587f, 0.114f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var n_2: vec2<f32>;
    var b: vec2<f32>;
    var d: f32;
    var shift: f32 = 0f;
    var chroma: f32 = 0f;
    var seg: f32 = 0f;
    var dc: vec3<f32> = vec3(0f);
    var i: i32 = 0i;
    var f: f32;
    var h: f32;
    var on: f32;
    var off: f32;
    var restart: f32;
    var q_1: vec2<f32>;
    var r: vec2<f32>;
    var incoming: bool;
    var local: vec4<f32>;
    var c_2: vec4<f32>;
    var local_1: vec3<f32>;
    var hue: vec3<f32>;
    var col: vec3<f32>;

    uv_1 = uv;
    let _e8 = glt_progress;
    p_4 = _e8;
    let _e10 = glt_ratio;
    n_2 = floor(vec2<f32>((glt_rows * _e10), glt_rows));
    let _e15 = uv_1;
    let _e16 = n_2;
    let _e19 = n_2;
    b = min(floor((_e15 * _e16)), (_e19 - vec2(1f)));
    let _e25 = n_2;
    let _e29 = b;
    let _e32 = n_2;
    let _e35 = b;
    d = ((((_e25.y - 1f) - _e29.y) * _e32.x) + _e35.x);
    loop {
        let _e50 = i;
        if !((_e50 < glt_EVENTS)) {
            break;
        }
        {
            let _e56 = i;
            f = f32(_e56);
            let _e59 = f;
            let _e62 = glt_hash((_e59 + 3f));
            h = _e62;
            let _e64 = d;
            let _e65 = n_2;
            let _e67 = n_2;
            let _e70 = f;
            let _e72 = h;
            if (_e64 < floor((((_e65.x * _e67.y) * (_e70 + (0.8f * _e72))) / 9f))) {
                break;
            }
            let _e83 = f;
            let _e86 = glt_hash((_e83 + 41f));
            on = (0.03f + (0.4f * _e86));
            let _e92 = f;
            let _e95 = glt_hash((_e92 + 19f));
            off = (0.6f + (0.36f * _e95));
            let _e99 = f;
            seg = (_e99 + 1f);
            let _e102 = p_4;
            let _e103 = on;
            let _e105 = p_4;
            let _e106 = off;
            if ((_e102 < _e103) || (_e105 > _e106)) {
                continue;
            }
            let _e111 = p_4;
            let _e112 = on;
            let _e115 = off;
            let _e116 = on;
            restart = (1f + floor(((3f * (_e111 - _e112)) / (_e115 - _e116))));
            let _e122 = shift;
            let _e123 = h;
            let _e128 = n_2;
            let _e134 = restart;
            shift = (_e122 + (floor((((_e123 - 0.5f) * 0.5f) * _e128.x)) * (0.5f + (0.5f * _e134))));
            let _e139 = chroma;
            let _e140 = f;
            let _e143 = glt_hash((_e140 + 77f));
            chroma = (_e139 + floor(((_e143 - 0.5f) * 8f)));
            let _e150 = dc;
            let _e151 = f;
            let _e154 = restart;
            let _e156 = glt_hash(((_e151 + 5f) + _e154));
            let _e157 = f;
            let _e160 = glt_hash((_e157 + 25f));
            let _e161 = f;
            let _e164 = glt_hash((_e161 + 61f));
            let _e171 = f;
            dc = (_e150 + (((vec3<f32>(_e156, _e160, _e164) - vec3(0.5f)) * 1.6f) * (((_e171 - (floor((_e171 / 2f)) * 2f)) * 2f) - 1f)));
        }
        continuing {
            let _e53 = i;
            i = (_e53 + 1i);
        }
    }
    let _e183 = dc;
    let _e186 = dc;
    dc = (_e183 / vec3((1f + (0.9f * length(_e186)))));
    let _e192 = uv_1;
    let _e194 = shift;
    let _e196 = n_2;
    let _e201 = uv_1;
    q_1 = vec2<f32>(fract((_e192.x + (floor(_e194) / _e196.x))), _e201.y);
    let _e205 = uv_1;
    let _e207 = shift;
    let _e209 = chroma;
    let _e211 = n_2;
    let _e216 = uv_1;
    r = vec2<f32>(fract((_e205.x + ((floor(_e207) + _e209) / _e211.x))), _e216.y);
    let _e220 = p_4;
    let _e223 = seg;
    let _e226 = glt_hash((_e223 + 11f));
    incoming = (_e220 > (0.3f + (0.4f * _e226)));
    let _e231 = incoming;
    if _e231 {
        let _e232 = q_1;
        let _e233 = glt_getToColor(_e232);
        local = _e233;
    } else {
        let _e234 = q_1;
        let _e235 = glt_getFromColor(_e234);
        local = _e235;
    }
    let _e237 = local;
    c_2 = _e237;
    let _e239 = incoming;
    if _e239 {
        let _e240 = r;
        let _e241 = glt_getToColor(_e240);
        local_1 = _e241.xyz;
    } else {
        let _e243 = r;
        let _e244 = glt_getFromColor(_e243);
        local_1 = _e244.xyz;
    }
    let _e247 = local_1;
    hue = _e247;
    let _e249 = c_2;
    let _e251 = glt_luma(_e249.xyz);
    let _e252 = hue;
    let _e253 = hue;
    let _e254 = glt_luma(_e253);
    let _e259 = dc;
    col = (vec3(_e251) + ((_e252 - vec3(_e254)) * (1f + (0.8f * min(length(_e259), 1f)))));
    let _e269 = col;
    let _e270 = dc;
    let _e272 = dc;
    let _e273 = glt_luma(_e272);
    col = (_e269 + (glt_tint * (_e270 - vec3((0.6f * _e273)))));
    let _e279 = col;
    let _e284 = clamp(_e279, vec3(0f), vec3(1f));
    let _e285 = c_2;
    return vec4<f32>(_e284.x, _e284.y, _e284.z, _e285.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
