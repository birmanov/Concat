// SPDX-License-Identifier: MIT
// Prisms from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_slats: i32 = 8i;

const glt_stagger: f32 = 0.45f;

const glt_perspective: f32 = 1f;

const glt_shading: f32 = 0.6f;

const glt_horizontal: bool = false;

const glt_backColor: vec4<f32> = vec4<f32>(0f, 0f, 0f, 1f);

const glt_PI: f32 = 3.1415927f;

const glt_EDGE: f32 = 0.002f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var n: f32 = 8f;
    var local: f32;
    var a: f32;
    var local_1: f32;
    var b: f32;
    var local_2: f32;
    var hw: f32;
    var k: f32;
    var local_3: f32;
    var bScale: f32;
    var near1_: vec4<f32> = vec4(0f);
    var near2_: vec4<f32> = vec4(0f);
    var cover1_: f32 = 0f;
    var cover2_: f32 = 0f;
    var z1_: f32 = -2f;
    var z2_: f32 = -2f;
    var d: i32 = -1i;
    var i: f32;
    var local_4: f32;
    var order: f32;
    var t: f32;
    var c: f32;
    var s: f32;
    var edge: f32;
    var x: f32;
    var f: i32;
    var local_5: f32;
    var cf: f32;
    var local_6: f32;
    var u: f32;
    var local_7: f32;
    var z: f32;
    var scale: f32;
    var y: f32;
    var local_8: f32;
    var outer: f32;
    var cover: f32;
    var sa: f32;
    var local_9: vec2<f32>;
    var p_4: vec2<f32>;
    var local_10: vec4<f32>;
    var img: vec4<f32>;
    var local_11: f32;
    var lambert: f32;
    var color: vec4<f32>;

    uv_1 = uv;
    if glt_horizontal {
        let _e16 = uv_1;
        local = _e16.y;
    } else {
        let _e18 = uv_1;
        local = _e18.x;
    }
    let _e21 = local;
    a = _e21;
    if glt_horizontal {
        let _e23 = uv_1;
        local_1 = _e23.x;
    } else {
        let _e25 = uv_1;
        local_1 = _e25.y;
    }
    let _e28 = local_1;
    b = _e28;
    let _e31 = n;
    if glt_horizontal {
        local_2 = 1f;
    } else {
        let _e34 = glt_ratio;
        local_2 = _e34;
    }
    let _e36 = local_2;
    hw = ((0.5f / _e31) * _e36);
    let _e39 = hw;
    k = min((glt_perspective * _e39), 0.5f);
    if glt_horizontal {
        let _e44 = glt_ratio;
        local_3 = _e44;
    } else {
        local_3 = 1f;
    }
    let _e47 = local_3;
    bScale = _e47;
    loop {
        let _e68 = d;
        if !((_e68 <= 1i)) {
            break;
        }
        {
            let _e75 = a;
            let _e76 = n;
            let _e79 = d;
            i = (floor((_e75 * _e76)) + f32(_e79));
            let _e83 = i;
            let _e86 = i;
            let _e87 = n;
            if ((_e83 < 0f) || (_e86 > (_e87 - 1f))) {
                continue;
            }
            if glt_horizontal {
                let _e92 = n;
                let _e95 = i;
                local_4 = ((_e92 - 1f) - _e95);
            } else {
                let _e97 = i;
                local_4 = _e97;
            }
            let _e99 = local_4;
            let _e100 = n;
            order = (_e99 / (_e100 - 1f));
            let _e105 = glt_progress;
            let _e106 = order;
            t = clamp(((_e105 - (glt_stagger * _e106)) / 0.55f), 0f, 1f);
            let _e117 = t;
            let _e118 = t;
            let _e119 = t;
            let _e123 = t;
            t = mix(_e117, ((_e118 * _e119) * (3f - (2f * _e123))), 0.7f);
            let _e132 = t;
            c = cos((1.5707964f * _e132));
            let _e139 = t;
            s = sin((1.5707964f * _e139));
            let _e145 = s;
            let _e147 = c;
            edge = ((glt_EDGE * min(1f, ((20f * _e145) * _e147))) + 0.000001f);
            let _e155 = a;
            let _e156 = n;
            let _e158 = i;
            x = ((2f * ((_e155 * _e156) - _e158)) - 1f);
            f = 0i;
            loop {
                let _e166 = f;
                if !((_e166 < 2i)) {
                    break;
                }
                {
                    let _e173 = f;
                    if (_e173 == 0i) {
                        let _e176 = c;
                        local_5 = _e176;
                    } else {
                        let _e177 = s;
                        local_5 = _e177;
                    }
                    let _e179 = local_5;
                    cf = _e179;
                    let _e181 = cf;
                    if (_e181 < 0.0001f) {
                        continue;
                    }
                    let _e184 = f;
                    if (_e184 == 0i) {
                        let _e187 = x;
                        let _e188 = s;
                        let _e190 = c;
                        local_6 = ((_e187 + _e188) / _e190);
                    } else {
                        let _e192 = x;
                        let _e193 = c;
                        let _e195 = s;
                        local_6 = ((_e192 - _e193) / _e195);
                    }
                    let _e198 = local_6;
                    u = _e198;
                    let _e200 = f;
                    if (_e200 == 0i) {
                        let _e203 = u;
                        let _e204 = s;
                        let _e206 = c;
                        local_7 = ((_e203 * _e204) + _e206);
                    } else {
                        let _e208 = s;
                        let _e209 = u;
                        let _e210 = c;
                        local_7 = (_e208 - (_e209 * _e210));
                    }
                    let _e214 = local_7;
                    z = _e214;
                    let _e216 = u;
                    let _e220 = z;
                    let _e221 = z2_;
                    if ((abs(_e216) > 1f) || (_e220 <= _e221)) {
                        continue;
                    }
                    let _e225 = k;
                    let _e226 = z;
                    scale = (1f - (_e225 * (_e226 - 1f)));
                    let _e232 = b;
                    let _e235 = scale;
                    y = (((_e232 - 0.5f) * _e235) + 0.5f);
                    let _e240 = y;
                    let _e243 = y;
                    if ((_e240 < 0f) || (_e243 > 1f)) {
                        continue;
                    }
                    let _e247 = f;
                    if (_e247 == 0i) {
                        let _e251 = u;
                        local_8 = (1f + _e251);
                    } else {
                        let _e254 = u;
                        local_8 = (1f - _e254);
                    }
                    let _e257 = local_8;
                    outer = _e257;
                    let _e259 = outer;
                    let _e260 = hw;
                    let _e262 = cf;
                    let _e264 = edge;
                    let _e269 = y;
                    let _e271 = y;
                    let _e274 = bScale;
                    let _e276 = scale;
                    let _e278 = edge;
                    cover = (clamp((((_e259 * _e260) * _e262) / _e264), 0f, 1f) * clamp((((min(_e269, (1f - _e271)) * _e274) / _e276) / _e278), 0f, 1f));
                    let _e285 = i;
                    let _e289 = u;
                    let _e292 = n;
                    sa = (((_e285 + 0.5f) + (0.5f * _e289)) / _e292);
                    if glt_horizontal {
                        let _e295 = y;
                        let _e296 = sa;
                        local_9 = vec2<f32>(_e295, _e296);
                    } else {
                        let _e298 = sa;
                        let _e299 = y;
                        local_9 = vec2<f32>(_e298, _e299);
                    }
                    let _e302 = local_9;
                    p_4 = _e302;
                    let _e304 = f;
                    if (_e304 == 0i) {
                        let _e307 = p_4;
                        let _e308 = glt_getFromColor(_e307);
                        local_10 = _e308;
                    } else {
                        let _e309 = p_4;
                        let _e310 = glt_getToColor(_e309);
                        local_10 = _e310;
                    }
                    let _e312 = local_10;
                    img = _e312;
                    let _e314 = f;
                    if (_e314 == 0i) {
                        let _e317 = c;
                        let _e319 = s;
                        local_11 = (_e317 - (0.6f * _e319));
                    } else {
                        let _e322 = s;
                        let _e324 = c;
                        local_11 = (_e322 + (0.6f * _e324));
                    }
                    let _e328 = local_11;
                    lambert = clamp(_e328, 0f, 1f);
                    let _e333 = img;
                    let _e339 = lambert;
                    let _e341 = (_e333.xyz * mix(0.39999998f, 1f, _e339));
                    let _e342 = img;
                    color = vec4<f32>(_e341.x, _e341.y, _e341.z, _e342.w);
                    let _e349 = z;
                    let _e350 = z1_;
                    if (_e349 > _e350) {
                        {
                            let _e352 = near1_;
                            near2_ = _e352;
                            let _e353 = cover1_;
                            cover2_ = _e353;
                            let _e354 = z1_;
                            z2_ = _e354;
                            let _e355 = color;
                            near1_ = _e355;
                            let _e356 = cover;
                            cover1_ = _e356;
                            let _e357 = z;
                            z1_ = _e357;
                        }
                    } else {
                        {
                            let _e358 = color;
                            near2_ = _e358;
                            let _e359 = cover;
                            cover2_ = _e359;
                            let _e360 = z;
                            z2_ = _e360;
                        }
                    }
                }
                continuing {
                    let _e170 = f;
                    f = (_e170 + 1i);
                }
            }
        }
        continuing {
            let _e72 = d;
            d = (_e72 + 1i);
        }
    }
    let _e361 = near2_;
    let _e362 = cover2_;
    let _e365 = near1_;
    let _e366 = cover1_;
    return mix(mix(glt_backColor, _e361, vec4(_e362)), _e365, vec4(_e366));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
