// SPDX-License-Identifier: MIT
// Bullseyes from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_count: f32 = 4f;

const glt_split: f32 = 0.45f;

const glt_spread: f32 = 0.5f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash12_(v: vec2<f32>) -> f32 {
    var v_1: vec2<f32>;
    var v3_: vec3<f32>;

    v_1 = v;
    let _e8 = v_1;
    v3_ = fract((vec3<f32>(_e8.xyx) * 0.1031f));
    let _e15 = v3_;
    let _e16 = v3_;
    let _e17 = v3_;
    v3_ = (_e15 + vec3(dot(_e16, (_e17.yzx + vec3(33.33f)))));
    let _e25 = v3_;
    let _e27 = v3_;
    let _e30 = v3_;
    return fract(((_e25.x + _e27.y) * _e30.z));
}

fn glt_metric(q: vec2<f32>, kind: f32) -> f32 {
    var q_1: vec2<f32>;
    var kind_1: f32;

    q_1 = q;
    kind_1 = kind;
    let _e10 = q_1;
    q_1 = abs(_e10);
    let _e12 = kind_1;
    if (_e12 < 0.45f) {
        let _e15 = q_1;
        return (length(_e15) / 1.4143f);
    }
    let _e19 = kind_1;
    if (_e19 < 0.75f) {
        let _e22 = q_1;
        let _e24 = q_1;
        return max(_e22.x, _e24.y);
    }
    let _e28 = q_1;
    let _e30 = q_1;
    return (0.5f * (_e28.x + _e30.y));
}

fn glt_premultiplied(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e8 = c_1;
    let _e10 = c_1;
    let _e12 = (_e8.xyz * _e10.w);
    let _e13 = c_1;
    return vec4<f32>(_e12.x, _e12.y, _e12.z, _e13.w);
}

fn glt_flatColor(c_2: vec2<f32>, e: vec2<f32>, incoming: bool) -> vec4<f32> {
    var c_3: vec2<f32>;
    var e_1: vec2<f32>;
    var incoming_1: bool;
    var s: vec4<f32> = vec4(0f);
    var i: i32 = 0i;
    var local: f32;
    var local_1: f32;
    var st: vec2<f32>;
    var local_2: vec4<f32>;

    c_3 = c_2;
    e_1 = e;
    incoming_1 = incoming;
    loop {
        let _e17 = i;
        if !((_e17 < 4i)) {
            break;
        }
        {
            let _e24 = c_3;
            let _e25 = e_1;
            let _e26 = i;
            if (_e26 < 2i) {
                local = -1f;
            } else {
                local = 1f;
            }
            let _e33 = local;
            let _e34 = i;
            let _e37 = i;
            if ((_e34 == 1i) || (_e37 == 3i)) {
                local_1 = 1f;
            } else {
                local_1 = -1f;
            }
            let _e45 = local_1;
            st = (_e24 + (_e25 * vec2<f32>(_e33, _e45)));
            let _e50 = s;
            let _e52 = incoming_1;
            if _e52 {
                let _e53 = st;
                let _e54 = glt_getToColor(_e53);
                local_2 = _e54;
            } else {
                let _e55 = st;
                let _e56 = glt_getFromColor(_e55);
                local_2 = _e56;
            }
            let _e58 = local_2;
            let _e59 = glt_premultiplied(_e58);
            s = (_e50 + (0.25f * _e59));
        }
        continuing {
            let _e21 = i;
            i = (_e21 + 1i);
        }
    }
    let _e62 = s;
    return _e62;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var n: f32 = 4f;
    var res: vec2<f32>;
    var g: vec2<f32>;
    var cell: vec2<f32>;
    var salt: f32 = 1f;
    var seed: f32;
    var kind_2: f32;
    var q_2: vec2<f32>;
    var c_4: vec2<f32>;
    var asp: vec2<f32>;
    var away: f32;
    var delay: f32;
    var life: f32 = 0.775f;
    var d: f32;
    var local_3: f32;
    var aa: f32;
    var off: vec2<f32>;
    var col: vec4<f32>;
    var i_1: i32 = 0i;
    var s_1: f32;
    var local_4: f32;
    var r: f32;
    var m: f32;
    var l: vec4<f32>;
    var local_5: vec2<f32>;
    var local_6: vec2<f32>;
    var local_7: vec2<f32>;
    var o: vec2<f32>;
    var local_8: vec4<f32>;

    uv_1 = uv;
    let _e15 = n;
    let _e16 = glt_ratio;
    let _e20 = glt_ratio;
    res = floor(((_e15 * vec2<f32>(max(_e16, 1f), max((1f / _e20), 1f))) + vec2(0.5f)));
    let _e31 = uv_1;
    let _e32 = res;
    g = (_e31 * _e32);
    let _e35 = g;
    cell = floor(_e35);
    let _e40 = cell;
    let _e44 = glt_hash12_((_e40 + vec2(3f)));
    if (_e44 < glt_split) {
        {
            salt = 2f;
            let _e47 = res;
            res = (_e47 * 2f);
            let _e50 = uv_1;
            let _e51 = res;
            g = (_e50 * _e51);
            let _e53 = g;
            cell = floor(_e53);
        }
    }
    let _e55 = cell;
    let _e57 = salt;
    let _e61 = glt_hash12_((_e55 + vec2((7f * _e57))));
    seed = _e61;
    let _e63 = cell;
    let _e65 = salt;
    let _e69 = glt_hash12_((_e63 + vec2((31f * _e65))));
    kind_2 = _e69;
    let _e72 = g;
    let _e73 = cell;
    q_2 = ((2f * (_e72 - _e73)) - vec2(1f));
    let _e80 = cell;
    let _e84 = res;
    c_4 = ((_e80 + vec2(0.5f)) / _e84);
    let _e87 = glt_ratio;
    asp = vec2<f32>(_e87, 1f);
    let _e91 = c_4;
    let _e95 = asp;
    let _e99 = asp;
    away = (length(((_e91 - vec2(0.5f)) * _e95)) / (0.5f * length(_e99)));
    let _e108 = away;
    let _e109 = seed;
    delay = (0.225f * clamp(((1.25f * mix(_e108, _e109, 0.3f)) - 0.25f), 0f, 1f));
    let _e126 = q_2;
    let _e127 = kind_2;
    let _e128 = glt_metric(_e126, _e127);
    d = _e128;
    let _e131 = res;
    let _e134 = kind_2;
    let _e137 = kind_2;
    if ((_e134 < 0.45f) || (_e137 >= 0.75f)) {
        local_3 = 0.7071f;
    } else {
        local_3 = 1f;
    }
    let _e144 = local_3;
    aa = ((0.0028f * _e131.y) * _e144);
    let _e148 = res;
    off = (vec2(0.3f) / _e148);
    let _e152 = uv_1;
    let _e153 = glt_getFromColor(_e152);
    let _e154 = glt_premultiplied(_e153);
    col = _e154;
    loop {
        let _e158 = i_1;
        if !((_e158 < 5i)) {
            break;
        }
        {
            let _e165 = glt_progress;
            let _e166 = delay;
            let _e168 = life;
            let _e171 = i_1;
            s_1 = clamp(((((_e165 - _e166) / _e168) - (0.13f * f32(_e171))) / 0.48f), 0f, 1f);
            let _e181 = i_1;
            if (_e181 < 4i) {
                let _e184 = s_1;
                let _e187 = s_1;
                local_4 = (_e184 * (1.6f - (0.6f * _e187)));
            } else {
                let _e191 = s_1;
                let _e194 = s_1;
                let _e196 = s_1;
                local_4 = (_e191 * (0.55f + ((0.45f * _e194) * _e196)));
            }
            let _e201 = local_4;
            s_1 = _e201;
            let _e202 = s_1;
            let _e205 = aa;
            let _e209 = aa;
            r = ((_e202 * (1f + (2f * _e205))) - _e209);
            let _e213 = r;
            let _e214 = aa;
            let _e216 = r;
            let _e217 = aa;
            let _e219 = d;
            m = (1f - smoothstep((_e213 - _e214), (_e216 + _e217), _e219));
            let _e223 = i_1;
            if (_e223 == 4i) {
                let _e226 = m;
                let _e229 = s_1;
                m = max(_e226, smoothstep(0.7f, 0.96f, _e229));
            }
            let _e232 = m;
            if (_e232 > 0f) {
                {
                    let _e236 = i_1;
                    if (_e236 == 4i) {
                        {
                            let _e239 = uv_1;
                            let _e240 = glt_getToColor(_e239);
                            let _e241 = glt_premultiplied(_e240);
                            l = _e241;
                        }
                    } else {
                        {
                            let _e242 = i_1;
                            if (_e242 == 0i) {
                                local_7 = vec2(0f);
                            } else {
                                let _e247 = i_1;
                                if (_e247 == 1i) {
                                    local_6 = vec2(1f);
                                } else {
                                    let _e252 = i_1;
                                    if (_e252 == 2i) {
                                        local_5 = vec2<f32>(-1f, 1f);
                                    } else {
                                        local_5 = vec2(-1f);
                                    }
                                    let _e263 = local_5;
                                    local_6 = _e263;
                                }
                                let _e265 = local_6;
                                local_7 = _e265;
                            }
                            let _e267 = local_7;
                            o = _e267;
                            let _e269 = c_4;
                            let _e270 = off;
                            let _e271 = o;
                            let _e275 = res;
                            let _e278 = i_1;
                            let _e281 = i_1;
                            let _e285 = glt_flatColor((_e269 + (_e270 * _e271)), (vec2(0.06f) / _e275), ((_e278 == 0i) || (_e281 == 2i)));
                            l = _e285;
                        }
                    }
                    let _e286 = col;
                    let _e287 = l;
                    let _e288 = m;
                    col = mix(_e286, _e287, vec4(_e288));
                }
            }
        }
        continuing {
            let _e162 = i_1;
            i_1 = (_e162 + 1i);
        }
    }
    let _e291 = col;
    if (_e291.w > 0f) {
        let _e295 = col;
        let _e297 = col;
        let _e300 = (_e295.xyz / vec3(_e297.w));
        let _e301 = col;
        local_8 = vec4<f32>(_e300.x, _e300.y, _e300.z, _e301.w);
    } else {
        local_8 = vec4(0f);
    }
    let _e310 = local_8;
    return _e310;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
