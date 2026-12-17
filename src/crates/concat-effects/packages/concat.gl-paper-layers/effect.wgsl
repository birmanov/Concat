// SPDX-License-Identifier: MIT
// PaperLayers from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_layers: i32 = 5i;

const glt_colorful: f32 = 0.7f;

const glt_shadow: f32 = 0.6f;

const glt_paper: vec4<f32> = vec4<f32>(0.97f, 0.94f, 0.88f, 1f);

const glt_MAX_LAYERS: f32 = 8f;

const glt_STACKED: f32 = 0.74f;

const glt_SLIDE: f32 = 0.2f;

const glt_LIFT: f32 = 3f;

const glt_SHADOW: vec2<f32> = vec2<f32>(0.012f, -0.018f);

const glt_CUT: f32 = 0.012f;

const glt_SHADOW_CUT: f32 = 0.05f;

const glt_BLUR: f32 = 0.004f;

const glt_SHADOW_BLUR: f32 = 0.01f;

const glt_EDGE: f32 = 0.0015f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_luma(c: vec4<f32>) -> f32 {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e19 = c_1;
    return dot(_e19.xyz, vec3<f32>(0.299f, 0.587f, 0.114f));
}

fn glt_plHash(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e19 = p_5;
    p3_ = fract((vec3<f32>(_e19.xyx) * 0.1031f));
    let _e26 = p3_;
    let _e27 = p3_;
    let _e28 = p3_;
    p3_ = (_e26 + vec3(dot(_e27, (_e28.yzx + vec3(33.33f)))));
    let _e36 = p3_;
    let _e38 = p3_;
    let _e41 = p3_;
    return fract(((_e36.x + _e38.y) * _e41.z));
}

fn glt_grain(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e19 = p_7;
    i = floor(_e19);
    let _e22 = p_7;
    f = fract(_e22);
    let _e25 = f;
    let _e26 = f;
    let _e30 = f;
    f = ((_e25 * _e26) * (vec2(3f) - (2f * _e30)));
    let _e35 = i;
    let _e36 = glt_plHash(_e35);
    let _e37 = i;
    let _e42 = glt_plHash((_e37 + vec2<f32>(1f, 0f)));
    let _e43 = f;
    let _e46 = i;
    let _e51 = glt_plHash((_e46 + vec2<f32>(0f, 1f)));
    let _e52 = i;
    let _e57 = glt_plHash((_e52 + vec2<f32>(1f, 1f)));
    let _e58 = f;
    let _e61 = f;
    return mix(mix(_e36, _e42, _e43.x), mix(_e51, _e57, _e58.x), _e61.y);
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e21 = v_1;
    let _e23 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e21 - (floor((_e21 / _e23)) * _e23)))));
}

fn glt_softLuma(p_8: vec2<f32>, c_2: vec4<f32>, radius: f32, aspect: vec2<f32>) -> f32 {
    var p_9: vec2<f32>;
    var c_3: vec4<f32>;
    var radius_1: f32;
    var aspect_1: vec2<f32>;
    var r: vec2<f32>;
    var l: f32;

    p_9 = p_8;
    c_3 = c_2;
    radius_1 = radius;
    aspect_1 = aspect;
    let _e25 = radius_1;
    let _e26 = aspect_1;
    r = (vec2(_e25) / _e26);
    let _e30 = c_3;
    let _e31 = glt_luma(_e30);
    l = _e31;
    let _e33 = l;
    let _e34 = p_9;
    let _e35 = r;
    let _e41 = glt_mirror((_e34 + (_e35 * vec2<f32>(0f, 1f))));
    let _e42 = glt_getToColor(_e41);
    let _e43 = glt_luma(_e42);
    l = (_e33 + _e43);
    let _e45 = l;
    let _e46 = p_9;
    let _e47 = r;
    let _e54 = glt_mirror((_e46 + (_e47 * vec2<f32>(0.866f, -0.5f))));
    let _e55 = glt_getToColor(_e54);
    let _e56 = glt_luma(_e55);
    l = (_e45 + _e56);
    let _e58 = l;
    let _e59 = p_9;
    let _e60 = r;
    let _e68 = glt_mirror((_e59 + (_e60 * vec2<f32>(-0.866f, -0.5f))));
    let _e69 = glt_getToColor(_e68);
    let _e70 = glt_luma(_e69);
    l = (_e58 + _e70);
    let _e72 = l;
    return (_e72 / 4f);
}

fn glt_cut(k: f32, n: f32, l_1: f32, soft: f32) -> f32 {
    var k_1: f32;
    var n_1: f32;
    var l_2: f32;
    var soft_1: f32;
    var thr: f32;

    k_1 = k;
    n_1 = n;
    l_2 = l_1;
    soft_1 = soft;
    let _e25 = k_1;
    if (_e25 < 0.5f) {
        return 1f;
    }
    let _e29 = k_1;
    let _e30 = n_1;
    thr = (_e29 / _e30);
    let _e33 = thr;
    let _e34 = soft_1;
    let _e36 = thr;
    let _e37 = soft_1;
    let _e39 = l_2;
    return smoothstep((_e33 - _e34), (_e36 + _e37), _e39);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var n_2: f32 = 5f;
    var sh: f32 = 0.6f;
    var aspect_2: vec2<f32>;
    var shadowOffset: vec2<f32>;
    var toPhoto: f32;
    var rest: vec4<f32>;
    var restLuma: f32 = 0f;
    var restShadowColor: vec4<f32> = vec4(0f);
    var restShadow: f32 = 0f;
    var n1_: f32;
    var slide: f32;
    var spacing: f32;
    var ps: vec2<f32>;
    var color: vec4<f32>;
    var k_2: f32 = 0f;
    var t: f32;
    var e: f32;
    var lift: f32;
    var q: vec2<f32>;
    var so: vec2<f32>;
    var src: vec4<f32>;
    var l_3: f32;
    var ls: f32;
    var shadowAlpha: f32;
    var cs: vec4<f32>;
    var m: f32;
    var s: f32;
    var level: f32;
    var plain: vec3<f32>;
    var tinted: vec3<f32>;
    var sheet: vec3<f32>;

    uv_1 = uv;
    let _e30 = glt_ratio;
    aspect_2 = vec2<f32>(_e30, 1f);
    let _e34 = aspect_2;
    shadowOffset = (glt_SHADOW / _e34);
    let _e41 = glt_progress;
    toPhoto = smoothstep(0.71000004f, 1f, _e41);
    let _e44 = uv_1;
    let _e45 = glt_getToColor(_e44);
    rest = _e45;
    let _e54 = n_2;
    n1_ = (_e54 - 1f);
    let _e61 = n1_;
    slide = min(glt_SLIDE, (1.48f / (_e61 + 2f)));
    let _e67 = slide;
    let _e69 = n1_;
    spacing = ((glt_STACKED - _e67) / _e69);
    let _e72 = glt_progress;
    let _e73 = slide;
    if (_e72 >= _e73) {
        {
            let _e75 = uv_1;
            let _e76 = rest;
            let _e77 = aspect_2;
            let _e78 = glt_softLuma(_e75, _e76, glt_BLUR, _e77);
            restLuma = _e78;
            let _e79 = uv_1;
            let _e80 = shadowOffset;
            ps = (_e79 - _e80);
            let _e83 = ps;
            let _e84 = glt_mirror(_e83);
            let _e85 = glt_getToColor(_e84);
            restShadowColor = _e85;
            let _e86 = ps;
            let _e87 = restShadowColor;
            let _e88 = aspect_2;
            let _e89 = glt_softLuma(_e86, _e87, glt_SHADOW_BLUR, _e88);
            restShadow = _e89;
        }
    }
    let _e90 = uv_1;
    let _e91 = glt_getFromColor(_e90);
    color = _e91;
    loop {
        let _e95 = k_2;
        if !((_e95 < glt_MAX_LAYERS)) {
            break;
        }
        {
            let _e101 = k_2;
            let _e102 = n_2;
            if (_e101 < _e102) {
                {
                    let _e104 = glt_progress;
                    let _e105 = k_2;
                    let _e106 = spacing;
                    let _e109 = slide;
                    t = clamp(((_e104 - (_e105 * _e106)) / _e109), 0f, 1f);
                    let _e115 = t;
                    if (_e115 > 0f) {
                        {
                            let _e120 = t;
                            let _e123 = t;
                            let _e127 = t;
                            e = (1f - (((1f - _e120) * (1f - _e123)) * (1f - _e127)));
                            let _e135 = t;
                            lift = (1f - smoothstep(0.5f, 1f, _e135));
                            let _e139 = uv_1;
                            let _e145 = lift;
                            q = (((_e139 - vec2(0.5f)) / vec2((1f + (0.03f * _e145)))) + vec2(0.5f));
                            let _e155 = q;
                            let _e158 = e;
                            q.y = (_e155.y - ((1f - _e158) * 1.15f));
                            let _e163 = shadowOffset;
                            let _e165 = lift;
                            so = (_e163 * (1f + (glt_LIFT * _e165)));
                            let _e170 = rest;
                            src = _e170;
                            let _e172 = restLuma;
                            l_3 = _e172;
                            let _e174 = restShadow;
                            ls = _e174;
                            let _e176 = restShadowColor;
                            shadowAlpha = _e176.w;
                            let _e179 = t;
                            if (_e179 < 1f) {
                                {
                                    let _e182 = q;
                                    let _e183 = glt_mirror(_e182);
                                    let _e184 = glt_getToColor(_e183);
                                    src = _e184;
                                    let _e185 = q;
                                    let _e186 = src;
                                    let _e187 = aspect_2;
                                    let _e188 = glt_softLuma(_e185, _e186, glt_BLUR, _e187);
                                    l_3 = _e188;
                                    let _e189 = q;
                                    let _e190 = so;
                                    let _e192 = glt_mirror((_e189 - _e190));
                                    let _e193 = glt_getToColor(_e192);
                                    cs = _e193;
                                    let _e195 = q;
                                    let _e196 = so;
                                    let _e198 = cs;
                                    let _e199 = aspect_2;
                                    let _e200 = glt_softLuma((_e195 - _e196), _e198, glt_SHADOW_BLUR, _e199);
                                    ls = _e200;
                                    let _e201 = cs;
                                    shadowAlpha = _e201.w;
                                }
                            }
                            let _e203 = k_2;
                            let _e204 = n_2;
                            let _e205 = l_3;
                            let _e206 = glt_cut(_e203, _e204, _e205, glt_CUT);
                            let _e207 = src;
                            let _e212 = q;
                            m = ((_e206 * _e207.w) * smoothstep(-0.0015f, glt_EDGE, _e212.y));
                            let _e217 = k_2;
                            let _e218 = n_2;
                            let _e219 = ls;
                            let _e220 = glt_cut(_e217, _e218, _e219, glt_SHADOW_CUT);
                            let _e221 = shadowAlpha;
                            let _e225 = q;
                            let _e227 = so;
                            s = ((_e220 * _e221) * smoothstep(-0.0015f, glt_EDGE, (_e225.y - _e227.y)));
                            let _e233 = color;
                            let _e235 = color;
                            let _e238 = sh;
                            let _e240 = toPhoto;
                            let _e245 = lift;
                            let _e249 = s;
                            let _e252 = m;
                            let _e256 = (_e235.xyz * (1f - ((((_e238 * (1f - _e240)) * (0.7f - (0.35f * _e245))) * _e249) * (1f - _e252))));
                            color.x = _e256.x;
                            color.y = _e256.y;
                            color.z = _e256.z;
                            let _e265 = k_2;
                            let _e267 = n1_;
                            level = (0.25f + ((0.75f * _e265) / _e267));
                            let _e277 = level;
                            plain = (vec3<f32>(0.97f, 0.94f, 0.88f) * _e277);
                            let _e280 = level;
                            let _e282 = src;
                            let _e284 = src;
                            let _e285 = glt_luma(_e284);
                            tinted = clamp((vec3(_e280) + (1.25f * (_e282.xyz - vec3(_e285)))), vec3(0f), vec3(1f));
                            let _e297 = plain;
                            let _e298 = tinted;
                            sheet = mix(_e297, _e298, vec3(0.63f));
                            let _e308 = sheet;
                            let _e311 = q;
                            let _e312 = aspect_2;
                            let _e316 = k_2;
                            let _e321 = glt_grain((((_e311 * _e312) * 160f) + vec2((_e316 * 37f))));
                            sheet = (_e308 * (0.975f + (0.05f * _e321)));
                            let _e325 = color;
                            let _e326 = sheet;
                            let _e336 = m;
                            color = mix(_e325, vec4<f32>(_e326.x, _e326.y, _e326.z, 1f), vec4(_e336));
                        }
                    }
                }
            }
        }
        continuing {
            let _e98 = k_2;
            k_2 = (_e98 + 1f);
        }
    }
    let _e339 = color;
    let _e340 = rest;
    let _e341 = toPhoto;
    return mix(_e339, _e340, vec4(_e341));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
