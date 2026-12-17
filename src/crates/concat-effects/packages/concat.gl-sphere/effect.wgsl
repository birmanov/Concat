// SPDX-License-Identifier: MIT
// Sphere from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: vec2<f32> = vec2<f32>(1f, 0f);

const glt_size: f32 = 0.3f;

const glt_shading: f32 = 0.6f;

const glt_shadow: f32 = 0.5f;

const glt_PI: f32 = 3.1415927f;

const glt_AA: f32 = 0.0015f;

const glt_LIGHT: vec3<f32> = vec3<f32>(-0.39404207f, 0.4728505f, 0.78808415f);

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
    var b: vec4<f32>;
    var local: vec2<f32>;
    var dir: vec2<f32>;
    var side: vec2<f32>;
    var p_4: vec2<f32>;
    var shorter: f32;
    var r0_: f32;
    var w: f32;
    var away: f32;
    var wrapped: f32;
    var radius: f32;
    var tight: f32;
    var paper: f32;
    var e: f32;
    var full: f32;
    var travel: f32;
    var center: vec2<f32>;
    var angle: f32;
    var d: vec2<f32>;
    var r: f32;
    var sd: vec2<f32>;
    var sh: f32;
    var bg: vec4<f32>;
    var ball: vec4<f32> = vec4(0f);
    var cover: f32;
    var nd: vec2<f32>;
    var n: vec3<f32>;
    var u: f32;
    var s: f32;
    var cu: f32;
    var su: f32;
    var q: vec3<f32>;
    var lq: f32;
    var arc: f32;
    var local_1: vec2<f32>;
    var img: vec2<f32>;
    var iuv: vec2<f32>;
    var edge: vec2<f32>;
    var inside: f32;
    var c: vec4<f32>;
    var diff: f32;
    var spec: f32;
    var k: f32;
    var lit: vec3<f32>;
    var c_1: vec4<f32>;
    var local_2: vec4<f32>;

    uv_1 = uv;
    let _e12 = uv_1;
    let _e13 = glt_getToColor(_e12);
    b = _e13;
    if true {
        local = vec2<f32>(1f, 0f);
    } else {
        local = vec2<f32>(1f, 0f);
    }
    let _e33 = local;
    dir = _e33;
    let _e35 = dir;
    let _e38 = dir;
    side = vec2<f32>(-(_e35.y), _e38.x);
    let _e42 = uv_1;
    let _e46 = glt_ratio;
    p_4 = ((_e42 - vec2(0.5f)) * vec2<f32>(_e46, 1f));
    let _e51 = glt_ratio;
    shorter = min(_e51, 1f);
    let _e59 = shorter;
    r0_ = (0.3f * _e59);
    let _e62 = glt_progress;
    w = clamp((_e62 / 0.45f), 0f, 1f);
    let _e71 = w;
    let _e74 = w;
    w = (1f - ((1f - _e71) * (1f - _e74)));
    let _e80 = glt_progress;
    away = smoothstep(0.3f, 1f, _e80);
    let _e83 = away;
    let _e84 = away;
    away = (_e83 * _e84);
    let _e86 = r0_;
    let _e87 = w;
    wrapped = (_e86 / max(_e87, 0.0001f));
    let _e92 = wrapped;
    let _e95 = away;
    radius = (_e92 * mix(1f, 0.5f, _e95));
    let _e102 = shorter;
    let _e104 = r0_;
    let _e108 = w;
    let _e109 = w;
    tight = mix(1f, min(1f, ((0.48f * _e102) / (glt_PI * _e104))), (_e108 * _e109));
    let _e113 = radius;
    let _e114 = tight;
    paper = (_e113 * _e114);
    let _e118 = dir;
    let _e121 = glt_ratio;
    let _e123 = dir;
    e = (0.5f * ((abs(_e118.x) * _e121) + abs(_e123.y)));
    let _e129 = e;
    let _e131 = r0_;
    full = ((_e129 + (1.1f * _e131)) + 0.003f);
    let _e139 = away;
    let _e140 = full;
    travel = (_e139 * _e140);
    let _e143 = dir;
    let _e144 = travel;
    center = (_e143 * _e144);
    let _e149 = full;
    let _e153 = away;
    let _e158 = wrapped;
    angle = (((-2f * _e149) * log((1f - (0.5f * _e153)))) / _e158);
    let _e161 = p_4;
    let _e162 = center;
    d = (_e161 - _e162);
    let _e165 = d;
    r = length(_e165);
    let _e168 = d;
    let _e173 = radius;
    let _e175 = w;
    sd = (_e168 - ((vec2<f32>(0.25f, -0.3f) * _e173) * _e175));
    let _e179 = w;
    let _e183 = radius;
    let _e186 = radius;
    let _e188 = sd;
    sh = ((glt_shadow * _e179) * (1f - smoothstep((0.6f * _e183), (1.4f * _e186), length(_e188))));
    let _e194 = b;
    let _e196 = b;
    let _e200 = sh;
    let _e202 = ((_e194.xyz * _e196.w) * (1f - _e200));
    let _e203 = b;
    bg = vec4<f32>(_e202.x, _e202.y, _e202.z, _e203.w);
    let _e214 = radius;
    let _e216 = radius;
    let _e218 = r;
    cover = (1f - smoothstep((_e214 - glt_AA), (_e216 + glt_AA), _e218));
    let _e222 = cover;
    if (_e222 > 0f) {
        {
            let _e225 = d;
            let _e226 = radius;
            nd = (_e225 / vec2(_e226));
            let _e230 = nd;
            let _e232 = nd;
            let _e233 = nd;
            n = vec3<f32>(_e230.x, _e230.y, sqrt(max((1f - dot(_e232, _e233)), 0f)));
            let _e243 = n;
            let _e245 = dir;
            u = dot(_e243.xy, _e245);
            let _e248 = n;
            let _e250 = side;
            s = dot(_e248.xy, _e250);
            let _e253 = angle;
            cu = cos(_e253);
            let _e256 = angle;
            su = sin(_e256);
            let _e259 = u;
            let _e260 = cu;
            let _e262 = n;
            let _e264 = su;
            let _e267 = s;
            let _e268 = u;
            let _e269 = su;
            let _e271 = n;
            let _e273 = cu;
            q = vec3<f32>(((_e259 * _e260) - (_e262.z * _e264)), _e267, ((_e268 * _e269) + (_e271.z * _e273)));
            let _e278 = q;
            lq = length(_e278.xy);
            let _e282 = lq;
            let _e283 = q;
            let _e286 = paper;
            arc = (atan2(_e282, _e283.z) * _e286);
            let _e289 = lq;
            if (_e289 > 0f) {
                let _e292 = q;
                let _e294 = dir;
                let _e296 = q;
                let _e298 = side;
                let _e301 = lq;
                let _e304 = arc;
                local_1 = ((((_e292.x * _e294) + (_e296.y * _e298)) / vec2(_e301)) * _e304);
            } else {
                local_1 = vec2(0f);
            }
            let _e309 = local_1;
            img = _e309;
            let _e311 = img;
            let _e312 = glt_ratio;
            iuv = ((_e311 / vec2<f32>(_e312, 1f)) + vec2(0.5f));
            let _e320 = iuv;
            let _e322 = iuv;
            let _e326 = glt_ratio;
            edge = (min(_e320, (vec2(1f) - _e322)) * vec2<f32>(_e326, 1f));
            let _e331 = cover;
            let _e334 = edge;
            let _e336 = edge;
            inside = (_e331 * smoothstep(-0.0015f, glt_AA, min(_e334.x, _e336.y)));
            let _e342 = inside;
            if (_e342 > 0f) {
                {
                    let _e345 = iuv;
                    let _e351 = glt_getFromColor(clamp(_e345, vec2(0f), vec2(1f)));
                    c = _e351;
                    let _e353 = n;
                    diff = max(dot(_e353, glt_LIGHT), 0f);
                    let _e367 = n;
                    spec = pow(max(reflect(vec3<f32>(0.39404207f, -0.4728505f, -0.78808415f), _e367).z, 0f), 24f);
                    let _e375 = w;
                    k = (glt_shading * _e375);
                    let _e378 = c;
                    let _e383 = diff;
                    let _e386 = k;
                    let _e390 = k;
                    let _e392 = spec;
                    lit = ((_e378.xyz * mix(1f, (0.25f + (0.85f * _e383)), _e386)) + vec3(((0.35f * _e390) * _e392)));
                    let _e397 = lit;
                    let _e403 = c;
                    let _e405 = (clamp(_e397, vec3(0f), vec3(1f)) * _e403.w);
                    let _e406 = c;
                    let _e412 = inside;
                    ball = (vec4<f32>(_e405.x, _e405.y, _e405.z, _e406.w) * _e412);
                }
            }
        }
    }
    let _e414 = ball;
    let _e415 = bg;
    let _e417 = ball;
    c_1 = (_e414 + (_e415 * (1f - _e417.w)));
    let _e423 = c_1;
    if (_e423.w > 0f) {
        let _e427 = c_1;
        let _e429 = c_1;
        let _e432 = (_e427.xyz / vec3(_e429.w));
        let _e433 = c_1;
        local_2 = vec4<f32>(_e432.x, _e432.y, _e432.z, _e433.w);
    } else {
        local_2 = vec4(0f);
    }
    let _e442 = local_2;
    return _e442;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
