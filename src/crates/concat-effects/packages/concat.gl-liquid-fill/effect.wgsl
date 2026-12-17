// SPDX-License-Identifier: MIT
// LiquidFill from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: vec2<f32> = vec2<f32>(0f, 1f);

const glt_amplitude: f32 = 0.06f;

const glt_waves: f32 = 1.5f;

const glt_highlight: vec4<f32> = vec4<f32>(1f, 1f, 1f, 0.8f);

const glt_refraction: f32 = 0.03f;

const glt_bubbles: f32 = 0.5f;

const glt_PI: f32 = 3.1415927f;

const glt_AA: f32 = 0.0015f;

const glt_LINE: f32 = 0.006f;

const glt_CELL: f32 = 0.08f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e15 = p_5;
    p3_ = fract((vec3<f32>(_e15.xyx) * 0.1031f));
    let _e22 = p3_;
    let _e23 = p3_;
    let _e24 = p3_;
    p3_ = (_e22 + vec3(dot(_e23, (_e24.yzx + vec3(33.33f)))));
    let _e32 = p3_;
    let _e34 = p3_;
    let _e37 = p3_;
    return fract(((_e32.x + _e34.y) * _e37.z));
}

fn glt_surface(x: f32, t: f32) -> f32 {
    var x_1: f32;
    var t_1: f32;
    var k: f32 = 4.712389f;

    x_1 = x;
    t_1 = t;
    let _e24 = k;
    let _e25 = x_1;
    let _e38 = t_1;
    let _e44 = k;
    let _e46 = x_1;
    let _e49 = t_1;
    return (((0.6f * sin(((_e24 * _e25) + 1.5707964f))) * cos((8.16814f * _e38))) + (0.4f * sin(((((1.7f * _e44) * _e46) - (9f * _e49)) + 1.3f))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a: vec4<f32>;
    var local: vec2<f32>;
    var dir: vec2<f32>;
    var across: vec2<f32>;
    var p_6: vec2<f32>;
    var e: f32;
    var w: f32;
    var d: f32;
    var x_2: f32;
    var t_2: f32;
    var stir: f32;
    var amp: f32;
    var margin: f32 = 0.0735f;
    var mean: f32;
    var level: f32;
    var depth: f32;
    var m: f32;
    var bend: f32;
    var offset: vec2<f32>;
    var b: vec4<f32>;
    var glow: f32 = 0f;
    var rise: f32;
    var bq: vec2<f32>;
    var cell: vec2<f32>;
    var hs: f32;
    var r: f32;
    var px: f32 = 0.01875f;
    var c: vec2<f32>;
    var dist: f32;
    var rim: f32;
    var glint: f32;
    var line: f32;
    var light: f32;
    var c_1: vec4<f32>;
    var local_1: vec4<f32>;

    uv_1 = uv;
    let _e15 = uv_1;
    let _e16 = glt_getFromColor(_e15);
    a = _e16;
    if true {
        local = vec2<f32>(0f, 1f);
    } else {
        local = vec2<f32>(0f, 1f);
    }
    let _e36 = local;
    dir = _e36;
    let _e38 = dir;
    let _e41 = dir;
    across = vec2<f32>(-(_e38.y), _e41.x);
    let _e45 = uv_1;
    let _e49 = glt_ratio;
    p_6 = ((_e45 - vec2(0.5f)) * vec2<f32>(_e49, 1f));
    let _e55 = dir;
    let _e58 = glt_ratio;
    let _e60 = dir;
    e = (0.5f * ((abs(_e55.x) * _e58) + abs(_e60.y)));
    let _e67 = dir;
    let _e70 = glt_ratio;
    let _e72 = dir;
    w = (0.5f * ((abs(_e67.y) * _e70) + abs(_e72.x)));
    let _e78 = p_6;
    let _e79 = dir;
    d = dot(_e78, _e79);
    let _e82 = p_6;
    let _e83 = across;
    x_2 = dot(_e82, _e83);
    let _e86 = glt_progress;
    t_2 = _e86;
    let _e88 = t_2;
    stir = sin((glt_PI * _e88));
    let _e97 = stir;
    amp = (0.06f * (0.35f + (0.65f * _e97)));
    let _e112 = e;
    let _e114 = margin;
    let _e116 = e;
    let _e117 = margin;
    let _e119 = t_2;
    let _e120 = t_2;
    let _e121 = t_2;
    let _e125 = t_2;
    mean = mix((-(_e112) - _e114), (_e116 + _e117), mix(_e119, ((_e120 * _e121) * (3f - (2f * _e125))), 0.5f));
    let _e133 = mean;
    let _e134 = amp;
    let _e135 = x_2;
    let _e136 = w;
    let _e138 = t_2;
    let _e139 = glt_surface((_e135 / _e136), _e138);
    level = (_e133 + (_e134 * _e139));
    let _e143 = level;
    let _e144 = d;
    depth = (_e143 - _e144);
    let _e149 = depth;
    m = smoothstep(-0.0015f, glt_AA, _e149);
    let _e152 = stir;
    let _e154 = depth;
    bend = ((glt_refraction * _e152) * exp((-(max(_e154, 0f)) / 0.06f)));
    let _e163 = bend;
    let _e164 = dir;
    let _e166 = x_2;
    let _e169 = t_2;
    let _e174 = across;
    let _e176 = x_2;
    let _e179 = t_2;
    offset = (_e163 * ((_e164 * sin(((18f * _e166) - (7f * _e169)))) + (_e174 * cos(((13f * _e176) + (5f * _e179))))));
    let _e187 = uv_1;
    let _e188 = offset;
    let _e189 = glt_ratio;
    let _e199 = glt_getToColor(clamp((_e187 + (_e188 / vec2<f32>(_e189, 1f))), vec2(0f), vec2(1f)));
    b = _e199;
    let _e203 = mean;
    let _e205 = t_2;
    rise = (_e203 + (0.5f * _e205));
    let _e209 = x_2;
    let _e210 = d;
    let _e211 = rise;
    bq = (vec2<f32>(_e209, (_e210 - _e211)) / vec2(0.08f));
    let _e218 = bq;
    cell = floor(_e218);
    let _e221 = cell;
    let _e225 = glt_hash((_e221 + vec2(7.1f)));
    hs = _e225;
    let _e229 = cell;
    let _e233 = glt_hash((_e229 + vec2(3.7f)));
    let _e236 = stir;
    r = ((0.12f + (0.18f * _e233)) * _e236);
    let _e243 = hs;
    let _e248 = r;
    let _e249 = px;
    if ((_e243 < 0.3f) && (_e248 > _e249)) {
        {
            let _e252 = cell;
            let _e257 = r;
            let _e259 = px;
            let _e261 = cell;
            let _e265 = glt_hash((_e261 + vec2(1.3f)));
            let _e266 = cell;
            let _e270 = glt_hash((_e266 + vec2(9.4f)));
            c = ((_e252 + vec2(0.5f)) + (((0.42f - _e257) - _e259) * ((vec2<f32>(_e265, _e270) * 2f) - vec2(1f))));
            let _e281 = c;
            let _e285 = t_2;
            let _e288 = hs;
            c.x = (_e281.x + (0.08f * sin(((6f * _e285) + (6.28f * _e288)))));
            let _e294 = bq;
            let _e295 = c;
            dist = length((_e294 - _e295));
            let _e300 = r;
            let _e302 = px;
            let _e305 = r;
            let _e307 = px;
            let _e309 = dist;
            let _e312 = r;
            let _e313 = px;
            let _e315 = r;
            let _e316 = px;
            let _e318 = dist;
            rim = (smoothstep(((0.7f * _e300) - _e302), ((0.7f * _e305) + _e307), _e309) * (1f - smoothstep((_e312 - _e313), (_e315 + _e316), _e318)));
            let _e325 = r;
            let _e327 = px;
            let _e330 = r;
            let _e332 = px;
            let _e334 = bq;
            let _e335 = c;
            let _e338 = r;
            glint = (1f - smoothstep(((0.25f * _e325) - _e327), ((0.25f * _e330) + _e332), length(((_e334 - _e335) - ((0.45f * _e338) * vec2<f32>(-0.7f, 0.7f))))));
            let _e350 = rim;
            let _e353 = glint;
            let _e357 = depth;
            let _e360 = stir;
            glow = ((max((_e350 * 0.6f), _e353) * smoothstep(0f, 0.05f, _e357)) * _e360);
        }
    }
    let _e369 = depth;
    line = (1f - smoothstep(0.0045f, 0.0075000003f, abs((_e369 - glt_LINE))));
    let _e375 = line;
    let _e377 = stir;
    let _e379 = depth;
    let _e387 = m;
    line = (_e375 + (((0.35f * _e377) * exp((-(max(_e379, 0f)) / 0.03f))) * _e387));
    let _e395 = line;
    let _e396 = glow;
    let _e404 = stir;
    light = ((0.8f * clamp(max(_e395, _e396), 0f, 1f)) * (0.4f + (0.6f * _e404)));
    let _e409 = b;
    let _e411 = b;
    let _e419 = light;
    let _e421 = mix(_e411.xyz, vec3<f32>(1f, 1f, 1f), vec3(_e419));
    b.x = _e421.x;
    b.y = _e421.y;
    b.z = _e421.z;
    let _e428 = a;
    let _e430 = a;
    let _e432 = (_e428.xyz * _e430.w);
    let _e433 = a;
    let _e439 = b;
    let _e441 = b;
    let _e443 = (_e439.xyz * _e441.w);
    let _e444 = b;
    let _e450 = m;
    c_1 = mix(vec4<f32>(_e432.x, _e432.y, _e432.z, _e433.w), vec4<f32>(_e443.x, _e443.y, _e443.z, _e444.w), vec4(_e450));
    let _e454 = c_1;
    if (_e454.w > 0f) {
        let _e458 = c_1;
        let _e460 = c_1;
        let _e463 = (_e458.xyz / vec3(_e460.w));
        let _e464 = c_1;
        local_1 = vec4<f32>(_e463.x, _e463.y, _e463.z, _e464.w);
    } else {
        local_1 = vec4(0f);
    }
    let _e473 = local_1;
    return _e473;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
