// SPDX-License-Identifier: MIT
// LayoutGrid from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_gutter: f32 = 0.04f;

const glt_overlap: f32 = 0.55f;

const glt_band: f32 = 0.22f;

const glt_shadow: f32 = 0.4f;

const glt_paper: vec4<f32> = vec4<f32>(0.96f, 0.95f, 0.91f, 1f);

const glt_accent: vec4<f32> = vec4<f32>(0.93f, 0.27f, 0.2f, 1f);

const glt_PANELS: i32 = 6i;

const glt_OPEN: f32 = 0.28f;

const glt_START: f32 = 0.1f;

const glt_EDGE: f32 = 0.0025f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_panelRect(i: i32, portrait: bool) -> vec4<f32> {
    var i_1: i32;
    var portrait_1: bool;

    i_1 = i;
    portrait_1 = portrait;
    let _e17 = portrait_1;
    if _e17 {
        {
            let _e18 = i_1;
            if (_e18 == 0i) {
                return vec4<f32>(0f, 0.68f, 0.62f, 1f);
            }
            let _e26 = i_1;
            if (_e26 == 1i) {
                return vec4<f32>(0.62f, 0.68f, 1f, 1f);
            }
            let _e34 = i_1;
            if (_e34 == 2i) {
                return vec4<f32>(0f, 0.36f, 1f, 0.68f);
            }
            let _e42 = i_1;
            if (_e42 == 3i) {
                return vec4<f32>(0f, 0f, 0.46f, 0.36f);
            }
            let _e50 = i_1;
            if (_e50 == 4i) {
                return vec4<f32>(0.46f, 0.17f, 1f, 0.36f);
            }
            return vec4<f32>(0.46f, 0f, 1f, 0.17f);
        }
    }
    let _e63 = i_1;
    if (_e63 == 0i) {
        return vec4<f32>(0f, 0.42f, 0.4f, 1f);
    }
    let _e71 = i_1;
    if (_e71 == 1i) {
        return vec4<f32>(0.4f, 0.64f, 1f, 1f);
    }
    let _e79 = i_1;
    if (_e79 == 2i) {
        return vec4<f32>(0.4f, 0f, 0.7f, 0.64f);
    }
    let _e87 = i_1;
    if (_e87 == 3i) {
        return vec4<f32>(0.7f, 0.32f, 1f, 0.64f);
    }
    let _e95 = i_1;
    if (_e95 == 4i) {
        return vec4<f32>(0.7f, 0f, 1f, 0.32f);
    }
    return vec4<f32>(0f, 0f, 0.4f, 0.42f);
}

fn glt_panelDir(i_2: i32, portrait_2: bool) -> vec2<f32> {
    var i_3: i32;
    var portrait_3: bool;

    i_3 = i_2;
    portrait_3 = portrait_2;
    let _e17 = portrait_3;
    if _e17 {
        {
            let _e18 = i_3;
            if (_e18 == 0i) {
                return vec2<f32>(1f, 0f);
            }
            let _e24 = i_3;
            if (_e24 == 1i) {
                return vec2<f32>(0f, -1f);
            }
            let _e31 = i_3;
            if (_e31 == 2i) {
                return vec2<f32>(-1f, 0f);
            }
            let _e38 = i_3;
            if (_e38 == 3i) {
                return vec2<f32>(0f, 1f);
            }
            let _e44 = i_3;
            if (_e44 == 4i) {
                return vec2<f32>(1f, 0f);
            }
            return vec2<f32>(-1f, 0f);
        }
    }
    let _e54 = i_3;
    if (_e54 == 0i) {
        return vec2<f32>(0f, -1f);
    }
    let _e61 = i_3;
    if (_e61 == 1i) {
        return vec2<f32>(-1f, 0f);
    }
    let _e68 = i_3;
    if (_e68 == 2i) {
        return vec2<f32>(0f, 1f);
    }
    let _e74 = i_3;
    if (_e74 == 3i) {
        return vec2<f32>(1f, 0f);
    }
    let _e80 = i_3;
    if (_e80 == 4i) {
        return vec2<f32>(-1f, 0f);
    }
    return vec2<f32>(1f, 0f);
}

fn glt_easeInOut(t: f32) -> f32 {
    var t_1: f32;
    var local: f32;

    t_1 = t;
    let _e15 = t_1;
    if (_e15 < 0.5f) {
        let _e19 = t_1;
        let _e21 = t_1;
        let _e23 = t_1;
        local = (((4f * _e19) * _e21) * _e23);
    } else {
        let _e28 = t_1;
        let _e32 = t_1;
        let _e36 = t_1;
        local = (1f - (((4f * (1f - _e28)) * (1f - _e32)) * (1f - _e36)));
    }
    let _e41 = local;
    return _e41;
}

fn glt_span1_(x: f32, lo: f32, hi: f32, aa: f32) -> f32 {
    var x_1: f32;
    var lo_1: f32;
    var hi_1: f32;
    var aa_1: f32;

    x_1 = x;
    lo_1 = lo;
    hi_1 = hi;
    aa_1 = aa;
    let _e21 = lo_1;
    let _e22 = aa_1;
    let _e24 = lo_1;
    let _e25 = aa_1;
    let _e27 = x_1;
    let _e30 = hi_1;
    let _e31 = aa_1;
    let _e33 = hi_1;
    let _e34 = aa_1;
    let _e36 = x_1;
    return (smoothstep((_e21 - _e22), (_e24 + _e25), _e27) * (1f - smoothstep((_e30 - _e31), (_e33 + _e34), _e36)));
}

fn glt_boxDist(p_4: vec2<f32>, lo_2: vec2<f32>, hi_2: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var lo_3: vec2<f32>;
    var hi_3: vec2<f32>;
    var d: vec2<f32>;

    p_5 = p_4;
    lo_3 = lo_2;
    hi_3 = hi_2;
    let _e19 = p_5;
    let _e21 = lo_3;
    let _e22 = hi_3;
    let _e28 = hi_3;
    let _e29 = lo_3;
    d = (abs((_e19 - (0.5f * (_e21 + _e22)))) - (0.5f * (_e28 - _e29)));
    let _e34 = d;
    let _e39 = d;
    let _e41 = d;
    return (length(max(_e34, vec2(0f))) + min(max(_e39.x, _e41.y), 0f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var portrait_4: bool;
    var aspect: vec2<f32>;
    var p_6: vec2<f32>;
    var open: f32;
    var g: f32;
    var ov: f32 = 0.55f;
    var span: f32;
    var color: vec4<f32> = vec4(0f);
    var cover: f32 = 0f;
    var shade: f32 = 0f;
    var i_4: i32 = 0i;
    var r: vec4<f32>;
    var lo_4: vec2<f32>;
    var hi_4: vec2<f32>;
    var t_2: f32;
    var lift: f32;
    var sd: f32;
    var inside: f32;
    var dir: vec2<f32>;
    var c: vec4<f32>;
    var e: f32;
    var len: f32;
    var w: f32;
    var q: vec2<f32>;
    var local_1: vec2<f32>;
    var a: f32;
    var af: f32;
    var wf: f32;
    var fromW: f32;
    var toW: f32;
    var bandShade: f32;
    var b: vec4<f32>;
    var bg: vec4<f32>;

    uv_1 = uv;
    let _e15 = glt_ratio;
    portrait_4 = (_e15 < 1f);
    let _e19 = glt_ratio;
    let _e22 = glt_ratio;
    aspect = (vec2<f32>(_e19, 1f) / vec2(min(_e22, 1f)));
    let _e28 = uv_1;
    let _e29 = aspect;
    p_6 = (_e28 * _e29);
    let _e33 = glt_progress;
    let _e40 = glt_progress;
    open = (smoothstep(0f, glt_OPEN, _e33) * (1f - smoothstep(0.72f, 1f, _e40)));
    let _e45 = open;
    g = (glt_gutter * _e45);
    let _e64 = ov;
    span = (0.8f / (1f + (5f * (1f - _e64))));
    loop {
        let _e79 = i_4;
        if !((_e79 < glt_PANELS)) {
            break;
        }
        {
            let _e85 = i_4;
            let _e86 = portrait_4;
            let _e87 = glt_panelRect(_e85, _e86);
            r = _e87;
            let _e89 = r;
            let _e91 = aspect;
            let _e94 = g;
            lo_4 = ((_e89.xy * _e91) + vec2((0.5f * _e94)));
            let _e99 = r;
            let _e101 = aspect;
            let _e104 = g;
            hi_4 = ((_e99.zw * _e101) - vec2((0.5f * _e104)));
            let _e109 = lo_4;
            let _e113 = r;
            lo_4 = mix(_e109, vec2(-1f), step(_e113.xy, vec2(0f)));
            let _e119 = hi_4;
            let _e120 = aspect;
            let _e126 = r;
            hi_4 = mix(_e119, (_e120 + vec2(1f)), step(vec2(1f), _e126.zw));
            let _e130 = glt_progress;
            let _e132 = i_4;
            let _e134 = span;
            let _e137 = ov;
            let _e141 = span;
            t_2 = clamp((((_e130 - glt_START) - ((f32(_e132) * _e134) * (1f - _e137))) / _e141), 0f, 1f);
            let _e150 = t_2;
            lift = (1f + (1.2f * sin((3.1415927f * _e150))));
            let _e156 = p_6;
            let _e161 = g;
            let _e163 = lift;
            let _e166 = lo_4;
            let _e167 = hi_4;
            let _e168 = glt_boxDist((_e156 - ((vec2<f32>(0.2f, -0.35f) * _e161) * _e163)), _e166, _e167);
            sd = _e168;
            let _e170 = shade;
            let _e174 = g;
            let _e177 = g;
            let _e179 = lift;
            let _e183 = sd;
            let _e186 = lift;
            shade = max(_e170, ((1f - smoothstep((-0.2f * _e174), (((0.6f * _e177) * _e179) + 0.0001f), _e183)) / sqrt(_e186)));
            let _e190 = p_6;
            let _e192 = lo_4;
            let _e194 = hi_4;
            let _e196 = glt_span1_(_e190.x, _e192.x, _e194.x, glt_EDGE);
            let _e197 = p_6;
            let _e199 = lo_4;
            let _e201 = hi_4;
            let _e203 = glt_span1_(_e197.y, _e199.y, _e201.y, glt_EDGE);
            inside = (_e196 * _e203);
            let _e206 = inside;
            if (_e206 > 0f) {
                {
                    let _e209 = i_4;
                    let _e210 = portrait_4;
                    let _e211 = glt_panelDir(_e209, _e210);
                    dir = _e211;
                    let _e214 = t_2;
                    if (_e214 <= 0f) {
                        {
                            let _e217 = uv_1;
                            let _e218 = glt_getFromColor(_e217);
                            c = _e218;
                        }
                    } else {
                        let _e219 = t_2;
                        if (_e219 >= 1f) {
                            {
                                let _e222 = uv_1;
                                let _e223 = glt_getToColor(_e222);
                                c = _e223;
                            }
                        } else {
                            {
                                let _e224 = t_2;
                                let _e225 = glt_easeInOut(_e224);
                                e = _e225;
                                let _e227 = r;
                                let _e229 = r;
                                let _e232 = dir;
                                len = abs(dot((_e227.zw - _e229.xy), _e232));
                                let _e236 = len;
                                w = (glt_band * _e236);
                                let _e239 = uv_1;
                                let _e240 = dir;
                                let _e241 = e;
                                let _e243 = len;
                                let _e244 = w;
                                q = (_e239 - ((_e240 * _e241) * (_e243 + _e244)));
                                let _e249 = q;
                                let _e250 = dir;
                                let _e252 = dir;
                                if ((_e250.x + _e252.y) < 0f) {
                                    let _e257 = r;
                                    local_1 = _e257.zw;
                                } else {
                                    let _e259 = r;
                                    local_1 = _e259.xy;
                                }
                                let _e262 = local_1;
                                let _e264 = dir;
                                a = dot((_e249 - _e262), _e264);
                                let _e267 = a;
                                let _e268 = aspect;
                                let _e269 = dir;
                                af = (_e267 * abs(dot(_e268, _e269)));
                                let _e274 = w;
                                let _e275 = aspect;
                                let _e276 = dir;
                                wf = (_e274 * abs(dot(_e275, _e276)));
                                let _e284 = af;
                                fromW = smoothstep(-0.0025f, 0f, _e284);
                                let _e288 = wf;
                                let _e290 = wf;
                                let _e293 = af;
                                toW = (1f - smoothstep(-(_e288), (-(_e290) + glt_EDGE), _e293));
                                let _e302 = wf;
                                let _e304 = wf;
                                let _e307 = wf;
                                let _e312 = af;
                                bandShade = (1f - (0.2f * (1f - smoothstep(-(_e302), ((-(_e304) + (0.35f * _e307)) + 0.0001f), _e312))));
                                let _e324 = bandShade;
                                let _e325 = (vec3<f32>(0.93f, 0.27f, 0.2f) * _e324);
                                b = vec4<f32>(_e325.x, _e325.y, _e325.z, 1f);
                                let _e336 = b;
                                let _e337 = q;
                                let _e338 = r;
                                let _e340 = r;
                                let _e343 = glt_getFromColor(clamp(_e337, _e338.xy, _e340.zw));
                                let _e344 = fromW;
                                c = mix(_e336, _e343, vec4(_e344));
                                let _e347 = c;
                                let _e348 = q;
                                let _e349 = dir;
                                let _e350 = len;
                                let _e351 = w;
                                let _e355 = r;
                                let _e357 = r;
                                let _e360 = glt_getToColor(clamp((_e348 + (_e349 * (_e350 + _e351))), _e355.xy, _e357.zw));
                                let _e361 = toW;
                                c = mix(_e347, _e360, vec4(_e361));
                            }
                        }
                    }
                    let _e364 = color;
                    let _e365 = c;
                    let _e366 = inside;
                    color = (_e364 + (_e365 * _e366));
                    let _e369 = cover;
                    let _e370 = inside;
                    cover = (_e369 + _e370);
                }
            }
        }
        continuing {
            let _e82 = i_4;
            i_4 = (_e82 + 1i);
        }
    }
    let _e372 = color;
    let _e373 = cover;
    color = (_e372 / vec4(max(_e373, 1f)));
    let _e378 = cover;
    cover = min(_e378, 1f);
    let _e388 = shade;
    let _e390 = open;
    let _e393 = (vec3<f32>(0.96f, 0.95f, 0.91f) * (1f - ((glt_shadow * _e388) * _e390)));
    bg = vec4<f32>(_e393.x, _e393.y, _e393.z, 1f);
    let _e404 = color;
    let _e405 = bg;
    let _e407 = cover;
    return (_e404 + (_e405 * (1f - _e407)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
