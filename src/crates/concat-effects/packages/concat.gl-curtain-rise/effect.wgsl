// SPDX-License-Identifier: MIT
// CurtainRise from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_swags: f32 = 3f;

const glt_sag: f32 = 0.14f;

const glt_ruffles: f32 = 14f;

const glt_shading: f32 = 0.7f;

const glt_PI: f32 = 3.1415927f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var f: f32;
    var e: f32;
    var s: f32;
    var lift: f32;
    var n: f32;
    var u: f32;
    var bump: f32;
    var hem: f32;
    var aa: f32;
    var inside: f32;
    var c: vec4<f32> = vec4(0f);
    var h: f32;
    var q: f32;
    var m: f32;
    var a: f32;
    var g: f32;
    var v: f32;
    var pull: f32;
    var slope: f32;
    var diffuse: f32;
    var crease: f32;
    var light: f32;
    var depth: f32;
    var to: vec4<f32>;
    var below: f32;
    var shadow: f32;

    uv_1 = uv;
    let _e10 = glt_progress;
    p_4 = _e10;
    let _e14 = p_4;
    let _e17 = p_4;
    let _e21 = p_4;
    f = (1f - (((1f - _e14) * (1f - _e17)) * (1f - _e21)));
    let _e26 = p_4;
    let _e27 = p_4;
    let _e28 = p_4;
    let _e32 = p_4;
    e = mix(_e26, ((_e27 * _e28) * (3f - (2f * _e32))), 0.4f);
    let _e39 = f;
    s = (glt_sag * _e39);
    let _e49 = e;
    lift = mix(-0.01f, 1.22f, _e49);
    let _e53 = glt_ratio;
    n = max(1f, floor(((glt_swags * sqrt((_e53 / 1.78f))) + 0.5f)));
    let _e63 = uv_1;
    let _e65 = n;
    u = ((fract((_e63.x * _e65)) * 2f) - 1f);
    let _e74 = u;
    let _e75 = u;
    bump = (1f - (_e74 * _e75));
    let _e79 = lift;
    let _e80 = s;
    let _e81 = bump;
    hem = (_e79 - (_e80 * _e81));
    let _e87 = f;
    aa = (0.002f + (0.004f * _e87));
    let _e91 = hem;
    let _e92 = aa;
    let _e94 = hem;
    let _e95 = aa;
    let _e97 = uv_1;
    inside = smoothstep((_e91 - _e92), (_e94 + _e95), _e97.y);
    let _e104 = inside;
    if (_e104 > 0f) {
        {
            let _e108 = hem;
            h = max((1f - max(_e108, 0f)), 0.0001f);
            let _e116 = uv_1;
            let _e119 = h;
            q = clamp(((1f - _e116.y) / _e119), 0f, 1f);
            let _e131 = h;
            m = min(14f, (_e131 / 0.02f));
            let _e139 = m;
            let _e141 = q;
            a = ((6.2831855f * _e139) * _e141);
            let _e145 = f;
            let _e151 = h;
            let _e159 = bump;
            g = (((0.85f * _e145) * min(1f, (0.3f + (5f * (1f - _e151))))) * (0.6f + (0.4f * _e159)));
            let _e164 = q;
            let _e165 = g;
            let _e166 = a;
            let _e172 = m;
            v = clamp((_e164 + ((_e165 * sin(_e166)) / (6.2831855f * _e172))), 0f, 1f);
            let _e181 = f;
            let _e183 = q;
            let _e185 = q;
            let _e187 = u;
            let _e191 = n;
            pull = (((((0.25f * _e181) * _e183) * _e185) * sin((glt_PI * _e187))) / (glt_PI * _e191));
            let _e195 = uv_1;
            let _e197 = pull;
            let _e200 = v;
            let _e203 = glt_getFromColor(vec2<f32>((_e195.x - _e197), (1f - _e200)));
            c = _e203;
            let _e205 = g;
            let _e207 = a;
            slope = ((2.5f * _e205) * cos(_e207));
            let _e213 = slope;
            let _e217 = slope;
            let _e218 = slope;
            diffuse = ((1f - (0.35f * _e213)) / sqrt((1f + (_e217 * _e218))));
            let _e226 = a;
            crease = (0.5f + (0.5f * sin(_e226)));
            let _e232 = diffuse;
            let _e235 = crease;
            let _e237 = crease;
            let _e241 = g;
            light = mix(1f, (_e232 * (1f - ((0.45f * _e235) * _e237))), (glt_shading * _e241));
            let _e245 = light;
            let _e249 = g;
            let _e253 = a;
            light = (_e245 + ((0.126f * _e249) * smoothstep(0.4f, 1f, -(cos(_e253)))));
            let _e259 = f;
            let _e260 = q;
            let _e264 = q;
            depth = ((_e259 * _e260) * (0.3f + (0.7f * _e264)));
            let _e269 = light;
            let _e271 = depth;
            let _e274 = u;
            let _e276 = u;
            let _e280 = u;
            light = (_e269 * (1f - ((glt_shading * _e271) * (((0.35f * _e274) * _e276) + (0.5f * exp((-((1f - abs(_e280))) * 14f)))))));
            let _e292 = light;
            let _e297 = f;
            let _e299 = uv_1;
            let _e301 = hem;
            light = (_e292 * (1f - ((0.24499999f * _e297) * exp((-((_e299.y - _e301)) * 120f)))));
            let _e310 = c;
            let _e312 = c;
            let _e314 = light;
            let _e315 = (_e312.xyz * _e314);
            c.x = _e315.x;
            c.y = _e315.y;
            c.z = _e315.z;
            let _e322 = inside;
            if (_e322 >= 1f) {
                let _e325 = c;
                return _e325;
            }
        }
    }
    let _e326 = uv_1;
    let _e327 = glt_getToColor(_e326);
    to = _e327;
    let _e329 = hem;
    let _e330 = uv_1;
    below = max((_e329 - _e330.y), 0f);
    let _e339 = below;
    let _e347 = lift;
    let _e353 = lift;
    let _e354 = s;
    shadow = (((0.42000002f * exp((-(_e339) * 22f))) * smoothstep(0f, 0.05f, _e347)) * (1f - smoothstep(1f, 1.06f, (_e353 - _e354))));
    let _e360 = to;
    let _e362 = to;
    let _e365 = shadow;
    let _e367 = (_e362.xyz * (1f - _e365));
    to.x = _e367.x;
    to.y = _e367.y;
    to.z = _e367.z;
    let _e374 = to;
    let _e375 = c;
    let _e376 = inside;
    return mix(_e374, _e375, vec4(_e376));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
