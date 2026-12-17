// SPDX-License-Identifier: MIT
// GooeyWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_blobs: f32 = 5f;

const glt_smoothness: f32 = 0.5f;

const glt_highlight: vec4<f32> = vec4<f32>(1f, 1f, 1f, 0.7f);

const glt_shadow: vec4<f32> = vec4<f32>(0f, 0f, 0f, 0.3f);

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
    let _e9 = p_5;
    p3_ = fract((vec3<f32>(_e9.xyx) * 0.1031f));
    let _e16 = p3_;
    let _e17 = p3_;
    let _e18 = p3_;
    p3_ = (_e16 + vec3(dot(_e17, (_e18.yzx + vec3(33.33f)))));
    let _e26 = p3_;
    let _e28 = p3_;
    let _e31 = p3_;
    return fract(((_e26.x + _e28.y) * _e31.z));
}

fn glt_fold(p_6: vec2<f32>) -> vec2<f32> {
    var p_7: vec2<f32>;

    p_7 = p_6;
    let _e11 = p_7;
    let _e13 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e11 - (floor((_e11 / _e13)) * _e13)))));
}

fn glt_blob(cell: vec2<f32>, rStart: f32, rEnd: f32) -> vec3<f32> {
    var cell_1: vec2<f32>;
    var rStart_1: f32;
    var rEnd_1: f32;
    var c: vec2<f32>;
    var t0_: f32;
    var s: f32;
    var pop: f32;
    var r: f32;

    cell_1 = cell;
    rStart_1 = rStart;
    rEnd_1 = rEnd;
    let _e13 = cell_1;
    let _e18 = cell_1;
    let _e22 = glt_hash((_e18 + vec2(0.5f)));
    let _e23 = cell_1;
    let _e27 = glt_hash((_e23 + vec2(41.3f)));
    c = ((_e13 + vec2(0.5f)) + (0.7f * (vec2<f32>(_e22, _e27) - vec2(0.5f))));
    let _e37 = cell_1;
    let _e41 = glt_hash((_e37 + vec2(17.9f)));
    t0_ = (0.02f + (0.43f * _e41));
    let _e45 = glt_progress;
    let _e46 = t0_;
    let _e49 = t0_;
    s = clamp(((_e45 - _e46) / (1f - _e49)), 0f, 1f);
    let _e56 = glt_progress;
    let _e57 = t0_;
    pop = clamp(((_e56 - _e57) / 0.12f), 0f, 1f);
    let _e67 = pop;
    let _e70 = pop;
    let _e74 = pop;
    pop = (1f - (((1f - _e67) * (1f - _e70)) * (1f - _e74)));
    let _e78 = rStart_1;
    let _e80 = pop;
    let _e82 = rEnd_1;
    let _e85 = s;
    let _e87 = s;
    r = (mix(_e78, 0.18f, _e80) + (((_e82 - 0.18f) * _e85) * sqrt(_e87)));
    let _e92 = r;
    let _e94 = pop;
    let _e100 = s;
    let _e103 = pop;
    r = (_e92 + (((0.05f * sin((_e94 * 9f))) * (1f - _e100)) * _e103));
    let _e106 = r;
    let _e107 = c;
    return vec3<f32>(_e106, _e107.x, _e107.y);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var n: f32 = 5f;
    var cellSize: f32;
    var q: vec2<f32>;
    var base: vec2<f32>;
    var k: f32 = 0.145f;
    var w: f32 = 0.16f;
    var rStart_2: f32;
    var rEnd_2: f32;
    var m: f32 = 1000f;
    var sum: f32 = 0f;
    var grad: vec2<f32> = vec2(0f);
    var rNear: f32 = 0f;
    var j: i32 = -3i;
    var i: i32;
    var b: vec3<f32>;
    var dq: vec2<f32>;
    var l: f32;
    var dist: f32;
    var g: vec2<f32>;
    var scale: f32;
    var wt: f32;
    var d: f32;
    var aa: f32;
    var inside: f32;
    var h: f32;
    var settle: f32;
    var tilt: f32;
    var nrm: vec3<f32>;
    var halfway: vec3<f32> = vec3<f32>(-0.16829647f, 0.21638118f, 0.9616941f);
    var spec: f32;
    var shade: f32;
    var to: vec4<f32>;
    var t2_: f32;
    var gloss: f32;
    var from_: vec4<f32>;
    var sh: f32;

    uv_1 = uv;
    let _e16 = glt_ratio;
    let _e19 = n;
    cellSize = (max(_e16, 1f) / _e19);
    let _e22 = uv_1;
    let _e24 = glt_ratio;
    let _e26 = uv_1;
    let _e29 = cellSize;
    q = (vec2<f32>((_e22.x * _e24), _e26.y) / vec2(_e29));
    let _e33 = q;
    base = floor(_e33);
    let _e46 = k;
    rStart_2 = -((0.03f + (4f * _e46)));
    let _e55 = w;
    rEnd_2 = ((1.2020816f + _e55) + 0.05f);
    loop {
        let _e72 = j;
        if !((_e72 <= 3i)) {
            break;
        }
        {
            i = -3i;
            loop {
                let _e82 = i;
                if !((_e82 <= 3i)) {
                    break;
                }
                {
                    let _e89 = base;
                    let _e90 = i;
                    let _e92 = j;
                    let _e96 = rStart_2;
                    let _e97 = rEnd_2;
                    let _e98 = glt_blob((_e89 + vec2<f32>(f32(_e90), f32(_e92))), _e96, _e97);
                    b = _e98;
                    let _e100 = q;
                    let _e101 = b;
                    dq = (_e100 - _e101.yz);
                    let _e105 = dq;
                    l = length(_e105);
                    let _e108 = l;
                    let _e109 = b;
                    dist = (_e108 - _e109.x);
                    let _e113 = dq;
                    let _e114 = l;
                    g = (_e113 / vec2(max(_e114, 0.0001f)));
                    let _e120 = dist;
                    let _e121 = m;
                    if (_e120 < _e121) {
                        {
                            let _e123 = dist;
                            let _e124 = m;
                            let _e126 = k;
                            scale = exp(((_e123 - _e124) / _e126));
                            let _e130 = sum;
                            let _e131 = scale;
                            sum = ((_e130 * _e131) + 1f);
                            let _e135 = grad;
                            let _e136 = scale;
                            let _e138 = g;
                            grad = ((_e135 * _e136) + _e138);
                            let _e140 = dist;
                            m = _e140;
                            let _e141 = b;
                            rNear = _e141.x;
                        }
                    } else {
                        {
                            let _e143 = m;
                            let _e144 = dist;
                            let _e146 = k;
                            wt = exp(((_e143 - _e144) / _e146));
                            let _e150 = sum;
                            let _e151 = wt;
                            sum = (_e150 + _e151);
                            let _e153 = grad;
                            let _e154 = wt;
                            let _e155 = g;
                            grad = (_e153 + (_e154 * _e155));
                        }
                    }
                }
                continuing {
                    let _e86 = i;
                    i = (_e86 + 1i);
                }
            }
        }
        continuing {
            let _e76 = j;
            j = (_e76 + 1i);
        }
    }
    let _e158 = m;
    let _e159 = k;
    let _e160 = sum;
    d = (_e158 - (_e159 * log(_e160)));
    let _e165 = grad;
    let _e166 = sum;
    grad = (_e165 / vec2(_e166));
    let _e170 = n;
    aa = ((0.012f * _e170) / 5f);
    let _e176 = aa;
    let _e178 = aa;
    let _e179 = d;
    inside = (1f - smoothstep(-(_e176), _e178, _e179));
    let _e183 = d;
    let _e185 = w;
    h = clamp((-(_e183) / _e185), 0f, 1f);
    let _e194 = glt_progress;
    settle = (1f - smoothstep(0.45f, 0.85f, _e194));
    let _e199 = h;
    let _e202 = h;
    let _e205 = settle;
    tilt = (((1f - _e199) * (1f - _e202)) * _e205);
    let _e208 = grad;
    let _e209 = tilt;
    let _e212 = ((_e208 * _e209) * 3f);
    nrm = normalize(vec3<f32>(_e212.x, _e212.y, 1f));
    let _e240 = nrm;
    let _e241 = halfway;
    let _e247 = settle;
    spec = (pow(max(dot(_e240, _e241), 0f), 200f) * _e247);
    let _e251 = tilt;
    let _e254 = grad;
    shade = (1f - (_e251 * (0.25f + (0.3f * clamp((dot(_e254, vec2<f32>(0.6f, -0.8f)) + 0.3f), 0f, 1f)))));
    let _e270 = uv_1;
    let _e271 = grad;
    let _e272 = tilt;
    let _e276 = cellSize;
    let _e278 = glt_ratio;
    let _e283 = glt_fold((_e270 - ((((_e271 * _e272) * 0.01f) * _e276) / vec2<f32>(_e278, 1f))));
    let _e284 = glt_getToColor(_e283);
    to = _e284;
    let _e286 = tilt;
    let _e287 = tilt;
    t2_ = (_e286 * _e287);
    let _e291 = t2_;
    let _e293 = t2_;
    gloss = ((0.3f * _e291) * _e293);
    let _e296 = to;
    let _e298 = to;
    let _e300 = shade;
    let _e308 = spec;
    let _e309 = gloss;
    let _e321 = mix((_e298.xyz * _e300), vec3<f32>(1f, 1f, 1f), vec3((clamp((_e308 + _e309), 0f, 1f) * 0.7f)));
    to.x = _e321.x;
    to.y = _e321.y;
    to.z = _e321.z;
    let _e328 = uv_1;
    let _e329 = glt_getFromColor(_e328);
    from_ = _e329;
    let _e339 = d;
    let _e347 = rNear;
    sh = ((0.3f * (1f - smoothstep(0f, 0.15f, (_e339 + 0.03f)))) * smoothstep(0f, 0.3f, _e347));
    let _e351 = from_;
    let _e353 = from_;
    let _e361 = sh;
    let _e363 = mix(_e353.xyz, vec3<f32>(0f, 0f, 0f), vec3(_e361));
    from_.x = _e363.x;
    from_.y = _e363.y;
    from_.z = _e363.z;
    let _e370 = from_;
    let _e371 = to;
    let _e372 = inside;
    return mix(_e370, _e371, vec4(_e372));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
