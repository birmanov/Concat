// SPDX-License-Identifier: MIT
// LavaLamp from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_viscosity: f32 = 0.18f;

const glt_glowColor: vec4<f32> = vec4<f32>(1f, 0.45f, 0.15f, 1f);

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
    var p_4: vec2<f32>;
    var env: f32;
    var grow: f32;
    var field: f32 = 0f;
    var grad: vec2<f32> = vec2(0f);
    var i: i32 = 0i;
    var fi: f32;
    var seed: f32;
    var xBase: f32;
    var yStart: f32;
    var local: f32;
    var dir: f32;
    var center: vec2<f32>;
    var sizeVar: f32;
    var r: f32;
    var r2_: f32;
    var d: vec2<f32>;
    var denom: f32;
    var edgeW: f32 = 0.18f;
    var blobMask: f32;
    var nxy: vec2<f32>;
    var refractOffset: vec2<f32>;
    var fromCol: vec4<f32>;
    var toCol: vec4<f32>;
    var baseCol: vec4<f32>;
    var normal: vec3<f32>;
    var lightDir: vec3<f32> = vec3<f32>(-0.45341346f, 0.65493053f, 0.6045513f);
    var spec: f32;
    var rim: f32;
    var domeSheen: f32;
    var waxGlow: vec3<f32>;
    var specular: vec3<f32>;

    uv_1 = uv;
    let _e7 = uv_1;
    let _e11 = glt_ratio;
    p_4 = ((_e7 - vec2(0.5f)) * vec2<f32>(_e11, 1f));
    let _e17 = glt_progress;
    let _e20 = glt_progress;
    env = ((4f * _e17) * (1f - _e20));
    let _e24 = glt_progress;
    let _e27 = glt_progress;
    grow = (_e24 * (1.45f - (0.45f * _e27)));
    loop {
        let _e39 = i;
        if !((_e39 < 7i)) {
            break;
        }
        {
            let _e46 = i;
            fi = f32(_e46);
            let _e49 = fi;
            seed = (_e49 * 1.6180339f);
            let _e53 = seed;
            let _e62 = glt_ratio;
            xBase = (((fract((sin((_e53 * 19.31f)) * 43758.547f)) - 0.5f) * _e62) * 0.88f);
            let _e67 = seed;
            yStart = ((fract((sin((_e67 * 37.17f)) * 28461.232f)) - 0.5f) * 0.85f);
            let _e79 = fi;
            if ((_e79 - (floor((_e79 / 2f)) * 2f)) < 0.5f) {
                local = 1f;
            } else {
                local = -1f;
            }
            let _e91 = local;
            dir = _e91;
            let _e93 = xBase;
            let _e94 = glt_progress;
            let _e97 = seed;
            let _e104 = glt_ratio;
            let _e107 = yStart;
            let _e108 = dir;
            let _e109 = glt_progress;
            center = vec2<f32>((_e93 + ((sin(((_e94 * 4.2f) + (_e97 * 5f))) * 0.12f) * _e104)), (_e107 + ((_e108 * (_e109 - 0.5f)) * 0.55f)));
            let _e120 = seed;
            sizeVar = (0.24f + (0.12f * fract((sin((_e120 * 73.11f)) * 19283.41f))));
            let _e130 = grow;
            let _e131 = sizeVar;
            let _e133 = glt_ratio;
            r = ((_e130 * _e131) * max(_e133, 1f));
            let _e138 = r;
            let _e139 = r;
            r2_ = (_e138 * _e139);
            let _e142 = p_4;
            let _e143 = center;
            d = (_e142 - _e143);
            let _e146 = d;
            let _e147 = d;
            denom = (dot(_e146, _e147) + 0.018f);
            let _e152 = field;
            let _e153 = r2_;
            let _e154 = denom;
            field = (_e152 + (_e153 / _e154));
            let _e157 = grad;
            let _e160 = r2_;
            let _e162 = d;
            let _e164 = denom;
            let _e165 = denom;
            grad = (_e157 + (((-2f * _e160) * _e162) / vec2((_e164 * _e165))));
        }
        continuing {
            let _e43 = i;
            i = (_e43 + 1i);
        }
    }
    let _e170 = field;
    let _e173 = glt_progress;
    field = (_e170 + (smoothstep(0.62f, 0.96f, _e173) * 2.8f));
    let _e184 = edgeW;
    let _e187 = edgeW;
    let _e189 = field;
    blobMask = smoothstep((1f - _e184), (1f + _e187), _e189);
    let _e192 = grad;
    let _e194 = grad;
    nxy = (_e192 / vec2((1f + length(_e194))));
    let _e200 = nxy;
    let _e203 = env;
    refractOffset = ((_e200 * 0.065f) * _e203);
    let _e206 = uv_1;
    let _e207 = glt_getFromColor(_e206);
    fromCol = _e207;
    let _e209 = uv_1;
    let _e210 = refractOffset;
    let _e211 = blobMask;
    let _e219 = glt_getToColor(clamp((_e209 + (_e210 * _e211)), vec2(0f), vec2(1f)));
    toCol = _e219;
    let _e221 = fromCol;
    let _e222 = toCol;
    let _e223 = blobMask;
    baseCol = mix(_e221, _e222, vec4(_e223));
    let _e227 = nxy;
    let _e229 = (_e227 * 2.4f);
    normal = normalize(vec3<f32>(_e229.x, _e229.y, 1f));
    let _e247 = lightDir;
    let _e249 = normal;
    spec = pow(max(dot(reflect(-(_e247), _e249), vec3<f32>(0f, 0f, 1f)), 0.0001f), 20f);
    let _e261 = blobMask;
    let _e263 = blobMask;
    rim = ((_e261 * (1f - _e263)) * 4f);
    let _e269 = blobMask;
    let _e270 = env;
    let _e273 = normal;
    domeSheen = ((_e269 * _e270) * (1f - _e273.z));
    let _e294 = rim;
    let _e297 = domeSheen;
    let _e302 = env;
    waxGlow = ((vec3<f32>(1f, 0.45f, 0.15f) * ((_e294 * 0.55f) + (_e297 * 0.45f))) * _e302);
    let _e307 = spec;
    let _e309 = blobMask;
    let _e311 = env;
    specular = ((((vec3(1f) * _e307) * _e309) * _e311) * 0.65f);
    let _e316 = baseCol;
    let _e318 = waxGlow;
    let _e319 = specular;
    let _e321 = baseCol;
    let _e324 = (_e316.xyz + ((_e318 + _e319) * _e321.w));
    let _e325 = baseCol;
    return vec4<f32>(_e324.x, _e324.y, _e324.z, _e325.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
