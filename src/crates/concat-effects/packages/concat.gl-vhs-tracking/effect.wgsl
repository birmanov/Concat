// SPDX-License-Identifier: MIT
// VhsTracking from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_bands: i32 = 3i;

const glt_noise: f32 = 0.6f;

const glt_bleed: f32 = 0.5f;

const glt_wobble: f32 = 0.5f;

const glt_LINES: f32 = 220f;

const glt_FRAMES: f32 = 40f;

const glt_BAND: f32 = 0.11f;

const glt_STRIP: f32 = 0.06f;

const glt_TAPS: i32 = 6i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash12_(v: vec2<f32>) -> f32 {
    var v_1: vec2<f32>;
    var v3_: vec3<f32>;

    v_1 = v;
    let _e14 = v_1;
    v3_ = fract((vec3<f32>(_e14.xyx) * 0.1031f));
    let _e21 = v3_;
    let _e22 = v3_;
    let _e23 = v3_;
    v3_ = (_e21 + vec3(dot(_e22, (_e23.yzx + vec3(33.33f)))));
    let _e31 = v3_;
    let _e33 = v3_;
    let _e36 = v3_;
    return fract(((_e31.x + _e33.y) * _e36.z));
}

fn glt_mirror(v_2: vec2<f32>) -> vec2<f32> {
    var v_3: vec2<f32>;

    v_3 = v_2;
    let _e16 = v_3;
    let _e18 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e16 - (floor((_e16 / _e18)) * _e18)))));
}

fn glt_tape(p_4: vec2<f32>, fresh: bool) -> vec4<f32> {
    var p_5: vec2<f32>;
    var fresh_1: bool;
    var local: vec4<f32>;
    var c: vec4<f32>;

    p_5 = p_4;
    fresh_1 = fresh;
    let _e16 = p_5;
    let _e17 = glt_mirror(_e16);
    p_5 = _e17;
    let _e18 = fresh_1;
    if _e18 {
        let _e19 = p_5;
        let _e20 = glt_getToColor(_e19);
        local = _e20;
    } else {
        let _e21 = p_5;
        let _e22 = glt_getFromColor(_e21);
        local = _e22;
    }
    let _e24 = local;
    c = _e24;
    let _e26 = c;
    let _e28 = c;
    let _e30 = (_e26.xyz * _e28.w);
    let _e31 = c;
    return vec4<f32>(_e30.x, _e30.y, _e30.z, _e31.w);
}

fn glt_luma(c_1: vec3<f32>) -> f32 {
    var c_2: vec3<f32>;

    c_2 = c_1;
    let _e14 = c_2;
    return dot(_e14, vec3<f32>(0.299f, 0.587f, 0.114f));
}

fn glt_bandDensity(y: f32, c_3: f32, w: f32, jitter: f32) -> f32 {
    var y_1: f32;
    var c_4: f32;
    var w_1: f32;
    var jitter_1: f32;
    var d: f32;

    y_1 = y;
    c_4 = c_3;
    w_1 = w;
    jitter_1 = jitter;
    let _e20 = y_1;
    let _e21 = c_4;
    let _e24 = w_1;
    let _e27 = jitter_1;
    d = ((abs((_e20 - _e21)) / _e24) + (0.35f * _e27));
    let _e34 = d;
    return (1f - smoothstep(0f, 1f, _e34));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var h: f32;
    var env: f32;
    var f: f32;
    var flash: f32;
    var frame: f32;
    var line: f32;
    var jitter_2: f32;
    var c0_: f32;
    var fresh_2: bool;
    var dens: f32;
    var tear: f32;
    var i: i32 = 1i;
    var k: f32;
    var w_2: f32;
    var speed: f32;
    var cy: f32;
    var rowTear: f32;
    var dx: f32;
    var strip: f32;
    var q: vec2<f32>;
    var c_5: vec4<f32>;
    var len: f32;
    var avg: vec4<f32>;
    var i_1: i32 = 0i;
    var u: f32;
    var chroma: vec3<f32>;
    var rgb: vec3<f32>;
    var cell: vec2<f32>;
    var n: f32;
    var amount: f32;
    var local_1: f32;
    var snow: f32;
    var g: f32;
    var local_2: f32;
    var local_3: f32;
    var dark: f32;
    var group: f32;
    var drop: f32;

    uv_1 = uv;
    let _e17 = glt_progress;
    h = clamp((2.5f * (1f - abs(((2f * _e17) - 1f)))), 0f, 1f);
    let _e28 = h;
    let _e29 = h;
    let _e33 = h;
    env = ((_e28 * _e29) * (3f - (2f * _e33)));
    let _e39 = glt_progress;
    f = clamp((1f - (abs((_e39 - 0.5f)) / 0.04f)), 0f, 1f);
    let _e50 = f;
    let _e51 = f;
    let _e55 = f;
    flash = ((_e50 * _e51) * (3f - (2f * _e55)));
    let _e60 = glt_progress;
    frame = floor((_e60 * glt_FRAMES));
    let _e64 = uv_1;
    line = floor((_e64.y * glt_LINES));
    let _e69 = line;
    let _e70 = frame;
    let _e74 = glt_hash12_(vec2<f32>(_e69, (_e70 + 7f)));
    jitter_2 = (_e74 - 0.5f);
    let _e87 = glt_progress;
    c0_ = mix(1.132f, -0.132f, _e87);
    let _e90 = uv_1;
    let _e92 = c0_;
    let _e96 = jitter_2;
    fresh_2 = (_e90.y > (_e92 + (0.088f * _e96)));
    let _e101 = uv_1;
    let _e103 = c0_;
    let _e104 = jitter_2;
    let _e105 = glt_bandDensity(_e101.y, _e103, glt_BAND, _e104);
    dens = _e105;
    let _e110 = uv_1;
    let _e112 = c0_;
    tear = (1f - smoothstep(0f, 1f, (abs((_e110.y - _e112)) / 0.275f)));
    loop {
        let _e124 = i;
        if !((_e124 < 4i)) {
            break;
        }
        {
            let _e131 = i;
            if (_e131 < glt_bands) {
                {
                    let _e133 = i;
                    k = f32(_e133);
                    let _e138 = k;
                    let _e141 = glt_hash12_(vec2<f32>(_e138, 3f));
                    w_2 = (glt_BAND * (0.35f + (0.2f * _e141)));
                    let _e148 = k;
                    speed = (1.3f + (0.9f * _e148));
                    let _e152 = w_2;
                    let _e156 = w_2;
                    let _e159 = k;
                    let _e162 = glt_hash12_(vec2<f32>(_e159, 5f));
                    let _e163 = speed;
                    let _e164 = glt_progress;
                    cy = (-(_e152) + ((1f + (2f * _e156)) * fract((_e162 - (_e163 * _e164)))));
                    let _e171 = dens;
                    let _e173 = uv_1;
                    let _e175 = cy;
                    let _e176 = w_2;
                    let _e177 = jitter_2;
                    let _e178 = glt_bandDensity(_e173.y, _e175, _e176, _e177);
                    dens = max(_e171, (0.6f * _e178));
                    let _e181 = tear;
                    let _e186 = uv_1;
                    let _e188 = cy;
                    let _e192 = w_2;
                    tear = max(_e181, (0.5f * (1f - smoothstep(0f, 1f, (abs((_e186.y - _e188)) / (2.5f * _e192))))));
                }
            }
        }
        continuing {
            let _e128 = i;
            i = (_e128 + 1i);
        }
    }
    let _e199 = dens;
    let _e200 = env;
    dens = (_e199 * _e200);
    let _e202 = tear;
    let _e203 = env;
    tear = (_e202 * _e203);
    let _e205 = uv_1;
    let _e211 = frame;
    let _e215 = glt_hash12_(vec2<f32>(floor(((_e205.y * glt_LINES) * 0.5f)), (_e211 + 31f)));
    rowTear = (_e215 - 0.5f);
    let _e219 = env;
    let _e222 = uv_1;
    let _e226 = glt_progress;
    let _e233 = jitter_2;
    dx = ((glt_wobble * _e219) * ((0.006f * sin(((_e222.y * 7f) + (_e226 * 23f)))) + (0.004f * _e233)));
    let _e238 = dx;
    let _e244 = tear;
    let _e248 = rowTear;
    dx = (_e238 + (((0.72f * _e244) * 0.18f) * _e248));
    let _e251 = env;
    let _e254 = uv_1;
    strip = (_e251 * (1f - smoothstep(0f, glt_STRIP, _e254.y)));
    let _e260 = dx;
    let _e261 = strip;
    let _e265 = uv_1;
    let _e274 = frame;
    let _e277 = glt_hash12_(vec2<f32>(_e274, 41f));
    dx = (_e260 + ((_e261 * (0.03f + (0.06f * (1f - (_e265.y / glt_STRIP))))) * (0.6f + (0.8f * _e277))));
    let _e282 = uv_1;
    let _e284 = dx;
    let _e286 = uv_1;
    q = vec2<f32>((_e282.x + _e284), _e286.y);
    let _e290 = q;
    let _e291 = fresh_2;
    let _e292 = glt_tape(_e290, _e291);
    c_5 = _e292;
    let _e294 = c_5;
    if (_e294.w <= 0f) {
        return vec4(0f);
    }
    let _e302 = dens;
    let _e306 = env;
    len = ((glt_bleed * (0.02f + (0.05f * _e302))) * _e306);
    let _e309 = c_5;
    avg = _e309;
    let _e311 = len;
    if (_e311 > 0f) {
        {
            avg = vec4(0f);
            loop {
                let _e318 = i_1;
                if !((_e318 < glt_TAPS)) {
                    break;
                }
                {
                    let _e324 = i_1;
                    u = ((f32(_e324) + 0.5f) / 6f);
                    let _e332 = avg;
                    let _e333 = q;
                    let _e334 = len;
                    let _e336 = u;
                    let _e342 = fresh_2;
                    let _e343 = glt_tape((_e333 - vec2<f32>((_e334 * (0.4f + _e336)), 0f)), _e342);
                    avg = (_e332 + _e343);
                }
                continuing {
                    let _e321 = i_1;
                    i_1 = (_e321 + 1i);
                }
            }
            let _e345 = avg;
            avg = (_e345 / vec4(6f));
        }
    }
    let _e350 = avg;
    let _e352 = avg;
    let _e354 = glt_luma(_e352.xyz);
    let _e357 = avg;
    chroma = ((_e350.xyz - vec3(_e354)) / vec3(max(_e357.w, 0.00001f)));
    let _e364 = c_5;
    let _e366 = glt_luma(_e364.xyz);
    let _e367 = chroma;
    let _e368 = c_5;
    rgb = (vec3(_e366) + (_e367 * _e368.w));
    let _e374 = rgb;
    let _e375 = rgb;
    let _e376 = glt_luma(_e375);
    let _e379 = dens;
    rgb = mix(_e374, vec3(_e376), vec3((0.6f * _e379)));
    let _e383 = uv_1;
    let _e388 = glt_ratio;
    let _e391 = jitter_2;
    let _e395 = line;
    cell = vec2<f32>(floor(((((_e383.x * glt_LINES) * 0.3f) * _e388) + (40f * _e391))), _e395);
    let _e398 = cell;
    let _e399 = frame;
    let _e405 = glt_hash12_((_e398 + (_e399 * vec2<f32>(37f, 17f))));
    n = _e405;
    let _e408 = dens;
    let _e411 = strip;
    let _e416 = flash;
    amount = clamp(((glt_noise * max((1.3f * _e408), (0.8f * _e411))) + (0.35f * _e416)), 0f, 1f);
    let _e423 = amount;
    if (_e423 > 0f) {
        let _e427 = amount;
        let _e431 = amount;
        let _e434 = n;
        local_1 = smoothstep((1f - _e427), (1f - (0.6f * _e431)), _e434);
    } else {
        local_1 = 0f;
    }
    let _e438 = local_1;
    snow = _e438;
    let _e440 = snow;
    let _e443 = cell;
    let _e445 = frame;
    let _e448 = glt_hash12_((_e443.yx + vec2(_e445)));
    snow = (_e440 * (0.55f + (0.45f * _e448)));
    let _e452 = uv_1;
    let _e455 = glt_ratio;
    let _e458 = line;
    let _e460 = frame;
    let _e466 = glt_hash12_((vec2<f32>(floor(((_e452.x * glt_LINES) * _e455)), _e458) + (_e460 * vec2<f32>(13f, 29f))));
    g = _e466;
    let _e468 = snow;
    let _e469 = amount;
    if (_e469 > 0f) {
        let _e475 = amount;
        let _e479 = g;
        local_2 = (0.7f * smoothstep((1f - (0.4f * _e475)), 1f, _e479));
    } else {
        local_2 = 0f;
    }
    let _e484 = local_2;
    snow = max(_e468, _e484);
    let _e486 = g;
    let _e488 = amount;
    if (_e486 < (0.1f * _e488)) {
        let _e492 = amount;
        local_3 = min((10f * _e492), 1f);
    } else {
        local_3 = 0f;
    }
    let _e498 = local_3;
    dark = _e498;
    let _e500 = uv_1;
    group = floor(((_e500.y * glt_LINES) / 3f));
    let _e509 = flash;
    let _e512 = group;
    let _e513 = uv_1;
    let _e518 = group;
    let _e519 = frame;
    let _e521 = glt_hash12_(vec2<f32>(_e518, _e519));
    let _e525 = frame;
    let _e530 = glt_hash12_(vec2<f32>(_e512, (floor(((_e513.x * 6f) + (5f * _e521))) + (_e525 * 7f))));
    drop = step((1f - (0.15f * _e509)), _e530);
    let _e533 = rgb;
    let _e536 = dark;
    rgb = (_e533 * (1f - (0.5f * _e536)));
    let _e540 = snow;
    let _e542 = amount;
    snow = (_e540 * min((10f * _e542), 1f));
    let _e547 = rgb;
    let _e548 = snow;
    let _e549 = drop;
    let _e552 = flash;
    let _e558 = c_5;
    let _e560 = rgb;
    rgb = (_e547 + (clamp(((_e548 + _e549) + (0.12f * _e552)), 0f, 1f) * (vec3(_e558.w) - _e560)));
    let _e565 = rgb;
    let _e566 = c_5;
    let _e574 = clamp((_e565 / vec3(_e566.w)), vec3(0f), vec3(1f));
    let _e575 = c_5;
    return vec4<f32>(_e574.x, _e574.y, _e574.z, _e575.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
