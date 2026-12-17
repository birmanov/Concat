// SPDX-License-Identifier: MIT
// Shred from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_strips: i32 = 20i;

const glt_stagger: f32 = 0.4f;

const glt_tilt: f32 = 0.1f;

const glt_shadow: f32 = 0.5f;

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

    n_1 = n;
    let _e9 = n_1;
    n_1 = fract((_e9 * 0.1031f));
    let _e13 = n_1;
    let _e14 = n_1;
    n_1 = (_e13 * (_e14 + 33.33f));
    let _e18 = n_1;
    let _e19 = n_1;
    let _e20 = n_1;
    n_1 = (_e18 * (_e19 + _e20));
    let _e23 = n_1;
    return fract(_e23);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var n_2: f32 = 20f;
    var w: f32;
    var q: vec2<f32>;
    var color: vec4<f32>;
    var cover: f32 = -1f;
    var shade: f32 = 0f;
    var maxTilt: f32;
    var d: i32 = -3i;
    var i: f32;
    var delay: f32;
    var speed: f32;
    var t: f32;
    var fall: f32;
    var angle: f32;
    var lift: f32;
    var gap: f32;
    var v: vec2<f32>;
    var ca: f32;
    var sa: f32;
    var l: vec2<f32>;
    var edge: vec2<f32>;
    var so: vec2<f32>;
    var p_4: vec2<f32>;
    var img: vec4<f32>;
    var cut: f32;

    uv_1 = uv;
    let _e12 = glt_ratio;
    let _e13 = n_2;
    w = (_e12 / _e13);
    let _e16 = uv_1;
    let _e18 = glt_ratio;
    let _e20 = uv_1;
    q = vec2<f32>((_e16.x * _e18), _e20.y);
    let _e24 = uv_1;
    let _e25 = glt_getToColor(_e24);
    color = _e25;
    let _e33 = w;
    maxTilt = min(glt_tilt, (2f * _e33));
    loop {
        let _e40 = d;
        if !((_e40 <= 3i)) {
            break;
        }
        {
            let _e47 = uv_1;
            let _e49 = n_2;
            let _e52 = d;
            i = (floor((_e47.x * _e49)) + f32(_e52));
            let _e56 = i;
            let _e59 = i;
            let _e60 = n_2;
            if ((_e56 < 0f) || (_e59 > (_e60 - 1f))) {
                continue;
            }
            let _e67 = i;
            let _e70 = glt_hash((_e67 + 1f));
            delay = (glt_stagger * max(0f, ((1.25f * _e70) - 0.25f)));
            let _e79 = i;
            let _e82 = glt_hash((_e79 + 71f));
            speed = (1f + (0.5f * _e82));
            let _e86 = glt_progress;
            let _e87 = delay;
            let _e90 = delay;
            t = clamp(((_e86 - _e87) / (1f - _e90)), 0f, 1f);
            let _e98 = t;
            let _e101 = t;
            let _e103 = t;
            let _e107 = w;
            let _e114 = speed;
            fall = ((((0.4f * _e98) + ((0.6f * _e101) * _e103)) * (1f + (_e107 * 0.6f))) * _e114);
            let _e117 = maxTilt;
            let _e119 = i;
            let _e122 = glt_hash((_e119 + 37f));
            let _e127 = t;
            angle = ((_e117 * ((2f * _e122) - 1f)) * _e127);
            let _e132 = t;
            lift = min(1f, (8f * _e132));
            let _e137 = w;
            let _e139 = lift;
            gap = ((0.06f * _e137) * _e139);
            let _e142 = q;
            let _e143 = i;
            let _e146 = w;
            let _e149 = fall;
            v = (_e142 - vec2<f32>(((_e143 + 0.5f) * _e146), (0.5f - _e149)));
            let _e154 = angle;
            ca = cos(_e154);
            let _e157 = angle;
            sa = sin(_e157);
            let _e160 = ca;
            let _e161 = v;
            let _e164 = sa;
            let _e165 = v;
            let _e169 = ca;
            let _e170 = v;
            let _e173 = sa;
            let _e174 = v;
            l = vec2<f32>(((_e160 * _e161.x) + (_e164 * _e165.y)), ((_e169 * _e170.y) - (_e173 * _e174.x)));
            let _e181 = w;
            let _e183 = gap;
            let _e187 = l;
            edge = (vec2<f32>(((0.5f * _e181) - _e183), 0.5f) - abs(_e187));
            let _e191 = l;
            let _e192 = lift;
            let _e194 = w;
            let _e198 = w;
            let _e205 = w;
            let _e207 = gap;
            so = (abs((_e191 - (_e192 * vec2<f32>((0.15f * _e194), (-0.25f * _e198))))) - vec2<f32>(((0.5f * _e205) - _e207), 0.5f));
            let _e213 = shade;
            let _e214 = lift;
            let _e218 = w;
            let _e220 = so;
            let _e222 = so;
            shade = max(_e213, (_e214 * (1f - smoothstep(0f, (0.5f * _e218), max(_e220.x, _e222.y)))));
            let _e229 = edge;
            let _e231 = edge;
            let _e236 = fall;
            let _e237 = cover;
            if ((min(_e229.x, _e231.y) >= 0f) && (_e236 > _e237)) {
                {
                    let _e240 = i;
                    let _e243 = w;
                    let _e245 = l;
                    let _e249 = l;
                    p_4 = vec2<f32>((((_e240 + 0.5f) * _e243) + _e245.x), (0.5f + _e249.y));
                    let _e254 = p_4;
                    let _e256 = glt_ratio;
                    let _e258 = p_4;
                    let _e261 = glt_getFromColor(vec2<f32>((_e254.x / _e256), _e258.y));
                    img = _e261;
                    let _e263 = lift;
                    let _e267 = w;
                    let _e269 = edge;
                    cut = (_e263 * (1f - smoothstep(0f, (0.25f * _e267), _e269.x)));
                    let _e275 = img;
                    let _e281 = cut;
                    let _e284 = (_e275.xyz * (1f - (0.25f * _e281)));
                    let _e285 = img;
                    color = vec4<f32>(_e284.x, _e284.y, _e284.z, _e285.w);
                    let _e291 = fall;
                    cover = _e291;
                }
            }
        }
        continuing {
            let _e44 = d;
            d = (_e44 + 1i);
        }
    }
    let _e292 = cover;
    if (_e292 < 0f) {
        {
            let _e295 = color;
            let _e301 = shade;
            let _e304 = (_e295.xyz * (1f - (0.3f * _e301)));
            let _e305 = color;
            color = vec4<f32>(_e304.x, _e304.y, _e304.z, _e305.w);
        }
    }
    let _e311 = color;
    return _e311;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
