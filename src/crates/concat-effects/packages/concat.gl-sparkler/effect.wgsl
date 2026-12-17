// SPDX-License-Identifier: MIT
// Sparkler from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_loops: f32 = 5f;

const glt_sparks: f32 = 1f;

const glt_sparkColor: vec4<f32> = vec4<f32>(1f, 0.78f, 0.4f, 1f);

const glt_PI: f32 = 3.1415927f;

const glt_SEG: i32 = 64i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash12_(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e10 = p_5;
    p3_ = fract((vec3<f32>(_e10.xyx) * 0.1031f));
    let _e17 = p3_;
    let _e18 = p3_;
    let _e19 = p3_;
    p3_ = (_e17 + vec3(dot(_e18, (_e19.yzx + vec3(33.33f)))));
    let _e27 = p3_;
    let _e29 = p3_;
    let _e32 = p3_;
    return fract(((_e27.x + _e29.y) * _e32.z));
}

fn glt_path(s: f32) -> vec2<f32> {
    var s_1: f32;
    var w: f32;

    s_1 = s;
    let _e15 = s_1;
    w = (31.415928f * _e15);
    let _e20 = s_1;
    let _e23 = glt_ratio;
    let _e26 = w;
    let _e32 = w;
    let _e42 = s_1;
    return vec2<f32>((((0.05f + (0.95f * _e20)) * _e23) - (0.13f * sin(_e26))), ((0.5f + (0.17f * cos(_e32))) + (0.12f * sin((8.16814f * _e42)))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var q: vec2<f32>;
    var head: f32;
    var tip: vec2<f32>;
    var fill: f32;
    var sd: f32 = 1000f;
    var glowAge: f32 = 1f;
    var dw: f32 = 0.49087387f;
    var dv: f32 = 0.1276272f;
    var rw: mat2x2<f32>;
    var rv: mat2x2<f32>;
    var cs: vec2<f32> = vec2<f32>(1f, 0f);
    var cv: vec2<f32> = vec2<f32>(1f, 0f);
    var a: vec2<f32>;
    var k: i32 = 1i;
    var s1_: f32;
    var s0_: f32;
    var local: vec2<f32>;
    var b: vec2<f32>;
    var se: f32;
    var ab: vec2<f32>;
    var h: f32;
    var age: f32;
    var w_1: f32;
    var d: f32;
    var px: f32 = 0.0025f;
    var cover: f32;
    var col: vec4<f32>;
    var live: f32;
    var rim: f32;
    var dt: vec2<f32>;
    var r: f32;
    var ang: f32;
    var flick: f32;
    var rays: f32;
    var spark: f32;

    uv_1 = uv;
    let _e10 = uv_1;
    let _e12 = glt_ratio;
    let _e14 = uv_1;
    q = vec2<f32>((_e10.x * _e12), _e14.y);
    let _e18 = glt_progress;
    head = clamp((_e18 / 0.62f), 0f, 1f);
    let _e25 = head;
    let _e26 = glt_path(_e25);
    tip = _e26;
    let _e28 = glt_ratio;
    fill = min(_e28, 1f);
    let _e54 = dw;
    let _e56 = dw;
    let _e58 = dw;
    let _e61 = dw;
    rw = mat2x2<f32>(vec2<f32>(cos(_e54), sin(_e56)), vec2<f32>(-(sin(_e58)), cos(_e61)));
    let _e67 = dv;
    let _e69 = dv;
    let _e71 = dv;
    let _e74 = dv;
    rv = mat2x2<f32>(vec2<f32>(cos(_e67), sin(_e69)), vec2<f32>(-(sin(_e71)), cos(_e74)));
    let _e89 = glt_path(0f);
    a = _e89;
    loop {
        let _e93 = k;
        if !((_e93 <= glt_SEG)) {
            break;
        }
        {
            let _e99 = k;
            s1_ = (f32(_e99) / 64f);
            let _e105 = s1_;
            s0_ = (_e105 - 0.015625f);
            let _e112 = rw;
            let _e113 = cs;
            cs = (_e112 * _e113);
            let _e115 = rv;
            let _e116 = cv;
            cv = (_e115 * _e116);
            let _e118 = s0_;
            let _e119 = head;
            if (_e118 >= _e119) {
                break;
            }
            let _e121 = s1_;
            let _e122 = head;
            if (_e121 < _e122) {
                let _e126 = s1_;
                let _e129 = glt_ratio;
                let _e132 = cs;
                let _e138 = cs;
                let _e143 = cv;
                local = vec2<f32>((((0.05f + (0.95f * _e126)) * _e129) - (0.13f * _e132.y)), ((0.5f + (0.17f * _e138.x)) + (0.12f * _e143.y)));
            } else {
                let _e148 = tip;
                local = _e148;
            }
            let _e150 = local;
            b = _e150;
            let _e152 = s1_;
            let _e153 = head;
            se = min(_e152, _e153);
            let _e156 = b;
            let _e157 = a;
            ab = (_e156 - _e157);
            let _e160 = q;
            let _e161 = a;
            let _e163 = ab;
            let _e165 = ab;
            let _e166 = ab;
            h = clamp((dot((_e160 - _e161), _e163) / max(dot(_e165, _e166), 0.000001f)), 0f, 1f);
            let _e175 = glt_progress;
            let _e176 = s0_;
            let _e177 = se;
            let _e178 = h;
            age = (_e175 - (mix(_e176, _e177, _e178) * 0.62f));
            let _e187 = age;
            let _e191 = age;
            let _e194 = age;
            let _e196 = age;
            let _e199 = fill;
            w_1 = ((0.006f * smoothstep(0f, 0.02f, _e187)) + (((0.08f * _e191) + ((1.4f * _e194) * _e196)) * _e199));
            let _e203 = q;
            let _e204 = a;
            let _e206 = ab;
            let _e207 = h;
            let _e211 = w_1;
            d = (length(((_e203 - _e204) - (_e206 * _e207))) - _e211);
            let _e214 = d;
            let _e215 = sd;
            if (_e214 < _e215) {
                {
                    let _e217 = d;
                    sd = _e217;
                    let _e218 = age;
                    glowAge = _e218;
                }
            }
            let _e219 = b;
            a = _e219;
        }
        continuing {
            let _e96 = k;
            k = (_e96 + 1i);
        }
    }
    let _e225 = px;
    let _e227 = px;
    let _e228 = sd;
    let _e229 = px;
    cover = (1f - smoothstep(-(_e225), _e227, (_e228 + _e229)));
    let _e234 = cover;
    let _e237 = glt_progress;
    cover = max(_e234, smoothstep(0.8f, 1f, _e237));
    let _e240 = uv_1;
    let _e241 = glt_getFromColor(_e240);
    let _e242 = uv_1;
    let _e243 = glt_getToColor(_e242);
    let _e244 = cover;
    col = mix(_e241, _e243, vec4(_e244));
    let _e251 = glt_progress;
    let _e256 = glt_progress;
    live = (((1f - smoothstep(0.7f, 1f, _e251)) * smoothstep(0.005f, 0.04f, _e256)) * glt_sparks);
    let _e261 = sd;
    let _e267 = glowAge;
    let _e273 = live;
    rim = ((exp((-(abs(_e261)) * 160f)) * exp((-(_e267) * 9f))) * _e273);
    let _e276 = q;
    let _e277 = tip;
    dt = (_e276 - _e277);
    let _e280 = dt;
    r = length(_e280);
    let _e283 = dt;
    let _e285 = dt;
    ang = atan2(_e283.y, _e285.x);
    let _e289 = glt_progress;
    flick = floor((_e289 * 90f));
    let _e294 = ang;
    let _e297 = flick;
    let _e300 = glt_hash12_(vec2<f32>(_e297, 1f));
    let _e309 = ang;
    let _e312 = flick;
    let _e315 = glt_hash12_(vec2<f32>(_e312, 2f));
    rays = (pow(max(cos(((_e294 * 7f) + (_e300 * 6.28f))), 0f), 30f) + pow(max(cos(((_e309 * 11f) + (_e315 * 6.28f))), 0f), 40f));
    let _e326 = rays;
    let _e327 = r;
    let _e333 = r;
    let _e341 = live;
    let _e346 = head;
    spark = ((((_e326 * exp((-(_e327) * 22f))) + (exp((-(_e333) * 90f)) * 2f)) * _e341) * (1f - smoothstep(0.97f, 1f, _e346)));
    let _e351 = col;
    let _e353 = col;
    let _e355 = rim;
    let _e358 = spark;
    let _e373 = (_e353.xyz + ((((_e355 * 1.2f) + _e358) * vec3<f32>(1f, 0.78f, 0.4f)) * 1f));
    col.x = _e373.x;
    col.y = _e373.y;
    col.z = _e373.z;
    let _e380 = col;
    return _e380;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
