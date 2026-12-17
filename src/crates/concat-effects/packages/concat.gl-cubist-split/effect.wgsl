// SPDX-License-Identifier: MIT
// CubistSplit from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_facets: f32 = 6f;

const glt_tilt: f32 = 0.35f;

const glt_warmth: f32 = 0.24f;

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
    var bell: f32;
    var env: f32;
    var grid: vec2<f32>;
    var p_6: vec2<f32>;
    var baseCell: vec2<f32>;
    var local: vec2<f32>;
    var d1_: f32 = 10f;
    var d2_: f32 = 10f;
    var bestSite: vec2<f32> = vec2(0f);
    var bestRand: vec2<f32> = vec2(0f);
    var y: i32 = -1i;
    var x: i32;
    var neighbor: vec2<f32>;
    var cell: vec2<f32>;
    var rnd: vec2<f32>;
    var site: vec2<f32>;
    var d: f32;
    var planeCenter: vec2<f32>;
    var rnd2_: vec2<f32>;
    var angle: f32;
    var slide: vec2<f32>;
    var planeScale: f32;
    var ca: f32;
    var sa: f32;
    var rel: vec2<f32>;
    var rotRel: vec2<f32>;
    var facetUv: vec2<f32>;
    var swapStart: f32;
    var planeSwap: f32;
    var facetCol: vec4<f32>;
    var warmTone: vec3<f32> = vec3<f32>(1.1f, 0.96f, 0.8f);
    var coolTone: vec3<f32> = vec3<f32>(0.8f, 0.92f, 1.06f);
    var facetTint: vec3<f32>;
    var planeShade: f32;
    var rgb: vec3<f32>;
    var edgeSeam: f32;

    uv_1 = uv;
    let _e9 = glt_progress;
    let _e12 = glt_progress;
    bell = ((4f * _e9) * (1f - _e12));
    let _e16 = bell;
    let _e19 = bell;
    env = (_e16 * (0.7f + (0.3f * _e19)));
    let _e24 = glt_ratio;
    grid = vec2<f32>((glt_facets * _e24), glt_facets);
    let _e28 = uv_1;
    let _e29 = grid;
    p_6 = (_e28 * _e29);
    let _e32 = p_6;
    baseCell = floor(_e32);
    let _e35 = p_6;
    local = fract(_e35);
    loop {
        let _e51 = y;
        if !((_e51 <= 1i)) {
            break;
        }
        {
            x = -1i;
            loop {
                let _e61 = x;
                if !((_e61 <= 1i)) {
                    break;
                }
                {
                    let _e68 = x;
                    let _e70 = y;
                    neighbor = vec2<f32>(f32(_e68), f32(_e70));
                    let _e74 = baseCell;
                    let _e75 = neighbor;
                    cell = (_e74 + _e75);
                    let _e78 = cell;
                    let _e79 = glt_hash22_(_e78);
                    rnd = _e79;
                    let _e81 = neighbor;
                    let _e86 = rnd;
                    site = ((_e81 + vec2(0.15f)) + (0.7f * _e86));
                    let _e90 = local;
                    let _e91 = site;
                    d = length((_e90 - _e91));
                    let _e95 = d;
                    let _e96 = d1_;
                    if (_e95 < _e96) {
                        {
                            let _e98 = d1_;
                            d2_ = _e98;
                            let _e99 = d;
                            d1_ = _e99;
                            let _e100 = cell;
                            let _e105 = rnd;
                            bestSite = ((_e100 + vec2(0.15f)) + (0.7f * _e105));
                            let _e108 = rnd;
                            bestRand = _e108;
                        }
                    } else {
                        let _e109 = d;
                        let _e110 = d2_;
                        if (_e109 < _e110) {
                            {
                                let _e112 = d;
                                d2_ = _e112;
                            }
                        }
                    }
                }
                continuing {
                    let _e65 = x;
                    x = (_e65 + 1i);
                }
            }
        }
        continuing {
            let _e55 = y;
            y = (_e55 + 1i);
        }
    }
    let _e113 = bestSite;
    let _e114 = grid;
    planeCenter = (_e113 / _e114);
    let _e117 = bestSite;
    let _e122 = glt_hash22_((floor(_e117) + vec2(17.3f)));
    rnd2_ = _e122;
    let _e124 = bestRand;
    let _e131 = env;
    angle = ((((_e124.x - 0.5f) * 2f) * glt_tilt) * _e131);
    let _e134 = bestRand;
    let _e140 = env;
    slide = (((_e134 - vec2(0.5f)) * 0.22f) * _e140);
    let _e144 = rnd2_;
    let _e150 = env;
    planeScale = (1f + (((_e144.x - 0.5f) * 0.28f) * _e150));
    let _e154 = angle;
    ca = cos(_e154);
    let _e157 = angle;
    sa = sin(_e157);
    let _e160 = uv_1;
    let _e161 = planeCenter;
    let _e163 = glt_ratio;
    rel = ((_e160 - _e161) * vec2<f32>(_e163, 1f));
    let _e168 = ca;
    let _e169 = rel;
    let _e172 = sa;
    let _e173 = rel;
    let _e177 = sa;
    let _e178 = rel;
    let _e181 = ca;
    let _e182 = rel;
    let _e187 = glt_ratio;
    rotRel = (vec2<f32>(((_e168 * _e169.x) - (_e172 * _e173.y)), ((_e177 * _e178.x) + (_e181 * _e182.y))) / vec2<f32>(_e187, 1f));
    let _e192 = planeCenter;
    let _e193 = rotRel;
    let _e194 = planeScale;
    let _e197 = slide;
    facetUv = clamp(((_e192 + (_e193 * _e194)) + _e197), vec2(0f), vec2(1f));
    let _e206 = bestRand;
    swapStart = (0.15f + (_e206.y * 0.35f));
    let _e212 = swapStart;
    let _e213 = swapStart;
    let _e216 = glt_progress;
    planeSwap = smoothstep(_e212, (_e213 + 0.35f), _e216);
    let _e219 = facetUv;
    let _e220 = glt_getFromColor(_e219);
    let _e221 = facetUv;
    let _e222 = glt_getToColor(_e221);
    let _e223 = planeSwap;
    facetCol = mix(_e220, _e222, vec4(_e223));
    let _e237 = coolTone;
    let _e238 = warmTone;
    let _e240 = rnd2_;
    facetTint = mix(_e237, _e238, vec3(step(0.5f, _e240.y)));
    let _e247 = rel;
    let _e248 = ca;
    let _e249 = sa;
    let _e258 = env;
    planeShade = (1f + (clamp((dot(_e247, vec2<f32>(_e248, _e249)) * 1.4f), -0.18f, 0.18f) * _e258));
    let _e262 = facetCol;
    let _e264 = facetCol;
    let _e266 = facetTint;
    let _e268 = planeShade;
    let _e273 = env;
    rgb = mix(_e262.xyz, ((_e264.xyz * _e266) * _e268), vec3((0.528f * _e273)));
    let _e280 = d2_;
    let _e281 = d1_;
    let _e284 = env;
    edgeSeam = (smoothstep(0.045f, 0f, (_e280 - _e281)) * _e284);
    let _e287 = rgb;
    let _e288 = rgb;
    let _e295 = facetCol;
    let _e299 = edgeSeam;
    rgb = mix(_e287, ((_e288 * 0.6f) + (vec3<f32>(0.1f, 0.09f, 0.07f) * _e295.w)), vec3((_e299 * 0.72f)));
    let _e304 = rgb;
    let _e305 = facetCol;
    return vec4<f32>(_e304.x, _e304.y, _e304.z, _e305.w);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
