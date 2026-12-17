// SPDX-License-Identifier: MIT
// RainPuddle from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_dropSize: f32 = 1f;

const glt_refraction: f32 = 0.6f;

const glt_shine: f32 = 0.6f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash22_(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e8 = p_5;
    p3_ = fract((vec3<f32>(_e8.xyx) * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e18 = p3_;
    let _e19 = p3_;
    let _e20 = p3_;
    p3_ = (_e18 + vec3(dot(_e19, (_e20.yzx + vec3(33.33f)))));
    let _e28 = p3_;
    let _e30 = p3_;
    let _e33 = p3_;
    return fract(((_e28.xx + _e30.yz) * _e33.zy));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_6: f32;
    var asp: vec2<f32>;
    var q: vec2<f32>;
    var size: f32 = 1f;
    var S: f32;
    var slope: vec2<f32> = vec2(0f);
    var h: f32 = 0f;
    var opened: f32 = 0f;
    var splash: f32 = 0f;
    var l: i32 = 0i;
    var fl: f32;
    var g: vec2<f32>;
    var gi: vec2<f32>;
    var j: i32;
    var cell: vec2<f32>;
    var h1_: vec2<f32>;
    var h2_: vec2<f32>;
    var t0_: f32;
    var age: f32;
    var d: vec2<f32>;
    var dl: f32;
    var R: f32;
    var w: f32;
    var x: f32;
    var a: f32;
    var wave: f32;
    var soft: f32;
    var late: f32;
    var flash: f32;
    var crown: f32;
    var calm: f32;
    var heavy: f32;
    var tuv: vec2<f32>;
    var m: f32;
    var a_1: vec4<f32>;
    var b: vec4<f32>;
    var c: vec4<f32>;
    var n: vec3<f32>;
    var H: vec3<f32> = vec3<f32>(-0.17538407f, 0.2505487f, 0.952085f);
    var glint: f32;
    var tilt: f32;
    var rest: f32;
    var light: f32;
    var local: vec4<f32>;

    uv_1 = uv;
    let _e8 = glt_progress;
    p_6 = _e8;
    let _e10 = glt_ratio;
    asp = vec2<f32>(_e10, 1f);
    let _e14 = uv_1;
    let _e18 = asp;
    q = ((_e14 - vec2(0.5f)) * _e18);
    let _e26 = size;
    S = (0.17f * _e26);
    loop {
        let _e40 = l;
        if !((_e40 < 3i)) {
            break;
        }
        {
            let _e47 = l;
            fl = f32(_e47);
            let _e50 = q;
            let _e51 = S;
            let _e57 = fl;
            g = ((_e50 / vec2(_e51)) + (vec2<f32>(5.7f, 1.3f) * _e57));
            let _e61 = g;
            gi = floor(_e61);
            j = 0i;
            loop {
                let _e66 = j;
                if !((_e66 < 9i)) {
                    break;
                }
                {
                    let _e73 = gi;
                    let _e74 = j;
                    let _e75 = f32(_e74);
                    let _e83 = j;
                    cell = (_e73 + vec2<f32>(((_e75 - (floor((_e75 / 3f)) * 3f)) - 1f), (floor(((f32(_e83) + 0.5f) / 3f)) - 1f)));
                    let _e95 = cell;
                    let _e97 = fl;
                    let _e101 = glt_hash22_((_e95 + vec2((17f * _e97))));
                    h1_ = _e101;
                    let _e103 = cell;
                    let _e108 = fl;
                    let _e112 = glt_hash22_(((_e103 + vec2(53f)) + vec2((29f * _e108))));
                    h2_ = _e112;
                    let _e116 = h2_;
                    let _e120 = h2_;
                    t0_ = (0.01f + (0.82f * (mix(_e116.x, (0.25f + (0.5f * _e120.y)), 0.45f) - 0.11f)));
                    let _e131 = p_6;
                    let _e132 = t0_;
                    age = (_e131 - _e132);
                    let _e135 = age;
                    if (_e135 <= 0f) {
                        continue;
                    }
                    let _e138 = g;
                    let _e139 = cell;
                    let _e145 = h1_;
                    let _e148 = S;
                    d = ((((_e138 - _e139) - vec2(0.2f)) - (0.6f * _e145)) * _e148);
                    let _e151 = d;
                    dl = length(_e151);
                    let _e154 = S;
                    let _e158 = age;
                    R = ((_e154 * 1.15f) * (1f - exp((-(_e158) * 2.6f))));
                    let _e167 = size;
                    let _e170 = age;
                    let _e172 = size;
                    w = ((0.009f * _e167) + ((0.02f * _e170) * _e172));
                    let _e176 = dl;
                    let _e177 = R;
                    let _e179 = w;
                    x = ((_e176 - _e177) / _e179);
                    let _e182 = x;
                    let _e184 = x;
                    let _e189 = age;
                    let _e197 = h2_;
                    let _e204 = age;
                    let _e210 = age;
                    a = ((((exp(((-(_e182) * _e184) * 0.45f)) * exp((-(_e189) * 7f))) * (0.55f + (0.45f * _e197.y))) * smoothstep(0f, 0.025f, _e204)) * (1f - smoothstep(0.3f, 0.4f, _e210)));
                    let _e215 = x;
                    wave = cos((_e215 * 2.2f));
                    let _e220 = slope;
                    let _e221 = a;
                    let _e224 = x;
                    let _e230 = x;
                    let _e232 = wave;
                    let _e236 = w;
                    let _e238 = d;
                    let _e240 = dl;
                    slope = (_e220 + ((((_e221 * ((-2.2f * sin((_e224 * 2.2f))) - ((0.9f * _e230) * _e232))) / _e236) * _e238) / vec2(max(_e240, 0.0001f))));
                    let _e246 = h;
                    let _e247 = a;
                    let _e248 = wave;
                    h = (_e246 + (_e247 * _e248));
                    let _e252 = w;
                    let _e255 = age;
                    let _e257 = S;
                    let _e261 = S;
                    soft = min(((0.6f * _e252) + ((0.5f * _e255) * _e257)), (0.2f * _e261));
                    let _e266 = t0_;
                    late = step(0.28f, _e266);
                    let _e269 = opened;
                    let _e270 = late;
                    let _e272 = soft;
                    let _e274 = soft;
                    let _e275 = dl;
                    let _e276 = R;
                    let _e278 = S;
                    let _e282 = w;
                    let _e289 = age;
                    opened = max(_e269, ((_e270 * (1f - smoothstep(-(_e272), _e274, ((_e275 - min(_e276, (0.8f * _e278))) + _e282)))) * smoothstep(0f, 0.04f, _e289)));
                    let _e295 = age;
                    let _e300 = age;
                    flash = (smoothstep(0f, 0.008f, _e295) * (1f - smoothstep(0.01f, 0.045f, _e300)));
                    let _e306 = size;
                    let _e309 = size;
                    let _e311 = age;
                    crown = ((0.004f * _e306) + ((0.2f * _e309) * _e311));
                    let _e315 = splash;
                    let _e316 = flash;
                    let _e320 = size;
                    let _e322 = dl;
                    let _e323 = crown;
                    splash = max(_e315, (_e316 * (1f - smoothstep(0f, (0.0035f * _e320), (abs((_e322 - _e323)) - 0.001f)))));
                }
                continuing {
                    let _e70 = j;
                    j = (_e70 + 1i);
                }
            }
        }
        continuing {
            let _e44 = l;
            l = (_e44 + 1i);
        }
    }
    let _e335 = p_6;
    calm = (1f - smoothstep(0.76f, 1f, _e335));
    let _e341 = p_6;
    let _e346 = p_6;
    heavy = (smoothstep(0.15f, 0.45f, _e341) * (1f - smoothstep(0.5f, 0.8f, _e346)));
    let _e351 = slope;
    let _e352 = calm;
    let _e353 = size;
    slope = (_e351 * (_e352 * _e353));
    let _e356 = h;
    let _e357 = calm;
    h = (_e356 * _e357);
    let _e359 = uv_1;
    let _e360 = slope;
    let _e363 = heavy;
    let _e368 = asp;
    tuv = (_e359 + (((_e360 * (0.00028f + (0.00022f * _e363))) * glt_refraction) / _e368));
    let _e374 = tuv;
    let _e376 = vec2(2f);
    tuv = (vec2(1f) - abs((vec2(1f) - (_e374 - (floor((_e374 / _e376)) * _e376)))));
    let _e386 = opened;
    let _e389 = p_6;
    let _e391 = h;
    let _e396 = q;
    let _e404 = q;
    m = max(_e386, smoothstep(0.46f, 0.68f, ((_e389 + (0.03f * _e391)) + ((0.07f * sin(((5f * _e396.x) + 2f))) * sin(((6f * _e404.y) + 1f))))));
    let _e415 = tuv;
    let _e416 = glt_getFromColor(_e415);
    a_1 = _e416;
    let _e418 = tuv;
    let _e419 = glt_getToColor(_e418);
    b = _e419;
    let _e421 = a_1;
    let _e423 = a_1;
    let _e425 = (_e421.xyz * _e423.w);
    let _e426 = a_1;
    let _e432 = b;
    let _e434 = b;
    let _e436 = (_e432.xyz * _e434.w);
    let _e437 = b;
    let _e443 = m;
    c = mix(vec4<f32>(_e425.x, _e425.y, _e425.z, _e426.w), vec4<f32>(_e436.x, _e436.y, _e436.z, _e437.w), vec4(_e443));
    let _e447 = slope;
    let _e450 = (-(_e447) * 0.012f);
    n = normalize(vec3<f32>(_e450.x, _e450.y, 1f));
    let _e468 = n;
    let _e469 = H;
    glint = pow(max(dot(_e468, _e469), 0f), 60f);
    let _e476 = n;
    let _e478 = H;
    tilt = dot(_e476.xy, normalize(_e478.xy));
    let _e483 = c;
    let _e485 = c;
    let _e491 = tilt;
    let _e494 = (_e485.xyz * (1f + (0.18f * _e491)));
    c.x = _e494.x;
    c.y = _e494.y;
    c.z = _e494.z;
    let _e501 = H;
    rest = pow(_e501.z, 60f);
    let _e507 = glint;
    let _e508 = rest;
    let _e516 = n;
    let _e522 = splash;
    let _e524 = calm;
    light = (glt_shine * (((0.8f * clamp((_e507 - _e508), 0f, 1f)) * smoothstep(0.02f, 0.2f, length(_e516.xy))) + ((0.7f * _e522) * _e524)));
    let _e529 = c;
    let _e531 = c;
    let _e533 = light;
    let _e534 = c;
    let _e537 = c;
    let _e543 = (_e531.xyz + (_e533 * (vec3(_e534.w) - (0.5f * _e537.xyz))));
    c.x = _e543.x;
    c.y = _e543.y;
    c.z = _e543.z;
    let _e550 = c;
    if (_e550.w > 0f) {
        let _e554 = c;
        let _e556 = c;
        let _e559 = (_e554.xyz / vec3(_e556.w));
        let _e560 = c;
        local = vec4<f32>(_e559.x, _e559.y, _e559.z, _e560.w);
    } else {
        local = vec4(0f);
    }
    let _e569 = local;
    return _e569;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
