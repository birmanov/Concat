// SPDX-License-Identifier: MIT
// Pupil from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_size: f32 = 0.6f;

const glt_pinpoint: f32 = 0.1f;

const glt_fibers: f32 = 0.8f;

const glt_sclera: vec4<f32> = vec4<f32>(0.93f, 0.92f, 0.91f, 1f);

const glt_PI: f32 = 3.1415927f;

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

fn glt_noise(p_6: vec2<f32>, n: f32) -> f32 {
    var p_7: vec2<f32>;
    var n_1: f32;
    var i: vec2<f32>;
    var f: vec2<f32>;
    var x0_: f32;
    var x1_: f32;

    p_7 = p_6;
    n_1 = n;
    let _e12 = p_7;
    i = floor(_e12);
    let _e15 = p_7;
    let _e16 = i;
    f = (_e15 - _e16);
    let _e19 = f;
    let _e20 = f;
    let _e24 = f;
    f = ((_e19 * _e20) * (vec2(3f) - (2f * _e24)));
    let _e29 = i;
    let _e31 = n_1;
    let _e32 = n_1;
    let _e33 = i;
    x0_ = (_e29.x - (_e31 * step(_e32, _e33.x)));
    let _e39 = i;
    let _e43 = n_1;
    let _e44 = n_1;
    let _e45 = i;
    x1_ = ((_e39.x + 1f) - (_e43 * step(_e44, (_e45.x + 1f))));
    let _e53 = x0_;
    let _e54 = i;
    let _e57 = glt_hash(vec2<f32>(_e53, _e54.y));
    let _e58 = x1_;
    let _e59 = i;
    let _e62 = glt_hash(vec2<f32>(_e58, _e59.y));
    let _e63 = f;
    let _e66 = x0_;
    let _e67 = i;
    let _e72 = glt_hash(vec2<f32>(_e66, (_e67.y + 1f)));
    let _e73 = x1_;
    let _e74 = i;
    let _e79 = glt_hash(vec2<f32>(_e73, (_e74.y + 1f)));
    let _e80 = f;
    let _e83 = f;
    return mix(mix(_e57, _e62, _e63.x), mix(_e72, _e79, _e80.x), _e83.y);
}

fn glt_turn(v: vec2<f32>) -> f32 {
    var v_1: vec2<f32>;
    var w: vec2<f32>;
    var z: f32;
    var z2_: f32;
    var a: f32;
    var local: f32;
    var local_1: f32;
    var local_2: f32;

    v_1 = v;
    let _e10 = v_1;
    w = abs(_e10);
    let _e13 = w;
    let _e15 = w;
    let _e18 = w;
    let _e20 = w;
    z = (min(_e13.x, _e15.y) / max(max(_e18.x, _e20.y), 0.000001f));
    let _e27 = z;
    let _e28 = z;
    z2_ = (_e27 * _e28);
    let _e31 = z;
    let _e33 = z2_;
    let _e36 = z2_;
    let _e38 = z2_;
    let _e41 = z2_;
    let _e44 = z2_;
    a = (_e31 * (0.99997723f + (_e33 * (-0.33262348f + (_e36 * (0.19354346f + (_e38 * (-0.11643287f + (_e41 * (0.05265332f - (0.0117212f * _e44)))))))))));
    let _e57 = w;
    let _e59 = w;
    if (_e57.y > _e59.x) {
        let _e65 = a;
        local = (1.5707964f - _e65);
    } else {
        let _e67 = a;
        local = _e67;
    }
    let _e69 = local;
    a = _e69;
    let _e70 = v_1;
    if (_e70.x < 0f) {
        let _e74 = a;
        local_1 = (glt_PI - _e74);
    } else {
        let _e76 = a;
        local_1 = _e76;
    }
    let _e78 = local_1;
    a = _e78;
    let _e79 = v_1;
    if (_e79.y < 0f) {
        let _e86 = a;
        local_2 = (6.2831855f - _e86);
    } else {
        let _e88 = a;
        local_2 = _e88;
    }
    let _e90 = local_2;
    a = _e90;
    let _e91 = a;
    return (_e91 / 6.2831855f);
}

fn glt_mirror(v_2: vec2<f32>) -> vec2<f32> {
    var v_3: vec2<f32>;

    v_3 = v_2;
    let _e12 = v_3;
    let _e14 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e12 - (floor((_e12 / _e14)) * _e14)))));
}

fn glt_pictures(uv: vec2<f32>, k: f32) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var k_1: f32;
    var a_1: vec4<f32>;
    var b: vec4<f32>;

    uv_1 = uv;
    k_1 = k;
    let _e12 = uv_1;
    let _e13 = glt_mirror(_e12);
    let _e14 = glt_getFromColor(_e13);
    a_1 = _e14;
    let _e16 = uv_1;
    let _e17 = glt_mirror(_e16);
    let _e18 = glt_getToColor(_e17);
    b = _e18;
    let _e20 = a_1;
    let _e22 = a_1;
    let _e24 = (_e20.xyz * _e22.w);
    let _e25 = a_1;
    let _e31 = b;
    let _e33 = b;
    let _e35 = (_e31.xyz * _e33.w);
    let _e36 = b;
    let _e42 = k_1;
    return mix(vec4<f32>(_e24.x, _e24.y, _e24.z, _e25.w), vec4<f32>(_e35.x, _e35.y, _e35.z, _e36.w), vec4(_e42));
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var p_8: f32;
    var asp: vec2<f32>;
    var q: vec2<f32>;
    var side: f32;
    var Rmax: f32;
    var sz: f32;
    var pin: f32;
    var shut: f32;
    var mid: f32;
    var swap: f32;
    var R: f32;
    var tw: f32;
    var gaze: vec2<f32>;
    var d: vec2<f32>;
    var r: f32;
    var dir: vec2<f32>;
    var th: f32;
    var ruff: f32;
    var Rp: f32;
    var Ri: f32;
    var s: f32;
    var dilated: f32;
    var tone4_: vec4<f32> = vec4(0f);
    var i_1: i32 = 0i;
    var k_2: f32;
    var local_3: vec3<f32>;
    var tone: vec3<f32>;
    var wob: f32;
    var f1_: f32;
    var f2_: f32;
    var f3_: f32;
    var strand: f32;
    var fib: f32;
    var coll: f32;
    var cx: f32;
    var ridge: f32;
    var pit: f32;
    var zone: f32;
    var crypt: f32;
    var brink: f32;
    var wave: f32;
    var furrow: f32;
    var lum: f32;
    var iris: vec3<f32>;
    var deep: f32;
    var toLight: vec2<f32> = vec2<f32>(-0.5547f, 0.8321f);
    var out1_: f32;
    var white: vec3<f32>;
    var eye: vec4<f32>;
    var f_1: f32;
    var scale: f32;
    var rr: f32;
    var bulge: f32;
    var seen: vec4<f32>;
    var soft: f32;
    var c: vec4<f32>;
    var w_1: vec2<f32>;
    var wr: f32;
    var wd: vec2<f32>;
    var across: f32;
    var box: vec2<f32>;
    var ab: vec2<f32>;
    var corner: f32;
    var win: f32;
    var shown: f32;
    var shine: vec4<f32>;
    var low: f32;
    var light: vec3<f32>;
    var lid: vec2<f32>;
    var local_4: vec4<f32>;

    uv_3 = uv_2;
    let _e10 = glt_progress;
    p_8 = _e10;
    let _e12 = glt_ratio;
    asp = vec2<f32>(_e12, 1f);
    let _e16 = uv_3;
    let _e20 = asp;
    q = ((_e16 - vec2(0.5f)) * _e20);
    let _e23 = glt_ratio;
    side = min(_e23, 1f);
    let _e28 = asp;
    Rmax = ((0.5f * length(_e28)) * 1.08f);
    let _e37 = side;
    sz = (0.6f * _e37);
    let _e44 = side;
    pin = (0.1f * _e44);
    let _e49 = p_8;
    let _e54 = p_8;
    shut = (smoothstep(0f, 0.46f, _e49) * (1f - smoothstep(0.5f, 1f, _e54)));
    let _e61 = p_8;
    let _e66 = p_8;
    mid = (smoothstep(0f, 0.3f, _e61) * (1f - smoothstep(0.7f, 1f, _e66)));
    let _e73 = p_8;
    swap = smoothstep(0.4f, 0.56f, _e73);
    let _e76 = Rmax;
    let _e78 = pin;
    let _e80 = shut;
    R = exp(mix(log(_e76), log(_e78), _e80));
    let _e84 = p_8;
    tw = ((_e84 - 0.48f) / 0.12f);
    let _e90 = R;
    let _e93 = mid;
    let _e95 = p_8;
    let _e100 = tw;
    let _e102 = tw;
    R = (_e90 * (1f + (((0.09f * _e93) * sin((_e95 * 40f))) * exp((-(_e100) * _e102)))));
    let _e108 = side;
    let _e113 = p_8;
    let _e121 = mid;
    gaze = (((_e108 * vec2<f32>(0.07f, 0.03f)) * sin(((_e113 * glt_PI) * vec2<f32>(2f, 4f)))) * _e121);
    let _e124 = q;
    let _e125 = gaze;
    let _e129 = R;
    let _e130 = side;
    d = (_e124 - (_e125 * (1f - smoothstep(0.3f, 0.9f, (_e129 / _e130)))));
    let _e137 = d;
    r = length(_e137);
    let _e140 = d;
    let _e141 = r;
    dir = (_e140 / vec2(max(_e141, 0.00001f)));
    let _e147 = d;
    let _e148 = glt_turn(_e147);
    th = _e148;
    let _e150 = th;
    let _e156 = glt_noise(vec2<f32>((_e150 * 54f), 2f), 54f);
    let _e158 = th;
    let _e164 = glt_noise(vec2<f32>((_e158 * 130f), 5f), 130f);
    ruff = ((_e156 + (0.5f * _e164)) - 0.75f);
    let _e170 = R;
    let _e173 = mid;
    let _e175 = ruff;
    Rp = (_e170 * (1f + ((0.07f * _e173) * _e175)));
    let _e180 = sz;
    let _e181 = sz;
    let _e184 = R;
    let _e186 = R;
    Ri = sqrt(((_e180 * _e181) + ((1.9f * _e184) * _e186)));
    let _e191 = r;
    let _e192 = Rp;
    let _e194 = Ri;
    let _e195 = Rp;
    s = clamp(((_e191 - _e192) / (_e194 - _e195)), 0f, 1f);
    let _e204 = R;
    let _e205 = side;
    dilated = smoothstep(0.1f, 0.5f, (_e204 / _e205));
    loop {
        let _e214 = i_1;
        if !((_e214 < 4i)) {
            break;
        }
        {
            let _e221 = i_1;
            k_2 = ((f32(_e221) + 0.5f) / 4f);
            let _e228 = tone4_;
            let _e231 = dir;
            let _e232 = side;
            let _e234 = asp;
            let _e238 = k_2;
            let _e242 = s;
            let _e248 = swap;
            let _e249 = glt_pictures((vec2(0.5f) + (((_e231 * _e232) / _e234) * ((0.12f + (0.34f * _e238)) + (0.1f * _e242)))), _e248);
            tone4_ = (_e228 + (0.25f * _e249));
        }
        continuing {
            let _e218 = i_1;
            i_1 = (_e218 + 1i);
        }
    }
    let _e252 = tone4_;
    if (_e252.w > 0f) {
        let _e256 = tone4_;
        let _e258 = tone4_;
        local_3 = (_e256.xyz / vec3(_e258.w));
    } else {
        local_3 = vec3(0f);
    }
    let _e265 = local_3;
    tone = _e265;
    let _e268 = th;
    let _e271 = s;
    let _e276 = glt_noise(vec2<f32>((_e268 * 20f), (_e271 * 3f)), 20f);
    wob = (1.1f * _e276);
    let _e279 = th;
    let _e282 = wob;
    let _e286 = s;
    let _e291 = glt_noise(vec2<f32>(((_e279 * 120f) + (_e282 * 1.6f)), (_e286 * 2.4f)), 120f);
    f1_ = _e291;
    let _e293 = th;
    let _e296 = wob;
    let _e300 = s;
    let _e307 = glt_noise(vec2<f32>(((_e293 * 300f) + (_e296 * 2.5f)), ((_e300 * 4f) + 9f)), 300f);
    f2_ = _e307;
    let _e309 = th;
    let _e312 = wob;
    let _e314 = s;
    let _e321 = glt_noise(vec2<f32>(((_e309 * 44f) + _e312), ((_e314 * 1.5f) + 4f)), 44f);
    f3_ = _e321;
    let _e324 = f1_;
    let _e327 = r;
    f1_ = mix(0.5f, _e324, smoothstep(0.02f, 0.08f, _e327));
    let _e331 = f2_;
    let _e334 = r;
    f2_ = mix(0.5f, _e331, smoothstep(0.04f, 0.16f, _e334));
    let _e339 = f1_;
    strand = (1f - abs(((2f * _e339) - 1f)));
    let _e347 = strand;
    let _e349 = strand;
    let _e352 = f2_;
    let _e356 = f3_;
    fib = ((((0.45f * _e347) * _e349) + (0.3f * _e352)) + (0.45f * _e356));
    let _e362 = th;
    let _e368 = glt_noise(vec2<f32>((_e362 * 30f), 1f), 30f);
    let _e374 = f3_;
    coll = ((0.28f + (0.11f * (_e368 - 0.5f))) + (0.04f * (_e374 - 0.5f)));
    let _e380 = s;
    let _e381 = coll;
    cx = ((_e380 - _e381) / 0.035f);
    let _e386 = cx;
    let _e388 = cx;
    ridge = exp((-(_e386) * _e388));
    let _e392 = th;
    let _e396 = wob;
    let _e399 = s;
    let _e406 = glt_noise(vec2<f32>(((_e392 * 42f) + (0.5f * _e396)), ((_e399 * 6f) + 17f)), 42f);
    pit = _e406;
    let _e408 = coll;
    let _e409 = coll;
    let _e412 = s;
    let _e417 = s;
    zone = (smoothstep(_e408, (_e409 + 0.08f), _e412) * (1f - smoothstep(0.55f, 0.85f, _e417)));
    let _e424 = pit;
    let _e426 = zone;
    crypt = (smoothstep(0.6f, 0.76f, _e424) * _e426);
    let _e431 = pit;
    let _e436 = pit;
    let _e440 = zone;
    brink = ((smoothstep(0.48f, 0.6f, _e431) * (1f - smoothstep(0.6f, 0.7f, _e436))) * _e440);
    let _e444 = s;
    let _e446 = th;
    let _e452 = glt_noise(vec2<f32>((_e446 * 12f), 8f), 12f);
    wave = (7.3f * (_e444 + (0.03f * _e452)));
    let _e460 = wave;
    let _e465 = s;
    let _e468 = th;
    let _e471 = wave;
    let _e477 = glt_noise(vec2<f32>((_e468 * 9f), (floor(_e471) + 3f)), 9f);
    furrow = ((sin((6.2831855f * _e460)) * smoothstep(0.45f, 0.62f, _e465)) * _e477);
    let _e480 = tone;
    lum = dot(_e480, vec3<f32>(0.299f, 0.587f, 0.114f));
    let _e487 = lum;
    let _e489 = tone;
    let _e498 = lum;
    iris = ((max(mix(vec3(_e487), _e489, vec3(1.6f)), vec3(0f)) / vec3((0.75f + (0.45f * _e498)))) + vec3(0.05f));
    let _e507 = iris;
    iris = (_e507 * 1.3f);
    let _e510 = iris;
    let _e513 = iris;
    let _e515 = iris;
    let _e518 = iris;
    iris = (_e510 / vec3((1f + (0.6f * max(max(_e513.x, _e515.y), _e518.z)))));
    let _e527 = mid;
    deep = (glt_fibers * (0.3f + (0.7f * _e527)));
    let _e532 = iris;
    let _e536 = fib;
    let _e539 = deep;
    iris = (_e532 * mix(1f, (0.3f + (1.25f * _e536)), _e539));
    let _e542 = iris;
    let _e545 = deep;
    let _e547 = crypt;
    iris = (_e542 * (1f - ((0.42f * _e545) * _e547)));
    let _e551 = iris;
    let _e554 = deep;
    let _e556 = brink;
    iris = (_e551 * (1f + ((0.35f * _e554) * _e556)));
    let _e560 = iris;
    let _e563 = deep;
    let _e565 = furrow;
    let _e569 = dilated;
    iris = (_e560 * (1f - (((0.22f * _e563) * _e565) * (0.35f + (0.65f * _e569)))));
    let _e575 = iris;
    let _e576 = iris;
    let _e583 = coll;
    let _e586 = coll;
    let _e589 = s;
    iris = mix(_e575, (_e576 * vec3<f32>(1.3f, 1.05f, 0.75f)), vec3((1f - smoothstep((_e583 - 0.05f), (_e586 + 0.1f), _e589))));
    let _e594 = iris;
    let _e595 = ridge;
    let _e598 = fib;
    let _e600 = tone;
    iris = (_e594 + (((_e595 * 0.22f) * _e598) * (_e600 + vec3(0.2f))));
    let _e606 = iris;
    let _e611 = s;
    let _e613 = f1_;
    iris = (_e606 * mix(0.22f, 1f, smoothstep(0f, 0.13f, (_e611 + (0.04f * (_e613 - 0.5f))))));
    let _e621 = iris;
    let _e626 = s;
    let _e628 = fib;
    iris = (_e621 * (1f - (0.8f * smoothstep(0.76f, 1f, (_e626 + (0.1f * (_e628 - 0.55f)))))));
    let _e642 = iris;
    let _e645 = dir;
    let _e646 = toLight;
    let _e651 = s;
    iris = (_e642 * (1f - ((0.4f * dot(_e645, _e646)) * smoothstep(0.1f, 0.6f, _e651))));
    let _e656 = r;
    let _e657 = Ri;
    let _e659 = side;
    out1_ = ((_e656 - _e657) / _e659);
    let _e670 = tone;
    let _e675 = tone4_;
    let _e688 = out1_;
    white = ((vec3<f32>(0.93f, 0.92f, 0.91f) * mix(vec3(1f), (_e670 + vec3(0.35f)), vec3((0.25f * _e675.w)))) * (vec3(1f) - (vec3<f32>(0f, 0.1f, 0.1f) * smoothstep(0.1f, 0.6f, _e688))));
    let _e695 = white;
    let _e700 = out1_;
    let _e705 = out1_;
    white = (_e695 * ((1f - (0.4f * smoothstep(0.1f, 0.6f, _e700))) - (0.4f * exp((-(max(_e705, 0f)) * 18f)))));
    let _e715 = iris;
    let _e716 = tone4_;
    let _e718 = (_e715 * _e716.w);
    let _e719 = tone4_;
    let _e725 = white;
    let _e731 = (_e725 * 1f);
    let _e744 = out1_;
    eye = mix(vec4<f32>(_e718.x, _e718.y, _e718.z, _e719.w), vec4<f32>(_e731.x, _e731.y, _e731.z, 1f), vec4(smoothstep(-0.02f, 0.05f, _e744)));
    let _e750 = side;
    f_1 = (0.5f * _e750);
    let _e754 = f_1;
    let _e755 = R;
    let _e763 = f_1;
    let _e764 = Rmax;
    scale = (pow((1f + pow((_e754 / _e755), 8f)), 0.125f) / pow((1f + pow((_e763 / _e764), 8f)), 0.125f));
    let _e773 = r;
    let _e774 = R;
    rr = min((_e773 / _e774), 1f);
    let _e782 = rr;
    let _e783 = rr;
    let _e789 = shut;
    bulge = (1f - ((0.3f * (1f - (_e782 * _e783))) * smoothstep(0f, 0.5f, _e789)));
    let _e795 = d;
    let _e796 = asp;
    let _e798 = scale;
    let _e800 = bulge;
    let _e804 = swap;
    let _e805 = glt_pictures((vec2(0.5f) + (((_e795 / _e796) * _e798) * _e800)), _e804);
    seen = _e805;
    let _e807 = seen;
    let _e809 = seen;
    let _e815 = shut;
    let _e820 = rr;
    let _e824 = (_e809.xyz * (1f - ((0.75f * smoothstep(0f, 0.4f, _e815)) * smoothstep(0.45f, 1f, _e820))));
    seen.x = _e824.x;
    seen.y = _e824.y;
    seen.z = _e824.z;
    let _e833 = R;
    soft = min(0.006f, (0.1f * _e833));
    let _e837 = seen;
    let _e838 = eye;
    let _e839 = soft;
    let _e841 = soft;
    let _e842 = r;
    let _e843 = Rp;
    c = mix(_e837, _e838, vec4(smoothstep(-(_e839), _e841, (_e842 - _e843))));
    let _e849 = d;
    let _e851 = gaze;
    w_1 = (_e849 + (0.6f * _e851));
    let _e855 = w_1;
    wr = length(_e855);
    let _e858 = w_1;
    let _e859 = wr;
    wd = (_e858 / vec2(max(_e859, 0.00001f)));
    let _e865 = wd;
    let _e867 = toLight;
    let _e870 = wd;
    let _e872 = toLight;
    across = ((_e865.x * _e867.y) - (_e870.y * _e872.x));
    let _e877 = across;
    let _e880 = wr;
    let _e881 = sz;
    box = vec2<f32>((_e877 / 0.36f), (((_e880 / _e881) - 0.56f) / 0.16f));
    let _e889 = box;
    ab = abs(_e889);
    let _e892 = ab;
    let _e894 = ab;
    let _e897 = ab;
    let _e900 = ab;
    let _e903 = ab;
    let _e905 = ab;
    let _e908 = ab;
    let _e911 = ab;
    corner = pow(((((_e892.x * _e894.x) * _e897.x) * _e900.x) + (((_e903.y * _e905.y) * _e908.y) * _e911.y)), 0.25f);
    let _e921 = corner;
    let _e925 = wd;
    let _e926 = toLight;
    win = ((1f - smoothstep(0.55f, 1f, _e921)) * step(0f, dot(_e925, _e926)));
    let _e931 = mid;
    let _e935 = R;
    let _e936 = sz;
    shown = (_e931 * (1f - smoothstep(0.35f, 0.9f, (_e935 / _e936))));
    let _e946 = box;
    let _e951 = swap;
    let _e953 = glt_pictures((vec2(0.5f) + (vec2<f32>(0.06f, 0.42f) * _e946)), (1f - _e951));
    shine = _e953;
    let _e955 = w_1;
    let _e956 = toLight;
    let _e959 = sz;
    let _e962 = sz;
    low = length(((_e955 + ((_e956 * 0.68f) * _e959)) / vec2(_e962)));
    let _e967 = win;
    let _e969 = shine;
    let _e973 = shine;
    let _e981 = box;
    light = ((_e967 * (vec3((0.3f * _e969.w)) + (0.55f * _e973.xyz))) * (0.75f + (0.25f * _e981.y)));
    let _e987 = light;
    let _e989 = low;
    let _e991 = low;
    let _e997 = tone4_;
    let _e1000 = tone4_;
    light = (_e987 + ((0.14f * exp(((-(_e989) * _e991) * 26f))) * (_e997.xyz + vec3((0.3f * _e1000.w)))));
    let _e1007 = c;
    let _e1009 = c;
    let _e1011 = shown;
    let _e1012 = light;
    let _e1014 = c;
    let _e1017 = c;
    let _e1023 = (_e1009.xyz + ((_e1011 * _e1012) * (vec3(_e1014.w) - (0.6f * _e1017.xyz))));
    c.x = _e1023.x;
    c.y = _e1023.y;
    c.z = _e1023.z;
    let _e1030 = q;
    let _e1031 = side;
    lid = (_e1030 / vec2(_e1031));
    let _e1035 = c;
    let _e1037 = c;
    let _e1041 = mid;
    let _e1046 = R;
    let _e1047 = side;
    let _e1054 = lid;
    let _e1057 = lid;
    let _e1060 = lid;
    let _e1067 = (_e1037.xyz * (1f - (((0.45f * _e1041) * (1f - smoothstep(0.2f, 0.6f, (_e1046 / _e1047)))) * smoothstep(0.12f, 0.62f, (_e1054.y - ((0.25f * _e1057.x) * _e1060.x))))));
    c.x = _e1067.x;
    c.y = _e1067.y;
    c.z = _e1067.z;
    let _e1074 = c;
    if (_e1074.w > 0f) {
        let _e1078 = c;
        let _e1080 = c;
        let _e1083 = (_e1078.xyz / vec3(_e1080.w));
        let _e1084 = c;
        local_4 = vec4<f32>(_e1083.x, _e1083.y, _e1083.z, _e1084.w);
    } else {
        local_4 = vec4(0f);
    }
    let _e1093 = local_4;
    return _e1093;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
