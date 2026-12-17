// SPDX-License-Identifier: MIT
// RingSpin from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_rings: i32 = 6i;

const glt_square: bool = false;

const glt_turns: i32 = 1i;

const glt_stagger: f32 = 0.5f;

const glt_blur: f32 = 0.6f;

const glt_settle: f32 = 0.5f;

const glt_PI: f32 = 3.1415927f;

const glt_SETTLE: f32 = 0.2f;

const glt_GAP: f32 = 0.0035f;

const glt_RIM: f32 = 0.012f;

const glt_EDGE: f32 = 0.0015f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_mirrorUV(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e18 = v_1;
    let _e20 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e18 - (floor((_e18 / _e20)) * _e20)))));
}

fn glt_rotate(v_2: vec2<f32>, a: f32) -> vec2<f32> {
    var v_3: vec2<f32>;
    var a_1: f32;
    var c: f32;
    var s: f32;

    v_3 = v_2;
    a_1 = a;
    let _e18 = a_1;
    c = cos(_e18);
    let _e21 = a_1;
    s = sin(_e21);
    let _e24 = c;
    let _e25 = v_3;
    let _e28 = s;
    let _e29 = v_3;
    let _e33 = c;
    let _e34 = v_3;
    let _e37 = s;
    let _e38 = v_3;
    return vec2<f32>(((_e24 * _e25.x) + (_e28 * _e29.y)), ((_e33 * _e34.y) - (_e37 * _e38.x)));
}

fn glt_ringDelay(n: f32) -> f32 {
    var n_1: f32;
    var m: f32;

    n_1 = n;
    let _e16 = n_1;
    m = max((_e16 - 1f), 1f);
    let _e26 = m;
    let _e31 = m;
    return min((0.5f / _e26), (0.7f / (1f + (0.7f * _e31))));
}

fn glt_ringTime(i: f32, n_2: f32) -> f32 {
    var i_1: f32;
    var n_3: f32;
    var d: f32;
    var local: f32;

    i_1 = i;
    n_3 = n_2;
    let _e18 = n_3;
    let _e19 = glt_ringDelay(_e18);
    d = _e19;
    let _e21 = glt_progress;
    if (_e21 >= 1f) {
        local = 1f;
    } else {
        let _e25 = glt_progress;
        let _e26 = d;
        let _e27 = i_1;
        let _e31 = d;
        let _e32 = n_3;
        local = clamp(((_e25 - (_e26 * _e27)) / (1f - (_e31 * (_e32 - 1f)))), 0f, 1f);
    }
    let _e42 = local;
    return _e42;
}

fn glt_activity(i_2: f32, n_4: f32) -> f32 {
    var i_3: f32;
    var n_5: f32;
    var t: f32;

    i_3 = i_2;
    n_5 = n_4;
    let _e18 = i_3;
    let _e19 = n_5;
    let _e20 = glt_ringTime(_e18, _e19);
    t = _e20;
    let _e24 = t;
    let _e29 = t;
    return (smoothstep(0f, 0.08f, _e24) * (1f - smoothstep(0.88f, 1f, _e29)));
}

fn glt_spin(t_1: f32, total: f32) -> f32 {
    var t_2: f32;
    var total_1: f32;
    var amp: f32;
    var stopT: f32 = 0.8f;
    var v1_: f32;
    var u: f32;
    var b: f32;

    t_2 = t_1;
    total_1 = total;
    let _e21 = total_1;
    amp = (0.05f * sign(_e21));
    let _e29 = amp;
    let _e31 = stopT;
    let _e33 = total_1;
    v1_ = (((_e29 * glt_PI) * _e31) / (_e33 * glt_SETTLE));
    let _e37 = t_2;
    let _e38 = stopT;
    u = clamp((_e37 / _e38), 0f, 1f);
    let _e44 = t_2;
    let _e45 = stopT;
    b = clamp(((_e44 - _e45) / glt_SETTLE), 0f, 1f);
    let _e52 = total_1;
    let _e53 = u;
    let _e54 = u;
    let _e58 = u;
    let _e62 = v1_;
    let _e63 = u;
    let _e64 = u;
    let _e66 = u;
    let _e68 = u;
    let _e69 = u;
    let _e75 = amp;
    let _e76 = b;
    let _e81 = b;
    let _e85 = b;
    return ((_e52 * (((_e53 * _e54) * (3f - (2f * _e58))) + (_e62 * (((_e63 * _e64) * _e66) - (_e68 * _e69))))) + (((_e75 * sin((glt_PI * _e76))) * (1f - _e81)) * (1f - _e85)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var aspect: vec2<f32>;
    var c_1: vec2<f32>;
    var local_1: f32;
    var r: f32;
    var n_6: f32 = 6f;
    var local_2: f32;
    var w: f32;
    var f: f32;
    var i_4: f32;
    var t_3: f32;
    var col: vec4<f32>;
    var local_3: f32;
    var total_2: f32;
    var a_2: f32;
    var u_1: f32;
    var omega: f32;
    var span: f32;
    var m_1: f32;
    var ws: f32 = 0f;
    var k: i32 = 0i;
    var x: f32;
    var q: vec2<f32>;
    var s_1: vec4<f32>;
    var bj: f32;
    var local_4: f32;
    var act: f32;
    var d_1: f32;
    var local_5: vec2<f32>;
    var local_6: vec2<f32>;
    var nr: vec2<f32>;
    var light: f32;
    var local_7: vec3<f32>;

    uv_1 = uv;
    let _e16 = glt_ratio;
    aspect = vec2<f32>(_e16, 1f);
    let _e20 = uv_1;
    let _e24 = aspect;
    c_1 = ((_e20 - vec2(0.5f)) * _e24);
    if glt_square {
        let _e27 = c_1;
        let _e30 = c_1;
        local_1 = max(abs(_e27.x), abs(_e30.y));
    } else {
        let _e34 = c_1;
        local_1 = length(_e34);
    }
    let _e37 = local_1;
    r = _e37;
    if glt_square {
        let _e46 = glt_ratio;
        local_2 = (0.5f * max(_e46, 1f));
    } else {
        let _e51 = aspect;
        local_2 = length((0.5f * _e51));
    }
    let _e55 = local_2;
    let _e56 = n_6;
    w = (_e55 / _e56);
    let _e59 = r;
    let _e60 = w;
    f = (_e59 / _e60);
    let _e63 = f;
    let _e65 = n_6;
    i_4 = min(floor(_e63), (_e65 - 1f));
    let _e70 = i_4;
    let _e71 = n_6;
    let _e72 = glt_ringTime(_e70, _e71);
    t_3 = _e72;
    let _e75 = t_3;
    if (_e75 <= 0f) {
        let _e78 = uv_1;
        let _e79 = glt_getFromColor(_e78);
        col = _e79;
    } else {
        let _e80 = t_3;
        if (_e80 >= 1f) {
            let _e83 = uv_1;
            let _e84 = glt_getToColor(_e83);
            col = _e84;
        } else {
            {
                let _e93 = i_4;
                if ((_e93 - (floor((_e93 / 2f)) * 2f)) < 0.5f) {
                    local_3 = 1f;
                } else {
                    local_3 = -1f;
                }
                let _e105 = local_3;
                total_2 = (6.2831855f * _e105);
                let _e108 = t_3;
                let _e109 = total_2;
                let _e110 = glt_spin(_e108, _e109);
                a_2 = _e110;
                let _e112 = t_3;
                u_1 = min((_e112 / 0.8f), 1f);
                let _e120 = total_2;
                let _e124 = u_1;
                let _e127 = u_1;
                let _e134 = n_6;
                let _e135 = glt_ringDelay(_e134);
                let _e136 = n_6;
                omega = ((((abs(_e120) * 6f) * _e124) * (1f - _e127)) / (0.8f * (1f - (_e135 * (_e136 - 1f)))));
                let _e144 = omega;
                let _e148 = r;
                span = (glt_blur * min((_e144 * 0.015f), (0.1f / max(_e148, 0.01f))));
                let _e157 = t_3;
                m_1 = smoothstep(0.3f, 0.5f, _e157);
                col = vec4(0f);
                loop {
                    let _e166 = k;
                    if !((_e166 < 8i)) {
                        break;
                    }
                    {
                        let _e173 = k;
                        x = ((f32(_e173) / 7f) - 0.5f);
                        let _e180 = c_1;
                        let _e181 = a_2;
                        let _e182 = span;
                        let _e183 = x;
                        let _e186 = glt_rotate(_e180, (_e181 + (_e182 * _e183)));
                        let _e187 = aspect;
                        let _e192 = glt_mirrorUV(((_e186 / _e187) + vec2(0.5f)));
                        q = _e192;
                        let _e194 = q;
                        let _e195 = glt_getFromColor(_e194);
                        let _e196 = q;
                        let _e197 = glt_getToColor(_e196);
                        let _e198 = m_1;
                        s_1 = mix(_e195, _e197, vec4(_e198));
                        let _e202 = col;
                        let _e204 = x;
                        let _e207 = s_1;
                        col = (_e202 + ((1f - abs(_e204)) * _e207));
                        let _e210 = ws;
                        let _e212 = x;
                        ws = (_e210 + (1f - abs(_e212)));
                    }
                    continuing {
                        let _e170 = k;
                        k = (_e170 + 1i);
                    }
                }
                let _e216 = col;
                let _e217 = ws;
                col = (_e216 / vec4(_e217));
            }
        }
    }
    let _e220 = f;
    let _e225 = n_6;
    bj = clamp(floor((_e220 + 0.5f)), 1f, max((_e225 - 1f), 1f));
    let _e232 = n_6;
    if (_e232 > 1.5f) {
        let _e235 = bj;
        let _e238 = n_6;
        let _e239 = glt_activity((_e235 - 1f), _e238);
        let _e240 = bj;
        let _e241 = n_6;
        let _e242 = glt_activity(_e240, _e241);
        local_4 = max(_e239, _e242);
    } else {
        local_4 = 0f;
    }
    let _e246 = local_4;
    act = _e246;
    let _e248 = f;
    let _e249 = bj;
    let _e251 = w;
    d_1 = ((_e248 - _e249) * _e251);
    if glt_square {
        let _e254 = c_1;
        let _e257 = c_1;
        if (abs(_e254.x) > abs(_e257.y)) {
            let _e261 = c_1;
            local_5 = vec2<f32>(sign(_e261.x), 0f);
        } else {
            let _e267 = c_1;
            local_5 = vec2<f32>(0f, sign(_e267.y));
        }
        let _e272 = local_5;
        local_6 = _e272;
    } else {
        let _e273 = c_1;
        let _e274 = r;
        local_6 = (_e273 / vec2(max(_e274, 0.0001f)));
    }
    let _e280 = local_6;
    nr = _e280;
    let _e282 = d_1;
    let _e285 = nr;
    let _e296 = d_1;
    let _e301 = act;
    light = (((-(sign(_e282)) * dot(_e285, vec2<f32>(-0.6f, 0.8f))) * (1f - smoothstep(glt_GAP, 0.0155f, abs(_e296)))) * _e301);
    let _e304 = col;
    let _e306 = light;
    if (_e306 > 0f) {
        let _e309 = col;
        let _e311 = col;
        let _e315 = light;
        local_7 = mix(_e309.xyz, vec3(_e311.w), vec3((0.35f * _e315)));
    } else {
        let _e319 = col;
        let _e323 = light;
        local_7 = (_e319.xyz * (1f + (0.45f * _e323)));
    }
    let _e328 = local_7;
    col.x = _e328.x;
    col.y = _e328.y;
    col.z = _e328.z;
    let _e335 = col;
    let _e337 = col;
    let _e341 = act;
    let _e350 = d_1;
    let _e356 = (_e337.xyz * (1f - ((0.85f * _e341) * (1f - smoothstep(0.002f, 0.005f, abs(_e350))))));
    col.x = _e356.x;
    col.y = _e356.y;
    col.z = _e356.z;
    let _e363 = col;
    return _e363;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
