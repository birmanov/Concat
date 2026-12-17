// SPDX-License-Identifier: MIT
// Vortex from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_grid: i32 = 24i;

const glt_center: vec2<f32> = vec2<f32>(0.5f, 0.5f);

const glt_spin: f32 = 1f;

const glt_randomness: f32 = 0.2f;

const glt_GROUPS: i32 = 24i;

const glt_DURATION: f32 = 0.25f;

const glt_AA: f32 = 0.0015f;

const glt_TAU: f32 = 6.2831855f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(n: vec2<f32>) -> f32 {
    var n_1: vec2<f32>;

    n_1 = n;
    let _e13 = n_1;
    return fract((sin(dot(_e13, vec2<f32>(12.9898f, 78.233f))) * 43758.547f));
}

fn glt_groupOf(n_2: vec2<f32>, h: f32, c: vec2<f32>, maxR: f32) -> i32 {
    var n_3: vec2<f32>;
    var h_1: f32;
    var c_1: vec2<f32>;
    var maxR_1: f32;
    var r: f32;
    var key: f32;

    n_3 = n_2;
    h_1 = h;
    c_1 = c;
    maxR_1 = maxR;
    let _e19 = n_3;
    let _e23 = h_1;
    let _e25 = c_1;
    let _e29 = maxR_1;
    r = min((length((((_e19 + vec2(0.5f)) * _e23) - _e25)) / (0.85f * _e29)), 1f);
    let _e35 = r;
    let _e36 = r;
    let _e39 = n_3;
    let _e40 = glt_hash(_e39);
    key = clamp(mix((_e35 * sqrt(_e36)), _e40, 0.2f), 0f, 0.9999f);
    let _e50 = key;
    return i32(floor((_e50 * 24f)));
}

fn glt_flight(g: i32) -> f32 {
    var g_1: i32;
    var delay: f32;

    g_1 = g;
    let _e13 = g_1;
    delay = ((f32(_e13) / 24f) * 0.75f);
    let _e23 = glt_progress;
    let _e24 = delay;
    return clamp(((_e23 - _e24) / glt_DURATION), 0f, 1f);
}

fn glt_premultiplied(c_2: vec4<f32>) -> vec4<f32> {
    var c_3: vec4<f32>;

    c_3 = c_2;
    let _e13 = c_3;
    let _e15 = c_3;
    let _e17 = (_e13.xyz * _e15.w);
    let _e18 = c_3;
    return vec4<f32>(_e17.x, _e17.y, _e17.z, _e18.w);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var aspect: vec2<f32>;
    var p_4: vec2<f32>;
    var c_4: vec2<f32>;
    var maxR_2: f32;
    var local: i32;
    var h_2: f32;
    var reach: f32;
    var n0_: vec2<f32>;
    var k: f32;
    var local_1: vec4<f32>;
    var local_2: vec4<f32>;
    var col: vec4<f32>;
    var k_1: i32 = 0i;
    var g_2: i32;
    var s: f32;
    var e: f32;
    var angle: f32;
    var push: f32;
    var size: f32;
    var ca: f32;
    var sa: f32;
    var rot: mat2x2<f32>;
    var u: vec2<f32>;
    var ru: f32;
    var local_3: vec2<f32>;
    var guess: vec2<f32>;
    var ng: vec2<f32>;
    var j: i32;
    var i: i32;
    var n_4: vec2<f32>;
    var home: vec2<f32>;
    var rel: vec2<f32>;
    var rr: f32;
    var local_4: vec2<f32>;
    var dir: vec2<f32>;
    var pos: vec2<f32>;
    var tumble: f32;
    var ct: f32;
    var st: f32;
    var d: vec2<f32>;
    var edge: f32;
    var cov: f32;
    var src: vec2<f32>;
    var piece: vec4<f32>;
    var local_5: vec4<f32>;

    uv_1 = uv;
    let _e13 = glt_ratio;
    aspect = vec2<f32>(_e13, 1f);
    let _e17 = uv_1;
    let _e18 = aspect;
    p_4 = (_e17 * _e18);
    let _e21 = aspect;
    c_4 = (glt_center * _e21);
    let _e24 = c_4;
    let _e26 = c_4;
    let _e27 = glt_ratio;
    let _e33 = c_4;
    let _e39 = c_4;
    let _e40 = aspect;
    maxR_2 = max(max(length(_e24), length((_e26 - vec2<f32>(_e27, 0f)))), max(length((_e33 - vec2<f32>(0f, 1f))), length((_e39 - _e40))));
    if false {
        local = 1i;
    } else {
        local = glt_grid;
    }
    let _e52 = local;
    h_2 = (1f / f32(_e52));
    let _e57 = maxR_2;
    reach = (0.7f * _e57);
    let _e60 = p_4;
    let _e61 = h_2;
    n0_ = floor((_e60 / vec2(_e61)));
    let _e68 = n0_;
    let _e69 = h_2;
    let _e70 = c_4;
    let _e71 = maxR_2;
    let _e72 = glt_groupOf(_e68, _e69, _e70, _e71);
    let _e73 = glt_flight(_e72);
    k = smoothstep(0f, 0.05f, _e73);
    let _e76 = k;
    if (_e76 <= 0f) {
        let _e79 = uv_1;
        let _e80 = glt_getFromColor(_e79);
        let _e81 = glt_premultiplied(_e80);
        local_2 = _e81;
    } else {
        let _e82 = k;
        if (_e82 >= 1f) {
            let _e85 = uv_1;
            let _e86 = glt_getToColor(_e85);
            let _e87 = glt_premultiplied(_e86);
            local_1 = _e87;
        } else {
            let _e88 = uv_1;
            let _e89 = glt_getFromColor(_e88);
            let _e90 = glt_premultiplied(_e89);
            let _e91 = uv_1;
            let _e92 = glt_getToColor(_e91);
            let _e93 = glt_premultiplied(_e92);
            let _e94 = k;
            local_1 = mix(_e90, _e93, vec4(_e94));
        }
        let _e98 = local_1;
        local_2 = _e98;
    }
    let _e100 = local_2;
    col = _e100;
    loop {
        let _e104 = k_1;
        if !((_e104 < glt_GROUPS)) {
            break;
        }
        {
            let _e113 = k_1;
            g_2 = (23i - _e113);
            let _e116 = g_2;
            let _e117 = glt_flight(_e116);
            s = _e117;
            let _e119 = s;
            let _e122 = s;
            if ((_e119 <= 0f) || (_e122 >= 1f)) {
                continue;
            }
            let _e126 = s;
            let _e127 = s;
            e = (_e126 * _e127);
            let _e133 = e;
            let _e139 = g_2;
            angle = (((6.2831855f * _e133) * 2f) / (1f + ((6f * f32(_e139)) / 24f)));
            let _e148 = reach;
            let _e149 = e;
            let _e151 = s;
            push = ((_e148 * _e149) * _e151);
            let _e157 = s;
            let _e163 = s;
            let _e164 = s;
            let _e166 = s;
            size = ((1f + (0.35f * sin((3.1415927f * _e157)))) * (1f - ((_e163 * _e164) * _e166)));
            let _e171 = angle;
            ca = cos(_e171);
            let _e174 = angle;
            sa = sin(_e174);
            let _e177 = ca;
            let _e178 = sa;
            let _e179 = sa;
            let _e181 = ca;
            rot = mat2x2<f32>(vec2<f32>(_e177, _e178), vec2<f32>(-(_e179), _e181));
            let _e186 = p_4;
            let _e187 = c_4;
            let _e189 = rot;
            u = ((_e186 - _e187) * _e189);
            let _e192 = u;
            ru = length(_e192);
            let _e195 = c_4;
            let _e196 = ru;
            if (_e196 > 0f) {
                let _e199 = u;
                let _e200 = ru;
                local_3 = (_e199 / vec2(_e200));
            } else {
                local_3 = vec2(0f);
            }
            let _e206 = local_3;
            let _e207 = ru;
            let _e208 = push;
            guess = (_e195 + (_e206 * max((_e207 - _e208), 0f)));
            let _e215 = guess;
            let _e216 = h_2;
            ng = floor((_e215 / vec2(_e216)));
            j = -1i;
            loop {
                let _e224 = j;
                if !((_e224 <= 1i)) {
                    break;
                }
                {
                    i = -1i;
                    loop {
                        let _e234 = i;
                        if !((_e234 <= 1i)) {
                            break;
                        }
                        {
                            let _e241 = ng;
                            let _e242 = i;
                            let _e244 = j;
                            n_4 = (_e241 + vec2<f32>(f32(_e242), f32(_e244)));
                            let _e249 = n_4;
                            let _e250 = h_2;
                            let _e251 = c_4;
                            let _e252 = maxR_2;
                            let _e253 = glt_groupOf(_e249, _e250, _e251, _e252);
                            let _e254 = g_2;
                            if (_e253 != _e254) {
                                continue;
                            }
                            let _e256 = n_4;
                            let _e260 = h_2;
                            home = ((_e256 + vec2(0.5f)) * _e260);
                            let _e263 = home;
                            let _e264 = c_4;
                            rel = (_e263 - _e264);
                            let _e267 = rel;
                            rr = length(_e267);
                            let _e270 = rr;
                            if (_e270 > 0f) {
                                let _e273 = rel;
                                let _e274 = rr;
                                local_4 = (_e273 / vec2(_e274));
                            } else {
                                local_4 = vec2(0f);
                            }
                            let _e280 = local_4;
                            dir = _e280;
                            let _e282 = c_4;
                            let _e283 = rot;
                            let _e284 = dir;
                            let _e285 = rr;
                            let _e286 = push;
                            pos = (_e282 + (_e283 * (_e284 * (_e285 + _e286))));
                            let _e292 = angle;
                            let _e293 = n_4;
                            let _e297 = glt_hash((_e293 + vec2(17f)));
                            let _e302 = e;
                            tumble = (_e292 + ((((_e297 - 0.5f) * 3f) * _e302) * 1f));
                            let _e309 = tumble;
                            ct = cos(_e309);
                            let _e312 = tumble;
                            st = sin(_e312);
                            let _e315 = p_4;
                            let _e316 = pos;
                            let _e318 = ct;
                            let _e319 = st;
                            let _e320 = st;
                            let _e322 = ct;
                            let _e327 = size;
                            d = (((_e315 - _e316) * mat2x2<f32>(vec2<f32>(_e318, _e319), vec2<f32>(-(_e320), _e322))) / vec2(max(_e327, 0.0001f)));
                            let _e334 = h_2;
                            let _e336 = d;
                            let _e339 = d;
                            edge = ((0.5f * _e334) - max(abs(_e336.x), abs(_e339.y)));
                            let _e345 = edge;
                            let _e346 = size;
                            cov = clamp((((_e345 * _e346) / 0.003f) + 0.5f), 0f, 1f);
                            let _e358 = home;
                            let _e359 = d;
                            src = (_e358 + _e359);
                            let _e362 = cov;
                            let _e365 = src;
                            let _e370 = src;
                            let _e375 = src;
                            let _e377 = glt_ratio;
                            let _e380 = src;
                            if (((((_e362 <= 0f) || (_e365.x < 0f)) || (_e370.y < 0f)) || (_e375.x > _e377)) || (_e380.y > 1f)) {
                                continue;
                            }
                            let _e385 = src;
                            let _e386 = aspect;
                            let _e388 = glt_getFromColor((_e385 / _e386));
                            let _e389 = glt_premultiplied(_e388);
                            let _e390 = cov;
                            piece = (_e389 * _e390);
                            let _e393 = piece;
                            let _e394 = col;
                            let _e396 = piece;
                            col = (_e393 + (_e394 * (1f - _e396.w)));
                        }
                        continuing {
                            let _e238 = i;
                            i = (_e238 + 1i);
                        }
                    }
                }
                continuing {
                    let _e228 = j;
                    j = (_e228 + 1i);
                }
            }
        }
        continuing {
            let _e107 = k_1;
            k_1 = (_e107 + 1i);
        }
    }
    let _e401 = col;
    if (_e401.w > 0f) {
        let _e405 = col;
        let _e407 = col;
        let _e410 = (_e405.xyz / vec3(_e407.w));
        let _e411 = col;
        local_5 = vec4<f32>(_e410.x, _e410.y, _e410.z, _e411.w);
    } else {
        local_5 = vec4(0f);
    }
    let _e420 = local_5;
    return _e420;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
