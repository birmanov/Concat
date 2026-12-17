// SPDX-License-Identifier: MIT
// SlashSplit from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_angle: f32 = 25f;

const glt_separation: f32 = 0.06f;

const glt_flash: vec4<f32> = vec4<f32>(1f, 0.96f, 0.88f, 1f);

const glt_shadow: vec4<f32> = vec4<f32>(0f, 0f, 0f, 0.45f);

const glt_CUT: f32 = 0.18f;

const glt_EDGE: f32 = 0.0015f;

const glt_SHADOW_OFFSET: vec2<f32> = vec2<f32>(0.015f, -0.022f);

const glt_SHADOW_BLUR: f32 = 0.035f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_boxDistance(q: vec2<f32>) -> f32 {
    var q_1: vec2<f32>;
    var d: vec2<f32>;

    q_1 = q;
    let _e13 = q_1;
    let _e16 = glt_ratio;
    d = (abs(_e13) - (0.5f * vec2<f32>(_e16, 1f)));
    let _e22 = d;
    let _e27 = d;
    let _e29 = d;
    return (length(max(_e22, vec2(0f))) + min(max(_e27.x, _e29.y), 0f));
}

fn glt_piece(q_2: vec2<f32>, v: vec2<f32>, n: vec2<f32>, s: f32) -> vec3<f32> {
    var q_3: vec2<f32>;
    var v_1: vec2<f32>;
    var n_1: vec2<f32>;
    var s_1: f32;
    var y: vec2<f32>;

    q_3 = q_2;
    v_1 = v;
    n_1 = n;
    s_1 = s;
    let _e19 = q_3;
    let _e20 = v_1;
    y = (_e19 - _e20);
    let _e23 = y;
    let _e24 = y;
    let _e25 = glt_boxDistance(_e24);
    let _e26 = s_1;
    let _e28 = y;
    let _e29 = n_1;
    return vec3<f32>(_e23.x, _e23.y, (max(_e25, (-(_e26) * dot(_e28, _e29))) - 0.00075f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var a: f32 = 0.43633232f;
    var T: vec2<f32>;
    var N: vec2<f32>;
    var q_4: vec2<f32>;
    var d_1: f32;
    var along: f32;
    var t: f32;
    var open: f32;
    var margin: f32 = 0.06462705f;
    var exitX: f32;
    var exitY: f32;
    var slide: f32;
    var vUp: vec2<f32>;
    var to: vec4<f32>;
    var sq: vec2<f32>;
    var sdUp: f32;
    var sdDown: f32;
    var sh: f32;
    var c: vec4<f32>;
    var reach: f32;
    var k: f32;
    var head: f32;
    var behind: f32;
    var drawn: f32;
    var rim: f32;
    var i: i32 = 0i;
    var local: f32;
    var s_2: f32;
    var h: vec3<f32>;
    var cover: f32;
    var col: vec4<f32>;
    var e: f32;
    var tail: f32;
    var env: f32;
    var core: f32;
    var spark: f32;
    var glow: f32;
    var burst: f32;

    uv_1 = uv;
    let _e13 = glt_progress;
    p_4 = _e13;
    let _e18 = a;
    let _e20 = a;
    T = vec2<f32>(cos(_e18), sin(_e20));
    let _e24 = T;
    let _e27 = T;
    N = vec2<f32>(-(_e24.y), _e27.x);
    let _e31 = uv_1;
    let _e35 = glt_ratio;
    q_4 = ((_e31 - vec2(0.5f)) * vec2<f32>(_e35, 1f));
    let _e40 = q_4;
    let _e41 = N;
    d_1 = dot(_e40, _e41);
    let _e44 = q_4;
    let _e45 = T;
    along = dot(_e44, _e45);
    let _e48 = p_4;
    t = clamp(((_e48 - 0.14400001f) / 0.856f), 0f, 1f);
    let _e65 = t;
    open = (glt_separation * (1f - pow((1f - _e65), 3f)));
    let _e84 = glt_ratio;
    let _e86 = margin;
    let _e88 = T;
    exitX = (((_e84 + glt_separation) + _e86) / max(abs(_e88.x), 0.001f));
    let _e98 = margin;
    let _e100 = T;
    exitY = ((1.06f + _e98) / max(abs(_e100.y), 0.001f));
    let _e107 = exitX;
    let _e108 = exitY;
    let _e110 = t;
    let _e112 = t;
    let _e116 = t;
    slide = (((min(_e107, _e108) * _e110) * _e112) * (1.5f - (0.5f * _e116)));
    let _e121 = T;
    let _e122 = slide;
    let _e124 = N;
    let _e125 = open;
    vUp = ((_e121 * _e122) + (_e124 * _e125));
    let _e129 = uv_1;
    let _e130 = glt_getToColor(_e129);
    to = _e130;
    let _e132 = q_4;
    sq = (_e132 - glt_SHADOW_OFFSET);
    let _e135 = sq;
    let _e136 = vUp;
    let _e137 = N;
    let _e139 = glt_piece(_e135, _e136, _e137, 1f);
    sdUp = _e139.z;
    let _e142 = sq;
    let _e143 = vUp;
    let _e145 = N;
    let _e148 = glt_piece(_e142, -(_e143), _e145, -1f);
    sdDown = _e148.z;
    let _e158 = t;
    let _e166 = sdUp;
    let _e167 = sdDown;
    sh = ((0.45f * smoothstep(0f, 0.1f, _e158)) * (1f - smoothstep(-0.0175f, glt_SHADOW_BLUR, min(_e166, _e167))));
    let _e173 = to;
    let _e181 = sh;
    let _e183 = mix(_e173.xyz, vec3<f32>(0f, 0f, 0f), vec3(_e181));
    let _e184 = to;
    c = vec4<f32>(_e183.x, _e183.y, _e183.z, _e184.w);
    let _e192 = glt_ratio;
    reach = ((0.5f * length(vec2<f32>(_e192, 1f))) + 0.1f);
    let _e200 = p_4;
    k = clamp((_e200 / glt_CUT), 0f, 1f);
    let _e206 = reach;
    let _e208 = reach;
    let _e211 = k;
    let _e214 = k;
    head = mix(-(_e206), _e208, (1f - ((1f - _e211) * (1f - _e214))));
    let _e220 = head;
    let _e221 = along;
    behind = (_e220 - _e221);
    let _e225 = behind;
    drawn = clamp((0.5f + (_e225 / glt_EDGE)), 0f, 1f);
    let _e238 = p_4;
    let _e243 = t;
    let _e247 = drawn;
    rim = (((1f * smoothstep(0f, glt_CUT, _e238)) * (1f - (0.6f * _e243))) * _e247);
    loop {
        let _e252 = i;
        if !((_e252 < 2i)) {
            break;
        }
        {
            let _e259 = i;
            if (_e259 == 0i) {
                local = 1f;
            } else {
                local = -1f;
            }
            let _e266 = local;
            s_2 = _e266;
            let _e268 = q_4;
            let _e269 = s_2;
            let _e270 = vUp;
            let _e272 = N;
            let _e273 = s_2;
            let _e274 = glt_piece(_e268, (_e269 * _e270), _e272, _e273);
            h = _e274;
            let _e277 = h;
            cover = clamp((0.5f - (_e277.z / glt_EDGE)), 0f, 1f);
            let _e285 = h;
            let _e287 = glt_ratio;
            let _e299 = glt_getFromColor(clamp(((_e285.xy / vec2<f32>(_e287, 1f)) + vec2(0.5f)), vec2(0f), vec2(1f)));
            col = _e299;
            let _e301 = s_2;
            let _e302 = h;
            let _e304 = N;
            e = max((_e301 * dot(_e302.xy, _e304)), 0f);
            let _e310 = col;
            let _e312 = col;
            let _e320 = rim;
            let _e321 = e;
            let _e327 = col;
            let _e331 = mix(_e312.xyz, vec3<f32>(1f, 0.96f, 0.88f), vec3(((_e320 * exp((-(_e321) / 0.004f))) * _e327.w)));
            col.x = _e331.x;
            col.y = _e331.y;
            col.z = _e331.z;
            let _e338 = c;
            let _e339 = col;
            let _e340 = cover;
            c = mix(_e338, _e339, vec4(_e340));
        }
        continuing {
            let _e256 = i;
            i = (_e256 + 1i);
        }
    }
    let _e343 = drawn;
    let _e346 = behind;
    tail = (_e343 * (0.35f + (0.65f * exp((-(max(_e346, 0f)) * 4f)))));
    let _e359 = p_4;
    let _e365 = p_4;
    env = (smoothstep(0f, 0.03f, _e359) * (1f - smoothstep(glt_CUT, 0.3f, _e365)));
    let _e370 = d_1;
    let _e377 = d_1;
    core = (exp((-(abs(_e370)) / 0.0025f)) + (0.35f * exp((-(abs(_e377)) / 0.02f))));
    let _e386 = behind;
    let _e387 = d_1;
    let _e395 = k;
    spark = (exp((-(length(vec2<f32>(_e386, _e387))) / 0.03f)) * (1f - _e395));
    let _e404 = env;
    let _e406 = core;
    let _e407 = tail;
    let _e409 = spark;
    glow = ((1f * _e404) * ((_e406 * _e407) + _e409));
    let _e423 = p_4;
    let _e430 = p_4;
    burst = ((0.25f * smoothstep(0.10800001f, glt_CUT, _e423)) * (1f - smoothstep(glt_CUT, 0.33f, _e430)));
    let _e435 = c;
    let _e437 = c;
    let _e445 = burst;
    let _e446 = c;
    let _e450 = mix(_e437.xyz, vec3<f32>(1f, 0.96f, 0.88f), vec3((_e445 * _e446.w)));
    c.x = _e450.x;
    c.y = _e450.y;
    c.z = _e450.z;
    let _e457 = c;
    let _e459 = c;
    let _e467 = glow;
    let _e469 = c;
    let _e472 = (_e459.xyz + ((vec3<f32>(1f, 0.96f, 0.88f) * _e467) * _e469.w));
    c.x = _e472.x;
    c.y = _e472.y;
    c.z = _e472.z;
    let _e479 = c;
    return _e479;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
