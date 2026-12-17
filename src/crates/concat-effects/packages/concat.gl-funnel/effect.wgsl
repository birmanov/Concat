// SPDX-License-Identifier: MIT
// Funnel from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_target_: f32 = 0.7f;

const glt_curvature: f32 = 0.8f;

const glt_shadow: f32 = 0.5f;

const glt_NECK: f32 = 0.04f;

const glt_OVERSHOOT: f32 = 0.03f;

const glt_EDGE: f32 = 0.0015f;

const glt_SOFT: f32 = 0.06f;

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
    var t: f32;
    var f: f32;
    var slide: f32;
    var r: f32;
    var nh: f32;
    var tx: f32;
    var c: f32 = 0.8f;
    var q: f32;
    var w: f32;
    var dw: f32;
    var L: f32;
    var R: f32;
    var dL: f32;
    var dR: f32;
    var v: f32;
    var e: f32;
    var local: f32;
    var left: f32;
    var local_1: f32;
    var right: f32;
    var cov: f32;
    var img: vec4<f32> = vec4(0f);
    var s: f32 = 0.5f;
    var width: f32;
    var src: vec2<f32>;
    var across: f32;
    var bg: vec4<f32>;
    var ox: f32;
    var oy: f32;
    var dist: f32;

    uv_1 = uv;
    let _e12 = glt_progress;
    t = _e12;
    let _e18 = t;
    let _e21 = t;
    let _e25 = t;
    f = smoothstep(0f, 1f, (1f - (((1f - _e18) * (1f - _e21)) * (1f - _e25))));
    let _e34 = t;
    let _e36 = t;
    let _e40 = t;
    slide = (((1.03f * _e34) * _e36) * (1.5f - (0.5f * _e40)));
    let _e45 = glt_ratio;
    r = max(_e45, 0.0001f);
    let _e52 = r;
    nh = (0.02f / _e52);
    let _e55 = nh;
    let _e57 = nh;
    tx = clamp(glt_target_, _e55, (1f - _e57));
    let _e66 = uv_1;
    q = clamp(_e66.y, 0f, 1f);
    let _e72 = q;
    let _e73 = q;
    let _e74 = q;
    let _e78 = q;
    let _e82 = c;
    w = mix(_e72, ((_e73 * _e74) * (3f - (2f * _e78))), _e82);
    let _e87 = q;
    let _e90 = q;
    let _e93 = c;
    dw = mix(1f, ((6f * _e87) * (1f - _e90)), _e93);
    let _e96 = f;
    let _e97 = tx;
    let _e98 = nh;
    let _e101 = w;
    L = (_e96 * mix((_e97 - _e98), 0f, _e101));
    let _e106 = f;
    let _e108 = tx;
    let _e109 = nh;
    let _e112 = w;
    R = (1f - (_e106 * (1f - mix((_e108 + _e109), 1f, _e112))));
    let _e118 = f;
    let _e120 = tx;
    let _e121 = nh;
    let _e124 = dw;
    dL = ((-(_e118) * (_e120 - _e121)) * _e124);
    let _e127 = f;
    let _e129 = tx;
    let _e131 = nh;
    let _e134 = dw;
    dR = ((_e127 * ((1f - _e129) - _e131)) * _e134);
    let _e137 = uv_1;
    let _e139 = slide;
    v = (_e137.y + _e139);
    let _e144 = t;
    e = ((glt_EDGE * min(1f, (10f * _e144))) + 0.000001f);
    let _e151 = L;
    if (_e151 > 0f) {
        let _e154 = uv_1;
        let _e156 = L;
        let _e158 = r;
        let _e161 = dL;
        let _e162 = dL;
        let _e164 = r;
        let _e166 = r;
        local = (((_e154.x - _e156) * _e158) / sqrt((1f + (((_e161 * _e162) * _e164) * _e166))));
    } else {
        local = 1f;
    }
    let _e173 = local;
    left = _e173;
    let _e175 = R;
    if (_e175 < 1f) {
        let _e178 = R;
        let _e179 = uv_1;
        let _e182 = r;
        let _e185 = dR;
        let _e186 = dR;
        let _e188 = r;
        let _e190 = r;
        local_1 = (((_e178 - _e179.x) * _e182) / sqrt((1f + (((_e185 * _e186) * _e188) * _e190))));
    } else {
        local_1 = 1f;
    }
    let _e197 = local_1;
    right = _e197;
    let _e199 = left;
    let _e200 = right;
    let _e203 = v;
    let _e206 = e;
    cov = clamp(((min(min(_e199, _e200), (1f - _e203)) / _e206) + 0.5f), 0f, 1f);
    let _e222 = cov;
    if (_e222 > 0f) {
        {
            let _e225 = R;
            let _e226 = L;
            width = (_e225 - _e226);
            let _e229 = uv_1;
            let _e231 = L;
            let _e233 = width;
            let _e235 = v;
            src = clamp(vec2<f32>(((_e229.x - _e231) / _e233), _e235), vec2(0f), vec2(1f));
            let _e243 = src;
            let _e244 = glt_getFromColor(_e243);
            img = _e244;
            let _e246 = src;
            across = ((2f * _e246.x) - 1f);
            let _e252 = img;
            let _e254 = img;
            let _e257 = s;
            let _e259 = width;
            let _e263 = across;
            let _e265 = across;
            let _e269 = w;
            let _e275 = (_e254.xyz * (1f - ((_e257 * (1f - _e259)) * (((0.5f * _e263) * _e265) + (0.3f * (1f - _e269))))));
            img.x = _e275.x;
            img.y = _e275.y;
            img.z = _e275.z;
            let _e282 = cov;
            if (_e282 >= 1f) {
                let _e285 = img;
                return _e285;
            }
        }
    }
    let _e286 = uv_1;
    let _e287 = glt_getToColor(_e286);
    bg = _e287;
    let _e289 = L;
    let _e290 = uv_1;
    let _e293 = uv_1;
    let _e295 = R;
    let _e298 = r;
    ox = (max((_e289 - _e290.x), (_e293.x - _e295)) * _e298);
    let _e301 = uv_1;
    let _e304 = slide;
    oy = (_e301.y - (1f - _e304));
    let _e308 = ox;
    let _e309 = oy;
    dist = length(max(vec2<f32>(_e308, _e309), vec2(0f)));
    let _e316 = bg;
    let _e318 = bg;
    let _e321 = s;
    let _e324 = f;
    let _e327 = t;
    let _e332 = dist;
    let _e337 = (_e318.xyz * (1f - ((((_e321 * 0.6f) * _e324) * (1f - _e327)) * (1f - smoothstep(0f, glt_SOFT, _e332)))));
    bg.x = _e337.x;
    bg.y = _e337.y;
    bg.z = _e337.z;
    let _e344 = bg;
    let _e345 = img;
    let _e346 = cov;
    return mix(_e344, _e345, vec4(_e346));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
