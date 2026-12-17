// SPDX-License-Identifier: MIT
// BeadUp from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_holes: f32 = 2.5f;

const glt_rim: f32 = 0.026f;

const glt_gloss: f32 = 0.7f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_fold(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e10 = p_5;
    let _e12 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e10 - (floor((_e10 / _e12)) * _e12)))));
}

fn glt_hash3_(p_6: vec2<f32>) -> vec3<f32> {
    var p_7: vec2<f32>;
    var p3_: vec3<f32>;

    p_7 = p_6;
    let _e8 = p_7;
    p3_ = fract((vec3<f32>(_e8.xyx) * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e18 = p3_;
    let _e19 = p3_;
    let _e20 = p3_;
    p3_ = (_e18 + vec3(dot(_e19, (_e20.yzx + vec3(33.33f)))));
    let _e28 = p3_;
    let _e30 = p3_;
    let _e33 = p3_;
    return fract(((_e28.xxy + _e30.yzz) * _e33.zyx));
}

fn glt_liquid(x: vec2<f32>, p_8: f32) -> vec2<f32> {
    var x_1: vec2<f32>;
    var p_9: f32;
    var cs: f32 = 0.4f;
    var w: f32;
    var cell: vec2<f32>;
    var d1_: f32 = 1000f;
    var d2_: f32 = 1000f;
    var c1_: vec2<f32> = vec2(0f);
    var c2_: vec2<f32> = vec2<f32>(1f, 0f);
    var s1_: f32 = 0f;
    var s2_: f32 = 0f;
    var hRim: f32 = 0f;
    var j: i32 = -2i;
    var i: i32;
    var n: vec2<f32>;
    var h: vec3<f32>;
    var c: vec2<f32>;
    var age: f32;
    var d: f32;
    var wh: f32;
    var e: f32;
    var meet: f32;
    var axis: vec2<f32>;
    var local: f32;
    var along: f32;
    var lambda: f32;
    var k: f32;
    var db: f32;
    var beading: f32;
    var dry: f32;
    var wr: f32;
    var rb: f32;
    var hRidge: f32;
    var hBead: f32;
    var local_1: f32;
    var local_2: f32;
    var inside: f32;

    x_1 = x;
    p_9 = p_8;
    let _e18 = cs;
    w = clamp(glt_rim, 0.001f, (0.15f * _e18));
    let _e22 = x_1;
    let _e23 = cs;
    cell = floor((_e22 / vec2(_e23)));
    loop {
        let _e48 = j;
        if !((_e48 <= 2i)) {
            break;
        }
        {
            i = -2i;
            loop {
                let _e58 = i;
                if !((_e58 <= 2i)) {
                    break;
                }
                {
                    let _e65 = cell;
                    let _e66 = i;
                    let _e68 = j;
                    n = (_e65 + vec2<f32>(f32(_e66), f32(_e68)));
                    let _e73 = n;
                    let _e77 = glt_hash3_((_e73 + vec2(17f)));
                    h = _e77;
                    let _e79 = n;
                    let _e84 = h;
                    let _e91 = cs;
                    c = (((_e79 + vec2(0.5f)) + (0.75f * (_e84.xy - vec2(0.5f)))) * _e91);
                    let _e94 = p_9;
                    let _e96 = h;
                    age = (_e94 - (0.28f * _e96.z));
                    let _e101 = age;
                    if (_e101 <= 0f) {
                        continue;
                    }
                    let _e104 = x_1;
                    let _e105 = c;
                    let _e109 = cs;
                    let _e111 = age;
                    let _e117 = p_9;
                    d = ((length((_e104 - _e105)) - ((2.3f * _e109) * _e111)) - (0.6f * smoothstep(0.6f, 1f, _e117)));
                    let _e122 = w;
                    let _e125 = age;
                    wh = (_e122 * smoothstep(0f, 0.06f, _e125));
                    let _e129 = hRim;
                    let _e130 = wh;
                    let _e131 = wh;
                    let _e133 = d;
                    let _e134 = wh;
                    let _e136 = d;
                    let _e137 = wh;
                    hRim = max(_e129, sqrt(max(((_e130 * _e131) - ((_e133 - _e134) * (_e136 - _e137))), 0f)));
                    let _e145 = d;
                    let _e146 = d1_;
                    if (_e145 < _e146) {
                        {
                            let _e148 = d1_;
                            d2_ = _e148;
                            let _e149 = c1_;
                            c2_ = _e149;
                            let _e150 = s1_;
                            s2_ = _e150;
                            let _e151 = d;
                            d1_ = _e151;
                            let _e152 = c;
                            c1_ = _e152;
                            let _e153 = h;
                            s1_ = _e153.x;
                        }
                    } else {
                        let _e155 = d;
                        let _e156 = d2_;
                        if (_e155 < _e156) {
                            {
                                let _e158 = d;
                                d2_ = _e158;
                                let _e159 = c;
                                c2_ = _e159;
                                let _e160 = h;
                                s2_ = _e160.x;
                            }
                        }
                    }
                }
                continuing {
                    let _e62 = i;
                    i = (_e62 + 1i);
                }
            }
        }
        continuing {
            let _e52 = j;
            j = (_e52 + 1i);
        }
    }
    let _e162 = hRim;
    let _e164 = d1_;
    hRim = (_e162 * step(0f, _e164));
    let _e167 = d2_;
    if (_e167 > 100f) {
        let _e170 = d1_;
        let _e171 = hRim;
        return vec2<f32>(_e170, _e171);
    }
    let _e174 = d2_;
    let _e175 = d1_;
    e = (0.5f * (_e174 - _e175));
    let _e181 = d1_;
    let _e182 = d2_;
    let _e186 = w;
    meet = clamp((1f - ((0.5f * (_e181 + _e182)) / (2f * _e186))), 0f, 1f);
    let _e194 = c2_;
    let _e195 = c1_;
    axis = normalize((_e194 - _e195));
    let _e199 = axis;
    let _e200 = axis;
    if (_e200.x < 0f) {
        local = -1f;
    } else {
        local = 1f;
    }
    let _e208 = local;
    axis = (_e199 * _e208);
    let _e210 = x_1;
    let _e212 = c1_;
    let _e213 = c2_;
    let _e217 = axis;
    let _e220 = axis;
    along = dot((_e210 - (0.5f * (_e212 + _e213))), vec2<f32>(-(_e217.y), _e220.x));
    let _e226 = w;
    lambda = (6.5f * _e226);
    let _e229 = along;
    let _e230 = lambda;
    let _e232 = s1_;
    let _e234 = s2_;
    k = (((_e229 / _e230) + _e232) + _e234);
    let _e237 = e;
    let _e238 = k;
    let _e242 = lambda;
    db = length(vec2<f32>(_e237, ((fract(_e238) - 0.5f) * _e242)));
    let _e249 = p_9;
    beading = smoothstep(0.4f, 0.62f, _e249);
    let _e255 = p_9;
    dry = (1f - smoothstep(0.62f, 0.97f, _e255));
    let _e259 = w;
    let _e260 = meet;
    let _e264 = beading;
    wr = ((_e259 * sqrt(_e260)) * (1f - _e264));
    let _e269 = w;
    let _e273 = beading;
    let _e276 = dry;
    rb = (((1.55f * _e269) * smoothstep(0f, 1f, _e273)) * _e276);
    let _e279 = wr;
    let _e280 = wr;
    let _e282 = e;
    let _e283 = e;
    hRidge = sqrt(max(((_e279 * _e280) - (_e282 * _e283)), 0f));
    let _e290 = rb;
    let _e291 = rb;
    let _e293 = db;
    let _e294 = db;
    hBead = sqrt(max(((_e290 * _e291) - (_e293 * _e294)), 0f));
    let _e301 = d1_;
    let _e302 = wr;
    if (_e302 > 0f) {
        let _e305 = wr;
        let _e306 = e;
        local_1 = (_e305 - _e306);
    } else {
        local_1 = -1f;
    }
    let _e311 = local_1;
    let _e312 = rb;
    if (_e312 > 0f) {
        let _e315 = rb;
        let _e316 = db;
        local_2 = (_e315 - _e316);
    } else {
        local_2 = -1f;
    }
    let _e321 = local_2;
    inside = max(_e301, max(_e311, _e321));
    let _e325 = inside;
    let _e326 = hRim;
    let _e327 = hRidge;
    let _e328 = hBead;
    return vec2<f32>(_e325, max(_e326, max(_e327, _e328)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_10: f32;
    var asp: vec2<f32>;
    var x_2: vec2<f32>;
    var L: vec2<f32>;
    var px: f32 = 0.0015f;
    var cover: f32;
    var to: vec4<f32>;
    var eps: f32 = 0.002f;
    var g: vec2<f32>;
    var n_1: vec3<f32>;
    var off: vec2<f32>;
    var img: vec4<f32>;
    var light: vec3<f32> = vec3<f32>(-0.45112923f, 0.5513802f, 0.7017566f);
    var hv: vec3<f32>;
    var diffuse: f32;
    var spec: f32;
    var side: f32;
    var c_1: vec3<f32>;
    var wet: vec4<f32>;

    uv_1 = uv;
    let _e8 = glt_progress;
    p_10 = _e8;
    let _e10 = glt_ratio;
    asp = vec2<f32>(_e10, 1f);
    let _e14 = uv_1;
    let _e15 = asp;
    x_2 = (_e14 * _e15);
    let _e18 = x_2;
    let _e19 = p_10;
    let _e20 = glt_liquid(_e18, _e19);
    L = _e20;
    let _e24 = L;
    let _e26 = px;
    cover = clamp(((_e24.x / _e26) + 0.5f), 0f, 1f);
    let _e34 = uv_1;
    let _e35 = glt_getToColor(_e34);
    to = _e35;
    let _e37 = to;
    let _e39 = to;
    let _e48 = p_10;
    let _e55 = L;
    let _e61 = L;
    let _e67 = (_e39.xyz * (1f - (((0.126f * (1f - smoothstep(0.8f, 0.98f, _e48))) * (1f - smoothstep(0f, 0.012f, -(_e55.x)))) * step(_e61.x, 0f))));
    to.x = _e67.x;
    to.y = _e67.y;
    to.z = _e67.z;
    let _e74 = cover;
    if (_e74 <= 0f) {
        let _e77 = to;
        return _e77;
    }
    let _e80 = x_2;
    let _e81 = eps;
    let _e85 = p_10;
    let _e86 = glt_liquid((_e80 + vec2<f32>(_e81, 0f)), _e85);
    let _e88 = L;
    let _e91 = x_2;
    let _e93 = eps;
    let _e96 = p_10;
    let _e97 = glt_liquid((_e91 + vec2<f32>(0f, _e93)), _e96);
    let _e99 = L;
    let _e103 = eps;
    g = (vec2<f32>((_e86.y - _e88.y), (_e97.y - _e99.y)) / vec2(_e103));
    let _e107 = g;
    g = clamp(_e107, vec2(-6f), vec2(6f));
    let _e114 = g;
    let _e115 = -(_e114);
    n_1 = normalize(vec3<f32>(_e115.x, _e115.y, 1f));
    let _e122 = g;
    let _e123 = L;
    off = (((_e122 * _e123.y) * 0.5f) * glt_gloss);
    let _e130 = x_2;
    let _e131 = off;
    let _e133 = asp;
    let _e135 = glt_fold(((_e130 + _e131) / _e133));
    let _e136 = glt_getFromColor(_e135);
    img = _e136;
    let _e149 = light;
    hv = normalize((_e149 + vec3<f32>(0f, 0f, 1f)));
    let _e157 = n_1;
    let _e158 = light;
    let _e160 = light;
    diffuse = (dot(_e157, _e158) - _e160.z);
    let _e164 = n_1;
    let _e165 = hv;
    let _e171 = hv;
    spec = max((pow(max(dot(_e164, _e165), 0f), 60f) - pow(_e171.z, 60f)), 0f);
    let _e180 = n_1;
    side = pow((1f - _e180.z), 3f);
    let _e186 = img;
    let _e192 = diffuse;
    let _e200 = side;
    let _e204 = spec;
    c_1 = (((_e186.xyz * (1f + (0.315f * _e192))) * (1f - (0.35f * _e200))) + vec3((glt_gloss * _e204)));
    let _e209 = c_1;
    let _e217 = L;
    c_1 = (_e209 * (1f - (0.24499999f * (1f - smoothstep(0f, 0.004f, _e217.x)))));
    let _e224 = c_1;
    let _e225 = img;
    wet = vec4<f32>(_e224.x, _e224.y, _e224.z, _e225.w);
    let _e232 = to;
    let _e233 = wet;
    let _e234 = cover;
    return mix(_e232, _e233, vec4(_e234));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
