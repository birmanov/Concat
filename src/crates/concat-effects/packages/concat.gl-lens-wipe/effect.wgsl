// SPDX-License-Identifier: MIT
// LensWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_center: vec2<f32> = vec2<f32>(0.5f, 0.5f);

const glt_strength: f32 = 0.5f;

const glt_shading: f32 = 0.6f;

const glt_AA: f32 = 0.0015f;

const glt_BEVEL: f32 = 0.07f;

const glt_OPEN: f32 = 0.8f;

const glt_LIGHT: vec2<f32> = vec2<f32>(-0.6f, 0.8f);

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
    let _e14 = v_1;
    let _e16 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e14 - (floor((_e14 / _e16)) * _e16)))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var aspect: vec2<f32>;
    var sh: f32 = 0.6f;
    var far: vec2<f32>;
    var full: f32;
    var t: f32;
    var radius: f32;
    var k: f32;
    var d: vec2<f32>;
    var r: f32;
    var a: vec4<f32> = vec4(0f);
    var sd: f32;
    var shadow: f32;
    var s: f32;
    var f: f32;
    var local: vec2<f32>;
    var n: vec2<f32>;
    var ca: vec2<f32>;
    var q: vec2<f32>;
    var cr: vec4<f32>;
    var cg: vec4<f32>;
    var cb: vec4<f32>;
    var alpha: f32;
    var b: vec4<f32>;
    var bevel: f32;
    var facing: f32;
    var lit: f32;
    var shade: vec3<f32>;
    var spec: f32;
    var g: vec2<f32>;
    var glint: f32;
    var cov: f32;

    uv_1 = uv;
    let _e12 = glt_progress;
    p_4 = _e12;
    let _e14 = glt_ratio;
    aspect = vec2<f32>(_e14, 1f);
    let _e41 = aspect;
    far = (vec2<f32>(0.5f, 0.5f) * _e41);
    let _e44 = far;
    full = ((length(_e44) / 0.93f) + 0.003f);
    let _e55 = p_4;
    t = clamp((_e55 / glt_OPEN), 0f, 1f);
    let _e61 = full;
    let _e62 = t;
    let _e65 = t;
    let _e68 = t;
    radius = ((_e61 * _e62) * (0.5f + (_e65 * (2f - (1.5f * _e68)))));
    let _e82 = p_4;
    k = (0.5f * (1f - smoothstep(0.35f, 1f, _e82)));
    let _e87 = uv_1;
    let _e89 = aspect;
    d = ((_e87 - glt_center) * _e89);
    let _e92 = d;
    r = length(_e92);
    let _e98 = r;
    let _e99 = radius;
    if (_e98 > (_e99 - 0.003f)) {
        {
            let _e105 = uv_1;
            let _e106 = glt_getFromColor(_e105);
            a = _e106;
            let _e107 = d;
            let _e116 = radius;
            let _e120 = radius;
            sd = (length((_e107 + (vec2<f32>(-0.060000002f, 0.080000006f) * _e116))) / max(_e120, 0.00001f));
            let _e126 = sh;
            let _e131 = sd;
            let _e137 = radius;
            shadow = (((0.55f * _e126) * (1f - smoothstep(0.85f, 1.35f, _e131))) * smoothstep(0f, 0.05f, _e137));
            let _e141 = a;
            let _e143 = a;
            let _e146 = shadow;
            let _e148 = (_e143.xyz * (1f - _e146));
            a.x = _e148.x;
            a.y = _e148.y;
            a.z = _e148.z;
            let _e155 = r;
            let _e156 = radius;
            if (_e155 >= _e156) {
                let _e158 = a;
                return _e158;
            }
        }
    }
    let _e159 = r;
    let _e160 = radius;
    s = (_e159 / _e160);
    let _e164 = k;
    let _e166 = s;
    let _e167 = s;
    f = (1f - (_e164 * (1f - (_e166 * _e167))));
    let _e173 = r;
    if (_e173 > 0f) {
        let _e176 = d;
        let _e177 = r;
        local = (_e176 / vec2(_e177));
    } else {
        local = vec2(0f);
    }
    let _e183 = local;
    n = _e183;
    let _e185 = n;
    let _e187 = k;
    let _e189 = s;
    let _e191 = s;
    let _e194 = aspect;
    ca = ((_e185 * (((0.014f * _e187) * _e189) * _e191)) / _e194);
    let _e197 = d;
    let _e198 = f;
    let _e200 = aspect;
    q = (glt_center + ((_e197 * _e198) / _e200));
    let _e204 = q;
    let _e205 = ca;
    let _e207 = glt_mirror((_e204 + _e205));
    let _e208 = glt_getToColor(_e207);
    cr = _e208;
    let _e210 = q;
    let _e211 = glt_mirror(_e210);
    let _e212 = glt_getToColor(_e211);
    cg = _e212;
    let _e214 = q;
    let _e215 = ca;
    let _e217 = glt_mirror((_e214 - _e215));
    let _e218 = glt_getToColor(_e217);
    cb = _e218;
    let _e220 = cr;
    let _e222 = cg;
    let _e225 = cb;
    alpha = (((_e220.w + _e222.w) + _e225.w) / 3f);
    let _e231 = cr;
    let _e233 = cr;
    let _e236 = cg;
    let _e238 = cg;
    let _e241 = cb;
    let _e243 = cb;
    let _e247 = alpha;
    let _e251 = (vec3<f32>((_e231.x * _e233.w), (_e236.y * _e238.w), (_e241.z * _e243.w)) / vec3(max(_e247, 0.00001f)));
    let _e252 = alpha;
    b = vec4<f32>(_e251.x, _e251.y, _e251.z, _e252);
    let _e262 = s;
    bevel = smoothstep(0.93f, 1f, _e262);
    let _e265 = n;
    facing = dot(_e265, glt_LIGHT);
    let _e268 = bevel;
    let _e269 = bevel;
    lit = (_e268 * _e269);
    let _e274 = sh;
    let _e276 = lit;
    let _e278 = facing;
    let _e285 = sh;
    let _e287 = bevel;
    shade = vec3(((1f - (((0.35f * _e274) * _e276) * max(-(_e278), 0f))) - ((0.12f * _e285) * _e287)));
    let _e292 = sh;
    let _e293 = lit;
    let _e296 = facing;
    spec = ((_e292 * _e293) * ((0.55f * max(_e296, 0f)) + 0.12f));
    let _e304 = d;
    let _e305 = radius;
    g = (((_e304 / vec2(_e305)) - vec2<f32>(-0.252f, 0.336f)) / vec2<f32>(0.32f, 0.2f));
    let _e323 = sh;
    let _e325 = g;
    let _e326 = g;
    let _e334 = p_4;
    glint = (((0.12f * _e323) * exp(-(dot(_e325, _e326)))) * (1f - smoothstep(0.6f, 1f, _e334)));
    let _e339 = b;
    let _e341 = b;
    let _e343 = shade;
    let _e345 = spec;
    let _e346 = glint;
    let _e348 = b;
    let _e355 = min(((_e341.xyz * _e343) + vec3(((_e345 + _e346) * _e348.w))), vec3(1f));
    b.x = _e355.x;
    b.y = _e355.y;
    b.z = _e355.z;
    let _e362 = radius;
    let _e363 = r;
    cov = clamp(((_e362 - _e363) / 0.003f), 0f, 1f);
    let _e373 = a;
    let _e374 = b;
    let _e375 = cov;
    return mix(_e373, _e374, vec4(_e375));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
