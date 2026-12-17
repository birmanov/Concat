// SPDX-License-Identifier: MIT
// Inchworm from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_arch: f32 = 1f;

const glt_PI: f32 = 3.1415927f;

const glt_STRIDE: f32 = 0.5f;

const glt_AA: f32 = 0.002f;

const glt_LIGHT: vec3<f32> = vec3<f32>(-0.5847f, 0.3118f, 0.7484f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_iwEase(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e10 = x_1;
    x_1 = clamp(_e10, 0f, 1f);
    let _e14 = x_1;
    let _e15 = x_1;
    let _e19 = x_1;
    return ((_e14 * _e15) * (3f - (2f * _e19)));
}

fn glt_iwHump(x_2: f32, a: f32, span: f32, h: f32) -> f32 {
    var x_3: f32;
    var a_1: f32;
    var span_1: f32;
    var h_1: f32;
    var u: f32;
    var s: f32;

    x_3 = x_2;
    a_1 = a;
    span_1 = span;
    h_1 = h;
    let _e16 = x_3;
    let _e17 = a_1;
    let _e19 = span_1;
    u = clamp(((_e16 - _e17) / _e19), 0f, 1f);
    let _e25 = u;
    s = sin((glt_PI * pow(_e25, 0.8f)));
    let _e31 = h_1;
    let _e32 = s;
    let _e34 = s;
    return ((_e31 * _e32) * _e34);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t: f32;
    var g: f32;
    var reach: f32;
    var a_2: f32;
    var span_2: f32;
    var h_2: f32;
    var eye: vec3<f32>;
    var ray: vec3<f32>;
    var s0_: f32;
    var sl: f32;
    var fl: f32;
    var sr: f32 = 1f;
    var side: i32 = 0i;
    var i: i32 = 1i;
    var s_1: f32;
    var f: f32;
    var y: f32;
    var local: i32;
    var fr: f32;
    var i_1: i32 = 0i;
    var sm: f32;
    var fm: f32;
    var local_1: f32;
    var sh: f32;
    var hit: vec3<f32>;
    var len: f32 = 0f;
    var tot: f32 = 0f;
    var prev: f32 = 0f;
    var i_2: i32 = 1i;
    var x_4: f32;
    var z: f32;
    var seg: f32;
    var e: f32;
    var dz: f32;
    var n: vec3<f32>;
    var light: f32;
    var local_2: f32;
    var sheet: vec4<f32>;
    var local_3: f32;
    var cov: f32;
    var occ: f32 = 0f;
    var i_3: i32 = 1i;
    var z_1: f32;
    var x_5: f32;
    var y_1: f32;
    var inside: f32;
    var floorColor: vec4<f32>;
    var ao: f32;

    uv_1 = uv;
    let _e10 = glt_progress;
    t = (_e10 * 3f);
    let _e14 = t;
    let _e17 = glt_iwEase((_e14 / 1.2f));
    let _e18 = t;
    let _e23 = glt_iwEase(((_e18 - 1.8f) / 1.2f));
    g = (_e17 + _e23);
    let _e26 = t;
    let _e31 = glt_iwEase(((_e26 - 0.8f) / 1.4f));
    reach = _e31;
    let _e33 = g;
    let _e35 = glt_ratio;
    let _e38 = g;
    a_2 = (((glt_STRIDE * _e33) * _e35) + (0.003f * _e38));
    let _e43 = reach;
    let _e46 = glt_ratio;
    let _e48 = a_2;
    span_2 = (((1f + (glt_STRIDE * _e43)) * _e46) - _e48);
    let _e54 = glt_ratio;
    let _e55 = span_2;
    let _e58 = glt_ratio;
    let _e59 = span_2;
    let _e61 = glt_ratio;
    h_2 = ((0.55f * (_e54 - _e55)) * sqrt(((_e58 + _e59) / _e61)));
    let _e66 = h_2;
    let _e69 = h_2;
    h_2 = min((_e66 / (1f + (0.5f * _e69))), 1.2f);
    let _e76 = glt_ratio;
    eye = vec3<f32>((0.5f * _e76), -1f, 1.8f);
    let _e83 = uv_1;
    let _e85 = glt_ratio;
    let _e87 = uv_1;
    let _e91 = eye;
    ray = (vec3<f32>((_e83.x * _e85), _e87.y, 0f) - _e91);
    let _e95 = h_2;
    let _e98 = eye;
    s0_ = (1f - ((_e95 + 0.001f) / _e98.z));
    let _e103 = s0_;
    sl = _e103;
    let _e105 = eye;
    let _e108 = s0_;
    let _e111 = eye;
    let _e113 = s0_;
    let _e114 = ray;
    let _e118 = a_2;
    let _e119 = span_2;
    let _e120 = h_2;
    let _e121 = glt_iwHump((_e111.x + (_e113 * _e114.x)), _e118, _e119, _e120);
    fl = ((_e105.z * (1f - _e108)) - _e121);
    loop {
        let _e130 = i;
        if !((_e130 <= 40i)) {
            break;
        }
        {
            let _e137 = s0_;
            let _e139 = i;
            s_1 = mix(_e137, 1f, (f32(_e139) / 40f));
            let _e145 = eye;
            let _e148 = s_1;
            let _e151 = eye;
            let _e153 = s_1;
            let _e154 = ray;
            let _e158 = a_2;
            let _e159 = span_2;
            let _e160 = h_2;
            let _e161 = glt_iwHump((_e151.x + (_e153 * _e154.x)), _e158, _e159, _e160);
            f = ((_e145.z * (1f - _e148)) - _e161);
            let _e164 = eye;
            let _e166 = s_1;
            let _e167 = ray;
            y = (_e164.y + (_e166 * _e167.y));
            let _e172 = fl;
            let _e175 = f;
            let _e179 = y;
            let _e186 = y;
            if ((((_e172 > 0f) != (_e175 > 0f)) && (_e179 > -0.004f)) && (_e186 < 1.004f)) {
                {
                    let _e194 = s_1;
                    sr = _e194;
                    let _e195 = fl;
                    if (_e195 > 0f) {
                        local = 1i;
                    } else {
                        local = 2i;
                    }
                    let _e201 = local;
                    side = _e201;
                    break;
                }
            }
            let _e202 = s_1;
            sl = _e202;
            let _e203 = f;
            fl = _e203;
        }
        continuing {
            let _e134 = i;
            i = (_e134 + 1i);
        }
    }
    let _e204 = eye;
    let _e207 = sr;
    let _e210 = eye;
    let _e212 = sr;
    let _e213 = ray;
    let _e217 = a_2;
    let _e218 = span_2;
    let _e219 = h_2;
    let _e220 = glt_iwHump((_e210.x + (_e212 * _e213.x)), _e217, _e218, _e219);
    fr = ((_e204.z * (1f - _e207)) - _e220);
    loop {
        let _e225 = i_1;
        if !((_e225 < 5i)) {
            break;
        }
        {
            let _e233 = sl;
            let _e234 = sr;
            sm = (0.5f * (_e233 + _e234));
            let _e238 = eye;
            let _e241 = sm;
            let _e244 = eye;
            let _e246 = sm;
            let _e247 = ray;
            let _e251 = a_2;
            let _e252 = span_2;
            let _e253 = h_2;
            let _e254 = glt_iwHump((_e244.x + (_e246 * _e247.x)), _e251, _e252, _e253);
            fm = ((_e238.z * (1f - _e241)) - _e254);
            let _e257 = fm;
            let _e260 = fl;
            if ((_e257 > 0f) == (_e260 > 0f)) {
                {
                    let _e264 = sm;
                    sl = _e264;
                    let _e265 = fm;
                    fl = _e265;
                }
            } else {
                {
                    let _e266 = sm;
                    sr = _e266;
                    let _e267 = fm;
                    fr = _e267;
                }
            }
        }
        continuing {
            let _e229 = i_1;
            i_1 = (_e229 + 1i);
        }
    }
    let _e268 = fl;
    let _e269 = fr;
    if (abs((_e268 - _e269)) > 0.000001f) {
        let _e274 = sl;
        let _e275 = sr;
        let _e276 = sl;
        let _e278 = fl;
        let _e280 = fl;
        let _e281 = fr;
        local_1 = (_e274 + (((_e275 - _e276) * _e278) / (_e280 - _e281)));
    } else {
        let _e285 = sr;
        local_1 = _e285;
    }
    let _e287 = local_1;
    sh = _e287;
    let _e289 = eye;
    let _e290 = sh;
    let _e291 = ray;
    hit = (_e289 + (_e290 * _e291));
    loop {
        let _e303 = i_2;
        if !((_e303 <= 24i)) {
            break;
        }
        {
            let _e310 = a_2;
            let _e311 = span_2;
            let _e312 = i_2;
            x_4 = (_e310 + ((_e311 * f32(_e312)) / 24f));
            let _e319 = x_4;
            let _e320 = a_2;
            let _e321 = span_2;
            let _e322 = h_2;
            let _e323 = glt_iwHump(_e319, _e320, _e321, _e322);
            z = _e323;
            let _e325 = span_2;
            let _e326 = span_2;
            let _e330 = z;
            let _e331 = prev;
            let _e333 = z;
            let _e334 = prev;
            seg = sqrt((((_e325 * _e326) / 576f) + ((_e330 - _e331) * (_e333 - _e334))));
            let _e340 = tot;
            let _e341 = seg;
            tot = (_e340 + _e341);
            let _e343 = len;
            let _e344 = seg;
            let _e345 = hit;
            let _e347 = x_4;
            let _e351 = span_2;
            len = (_e343 + (_e344 * clamp(((((_e345.x - _e347) * 24f) / _e351) + 1f), 0f, 1f)));
            let _e360 = z;
            prev = _e360;
        }
        continuing {
            let _e307 = i_2;
            i_2 = (_e307 + 1i);
        }
    }
    let _e362 = glt_ratio;
    e = (0.002f * _e362);
    let _e365 = hit;
    let _e367 = e;
    let _e369 = a_2;
    let _e370 = span_2;
    let _e371 = h_2;
    let _e372 = glt_iwHump((_e365.x + _e367), _e369, _e370, _e371);
    let _e373 = hit;
    let _e375 = e;
    let _e377 = a_2;
    let _e378 = span_2;
    let _e379 = h_2;
    let _e380 = glt_iwHump((_e373.x - _e375), _e377, _e378, _e379);
    let _e383 = e;
    dz = ((_e372 - _e380) / (2f * _e383));
    let _e387 = dz;
    n = normalize(vec3<f32>(-(_e387), 0f, 1f));
    let _e396 = n;
    light = ((0.45f + (0.55f * max(dot(_e396, glt_LIGHT), 0f))) / 0.86161995f);
    let _e412 = side;
    if (_e412 == 2i) {
        local_2 = 0.35f;
    } else {
        let _e416 = light;
        local_2 = _e416;
    }
    let _e418 = local_2;
    light = _e418;
    let _e419 = len;
    let _e420 = tot;
    let _e424 = hit;
    let _e430 = glt_getFromColor(vec2<f32>((_e419 / max(_e420, 0.000001f)), clamp(_e424.y, 0f, 1f)));
    sheet = _e430;
    let _e432 = sheet;
    let _e434 = sheet;
    let _e436 = light;
    let _e437 = (_e434.xyz * _e436);
    sheet.x = _e437.x;
    sheet.y = _e437.y;
    sheet.z = _e437.z;
    let _e444 = side;
    if (_e444 > 0i) {
        let _e452 = hit;
        let _e461 = hit;
        let _e466 = a_2;
        let _e471 = a_2;
        let _e472 = hit;
        local_3 = ((smoothstep(-0.004f, 0f, _e452.y) * smoothstep(-0.004f, 0f, (1f - _e461.y))) * smoothstep((_e466 - 0.004f), _e471, _e472.x));
    } else {
        local_3 = 0f;
    }
    let _e478 = local_3;
    cov = _e478;
    loop {
        let _e484 = i_3;
        if !((_e484 <= 8i)) {
            break;
        }
        {
            let _e491 = h_2;
            let _e492 = i_3;
            z_1 = ((_e491 * f32(_e492)) / 8f);
            let _e498 = uv_1;
            let _e500 = glt_ratio;
            let _e502 = z_1;
            x_5 = ((_e498.x * _e500) + ((_e502 * -0.5847f) / 0.7484f));
            let _e515 = uv_1;
            let _e517 = z_1;
            y_1 = (_e515.y + ((_e517 * 0.3118f) / 0.7484f));
            let _e533 = y_1;
            let _e539 = y_1;
            inside = (smoothstep(-0.02f, 0f, _e533) * smoothstep(-0.02f, 0f, (1f - _e539)));
            let _e544 = occ;
            let _e545 = inside;
            let _e548 = x_5;
            let _e549 = a_2;
            let _e550 = span_2;
            let _e551 = h_2;
            let _e552 = glt_iwHump(_e548, _e549, _e550, _e551);
            let _e553 = z_1;
            occ = max(_e544, (_e545 * smoothstep(0f, 0.04f, (_e552 - _e553))));
        }
        continuing {
            let _e488 = i_3;
            i_3 = (_e488 + 1i);
        }
    }
    let _e558 = uv_1;
    let _e559 = glt_getToColor(_e558);
    floorColor = _e559;
    let _e563 = uv_1;
    let _e565 = glt_ratio;
    let _e567 = a_2;
    let _e568 = span_2;
    let _e569 = h_2;
    let _e570 = glt_iwHump((_e563.x * _e565), _e567, _e568, _e569);
    ao = smoothstep(0f, 0.3f, _e570);
    let _e573 = floorColor;
    let _e575 = floorColor;
    let _e579 = occ;
    let _e584 = ao;
    let _e588 = (_e575.xyz * ((1f - (0.5f * _e579)) * (1f - (0.3f * _e584))));
    floorColor.x = _e588.x;
    floorColor.y = _e588.y;
    floorColor.z = _e588.z;
    let _e595 = floorColor;
    let _e596 = sheet;
    let _e597 = cov;
    return mix(_e595, _e596, vec4(_e597));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
