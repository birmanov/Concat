// SPDX-License-Identifier: MIT
// LensFlare from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_angle: f32 = -12f;

const glt_height: f32 = 0.18f;

const glt_intensity: f32 = 1f;

const glt_color: vec3<f32> = vec3<f32>(0.35f, 0.6f, 1f);

const glt_BLOOM_TAPS: i32 = 12i;

const glt_GHOSTS: i32 = 6i;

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
    let _e13 = v_1;
    let _e15 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e13 - (floor((_e13 / _e15)) * _e15)))));
}

fn glt_premultiplied(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e11 = c_1;
    let _e13 = c_1;
    let _e15 = (_e11.xyz * _e13.w);
    let _e16 = c_1;
    return vec4<f32>(_e15.x, _e15.y, _e15.z, _e16.w);
}

fn glt_frame(st: vec2<f32>, m: f32) -> vec4<f32> {
    var st_1: vec2<f32>;
    var m_1: f32;

    st_1 = st;
    m_1 = m;
    let _e13 = m_1;
    if (_e13 <= 0f) {
        let _e16 = st_1;
        let _e17 = glt_getFromColor(_e16);
        let _e18 = glt_premultiplied(_e17);
        return _e18;
    }
    let _e19 = m_1;
    if (_e19 >= 1f) {
        let _e22 = st_1;
        let _e23 = glt_getToColor(_e22);
        let _e24 = glt_premultiplied(_e23);
        return _e24;
    }
    let _e25 = st_1;
    let _e26 = glt_getFromColor(_e25);
    let _e27 = glt_premultiplied(_e26);
    let _e28 = st_1;
    let _e29 = glt_getToColor(_e28);
    let _e30 = glt_premultiplied(_e29);
    let _e31 = m_1;
    return mix(_e27, _e30, vec4(_e31));
}

fn glt_highlight(c_2: vec4<f32>) -> vec3<f32> {
    var c_3: vec4<f32>;
    var lum: f32;

    c_3 = c_2;
    let _e11 = c_3;
    lum = dot(_e11.xyz, vec3<f32>(0.2126f, 0.7152f, 0.0722f));
    let _e19 = c_3;
    let _e23 = lum;
    return (_e19.xyz * smoothstep(0.55f, 0.95f, _e23));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var env: f32;
    var peak: f32;
    var aspect: vec2<f32>;
    var q: vec2<f32>;
    var r: f32 = -0.20943952f;
    var dir: vec2<f32>;
    var normal: vec2<f32>;
    var t: f32;
    var travel: f32;
    var along: f32;
    var src: vec2<f32>;
    var d: vec2<f32>;
    var dist: f32;
    var k: f32;
    var cut: f32;
    var s: f32;
    var soft: f32 = 0.3f;
    var reach: f32;
    var front: f32;
    var m_2: f32;
    var base: vec4<f32>;
    var ax: f32;
    var ay: f32;
    var thin: f32;
    var wide: f32;
    var tint: vec3<f32> = glt_color;
    var streak: vec3<f32>;
    var core: vec3<f32>;
    var ghosts: vec3<f32> = vec3(0f);
    var i: i32 = 0i;
    var fi: f32;
    var f: f32;
    var g: vec2<f32>;
    var size: f32;
    var gd: f32;
    var disc: f32;
    var hue: vec3<f32>;
    var bloom: vec3<f32> = vec3(0f);
    var radius: f32;
    var i_1: i32 = 0i;
    var fi_1: f32;
    var a: f32;
    var rr: f32;
    var o: vec2<f32>;
    var glare: vec3<f32>;
    var light: vec3<f32>;
    var c_4: vec3<f32>;

    uv_1 = uv;
    let _e11 = glt_progress;
    p_4 = _e11;
    let _e14 = p_4;
    let _e17 = p_4;
    env = ((4f * _e14) * (1f - _e17));
    let _e21 = env;
    peak = pow(_e21, 24f);
    let _e25 = glt_ratio;
    aspect = vec2<f32>(_e25, 1f);
    let _e29 = uv_1;
    let _e33 = aspect;
    q = ((_e29 - vec2(0.5f)) * _e33);
    let _e39 = r;
    let _e41 = r;
    dir = vec2<f32>(cos(_e39), -(sin(_e41)));
    let _e46 = dir;
    let _e49 = dir;
    normal = vec2<f32>(-(_e46.y), _e49.x);
    let _e53 = p_4;
    t = (_e53 - 0.5f);
    let _e58 = dir;
    let _e61 = glt_ratio;
    let _e63 = dir;
    travel = ((0.5f * ((abs(_e58.x) * _e61) + abs(_e63.y))) + 0.3f);
    let _e71 = travel;
    let _e73 = t;
    let _e78 = t;
    let _e80 = t;
    along = ((_e71 * (2f * _e73)) * (0.55f + ((1.8f * _e78) * _e80)));
    let _e85 = dir;
    let _e86 = along;
    let _e88 = normal;
    src = ((_e85 * _e86) + (_e88 * glt_height));
    let _e92 = q;
    let _e93 = src;
    d = (_e92 - _e93);
    let _e96 = d;
    dist = length(_e96);
    let _e99 = env;
    k = (glt_intensity * _e99);
    cut = mix(0.2f, 0.06f, 1f);
    let _e110 = p_4;
    let _e113 = cut;
    let _e116 = cut;
    s = clamp((((_e110 - 0.5f) + _e113) / (2f * _e116)), 0f, 1f);
    let _e126 = aspect;
    let _e129 = src;
    let _e132 = soft;
    reach = (((0.5f * length(_e126)) + length(_e129)) + _e132);
    let _e135 = s;
    let _e136 = reach;
    let _e137 = soft;
    front = (_e135 * (_e136 + _e137));
    let _e141 = front;
    let _e142 = front;
    let _e143 = soft;
    let _e145 = dist;
    m_2 = smoothstep(_e141, (_e142 - _e143), _e145);
    let _e148 = uv_1;
    let _e149 = m_2;
    let _e150 = glt_frame(_e148, _e149);
    base = _e150;
    let _e152 = d;
    ax = abs(_e152.x);
    let _e156 = d;
    ay = abs(_e156.y);
    let _e160 = ay;
    let _e165 = ax;
    thin = (exp((-(_e160) * 140f)) * exp((-(_e165) * 0.7f)));
    let _e172 = ay;
    let _e177 = ax;
    wide = (exp((-(_e172) * 30f)) * exp((-(_e177) * 1.6f)));
    let _e185 = thin;
    let _e188 = tint;
    let _e191 = ax;
    let _e197 = wide;
    let _e199 = tint;
    streak = (((_e185 * mix(vec3(1f), _e188, vec3(smoothstep(0f, 0.3f, _e191)))) + ((0.5f * _e197) * _e199)) * 3f);
    let _e209 = dist;
    let _e211 = dist;
    let _e221 = tint;
    let _e225 = dist;
    core = (((vec3<f32>(1f, 0.97f, 0.92f) * exp(((-(_e209) * _e211) * 600f))) * 3f) + ((mix(vec3(1f), _e221, vec3(0.5f)) * exp((-(_e225) * 7f))) * 0.6f));
    loop {
        let _e240 = i;
        if !((_e240 < glt_GHOSTS)) {
            break;
        }
        {
            let _e246 = i;
            fi = f32(_e246);
            let _e252 = fi;
            let _e256 = fi;
            f = ((-0.45f + (0.42f * _e252)) + (0.08f * sin((_e256 * 2.3f))));
            let _e263 = src;
            let _e265 = f;
            g = (-(_e263) * _e265);
            let _e270 = fi;
            size = (0.025f + (0.06f * fract(((_e270 * 0.618f) + 0.2f))));
            let _e279 = q;
            let _e280 = g;
            let _e283 = size;
            gd = (length((_e279 - _e280)) / _e283);
            let _e288 = gd;
            let _e294 = gd;
            disc = (smoothstep(1f, 0.8f, _e288) * (0.35f + (0.65f * smoothstep(0.4f, 0.95f, _e294))));
            let _e300 = tint;
            let _e305 = fi;
            hue = mix(_e300, vec3<f32>(1f, 0.65f, 0.35f), vec3(fract((_e305 * 0.53f))));
            let _e312 = hue;
            let _e318 = fi;
            hue = mix(_e312, vec3<f32>(0.5f, 1f, 0.6f), vec3((step(4.5f, _e318) * 0.6f)));
            let _e324 = ghosts;
            let _e325 = disc;
            let _e326 = hue;
            ghosts = (_e324 + ((_e325 * _e326) * 0.45f));
        }
        continuing {
            let _e243 = i;
            i = (_e243 + 1i);
        }
    }
    let _e334 = peak;
    if (_e334 > 0.001f) {
        {
            let _e338 = env;
            radius = (0.06f * _e338);
            loop {
                let _e343 = i_1;
                if !((_e343 < glt_BLOOM_TAPS)) {
                    break;
                }
                {
                    let _e349 = i_1;
                    fi_1 = f32(_e349);
                    let _e352 = fi_1;
                    a = (_e352 * 2.39996f);
                    let _e356 = radius;
                    let _e357 = fi_1;
                    rr = (_e356 * sqrt(((_e357 + 0.5f) / 12f)));
                    let _e366 = a;
                    let _e368 = a;
                    let _e371 = rr;
                    let _e373 = aspect;
                    o = ((vec2<f32>(cos(_e366), sin(_e368)) * _e371) / _e373);
                    let _e376 = bloom;
                    let _e377 = uv_1;
                    let _e378 = o;
                    let _e380 = glt_mirror((_e377 + _e378));
                    let _e381 = m_2;
                    let _e382 = glt_frame(_e380, _e381);
                    let _e383 = glt_highlight(_e382);
                    bloom = (_e376 + _e383);
                }
                continuing {
                    let _e346 = i_1;
                    i_1 = (_e346 + 1i);
                }
            }
            let _e385 = bloom;
            bloom = (_e385 / vec3(12f));
        }
    }
    let _e392 = tint;
    let _e396 = peak;
    let _e400 = dist;
    glare = ((mix(vec3(1f), _e392, vec3(0.5f)) * _e396) * (0.45f + (2.2f * exp((-(_e400) * 3f)))));
    let _e409 = k;
    let _e410 = streak;
    let _e411 = core;
    let _e413 = ghosts;
    let _e416 = bloom;
    let _e419 = peak;
    let _e421 = glare;
    light = ((_e409 * ((_e410 + _e411) + _e413)) + (glt_intensity * (((_e416 * 2.5f) * _e419) + _e421)));
    let _e427 = light;
    light = (vec3(1f) - exp(-(_e427)));
    let _e432 = base;
    let _e434 = light;
    let _e435 = base;
    let _e439 = base;
    let _e441 = light;
    c_4 = ((_e432.xyz + (_e434 * _e435.w)) - (_e439.xyz * _e441));
    let _e445 = base;
    if (_e445.w <= 0f) {
        return vec4(0f);
    }
    let _e451 = c_4;
    let _e452 = base;
    let _e460 = clamp((_e451 / vec3(_e452.w)), vec3(0f), vec3(1f));
    let _e461 = base;
    return vec4<f32>(_e460.x, _e460.y, _e460.z, _e461.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
