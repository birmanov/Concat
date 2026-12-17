// SPDX-License-Identifier: MIT
// FlameWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: vec2<f32> = vec2<f32>(0f, 1f);

const glt_height: f32 = 0.4f;

const glt_scorch: f32 = 0.7f;

const glt_glow: f32 = 0.6f;

const glt_color: vec3<f32> = vec3<f32>(1f, 0.4f, 0.08f);

const glt_BAND: f32 = 0.45f;

const glt_PAD: f32 = 0.3f;

const glt_RAGGED: f32 = 0.05f;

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
    let _e13 = v_1;
    v3_ = fract((vec3<f32>(_e13.xyx) * 0.1031f));
    let _e20 = v3_;
    let _e21 = v3_;
    let _e22 = v3_;
    v3_ = (_e20 + vec3(dot(_e21, (_e22.yzx + vec3(33.33f)))));
    let _e30 = v3_;
    let _e32 = v3_;
    let _e35 = v3_;
    return fract(((_e30.x + _e32.y) * _e35.z));
}

fn glt_noise(v_2: vec2<f32>) -> f32 {
    var v_3: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    v_3 = v_2;
    let _e13 = v_3;
    i = floor(_e13);
    let _e16 = v_3;
    let _e17 = i;
    f = (_e16 - _e17);
    let _e20 = f;
    let _e21 = f;
    let _e25 = f;
    f = ((_e20 * _e21) * (vec2(3f) - (2f * _e25)));
    let _e30 = i;
    let _e31 = glt_hash12_(_e30);
    let _e32 = i;
    let _e37 = glt_hash12_((_e32 + vec2<f32>(1f, 0f)));
    let _e38 = f;
    let _e41 = i;
    let _e46 = glt_hash12_((_e41 + vec2<f32>(0f, 1f)));
    let _e47 = i;
    let _e52 = glt_hash12_((_e47 + vec2<f32>(1f, 1f)));
    let _e53 = f;
    let _e56 = f;
    return mix(mix(_e31, _e37, _e38.x), mix(_e46, _e52, _e53.x), _e56.y);
}

fn glt_fbm(v_4: vec2<f32>) -> f32 {
    var v_5: vec2<f32>;
    var sum: f32 = 0f;
    var amp: f32 = 0.5f;
    var i_1: i32 = 0i;

    v_5 = v_4;
    loop {
        let _e19 = i_1;
        if !((_e19 < 4i)) {
            break;
        }
        {
            let _e26 = sum;
            let _e27 = amp;
            let _e28 = v_5;
            let _e29 = glt_noise(_e28);
            sum = (_e26 + (_e27 * _e29));
            let _e32 = v_5;
            v_5 = ((_e32 * 2.03f) + vec2<f32>(17.3f, 9.1f));
            let _e39 = amp;
            amp = (_e39 * 0.5f);
        }
        continuing {
            let _e23 = i_1;
            i_1 = (_e23 + 1i);
        }
    }
    let _e42 = sum;
    return (_e42 / 0.9375f);
}

fn glt_mirror(v_6: vec2<f32>) -> vec2<f32> {
    var v_7: vec2<f32>;

    v_7 = v_6;
    let _e15 = v_7;
    let _e17 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e15 - (floor((_e15 / _e17)) * _e17)))));
}

fn glt_fire(h: f32) -> vec3<f32> {
    var h_1: f32;
    var c: vec3<f32>;

    h_1 = h;
    let _e43 = h_1;
    c = mix(vec3<f32>(0.22f, 0.01f, 0f), vec3<f32>(1f, 0.09600001f, 0.00256f), vec3(smoothstep(0f, 0.3f, _e43)));
    let _e48 = c;
    let _e51 = h_1;
    c = mix(_e48, glt_color, vec3(smoothstep(0.25f, 0.55f, _e51)));
    let _e55 = c;
    let _e62 = h_1;
    c = mix(_e55, vec3<f32>(1f, 0.8f, 0.35f), vec3(smoothstep(0.55f, 0.8f, _e62)));
    let _e66 = c;
    let _e73 = h_1;
    return mix(_e66, vec3<f32>(1f, 0.96f, 0.82f), vec3(smoothstep(0.8f, 1f, _e73)));
}

fn glt_climbing(s: f32, size: f32) -> f32 {
    var s_1: f32;
    var size_1: f32;

    s_1 = s;
    size_1 = size;
    let _e17 = size_1;
    let _e22 = s_1;
    let _e25 = s_1;
    let _e29 = s_1;
    return (((((0.42f + (0.56f * _e17)) * 6.75f) * _e22) * (1f - _e25)) * (1f - _e29));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var local: vec2<f32>;
    var dir: vec2<f32>;
    var q: vec2<f32>;
    var rise: f32;
    var w: f32 = 0.19f;
    var reach: f32;
    var extent: f32;
    var e: f32;
    var burn: f32;
    var scorchAmount: f32;
    var glowAmount: f32;
    var t: f32;
    var side: f32;
    var front: f32;
    var k: f32;
    var billow: f32;
    var y: f32;
    var y2_: f32;
    var climb: f32;
    var lineWidth: f32;
    var line: f32;
    var tongue: f32 = 0f;
    var s_2: f32;
    var heat: f32;
    var near: f32;
    var h_2: vec2<f32>;
    var shimmer: vec2<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var local_1: f32;
    var brown: f32;
    var lum: f32;
    var local_2: f32;
    var g: f32;
    var local_3: vec4<f32>;
    var local_4: vec4<f32>;
    var m: f32;
    var c_1: vec4<f32>;
    var col: vec3<f32>;
    var f_1: vec2<f32>;
    var sway: f32;
    var n: f32;
    var core: f32;
    var local_5: f32;
    var local_6: f32;
    var root: f32;
    var flame: f32;
    var body: f32;

    uv_1 = uv;
    if true {
        local = vec2<f32>(0f, 1f);
    } else {
        local = vec2<f32>(1f, 0f);
    }
    let _e31 = local;
    dir = _e31;
    let _e33 = uv_1;
    let _e37 = glt_ratio;
    q = ((_e33 - vec2(0.5f)) * vec2<f32>(_e37, 1f));
    let _e42 = dir;
    rise = (glt_height * _e42.y);
    let _e52 = w;
    let _e55 = dir;
    reach = (_e52 * (1.75f + (0.6f * abs(_e55.x))));
    let _e63 = dir;
    let _e66 = glt_ratio;
    let _e68 = dir;
    extent = ((0.5f * ((abs(_e63.x) * _e66) + abs(_e68.y))) + glt_PAD);
    let _e75 = glt_progress;
    let _e76 = glt_progress;
    let _e77 = glt_progress;
    let _e81 = glt_progress;
    e = mix(_e75, ((_e76 * _e77) * (3f - (2f * _e81))), 0.3f);
    let _e90 = glt_progress;
    let _e95 = glt_progress;
    burn = (smoothstep(0f, 0.12f, _e90) * (1f - smoothstep(0.88f, 1f, _e95)));
    let _e102 = glt_progress;
    scorchAmount = (glt_scorch * smoothstep(0f, 0.2f, _e102));
    let _e109 = glt_progress;
    glowAmount = (glt_glow * (1f - smoothstep(0.75f, 1f, _e109)));
    let _e114 = glt_progress;
    t = (_e114 * 5f);
    let _e118 = q;
    let _e119 = dir;
    let _e122 = dir;
    side = dot(_e118, vec2<f32>(-(_e119.y), _e122.x));
    let _e127 = extent;
    let _e129 = extent;
    let _e130 = e;
    let _e133 = side;
    let _e136 = t;
    let _e140 = glt_noise(vec2<f32>((_e133 * 4f), (_e136 * 0.4f)));
    front = (mix(-(_e127), _e129, _e130) + (glt_RAGGED * ((2f * _e140) - 1f)));
    let _e147 = q;
    let _e148 = dir;
    let _e150 = front;
    k = (dot(_e147, _e148) - _e150);
    let _e153 = q;
    let _e159 = q;
    let _e163 = t;
    let _e168 = glt_noise(vec2<f32>(((_e153.x * 3f) + 5f), ((_e159.y * 2.5f) - (_e163 * 1.6f))));
    billow = _e168;
    let _e170 = q;
    let _e174 = t;
    y = ((_e170.y * 3f) - (_e174 * 1.4f));
    let _e179 = y;
    y2_ = (_e179 + 0.5f);
    let _e183 = y;
    let _e185 = y;
    let _e189 = glt_hash12_(vec2<f32>(floor(_e185), 3f));
    let _e190 = glt_climbing(fract(_e183), _e189);
    let _e191 = y2_;
    let _e193 = y2_;
    let _e197 = glt_hash12_(vec2<f32>(floor(_e193), 7f));
    let _e198 = glt_climbing(fract(_e191), _e197);
    climb = max(_e190, _e198);
    let _e201 = billow;
    let _e203 = billow;
    let _e205 = climb;
    let _e207 = dir;
    billow = mix(_e201, ((0.4f * _e203) + _e205), abs(_e207.x));
    let _e211 = w;
    let _e214 = billow;
    lineWidth = (_e211 * (0.25f + (1.5f * _e214)));
    let _e221 = lineWidth;
    let _e222 = k;
    line = (1f - smoothstep(0f, _e221, abs(_e222)));
    let _e229 = rise;
    if (abs(_e229) > 0.0001f) {
        {
            let _e233 = k;
            let _e234 = rise;
            s_2 = (_e233 / _e234);
            let _e237 = s_2;
            if (_e237 >= 0f) {
                let _e241 = s_2;
                tongue = clamp((1f - _e241), 0f, 1f);
            }
        }
    }
    let _e246 = line;
    let _e247 = tongue;
    let _e249 = burn;
    heat = (max(_e246, _e247) * _e249);
    let _e254 = k;
    near = (1f - smoothstep(0f, glt_BAND, abs(_e254)));
    let _e259 = q;
    let _e265 = t;
    h_2 = ((_e259 * vec2<f32>(9f, 5f)) + vec2<f32>(0f, (-(_e265) * 3f)));
    let _e272 = h_2;
    let _e273 = glt_noise(_e272);
    let _e274 = h_2;
    let _e278 = glt_noise((_e274 + vec2(31.7f)));
    let _e285 = near;
    let _e286 = heat;
    let _e291 = burn;
    shimmer = ((((vec2<f32>(_e273, _e278) - vec2(0.5f)) * 0.012f) * min((_e285 + _e286), 1f)) * _e291);
    let _e294 = uv_1;
    let _e295 = shimmer;
    let _e297 = glt_mirror((_e294 + _e295));
    let _e298 = glt_getFromColor(_e297);
    a = _e298;
    let _e300 = uv_1;
    let _e301 = glt_getToColor(_e300);
    b = _e301;
    let _e303 = k;
    if (_e303 > 0f) {
        let _e306 = scorchAmount;
        let _e307 = near;
        local_1 = (_e306 * _e307);
    } else {
        local_1 = 0f;
    }
    let _e311 = local_1;
    brown = _e311;
    let _e313 = a;
    lum = dot(_e313.xyz, vec3<f32>(0.299f, 0.587f, 0.114f));
    let _e321 = a;
    let _e323 = a;
    let _e325 = lum;
    let _e331 = brown;
    let _e336 = brown;
    let _e342 = brown;
    let _e344 = near;
    let _e346 = near;
    let _e349 = ((mix(_e323.xyz, (_e325 * vec3<f32>(0.9f, 0.55f, 0.28f)), vec3(_e331)) * (1f - (0.35f * _e336))) * (1f - (((0.9f * _e342) * _e344) * _e346)));
    a.x = _e349.x;
    a.y = _e349.y;
    a.z = _e349.z;
    let _e356 = k;
    if (_e356 < 0f) {
        let _e359 = glowAmount;
        let _e360 = near;
        local_2 = (_e359 * _e360);
    } else {
        local_2 = 0f;
    }
    let _e364 = local_2;
    g = _e364;
    let _e366 = b;
    let _e368 = b;
    let _e377 = g;
    let _e392 = g;
    let _e394 = g;
    let _e396 = ((_e368.xyz * mix(vec3(1f), vec3<f32>(1f, 0.6f, 0.35f), vec3((0.7f * _e377)))) + ((vec3<f32>(0.4f, 0.16000001f, 0.032f) * _e392) * _e394));
    b.x = _e396.x;
    b.y = _e396.y;
    b.z = _e396.z;
    let _e403 = k;
    let _e404 = rise;
    let _e405 = reach;
    if (_e403 >= max(glt_BAND, max(_e404, _e405))) {
        let _e409 = a;
        if (_e409.w > 0f) {
            let _e413 = a;
            local_3 = _e413;
        } else {
            local_3 = vec4(0f);
        }
        let _e417 = local_3;
        return _e417;
    }
    let _e418 = k;
    let _e420 = rise;
    let _e422 = reach;
    if (-(_e418) >= max(glt_BAND, max(-(_e420), _e422))) {
        let _e426 = b;
        if (_e426.w > 0f) {
            let _e430 = b;
            local_4 = _e430;
        } else {
            local_4 = vec4(0f);
        }
        let _e434 = local_4;
        return _e434;
    }
    let _e437 = w;
    let _e440 = w;
    let _e442 = k;
    m = smoothstep((-0.5f * _e437), (0.5f * _e440), _e442);
    let _e445 = b;
    let _e447 = b;
    let _e449 = (_e445.xyz * _e447.w);
    let _e450 = b;
    let _e456 = a;
    let _e458 = a;
    let _e460 = (_e456.xyz * _e458.w);
    let _e461 = a;
    let _e467 = m;
    c_1 = mix(vec4<f32>(_e449.x, _e449.y, _e449.z, _e450.w), vec4<f32>(_e460.x, _e460.y, _e460.z, _e461.w), vec4(_e467));
    let _e471 = c_1;
    if (_e471.w <= 0f) {
        return vec4(0f);
    }
    let _e477 = c_1;
    let _e479 = c_1;
    col = (_e477.xyz / vec3(_e479.w));
    let _e484 = q;
    let _e488 = dir;
    let _e493 = q;
    let _e497 = dir;
    let _e502 = t;
    f_1 = vec2<f32>((_e484.x * mix(10f, 6f, abs(_e488.x))), ((_e493.y * mix(1.8f, 3.2f, abs(_e497.x))) - (_e502 * 2.4f)));
    let _e508 = q;
    let _e512 = q;
    let _e516 = t;
    let _e521 = glt_fbm(vec2<f32>((_e508.x * 2.5f), ((_e512.y * 1.5f) - (_e516 * 1.2f))));
    sway = _e521;
    let _e523 = f_1;
    let _e525 = sway;
    let _e532 = glt_fbm((_e523 + vec2<f32>(((1.5f * _e525) - 0.75f), 0f)));
    n = _e532;
    let _e535 = n;
    n = clamp(((1.7f * _e535) - 0.35f), 0f, 1f);
    let _e545 = lineWidth;
    let _e547 = k;
    let _e549 = w;
    let _e551 = sway;
    let _e559 = burn;
    let _e563 = dir;
    core = (((1f - smoothstep(0f, (0.35f * _e545), abs((_e547 + ((0.4f * _e549) * (_e551 - 0.5f)))))) * _e559) * (1f - (0.5f * abs(_e563.x))));
    let _e570 = rise;
    if (_e570 > 0f) {
        let _e573 = k;
        let _e575 = w;
        local_6 = clamp((-(_e573) / _e575), 0f, 1f);
    } else {
        let _e580 = rise;
        if (_e580 < 0f) {
            let _e583 = k;
            let _e584 = w;
            local_5 = clamp((_e583 / _e584), 0f, 1f);
        } else {
            local_5 = 0f;
        }
        let _e591 = local_5;
        local_6 = _e591;
    }
    let _e593 = local_6;
    root = _e593;
    let _e595 = root;
    let _e596 = dir;
    root = (_e595 * abs(_e596.y));
    let _e600 = heat;
    let _e604 = core;
    let _e608 = n;
    let _e614 = n;
    let _e620 = root;
    flame = clamp((((_e600 * 0.95f) + ((0.45f * _e604) * (0.75f + (0.25f * _e608)))) - (((1f - _e614) * 1.1f) * (1f - (0.8f * _e620)))), 0f, 1f);
    let _e632 = root;
    let _e635 = flame;
    body = smoothstep(0f, (0.08f + (0.5f * _e632)), _e635);
    let _e638 = col;
    let _e641 = body;
    let _e645 = flame;
    let _e646 = glt_fire(_e645);
    let _e649 = flame;
    let _e653 = body;
    col = ((_e638 * (1f - (0.7f * _e641))) + ((_e646 * (0.45f + (0.65f * _e649))) * _e653));
    let _e656 = col;
    let _e667 = heat;
    let _e669 = heat;
    let _e672 = body;
    col = (_e656 + (((vec3<f32>(0.25f, 0.1f, 0.02f) * _e667) * _e669) * (1f - _e672)));
    let _e676 = col;
    let _e681 = clamp(_e676, vec3(0f), vec3(1f));
    let _e682 = c_1;
    return vec4<f32>(_e681.x, _e681.y, _e681.z, _e682.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
