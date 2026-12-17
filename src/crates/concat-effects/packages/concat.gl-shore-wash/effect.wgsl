// SPDX-License-Identifier: MIT
// ShoreWash from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: vec2<f32> = vec2<f32>(0f, 1f);

const glt_foam: f32 = 0.7f;

const glt_refraction: f32 = 0.02f;

const glt_water: vec4<f32> = vec4<f32>(0.1f, 0.6f, 0.62f, 0.4f);

const glt_AA: f32 = 0.002f;

const glt_LOBE: f32 = 0.06f;

const glt_LACE: f32 = 0.3f;

const glt_CELL: f32 = 0.045f;

const glt_RUNUP: f32 = 0.4f;

const glt_FOAMW: f32 = 0.1f;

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

fn glt_hash22_(p_6: vec2<f32>) -> vec2<f32> {
    var p_7: vec2<f32>;
    var p3_1: vec3<f32>;

    p_7 = p_6;
    let _e15 = p_7;
    p3_1 = fract((vec3<f32>(_e15.xyx) * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e25 = p3_1;
    let _e26 = p3_1;
    let _e27 = p3_1;
    p3_1 = (_e25 + vec3(dot(_e26, (_e27.yzx + vec3(33.33f)))));
    let _e35 = p3_1;
    let _e37 = p3_1;
    let _e40 = p3_1;
    return fract(((_e35.xx + _e37.yz) * _e40.zy));
}

fn glt_vnoise(p_8: vec2<f32>) -> f32 {
    var p_9: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_9 = p_8;
    let _e15 = p_9;
    i = floor(_e15);
    let _e18 = p_9;
    f = fract(_e18);
    let _e21 = f;
    let _e22 = f;
    let _e26 = f;
    f = ((_e21 * _e22) * (vec2(3f) - (2f * _e26)));
    let _e31 = i;
    let _e32 = glt_hash12_(_e31);
    let _e33 = i;
    let _e38 = glt_hash12_((_e33 + vec2<f32>(1f, 0f)));
    let _e39 = f;
    let _e42 = i;
    let _e47 = glt_hash12_((_e42 + vec2<f32>(0f, 1f)));
    let _e48 = i;
    let _e53 = glt_hash12_((_e48 + vec2<f32>(1f, 1f)));
    let _e54 = f;
    let _e57 = f;
    return mix(mix(_e32, _e38, _e39.x), mix(_e47, _e53, _e54.x), _e57.y);
}

fn glt_bubbles(p_10: vec2<f32>, density: f32) -> f32 {
    var p_11: vec2<f32>;
    var density_1: f32;
    var i_1: vec2<f32>;
    var f_1: vec2<f32>;
    var d1_: f32 = 8f;
    var d2_: f32 = 8f;
    var y: i32 = -1i;
    var x: i32;
    var o: vec2<f32>;
    var c: vec2<f32>;
    var d: f32;
    var e: f32;
    var w: f32;

    p_11 = p_10;
    density_1 = density;
    let _e17 = p_11;
    i_1 = floor(_e17);
    let _e20 = p_11;
    f_1 = fract(_e20);
    loop {
        let _e30 = y;
        if !((_e30 <= 1i)) {
            break;
        }
        {
            x = -1i;
            loop {
                let _e40 = x;
                if !((_e40 <= 1i)) {
                    break;
                }
                {
                    let _e47 = x;
                    let _e49 = y;
                    o = vec2<f32>(f32(_e47), f32(_e49));
                    let _e53 = o;
                    let _e58 = i_1;
                    let _e59 = o;
                    let _e61 = glt_hash22_((_e58 + _e59));
                    let _e64 = f_1;
                    c = (((_e53 + vec2(0.15f)) + (0.7f * _e61)) - _e64);
                    let _e67 = c;
                    let _e68 = c;
                    d = dot(_e67, _e68);
                    let _e71 = d;
                    let _e72 = d1_;
                    if (_e71 < _e72) {
                        {
                            let _e74 = d1_;
                            d2_ = _e74;
                            let _e75 = d;
                            d1_ = _e75;
                        }
                    } else {
                        let _e76 = d;
                        let _e77 = d2_;
                        if (_e76 < _e77) {
                            {
                                let _e79 = d;
                                d2_ = _e79;
                            }
                        }
                    }
                }
                continuing {
                    let _e44 = x;
                    x = (_e44 + 1i);
                }
            }
        }
        continuing {
            let _e34 = y;
            y = (_e34 + 1i);
        }
    }
    let _e80 = d2_;
    let _e82 = d1_;
    e = (sqrt(_e80) - sqrt(_e82));
    let _e88 = density_1;
    w = (0.12f + (0.6f * _e88));
    let _e93 = w;
    let _e96 = w;
    let _e99 = e;
    let _e104 = density_1;
    return ((1f - smoothstep((_e93 - 0.12f), (_e96 + 0.12f), _e99)) * smoothstep(0f, 0.35f, _e104));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e17 = v_1;
    let _e19 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e17 - (floor((_e17 / _e19)) * _e19)))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var local: vec2<f32>;
    var dir: vec2<f32>;
    var q: vec2<f32>;
    var a: f32;
    var b: f32;
    var extent: f32;
    var start: f32;
    var stop: f32;
    var up: f32;
    var back: f32;
    var front: f32;
    var lobes: f32;
    var behind: f32;
    var sheet: f32;
    var local_1: f32;
    var swapped: f32;
    var rp: vec2<f32>;
    var n0_: f32;
    var g: vec2<f32>;
    var thick: f32;
    var off: vec2<f32>;
    var c_1: vec4<f32>;
    var glint: f32;
    var wet: f32;
    var local_2: f32;
    var lp: vec2<f32>;
    var patches: f32;
    var bandW: f32;
    var density_2: f32;
    var f_2: f32 = 0f;
    var sh: f32;

    uv_1 = uv;
    if true {
        local = vec2<f32>(0f, 1f);
    } else {
        local = vec2<f32>(0f, 1f);
    }
    let _e33 = local;
    dir = _e33;
    let _e35 = uv_1;
    let _e39 = glt_ratio;
    q = ((_e35 - vec2(0.5f)) * vec2<f32>(_e39, 1f));
    let _e44 = q;
    let _e45 = dir;
    a = dot(_e44, _e45);
    let _e48 = q;
    let _e49 = dir;
    let _e52 = dir;
    b = dot(_e48, vec2<f32>(-(_e49.y), _e52.x));
    let _e58 = dir;
    let _e61 = glt_ratio;
    let _e63 = dir;
    extent = (0.5f * ((abs(_e58.x) * _e61) + abs(_e63.y)));
    let _e69 = extent;
    start = ((-(_e69) - glt_LOBE) - 0.1f);
    let _e75 = extent;
    stop = ((_e75 + glt_LOBE) + 0.01f);
    let _e80 = glt_progress;
    up = clamp((_e80 / glt_RUNUP), 0f, 1f);
    let _e86 = glt_progress;
    back = clamp(((_e86 - glt_RUNUP) / 0.6f), 0f, 1f);
    let _e96 = start;
    let _e97 = stop;
    let _e100 = up;
    let _e106 = stop;
    let _e107 = start;
    let _e109 = back;
    front = (mix(_e96, _e97, (1f - pow((1f - _e100), 1.6f))) - ((_e106 - _e107) * pow(_e109, 1.5f)));
    let _e115 = b;
    let _e120 = glt_progress;
    let _e124 = glt_vnoise(vec2<f32>(((_e115 * 7f) + 3.1f), (_e120 * 2f)));
    let _e127 = b;
    let _e131 = glt_progress;
    let _e136 = glt_vnoise(vec2<f32>((_e127 * 17f), (5f + (_e131 * 3f))));
    lobes = ((_e124 * 0.7f) + (_e136 * 0.3f));
    let _e141 = front;
    let _e142 = lobes;
    let _e149 = a;
    behind = ((_e141 + ((glt_LOBE * (_e142 - 0.5f)) * 2f)) - _e149);
    let _e154 = behind;
    sheet = smoothstep(-0.002f, glt_AA, _e154);
    let _e161 = behind;
    let _e163 = glt_progress;
    if (_e163 < glt_RUNUP) {
        let _e165 = sheet;
        local_1 = _e165;
    } else {
        local_1 = 1f;
    }
    let _e168 = local_1;
    let _e172 = glt_progress;
    swapped = max(smoothstep(0.01f, 0.080000006f, _e161), (_e168 * smoothstep(0.32f, glt_RUNUP, _e172)));
    let _e177 = a;
    let _e180 = b;
    let _e184 = q;
    let _e187 = glt_vnoise((_e184 * 4f));
    let _e192 = glt_progress;
    let _e196 = back;
    rp = (vec2<f32>((_e177 * 20f), ((_e180 * 5f) + (3f * _e187))) - vec2<f32>(((7f * min(_e192, glt_RUNUP)) - (5f * _e196)), 0f));
    let _e203 = rp;
    let _e204 = glt_vnoise(_e203);
    n0_ = _e204;
    let _e206 = rp;
    let _e211 = glt_vnoise((_e206 + vec2<f32>(0.15f, 0f)));
    let _e212 = n0_;
    let _e216 = dir;
    let _e218 = rp;
    let _e223 = glt_vnoise((_e218 + vec2<f32>(0f, 0.15f)));
    let _e224 = n0_;
    let _e228 = dir;
    let _e231 = dir;
    g = ((((_e211 - _e212) / 0.15f) * _e216) + (((_e223 - _e224) / 0.15f) * vec2<f32>(-(_e228.y), _e231.x)));
    let _e237 = sheet;
    let _e240 = behind;
    thick = (_e237 * smoothstep(0f, 0.12f, _e240));
    let _e244 = g;
    let _e246 = thick;
    let _e249 = glt_ratio;
    off = (((_e244 * glt_refraction) * _e246) * vec2<f32>((1f / _e249), 1f));
    let _e255 = uv_1;
    let _e256 = off;
    let _e258 = glt_mirror((_e255 + _e256));
    let _e259 = glt_getFromColor(_e258);
    let _e260 = uv_1;
    let _e261 = off;
    let _e263 = glt_mirror((_e260 + _e261));
    let _e264 = glt_getToColor(_e263);
    let _e265 = swapped;
    c_1 = mix(_e259, _e264, vec4(_e265));
    let _e269 = c_1;
    let _e271 = c_1;
    let _e284 = sheet;
    let _e290 = behind;
    let _e296 = mix(_e271.xyz, vec3<f32>(0.1f, 0.6f, 0.62f), vec3(((0.4f * _e284) * (0.3f + (0.7f * smoothstep(0f, 0.35f, _e290))))));
    c_1.x = _e296.x;
    c_1.y = _e296.y;
    c_1.z = _e296.z;
    let _e303 = g;
    let _e304 = -(_e303);
    glint = pow(max(dot(normalize(vec3<f32>(_e304.x, _e304.y, 3f)), vec3<f32>(-0.24913645f, 0.4982729f, 0.83045477f)), 0f), 14f);
    let _e326 = c_1;
    let _e328 = c_1;
    let _e330 = glint;
    let _e333 = thick;
    let _e336 = (_e328.xyz + vec3(((_e330 * 0.4f) * _e333)));
    c_1.x = _e336.x;
    c_1.y = _e336.y;
    c_1.z = _e336.z;
    let _e344 = sheet;
    let _e346 = behind;
    let _e356 = glt_progress;
    let _e362 = glt_progress;
    wet = ((((1f - _e344) * exp((min(_e346, 0f) * 2.5f))) * smoothstep(glt_RUNUP, 0.45000002f, _e356)) * (1f - smoothstep(0.7f, 1f, _e362)));
    let _e367 = c_1;
    let _e369 = c_1;
    let _e373 = c_1;
    let _e376 = wet;
    let _e380 = (_e369.xyz * mix(vec3(1f), _e373.xyz, vec3((0.55f * _e376))));
    c_1.x = _e380.x;
    c_1.y = _e380.y;
    c_1.z = _e380.z;
    let _e387 = c_1;
    let _e389 = c_1;
    let _e392 = wet;
    let _e396 = a;
    let _e399 = b;
    let _e403 = glt_vnoise(vec2<f32>((_e396 * 30f), (_e399 * 6f)));
    let _e407 = (_e389.xyz + vec3(((0.1f * _e392) * smoothstep(0.4f, 0.9f, _e403))));
    c_1.x = _e407.x;
    c_1.y = _e407.y;
    c_1.z = _e407.z;
    let _e414 = a;
    let _e416 = glt_progress;
    if (_e416 < glt_RUNUP) {
        let _e418 = front;
        local_2 = _e418;
    } else {
        let _e419 = stop;
        local_2 = _e419;
    }
    let _e421 = local_2;
    let _e424 = b;
    lp = (vec2<f32>((_e414 - (0.4f * _e421)), _e424) / vec2(0.045f));
    let _e433 = lp;
    let _e441 = glt_vnoise(((_e433 * vec2<f32>(0.4f, 0.1f)) + vec2(4f)));
    let _e444 = lp;
    let _e450 = glt_vnoise(((_e444 * 0.3f) + vec2(9f)));
    patches = smoothstep(0.45f, 0.8f, ((0.6f * _e441) + (0.4f * _e450)));
    let _e456 = b;
    let _e461 = glt_vnoise(vec2<f32>((_e456 * 25f), 2f));
    bandW = (glt_FOAMW * (0.5f + _e461));
    let _e467 = bandW;
    let _e468 = behind;
    let _e478 = glt_progress;
    density_2 = ((1f - smoothstep(0f, _e467, _e468)) * (1f - smoothstep(0.35f, 0.52f, _e478)));
    let _e483 = density_2;
    let _e485 = patches;
    let _e489 = behind;
    let _e495 = back;
    density_2 = max(_e483, (((0.55f * _e485) * (1f - smoothstep(0f, glt_LACE, _e489))) * (1f - (0.5f * _e495))));
    let _e500 = density_2;
    let _e506 = b;
    let _e511 = glt_vnoise(vec2<f32>((_e506 * 40f), 1f));
    let _e514 = behind;
    density_2 = max(_e500, (0.9f * (1f - smoothstep(0f, (0.012f + (0.02f * _e511)), _e514))));
    let _e519 = density_2;
    let _e520 = sheet;
    density_2 = (_e519 * _e520);
    let _e524 = density_2;
    if (_e524 > 0f) {
        {
            let _e527 = lp;
            let _e528 = density_2;
            let _e529 = glt_bubbles(_e527, _e528);
            let _e531 = lp;
            let _e537 = density_2;
            let _e540 = glt_bubbles(((_e531 * 1.7f) + vec2(7f)), (_e537 * 0.9f));
            f_2 = max(_e529, (0.85f * _e540));
            let _e543 = f_2;
            let _e547 = density_2;
            f_2 = (max(_e543, (0.45f * smoothstep(0.15f, 0.7f, _e547))) * glt_foam);
        }
    }
    let _e552 = c_1;
    let _e554 = c_1;
    let _e558 = sheet;
    let _e562 = f_2;
    let _e567 = density_2;
    let _e571 = (_e554.xyz * (1f - ((((0.25f * _e558) * glt_foam) * (1f - _e562)) * smoothstep(0f, 0.6f, _e567))));
    c_1.x = _e571.x;
    c_1.y = _e571.y;
    c_1.z = _e571.z;
    let _e578 = c_1;
    let _e580 = c_1;
    let _e586 = f_2;
    let _e591 = mix(_e580.xyz, vec3<f32>(0.97f, 0.98f, 0.97f), vec3(clamp(_e586, 0f, 1f)));
    c_1.x = _e591.x;
    c_1.y = _e591.y;
    c_1.z = _e591.z;
    let _e601 = behind;
    sh = smoothstep(-0.03f, 0f, _e601);
    let _e604 = c_1;
    let _e606 = c_1;
    let _e611 = sheet;
    let _e614 = sh;
    let _e616 = sh;
    let _e622 = glt_progress;
    let _e627 = (_e606.xyz * (1f - ((((0.35f * (1f - _e611)) * _e614) * _e616) * (1f - smoothstep(0.35f, glt_RUNUP, _e622)))));
    c_1.x = _e627.x;
    c_1.y = _e627.y;
    c_1.z = _e627.z;
    let _e634 = c_1;
    return _e634;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
