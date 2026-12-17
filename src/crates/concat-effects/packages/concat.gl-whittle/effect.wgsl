// SPDX-License-Identifier: MIT
// Whittle from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_cuts: i32 = 5i;

const glt_score: vec4<f32> = vec4<f32>(1f, 0.97f, 0.9f, 0.85f);

const glt_shadow: vec4<f32> = vec4<f32>(0f, 0f, 0f, 0.45f);

const glt_AA: f32 = 0.0018f;

const glt_SCORE_TIME: f32 = 0.075f;

const glt_LIFT: f32 = 0.025f;

const glt_GAP: f32 = 0.012f;

const glt_SHADOW_OFFSET: vec2<f32> = vec2<f32>(0.014f, -0.022f);

const glt_SHADOW_BLUR: f32 = 0.03f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_normalOf(k: f32) -> vec2<f32> {
    var k_1: f32;
    var a: f32;

    k_1 = k;
    let _e14 = k_1;
    a = ((_e14 * 2.39996f) + 0.7f);
    let _e20 = a;
    let _e22 = a;
    return vec2<f32>(cos(_e20), sin(_e22));
}

fn glt_offsetOf(k_2: f32, n: f32, r: f32) -> f32 {
    var k_3: f32;
    var n_1: f32;
    var r_1: f32;

    k_3 = k_2;
    n_1 = n;
    r_1 = r;
    let _e19 = r_1;
    let _e24 = k_3;
    let _e25 = n_1;
    let _e33 = k_3;
    return (((0.42f * _e19) * (0.35f + (0.65f * (1f - (_e24 / _e25))))) * (0.8f + (0.2f * fract((_e33 * 0.618f)))));
}

fn glt_boxDistance(q: vec2<f32>) -> f32 {
    var q_1: vec2<f32>;
    var d: vec2<f32>;

    q_1 = q;
    let _e14 = q_1;
    let _e17 = glt_ratio;
    d = (abs(_e14) - (0.5f * vec2<f32>(_e17, 1f)));
    let _e23 = d;
    let _e28 = d;
    let _e30 = d;
    return (length(max(_e23, vec2(0f))) + min(max(_e28.x, _e30.y), 0f));
}

fn glt_pieceDistance(q_2: vec2<f32>, k_4: i32, nc: i32, n_2: f32, r_2: f32) -> f32 {
    var q_3: vec2<f32>;
    var k_5: i32;
    var nc_1: i32;
    var n_3: f32;
    var r_3: f32;
    var sd: f32;
    var m: i32 = 0i;
    var fm: f32;

    q_3 = q_2;
    k_5 = k_4;
    nc_1 = nc;
    n_3 = n_2;
    r_3 = r_2;
    let _e22 = q_3;
    let _e23 = glt_boxDistance(_e22);
    sd = _e23;
    loop {
        let _e27 = m;
        if !((_e27 < 6i)) {
            break;
        }
        {
            let _e34 = m;
            let _e35 = k_5;
            if (_e34 >= _e35) {
                break;
            }
            let _e37 = m;
            fm = f32(_e37);
            let _e40 = sd;
            let _e41 = q_3;
            let _e42 = fm;
            let _e43 = glt_normalOf(_e42);
            let _e45 = fm;
            let _e46 = n_3;
            let _e47 = r_3;
            let _e48 = glt_offsetOf(_e45, _e46, _e47);
            sd = max(_e40, (dot(_e41, _e43) - _e48));
        }
        continuing {
            let _e31 = m;
            m = (_e31 + 1i);
        }
    }
    let _e51 = k_5;
    let _e52 = nc_1;
    if (_e51 < _e52) {
        let _e54 = sd;
        let _e55 = k_5;
        let _e57 = n_3;
        let _e58 = r_3;
        let _e59 = glt_offsetOf(f32(_e55), _e57, _e58);
        let _e60 = q_3;
        let _e61 = k_5;
        let _e63 = glt_normalOf(f32(_e61));
        sd = max(_e54, (_e59 - dot(_e60, _e63)));
    }
    let _e67 = sd;
    return _e67;
}

fn glt_slideDir(k_6: f32, nk: vec2<f32>) -> vec2<f32> {
    var k_7: f32;
    var nk_1: vec2<f32>;
    var local: f32;

    k_7 = k_6;
    nk_1 = nk;
    let _e16 = nk_1;
    let _e19 = nk_1;
    let _e22 = k_7;
    if ((_e22 - (floor((_e22 / 2f)) * 2f)) < 0.5f) {
        local = 1f;
    } else {
        local = -1f;
    }
    let _e34 = local;
    return (vec2<f32>(-(_e16.y), _e19.x) * _e34);
}

fn glt_startOf(k_8: f32, n_4: f32) -> f32 {
    var k_9: f32;
    var n_5: f32;

    k_9 = k_8;
    n_5 = n_4;
    let _e17 = k_9;
    let _e20 = n_5;
    return (0.08f + ((_e17 * 0.92f) / (_e20 + 2.2f)));
}

fn glt_slideOf(k_10: f32, n_6: f32) -> f32 {
    var k_11: f32;
    var n_7: f32;

    k_11 = k_10;
    n_7 = n_6;
    let _e16 = glt_progress;
    let _e17 = k_11;
    let _e18 = n_7;
    let _e19 = glt_startOf(_e17, _e18);
    let _e21 = n_7;
    return clamp((((_e16 - _e19) * (_e21 + 2.2f)) / 2.0240002f), 0f, 1f);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var P: vec2<f32>;
    var nc_2: i32 = 5i;
    var n_8: f32;
    var r_4: f32;
    var travel: f32;
    var c: vec4<f32>;
    var k_12: i32 = 6i;
    var fk: f32;
    var last: bool;
    var local_1: f32;
    var nk_2: vec2<f32>;
    var dk: vec2<f32>;
    var g: f32;
    var lift: f32;
    var local_2: vec2<f32>;
    var shift: vec2<f32>;
    var scale: f32;
    var Q: vec2<f32>;
    var S: vec2<f32>;
    var blur: f32;
    var sh: f32;
    var cover: f32;
    var col: vec4<f32>;
    var m_1: i32;
    var fm_1: f32;
    var nm: vec2<f32>;
    var dm: vec2<f32>;
    var run: f32;
    var head: f32;
    var behind: f32;
    var drawn: f32;
    var e: f32;
    var line: f32;
    var tip: f32;

    uv_1 = uv;
    let _e14 = uv_1;
    let _e18 = glt_ratio;
    P = ((_e14 - vec2(0.5f)) * vec2<f32>(_e18, 1f));
    let _e30 = nc_2;
    n_8 = f32(_e30);
    let _e33 = glt_ratio;
    let _e37 = glt_ratio;
    r_4 = (min(_e33, 1f) + (0.25f * abs((_e37 - 1f))));
    let _e44 = glt_ratio;
    travel = (length(vec2<f32>(_e44, 1f)) + 0.1f);
    let _e51 = uv_1;
    let _e52 = glt_getToColor(_e51);
    c = _e52;
    loop {
        let _e56 = k_12;
        if !((_e56 >= 0i)) {
            break;
        }
        {
            let _e63 = k_12;
            let _e64 = nc_2;
            if (_e63 > _e64) {
                continue;
            }
            let _e66 = k_12;
            fk = f32(_e66);
            let _e69 = k_12;
            let _e70 = nc_2;
            last = (_e69 == _e70);
            let _e73 = last;
            if _e73 {
                let _e74 = fk;
                local_1 = (_e74 - 1f);
            } else {
                let _e77 = fk;
                local_1 = _e77;
            }
            let _e79 = local_1;
            let _e80 = glt_normalOf(_e79);
            nk_2 = _e80;
            let _e82 = fk;
            let _e83 = nk_2;
            let _e84 = glt_slideDir(_e82, _e83);
            dk = _e84;
            let _e86 = fk;
            let _e87 = n_8;
            let _e88 = glt_slideOf(_e86, _e87);
            g = _e88;
            let _e90 = g;
            if (_e90 >= 1f) {
                continue;
            }
            let _e95 = g;
            lift = smoothstep(0f, 0.35f, _e95);
            let _e98 = dk;
            let _e99 = travel;
            let _e101 = g;
            let _e103 = g;
            let _e105 = g;
            let _e107 = last;
            if _e107 {
                local_2 = vec2(0f);
            } else {
                let _e110 = nk_2;
                let _e112 = lift;
                local_2 = ((_e110 * glt_GAP) * _e112);
            }
            let _e115 = local_2;
            shift = (((((_e98 * _e99) * _e101) * _e103) * _e105) + _e115);
            let _e119 = lift;
            let _e122 = g;
            scale = (1f + ((glt_LIFT * _e119) * (1f - _e122)));
            let _e127 = P;
            let _e128 = shift;
            let _e130 = scale;
            Q = ((_e127 - _e128) / vec2(_e130));
            let _e134 = P;
            let _e135 = shift;
            let _e137 = lift;
            let _e140 = scale;
            S = (((_e134 - _e135) - (glt_SHADOW_OFFSET * _e137)) / vec2(_e140));
            let _e144 = lift;
            if (_e144 > 0f) {
                {
                    let _e148 = lift;
                    blur = (glt_SHADOW_BLUR * (0.3f + _e148));
                    let _e152 = lift;
                    let _e154 = blur;
                    let _e156 = blur;
                    let _e157 = S;
                    let _e158 = k_12;
                    let _e159 = nc_2;
                    let _e160 = n_8;
                    let _e161 = r_4;
                    let _e162 = glt_pieceDistance(_e157, _e158, _e159, _e160, _e161);
                    sh = (_e152 * (1f - smoothstep(-(_e154), _e156, _e162)));
                    let _e167 = c;
                    let _e169 = c;
                    let _e182 = sh;
                    let _e185 = mix(_e169.xyz, vec3<f32>(0f, 0f, 0f), vec3((0.45f * _e182)));
                    c.x = _e185.x;
                    c.y = _e185.y;
                    c.z = _e185.z;
                }
            }
            let _e193 = Q;
            let _e194 = k_12;
            let _e195 = nc_2;
            let _e196 = n_8;
            let _e197 = r_4;
            let _e198 = glt_pieceDistance(_e193, _e194, _e195, _e196, _e197);
            cover = clamp((0.5f - ((_e198 - glt_AA) / glt_AA)), 0f, 1f);
            let _e206 = cover;
            if (_e206 <= 0f) {
                continue;
            }
            let _e209 = Q;
            let _e210 = glt_ratio;
            let _e222 = glt_getFromColor(clamp(((_e209 / vec2<f32>(_e210, 1f)) + vec2(0.5f)), vec2(0f), vec2(1f)));
            col = _e222;
            m_1 = 0i;
            loop {
                let _e226 = m_1;
                if !((_e226 < 6i)) {
                    break;
                }
                {
                    let _e233 = m_1;
                    let _e234 = k_12;
                    let _e236 = m_1;
                    let _e237 = nc_2;
                    if ((_e233 > _e234) || (_e236 >= _e237)) {
                        break;
                    }
                    let _e240 = m_1;
                    fm_1 = f32(_e240);
                    let _e243 = fm_1;
                    let _e244 = glt_normalOf(_e243);
                    nm = _e244;
                    let _e246 = fm_1;
                    let _e247 = nm;
                    let _e248 = glt_slideDir(_e246, _e247);
                    dm = _e248;
                    let _e250 = glt_progress;
                    let _e251 = fm_1;
                    let _e252 = n_8;
                    let _e253 = glt_startOf(_e251, _e252);
                    run = clamp((((_e250 - _e253) + glt_SCORE_TIME) / glt_SCORE_TIME), 0f, 1f);
                    let _e264 = run;
                    let _e267 = dm;
                    let _e269 = glt_ratio;
                    head = (mix(-1f, 1f, _e264) * ((0.5f * dot(abs(_e267), vec2<f32>(_e269, 1f))) + 0.02f));
                    let _e278 = head;
                    let _e279 = Q;
                    let _e280 = dm;
                    behind = (_e278 - dot(_e279, _e280));
                    let _e285 = behind;
                    let _e294 = fm_1;
                    let _e295 = n_8;
                    let _e296 = glt_slideOf(_e294, _e295);
                    drawn = (clamp((0.5f + (_e285 / glt_AA)), 0f, 1f) * (1f - smoothstep(0f, 0.25f, _e296)));
                    let _e301 = Q;
                    let _e302 = nm;
                    let _e304 = fm_1;
                    let _e305 = n_8;
                    let _e306 = r_4;
                    let _e307 = glt_offsetOf(_e304, _e305, _e306);
                    e = abs((dot(_e301, _e302) - _e307));
                    let _e311 = e;
                    let _e317 = e;
                    line = (exp((-(_e311) / 0.0016f)) + (0.3f * exp((-(_e317) / 0.008f))));
                    let _e325 = behind;
                    let _e326 = e;
                    let _e333 = run;
                    let _e340 = run;
                    tip = ((exp((-(length(vec2<f32>(_e325, _e326))) / 0.012f)) * min((_e333 * 20f), 1f)) * (1f - _e340));
                    let _e344 = col;
                    let _e346 = col;
                    let _e359 = drawn;
                    let _e361 = line;
                    let _e364 = behind;
                    let _e374 = tip;
                    let _e381 = mix(_e346.xyz, vec3<f32>(1f, 0.97f, 0.9f), vec3(clamp(((0.85f * _e359) * ((_e361 * (0.6f + (0.4f * exp((-(max(_e364, 0f)) * 3f))))) + _e374)), 0f, 1f)));
                    col.x = _e381.x;
                    col.y = _e381.y;
                    col.z = _e381.z;
                }
                continuing {
                    let _e230 = m_1;
                    m_1 = (_e230 + 1i);
                }
            }
            let _e388 = c;
            let _e389 = col;
            let _e390 = cover;
            c = mix(_e388, _e389, vec4(_e390));
        }
        continuing {
            let _e60 = k_12;
            k_12 = (_e60 - 1i);
        }
    }
    let _e393 = c;
    return _e393;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
