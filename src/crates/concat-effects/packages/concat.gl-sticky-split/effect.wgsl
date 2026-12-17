// SPDX-License-Identifier: MIT
// StickySplit from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_strings: f32 = 20f;

const glt_sag: f32 = 0.7f;

const glt_gloss: f32 = 0.7f;

const glt_seed: f32 = 0f;

const glt_AA: f32 = 0.002f;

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

fn glt_mirror(v: f32) -> f32 {
    var v_1: f32;

    v_1 = v;
    let _e12 = v_1;
    return (1f - abs((1f - abs(_e12))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var q: vec2<f32>;
    var x0_: f32;
    var D: f32;
    var p_6: f32;
    var d: f32;
    var G: f32;
    var H: f32;
    var on: f32;
    var local: vec2<f32>;
    var h: vec2<f32>;
    var c: vec4<f32>;
    var s: f32;
    var n: f32 = 20f;
    var fade: f32;
    var best: f32 = -1f;
    var bestN: f32 = 0f;
    var bestW: f32 = 1f;
    var bestOff: f32 = 0f;
    var cov: f32 = 0f;
    var shade: f32 = 0f;
    var i: i32 = 0i;
    var fi: f32;
    var o: vec2<f32>;
    var h1_: f32;
    var h2_: f32;
    var h3_: f32;
    var h4_: f32;
    var h5_: f32;
    var h6_: f32;
    var yL: f32;
    var st: f32;
    var yR: f32;
    var hang: f32;
    var ts: f32;
    var k: f32;
    var sb: f32;
    var local_1: f32;
    var side: f32;
    var a: f32;
    var aTip: f32;
    var lineY: f32;
    var yc: f32;
    var slope: f32;
    var dist: f32;
    var hw: f32;
    var m: f32;
    var fat: f32;
    var c_1: vec4<f32>;
    var body: f32;
    var nn: f32;
    var g: f32;
    var inc: vec4<f32>;
    var w: f32;

    uv_1 = uv;
    let _e10 = uv_1;
    let _e12 = glt_ratio;
    let _e14 = uv_1;
    q = vec2<f32>((_e10.x * _e12), _e14.y);
    let _e19 = glt_ratio;
    let _e22 = q;
    let _e32 = q;
    x0_ = (((0.5f * _e19) + (0.012f * sin(((_e22.y * 7f) + 1f)))) + (0.006f * sin(((_e32.y * 19f) + 2f))));
    let _e43 = glt_ratio;
    D = ((0.5f * _e43) + 0.06f);
    let _e48 = glt_progress;
    p_6 = _e48;
    let _e50 = D;
    let _e51 = p_6;
    let _e55 = p_6;
    let _e57 = p_6;
    d = ((_e50 * _e51) * (0.45f + ((0.55f * _e55) * _e57)));
    let _e62 = d;
    let _e63 = D;
    G = (_e62 / _e63);
    let _e66 = q;
    let _e68 = x0_;
    let _e70 = d;
    let _e72 = x0_;
    let _e73 = d;
    let _e75 = q;
    H = min(((_e66.x - _e68) + _e70), ((_e72 + _e73) - _e75.x));
    let _e82 = G;
    on = smoothstep(0f, 0.03f, _e82);
    let _e85 = H;
    if (_e85 < 0f) {
        {
            let _e88 = q;
            let _e90 = x0_;
            if (_e88.x < _e90) {
                let _e92 = q;
                let _e93 = d;
                local = (_e92 + vec2<f32>(_e93, 0f));
            } else {
                let _e97 = q;
                let _e98 = d;
                local = (_e97 - vec2<f32>(_e98, 0f));
            }
            let _e103 = local;
            h = _e103;
            let _e105 = h;
            let _e107 = glt_ratio;
            let _e109 = h;
            let _e112 = glt_getFromColor(vec2<f32>((_e105.x / _e107), _e109.y));
            c = _e112;
            let _e114 = c;
            let _e116 = c;
            let _e122 = on;
            let _e127 = H;
            let _e133 = (_e116.xyz * (1f - ((0.14f * _e122) * (1f - smoothstep(0f, 0.015f, -(_e127))))));
            c.x = _e133.x;
            c.y = _e133.y;
            c.z = _e133.z;
            let _e140 = c;
            return _e140;
        }
    }
    let _e141 = q;
    let _e143 = x0_;
    let _e145 = d;
    s = clamp(((_e141.x - _e143) / max(_e145, 0.00001f)), -1f, 1f);
    let _e161 = p_6;
    fade = (1f - smoothstep(0.85f, 0.98f, _e161));
    loop {
        let _e180 = i;
        if !((_e180 < 32i)) {
            break;
        }
        {
            let _e187 = i;
            fi = f32(_e187);
            let _e190 = fi;
            let _e191 = n;
            if (_e190 >= _e191) {
                break;
            }
            let _e193 = fi;
            o = vec2<f32>(_e193, 0f);
            let _e199 = o;
            let _e203 = glt_hash((_e199 + vec2(1.7f)));
            h1_ = _e203;
            let _e205 = o;
            let _e209 = glt_hash((_e205 + vec2(2.9f)));
            h2_ = _e209;
            let _e211 = o;
            let _e215 = glt_hash((_e211 + vec2(4.1f)));
            h3_ = _e215;
            let _e217 = o;
            let _e221 = glt_hash((_e217 + vec2(5.3f)));
            h4_ = _e221;
            let _e223 = o;
            let _e227 = glt_hash((_e223 + vec2(6.7f)));
            h5_ = _e227;
            let _e229 = o;
            let _e233 = glt_hash((_e229 + vec2(8.3f)));
            h6_ = _e233;
            let _e235 = fi;
            let _e239 = h1_;
            let _e244 = n;
            yL = (((_e235 + 0.5f) + (0.9f * (_e239 - 0.5f))) / _e244);
            let _e249 = h3_;
            let _e254 = h5_;
            let _e257 = p_6;
            st = smoothstep((0.12f + (0.1f * _e249)), (0.4f + (0.12f * _e254)), _e257);
            let _e260 = yL;
            let _e261 = h2_;
            let _e266 = n;
            let _e268 = st;
            yR = (_e260 + ((((_e261 - 0.5f) * 3.5f) / _e266) * _e268));
            let _e274 = h3_;
            let _e276 = h3_;
            let _e282 = G;
            hang = (((glt_sag * (0.1f + ((0.9f * _e274) * _e276))) * 0.45f) * _e282);
            let _e287 = h4_;
            let _e291 = h6_;
            ts = ((0.45f + (0.2f * _e287)) + (0.2f * _e291));
            let _e295 = ts;
            let _e296 = ts;
            let _e299 = p_6;
            k = smoothstep(_e295, (_e296 + 0.05f), _e299);
            let _e303 = h5_;
            sb = (0.7f * (_e303 - 0.5f));
            let _e308 = s;
            let _e309 = sb;
            if (_e308 < _e309) {
                local_1 = -1f;
            } else {
                local_1 = 1f;
            }
            let _e315 = local_1;
            side = _e315;
            let _e318 = side;
            let _e319 = s;
            let _e322 = d;
            a = ((1f - (_e318 * _e319)) * _e322);
            let _e326 = side;
            let _e327 = sb;
            let _e330 = d;
            let _e334 = h1_;
            let _e337 = k;
            aTip = mix(((1f - (_e326 * _e327)) * _e330), (0.035f + (0.03f * _e334)), _e337);
            let _e340 = yL;
            let _e341 = yR;
            let _e343 = s;
            lineY = mix(_e340, _e341, ((0.5f * _e343) + 0.5f));
            let _e349 = lineY;
            let _e350 = hang;
            let _e352 = s;
            let _e353 = s;
            let _e358 = k;
            let _e362 = k;
            let _e366 = a;
            let _e368 = a;
            yc = ((_e349 - ((_e350 * (1f - (_e352 * _e353))) * (1f - _e358))) - ((((_e362 * glt_sag) * 1.5f) * _e366) * _e368));
            let _e373 = yR;
            let _e374 = yL;
            let _e378 = hang;
            let _e380 = s;
            let _e383 = k;
            let _e387 = d;
            let _e392 = k;
            let _e395 = a;
            let _e397 = side;
            slope = ((((0.5f * (_e373 - _e374)) + (((2f * _e378) * _e380) * (1f - _e383))) / max(_e387, 0.0001f)) + ((((3f * _e392) * glt_sag) * _e395) * _e397));
            let _e401 = q;
            let _e403 = yc;
            let _e407 = slope;
            let _e408 = slope;
            dist = (abs((_e401.y - _e403)) / sqrt((1f + (_e407 * _e408))));
            let _e415 = n;
            let _e419 = h6_;
            let _e420 = h6_;
            let _e426 = d;
            let _e429 = st;
            hw = mix((0.9f / _e415), ((mix(0.008f, 0.03f, (_e419 * _e420)) * 0.35f) / (0.35f + _e426)), _e429);
            let _e432 = hw;
            let _e436 = s;
            let _e438 = s;
            let _e441 = st;
            let _e445 = s;
            let _e448 = h2_;
            let _e453 = h4_;
            hw = (_e432 * (mix(1f, (0.6f + ((0.4f * _e436) * _e438)), _e441) * (0.8f + (0.4f * sin(((_e445 * (4f + (5f * _e448))) + (6.28f * _e453)))))));
            let _e461 = hw;
            let _e464 = ts;
            let _e467 = ts;
            let _e468 = p_6;
            let _e471 = s;
            let _e472 = sb;
            let _e475 = s;
            let _e476 = sb;
            hw = (_e461 * (1f - ((0.7f * smoothstep((_e464 - 0.08f), _e467, _e468)) * exp(((-((_e471 - _e472)) * (_e475 - _e476)) * 30f)))));
            let _e485 = hw;
            let _e487 = n;
            let _e490 = s;
            let _e494 = d;
            hw = (_e485 + ((0.6f / _e487) * exp(((-((1f - abs(_e490))) * _e494) / 0.025f))));
            let _e501 = hw;
            let _e502 = fade;
            let _e506 = aTip;
            let _e507 = a;
            let _e510 = k;
            hw = (_e501 * (_e502 * mix(1f, smoothstep(0f, 0.025f, (_e506 - _e507)), _e510)));
            let _e514 = hw;
            let _e515 = dist;
            m = (_e514 - _e515);
            let _e518 = m;
            let _e519 = best;
            if (_e518 > _e519) {
                {
                    let _e521 = m;
                    best = _e521;
                    let _e522 = q;
                    let _e524 = yc;
                    bestN = (_e522.y - _e524);
                    let _e526 = hw;
                    bestW = _e526;
                    let _e527 = yc;
                    let _e528 = lineY;
                    bestOff = (_e527 - _e528);
                }
            }
            let _e530 = hw;
            fat = clamp((_e530 / glt_AA), 0f, 1f);
            let _e536 = cov;
            let _e539 = m;
            let _e541 = fat;
            cov = max(_e536, (smoothstep(-0.002f, glt_AA, _e539) * _e541));
            let _e544 = shade;
            let _e548 = hw;
            let _e549 = q;
            let _e553 = yc;
            let _e558 = fat;
            shade = max(_e544, (smoothstep(-0.008f, 0.004f, (_e548 - abs(((_e549.y + 0.01f) - _e553)))) * _e558));
        }
        continuing {
            let _e184 = i;
            i = (_e184 + 1i);
        }
    }
    let _e561 = x0_;
    let _e562 = glt_ratio;
    let _e564 = q;
    let _e566 = bestOff;
    let _e568 = glt_mirror((_e564.y - _e566));
    let _e570 = glt_getFromColor(vec2<f32>((_e561 / _e562), _e568));
    c_1 = _e570;
    let _e572 = best;
    let _e573 = bestW;
    body = clamp((_e572 / max(min(_e573, 0.01f), 0.00001f)), 0f, 1f);
    let _e583 = bestN;
    let _e586 = body;
    nn = (sign(_e583) * (1f - _e586));
    let _e590 = on;
    g = (glt_gloss * _e590);
    let _e593 = c_1;
    let _e595 = c_1;
    let _e598 = g;
    let _e603 = nn;
    let _e604 = nn;
    let _e611 = (_e595.xyz * (1f - ((_e598 * 0.35f) * (1f - sqrt((1f - (_e603 * _e604)))))));
    c_1.x = _e611.x;
    c_1.y = _e611.y;
    c_1.z = _e611.z;
    let _e618 = c_1;
    let _e620 = c_1;
    let _e622 = g;
    let _e625 = nn;
    let _e629 = nn;
    let _e637 = c_1;
    let _e641 = (_e620.xyz + vec3((((_e622 * 0.45f) * exp(((-((_e625 - 0.5f)) * (_e629 - 0.5f)) * 40f))) * _e637.w)));
    c_1.x = _e641.x;
    c_1.y = _e641.y;
    c_1.z = _e641.z;
    let _e648 = uv_1;
    let _e649 = glt_getToColor(_e648);
    inc = _e649;
    let _e651 = inc;
    let _e653 = inc;
    let _e657 = g;
    let _e659 = shade;
    let _e663 = g;
    let _e665 = fade;
    let _e667 = H;
    let _e674 = (_e653.xyz * ((1f - ((0.4f * _e657) * _e659)) - (((0.25f * _e663) * _e665) * exp((-(_e667) / 0.012f)))));
    inc.x = _e674.x;
    inc.y = _e674.y;
    inc.z = _e674.z;
    let _e682 = cov;
    let _e688 = d;
    w = mix(1f, _e682, smoothstep(0f, 0.004f, (2f * _e688)));
    let _e693 = inc;
    let _e694 = c_1;
    let _e695 = w;
    return mix(_e693, _e694, vec4(_e695));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
