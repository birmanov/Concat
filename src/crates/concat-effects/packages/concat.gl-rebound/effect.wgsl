// SPDX-License-Identifier: MIT
// Rebound from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_rows: f32 = 6f;

const glt_speed: f32 = 1f;

const glt_ballColor: vec4<f32> = vec4<f32>(1f, 0.98f, 0.9f, 1f);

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
    let _e8 = p_5;
    p3_ = fract((vec3<f32>(_e8.xyx) * 0.1031f));
    let _e15 = p3_;
    let _e16 = p3_;
    let _e17 = p3_;
    p3_ = (_e15 + vec3(dot(_e16, (_e17.yzx + vec3(33.33f)))));
    let _e25 = p3_;
    let _e27 = p3_;
    let _e30 = p3_;
    return fract(((_e25.x + _e27.y) * _e30.z));
}

fn glt_tri(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e10 = x_1;
    return (1f - abs((1f - (_e10 - (floor((_e10 / 2f)) * 2f)))));
}

fn glt_ball(t: f32, rx: f32, ry: f32, n: f32) -> vec2<f32> {
    var t_1: f32;
    var rx_1: f32;
    var ry_1: f32;
    var n_1: f32;
    var T: f32;
    var T0_: f32 = 1.014f;
    var D: f32;
    var u: vec2<f32>;
    var b: vec2<f32>;

    t_1 = t;
    rx_1 = rx;
    ry_1 = ry;
    n_1 = n;
    let _e15 = t_1;
    let _e18 = t_1;
    let _e20 = t_1;
    T = (((2.6f * _e15) + ((2.6f * _e18) * _e20)) * glt_speed);
    let _e29 = n_1;
    let _e30 = T;
    let _e31 = T0_;
    D = (_e29 * (_e30 - _e31));
    let _e36 = T;
    let _e37 = D;
    let _e40 = D;
    let _e45 = glt_ratio;
    let _e49 = T;
    let _e50 = D;
    let _e53 = D;
    u = vec2<f32>((0.5f + ((((_e36 - _e37) - (1.25f * _e40)) * 1.6f) / _e45)), (0.02f + (((_e49 - _e50) + (0.85f * _e53)) * 1.31f)));
    let _e61 = u;
    let _e63 = glt_tri(_e61.x);
    let _e64 = u;
    let _e66 = glt_tri(_e64.y);
    b = vec2<f32>(_e63, _e66);
    let _e69 = rx_1;
    let _e70 = ry_1;
    let _e72 = b;
    let _e75 = rx_1;
    let _e80 = ry_1;
    return (vec2<f32>(_e69, _e70) + (_e72 * vec2<f32>((1f - (2f * _e75)), (1f - (2f * _e80)))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var cols: f32;
    var grid: vec2<f32>;
    var cell: vec2<f32>;
    var lo: vec2<f32>;
    var hi: vec2<f32>;
    var rad: f32 = 0.03f;
    var rx_2: f32;
    var hit: f32;
    var k: i32 = 0i;
    var n_2: f32;
    var pk: f32;
    var b_1: vec2<f32>;
    var inb: vec2<f32>;
    var age: f32;
    var gone: f32;
    var c: vec2<f32>;
    var hs: vec2<f32>;
    var d: vec2<f32>;
    var gut: f32;
    var edgeD: vec2<f32>;
    var inside: f32;
    var flat0_: f32;
    var fuv: vec2<f32>;
    var A: vec4<f32>;
    var flash: f32;
    var bevel: f32;
    var B: vec4<f32>;
    var col: vec4<f32>;
    var show: f32;
    var q: vec2<f32>;
    var glow: f32 = 0f;
    var j: i32 = 0i;
    var n_3: f32;
    var lag: f32;
    var b_2: vec2<f32>;
    var r: f32;
    var local: f32;
    var on: f32;
    var dd: f32;

    uv_1 = uv;
    let _e9 = glt_ratio;
    cols = max(3f, floor(((glt_rows * _e9) + 0.5f)));
    let _e16 = cols;
    grid = vec2<f32>(_e16, glt_rows);
    let _e19 = uv_1;
    let _e20 = grid;
    cell = floor((_e19 * _e20));
    let _e24 = cell;
    let _e25 = grid;
    lo = (_e24 / _e25);
    let _e28 = cell;
    let _e32 = grid;
    hi = ((_e28 + vec2(1f)) / _e32);
    let _e37 = rad;
    let _e38 = glt_ratio;
    rx_2 = (_e37 / _e38);
    let _e43 = cell;
    let _e47 = glt_hash((_e43 + vec2(3.1f)));
    hit = (0.84f + (0.06f * _e47));
    loop {
        let _e53 = k;
        if !((_e53 < 52i)) {
            break;
        }
        {
            let _e60 = k;
            let _e61 = f32(_e60);
            n_2 = (_e61 - (floor((_e61 / 2f)) * 2f));
            let _e69 = n_2;
            let _e74 = n_2;
            let _e78 = k;
            pk = ((0.04f + (_e69 * 0.26f)) + (((0.8f - (_e74 * 0.26f)) * floor((f32(_e78) / 2f))) / 25f));
            let _e88 = pk;
            let _e89 = rx_2;
            let _e90 = rad;
            let _e91 = n_2;
            let _e92 = glt_ball(_e88, _e89, _e90, _e91);
            b_1 = _e92;
            let _e94 = lo;
            let _e95 = rx_2;
            let _e96 = rad;
            let _e99 = b_1;
            let _e101 = b_1;
            let _e102 = hi;
            let _e103 = rx_2;
            let _e104 = rad;
            inb = (step((_e94 - vec2<f32>(_e95, _e96)), _e99) * step(_e101, (_e102 + vec2<f32>(_e103, _e104))));
            let _e110 = inb;
            let _e112 = inb;
            if ((_e110.x * _e112.y) > 0.5f) {
                {
                    let _e117 = hit;
                    let _e118 = pk;
                    hit = min(_e117, _e118);
                }
            }
        }
        continuing {
            let _e57 = k;
            k = (_e57 + 1i);
        }
    }
    let _e120 = glt_progress;
    let _e121 = hit;
    age = (_e120 - _e121);
    let _e126 = age;
    gone = smoothstep(0f, 0.07f, _e126);
    let _e129 = lo;
    let _e130 = hi;
    c = ((_e129 + _e130) * 0.5f);
    let _e135 = hi;
    let _e136 = lo;
    let _e141 = gone;
    hs = (((_e135 - _e136) * 0.5f) * (1f - _e141));
    let _e145 = uv_1;
    let _e146 = c;
    d = abs((_e145 - _e146));
    let _e153 = glt_progress;
    gut = (0.003f * smoothstep(0f, 0.06f, _e153));
    let _e157 = hs;
    let _e158 = d;
    let _e160 = glt_ratio;
    edgeD = ((_e157 - _e158) * vec2<f32>(_e160, 1f));
    let _e165 = gut;
    let _e166 = gut;
    let _e169 = edgeD;
    let _e171 = edgeD;
    let _e177 = gone;
    inside = (smoothstep(_e165, (_e166 + 0.002f), min(_e169.x, _e171.y)) * (1f - step(0.999f, _e177)));
    let _e185 = glt_progress;
    flat0_ = (1f - smoothstep(0f, 0.02f, _e185));
    let _e189 = inside;
    let _e190 = flat0_;
    let _e192 = gone;
    inside = max(_e189, (_e190 * (1f - _e192)));
    let _e196 = c;
    let _e197 = uv_1;
    let _e198 = c;
    let _e201 = gone;
    fuv = (_e196 + ((_e197 - _e198) / vec2(max((1f - _e201), 0.001f))));
    let _e209 = fuv;
    let _e215 = glt_getFromColor(clamp(_e209, vec2(0f), vec2(1f)));
    A = _e215;
    let _e217 = age;
    let _e225 = age;
    flash = (exp((-(max(_e217, 0f)) * 45f)) * step(0f, _e225));
    let _e229 = A;
    let _e231 = A;
    let _e236 = flash;
    let _e239 = mix(_e231.xyz, vec3(1f), vec3((0.7f * _e236)));
    A.x = _e239.x;
    A.y = _e239.y;
    A.z = _e239.z;
    let _e246 = edgeD;
    let _e248 = edgeD;
    bevel = clamp((min(_e246.x, _e248.y) / 0.02f), 0f, 1f);
    let _e257 = A;
    let _e259 = A;
    let _e264 = bevel;
    let _e267 = glt_progress;
    let _e271 = (_e259.xyz * mix(0.82f, 1f, mix(1f, _e264, smoothstep(0f, 0.06f, _e267))));
    A.x = _e271.x;
    A.y = _e271.y;
    A.z = _e271.z;
    let _e278 = uv_1;
    let _e279 = glt_getToColor(_e278);
    B = _e279;
    let _e281 = B;
    let _e282 = A;
    let _e283 = inside;
    col = mix(_e281, _e282, vec4(_e283));
    let _e289 = glt_progress;
    let _e294 = glt_progress;
    show = (smoothstep(0.02f, 0.05f, _e289) * (1f - smoothstep(0.84f, 0.88f, _e294)));
    let _e299 = uv_1;
    let _e300 = glt_ratio;
    q = (_e299 * vec2<f32>(_e300, 1f));
    loop {
        let _e309 = j;
        if !((_e309 < 8i)) {
            break;
        }
        {
            let _e316 = j;
            let _e317 = f32(_e316);
            n_3 = (_e317 - (floor((_e317 / 2f)) * 2f));
            let _e324 = j;
            lag = (floor((f32(_e324) / 2f)) * 0.0035f);
            let _e332 = glt_progress;
            let _e333 = lag;
            let _e337 = rx_2;
            let _e338 = rad;
            let _e339 = n_3;
            let _e340 = glt_ball(max((_e332 - _e333), 0f), _e337, _e338, _e339);
            let _e341 = glt_ratio;
            b_2 = (_e340 * vec2<f32>(_e341, 1f));
            let _e346 = rad;
            let _e348 = j;
            r = (_e346 * (1f - (floor((f32(_e348) / 2f)) * 0.12f)));
            let _e358 = n_3;
            if (_e358 < 0.5f) {
                let _e361 = show;
                local = _e361;
            } else {
                let _e362 = show;
                let _e365 = glt_progress;
                local = (_e362 * smoothstep(0.28f, 0.31f, _e365));
            }
            let _e369 = local;
            on = _e369;
            let _e371 = q;
            let _e372 = b_2;
            dd = length((_e371 - _e372));
            let _e376 = glow;
            let _e377 = on;
            let _e379 = r;
            let _e382 = r;
            let _e385 = dd;
            let _e390 = j;
            glow = max(_e376, ((_e377 * (1f - smoothstep((_e379 - 0.003f), (_e382 + 0.001f), _e385))) * (1f - (floor((f32(_e390) / 2f)) * 0.22f))));
            let _e400 = col;
            let _e402 = col;
            let _e404 = on;
            let _e407 = dd;
            let _e409 = dd;
            let _e411 = rad;
            let _e412 = rad;
            let _e419 = j;
            let _e425 = (_e402.xyz + vec3((((_e404 * 0.25f) * exp(((-(_e407) * _e409) / ((_e411 * _e412) * 4f)))) * step(f32(_e419), 1.5f))));
            col.x = _e425.x;
            col.y = _e425.y;
            col.z = _e425.z;
        }
        continuing {
            let _e313 = j;
            j = (_e313 + 1i);
        }
    }
    let _e432 = col;
    let _e433 = glow;
    col = mix(_e432, glt_ballColor, vec4(_e433));
    let _e436 = col;
    return _e436;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
