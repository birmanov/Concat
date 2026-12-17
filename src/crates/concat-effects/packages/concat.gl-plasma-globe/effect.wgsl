// SPDX-License-Identifier: MIT
// PlasmaGlobe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_filaments: f32 = 7f;

const glt_writhe: f32 = 0.5f;

const glt_plasmaColor: vec4<f32> = vec4<f32>(1f, 0.42f, 0.9f, 1f);

const glt_glowColor: vec4<f32> = vec4<f32>(0.45f, 0.35f, 1f, 1f);

const glt_PI: f32 = 3.1415927f;

const glt_MAXF: i32 = 12i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_pgHash(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e11 = p_5;
    p3_ = fract((vec3<f32>(_e11.xyx) * 0.1031f));
    let _e18 = p3_;
    let _e19 = p3_;
    let _e20 = p3_;
    p3_ = (_e18 + vec3(dot(_e19, (_e20.yzx + vec3(33.33f)))));
    let _e28 = p3_;
    let _e30 = p3_;
    let _e33 = p3_;
    return fract(((_e28.x + _e30.y) * _e33.z));
}

fn glt_pgNoise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e11 = p_7;
    i = floor(_e11);
    let _e14 = p_7;
    let _e15 = i;
    f = (_e14 - _e15);
    let _e18 = f;
    let _e19 = f;
    let _e23 = f;
    f = ((_e18 * _e19) * (vec2(3f) - (2f * _e23)));
    let _e28 = i;
    let _e29 = glt_pgHash(_e28);
    let _e30 = i;
    let _e35 = glt_pgHash((_e30 + vec2<f32>(1f, 0f)));
    let _e36 = f;
    let _e39 = i;
    let _e44 = glt_pgHash((_e39 + vec2<f32>(0f, 1f)));
    let _e45 = i;
    let _e50 = glt_pgHash((_e45 + vec2<f32>(1f, 1f)));
    let _e51 = f;
    let _e54 = f;
    return ((mix(mix(_e29, _e35, _e36.x), mix(_e44, _e50, _e51.x), _e54.y) * 2f) - 1f);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var q: vec2<f32>;
    var r: f32;
    var ang: f32;
    var t: f32;
    var n: f32 = 7f;
    var spacing: f32;
    var env: f32;
    var push: f32;
    var reveal: f32 = 0f;
    var core: f32 = 0f;
    var halo: f32 = 0f;
    var i_1: i32 = 0i;
    var fi: f32;
    var h: f32;
    var start: f32;
    var fa: f32;
    var wig: f32;
    var da: f32;
    var d: f32;
    var grow: f32;
    var w: f32;
    var s: f32;
    var fuzz: f32;
    var shot: f32;
    var reach: f32;
    var wd: f32;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var col: vec4<f32>;
    var luma: f32;
    var fringe: f32;
    var elec: f32;
    var light: vec3<f32>;

    uv_1 = uv;
    let _e11 = uv_1;
    let _e15 = glt_ratio;
    q = ((_e11 - vec2(0.5f)) * vec2<f32>(_e15, 1f));
    let _e20 = q;
    r = length(_e20);
    let _e23 = q;
    let _e25 = q;
    ang = atan2(_e23.y, (_e25.x + 0.000001f));
    let _e31 = glt_progress;
    t = (_e31 * 6f);
    let _e47 = n;
    spacing = (6.2831855f / _e47);
    let _e52 = glt_progress;
    let _e57 = glt_progress;
    env = (smoothstep(0f, 0.1f, _e52) * (1f - smoothstep(0.45f, 0.8f, _e57)));
    let _e64 = glt_progress;
    push = smoothstep(0.78f, 1f, _e64);
    let _e67 = push;
    let _e69 = push;
    push = (_e67 * (2.2f * _e69));
    loop {
        let _e80 = i_1;
        if !((_e80 < glt_MAXF)) {
            break;
        }
        {
            let _e86 = i_1;
            fi = f32(_e86);
            let _e89 = fi;
            let _e90 = n;
            if (_e89 >= _e90) {
                break;
            }
            let _e92 = fi;
            let _e95 = glt_pgHash(vec2<f32>(_e92, 3.7f));
            h = _e95;
            let _e98 = h;
            start = (0.22f * _e98);
            let _e101 = spacing;
            let _e102 = fi;
            let _e104 = h;
            let _e108 = t;
            let _e112 = h;
            fa = (_e101 * ((_e102 + (0.3f * _e104)) + (0.2f * sin(((_e108 * 0.5f) + (6.2832f * _e112))))));
            let _e121 = r;
            let _e124 = t;
            let _e128 = fi;
            let _e132 = glt_pgNoise(vec2<f32>(((_e121 * 4f) - (_e124 * 1.5f)), (_e128 * 5.3f)));
            let _e135 = r;
            let _e138 = t;
            let _e142 = fi;
            let _e146 = glt_pgNoise(vec2<f32>(((_e135 * 13f) - (_e138 * 3f)), (_e142 * 2.9f)));
            wig = (glt_writhe * ((0.7f * _e132) + (0.3f * _e146)));
            let _e151 = ang;
            let _e152 = fa;
            let _e154 = wig;
            let _e155 = spacing;
            let _e159 = r;
            da = ((_e151 - _e152) - ((_e154 * min(_e155, 0.9f)) * min(_e159, 0.8f)));
            let _e165 = da;
            let _e166 = (_e165 + glt_PI);
            da = ((_e166 - (floor((_e166 / 6.2831855f)) * 6.2831855f)) - glt_PI);
            let _e175 = da;
            let _e177 = r;
            d = (abs(_e175) * _e177);
            let _e180 = start;
            let _e182 = glt_progress;
            grow = smoothstep(_e180, 1f, _e182);
            let _e185 = grow;
            let _e186 = push;
            let _e190 = spacing;
            let _e192 = r;
            w = (((_e185 + _e186) * (0.04f + ((0.45f * _e190) * _e192))) - 0.004f);
            let _e201 = grow;
            s = (0.004f + (0.045f * _e201));
            let _e206 = grow;
            let _e208 = r;
            let _e211 = fi;
            let _e215 = da;
            let _e218 = t;
            let _e221 = glt_pgNoise(vec2<f32>(((_e208 * 9f) + (_e211 * 3f)), ((_e215 * 20f) + _e218)));
            fuzz = ((0.035f * _e206) * _e221);
            let _e224 = reveal;
            let _e226 = w;
            let _e227 = s;
            let _e229 = w;
            let _e230 = s;
            let _e232 = d;
            let _e233 = fuzz;
            reveal = max(_e224, (1f - smoothstep((_e226 - _e227), (_e229 + _e230), (_e232 + _e233))));
            let _e238 = start;
            let _e239 = start;
            let _e242 = glt_progress;
            shot = smoothstep(_e238, (_e239 + 0.1f), _e242);
            let _e247 = shot;
            let _e250 = shot;
            let _e254 = r;
            reach = (1f - smoothstep((1.6f * _e247), ((1.6f * _e250) + 0.08f), _e254));
            let _e260 = r;
            wd = (0.003f + (0.012f * _e260));
            let _e264 = core;
            let _e265 = shot;
            let _e266 = reach;
            let _e268 = d;
            let _e270 = d;
            let _e272 = wd;
            let _e273 = wd;
            core = max(_e264, ((_e265 * _e266) * exp(((-(_e268) * _e270) / (_e272 * _e273)))));
            let _e279 = halo;
            let _e280 = shot;
            let _e281 = reach;
            let _e283 = d;
            let _e287 = r;
            halo = (_e279 + ((_e280 * _e281) * exp((-(_e283) / (0.03f + (0.06f * _e287))))));
        }
        continuing {
            let _e83 = i_1;
            i_1 = (_e83 + 1i);
        }
    }
    let _e294 = uv_1;
    let _e295 = glt_getFromColor(_e294);
    a = _e295;
    let _e297 = uv_1;
    let _e298 = glt_getToColor(_e297);
    b = _e298;
    let _e300 = a;
    let _e301 = b;
    let _e302 = reveal;
    col = mix(_e300, _e301, vec4(_e302));
    let _e306 = col;
    let _e308 = col;
    let _e311 = env;
    let _e314 = reveal;
    let _e319 = (_e308.xyz * (1f - (_e311 * (0.55f - (0.25f * _e314)))));
    col.x = _e319.x;
    col.y = _e319.y;
    col.z = _e319.z;
    let _e326 = col;
    luma = dot(_e326.xyz, vec3<f32>(0.299f, 0.587f, 0.114f));
    let _e335 = reveal;
    let _e338 = reveal;
    fringe = (((4f * _e335) * (1f - _e338)) * 1f);
    let _e348 = col;
    let _e350 = col;
    let _e360 = luma;
    let _e364 = col;
    let _e367 = fringe;
    let _e371 = mix(_e350.xyz, ((vec3<f32>(0.45f, 0.35f, 1f) * (0.35f + (0.9f * _e360))) * _e364.w), vec3((_e367 * 0.35f)));
    col.x = _e371.x;
    col.y = _e371.y;
    col.z = _e371.z;
    let _e378 = r;
    let _e385 = glt_progress;
    let _e391 = glt_progress;
    elec = ((exp((-(_e378) / 0.025f)) * smoothstep(0f, 0.08f, _e385)) * (1f - smoothstep(0.55f, 0.85f, _e391)));
    let _e407 = env;
    let _e410 = core;
    let _e413 = halo;
    let _e430 = elec;
    light = (1f * (((vec3<f32>(1f, 0.42f, 0.9f) * _e407) * ((0.85f * _e410) + (0.06f * min(_e413, 3f)))) + (mix(vec3<f32>(1f, 0.42f, 0.9f), vec3(1f), vec3(0.6f)) * _e430)));
    let _e435 = light;
    light = min(_e435, vec3(1f));
    let _e439 = col;
    let _e441 = col;
    let _e443 = light;
    let _e445 = col;
    let _e450 = (_e441.xyz + (_e443 * (vec3(1f) - _e445.xyz)));
    col.x = _e450.x;
    col.y = _e450.y;
    col.z = _e450.z;
    let _e458 = col;
    let _e460 = light;
    let _e462 = light;
    let _e464 = light;
    let _e469 = col;
    col.w = (_e458.w + (max(_e460.x, max(_e462.y, _e464.z)) * (1f - _e469.w)));
    let _e474 = col;
    return _e474;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
