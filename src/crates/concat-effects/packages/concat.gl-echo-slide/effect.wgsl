// SPDX-License-Identifier: MIT
// EchoSlide from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: vec2<f32> = vec2<f32>(1f, 0f);

const glt_echoes: i32 = 4i;

const glt_trail: f32 = 0.25f;

const glt_decay: f32 = 0.5f;

const glt_EDGE: f32 = 0.002f;

const glt_MAX_ECHOES: i32 = 7i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_easeInOut(t: f32) -> f32 {
    var t_1: f32;

    t_1 = t;
    let _e11 = t_1;
    let _e12 = t_1;
    let _e16 = t_1;
    return ((_e11 * _e12) * (3f - (2f * _e16)));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e13 = v_1;
    let _e15 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e13 - (floor((_e13 / _e15)) * _e15)))));
}

fn glt_past(s: f32, x: f32) -> f32 {
    var s_1: f32;
    var x_1: f32;
    var local: f32;
    var local_1: f32;

    s_1 = s;
    x_1 = x;
    let _e13 = x_1;
    if (_e13 <= 0f) {
        local_1 = 1f;
    } else {
        let _e17 = x_1;
        if (_e17 >= 1f) {
            local = 0f;
        } else {
            let _e21 = s_1;
            let _e22 = x_1;
            local = clamp((((_e21 - _e22) / glt_EDGE) + 0.5f), 0f, 1f);
        }
        let _e31 = local;
        local_1 = _e31;
    }
    let _e33 = local_1;
    return _e33;
}

fn glt_edgeAt(t_2: f32) -> f32 {
    var t_3: f32;

    t_3 = t_2;
    let _e11 = t_3;
    let _e15 = glt_easeInOut(clamp(_e11, 0f, 1f));
    return _e15;
}

fn glt_echoStep(uv: vec2<f32>, s_2: f32, shift: vec2<f32>, j: f32, t0_: f32, lag: f32, n: f32) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var s_3: f32;
    var shift_1: vec2<f32>;
    var j_1: f32;
    var t0_1: f32;
    var lag_1: f32;
    var n_1: f32;
    var e0_: f32;
    var e1_: f32;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var c: vec4<f32>;

    uv_1 = uv;
    s_3 = s_2;
    shift_1 = shift;
    j_1 = j;
    t0_1 = t0_;
    lag_1 = lag;
    n_1 = n;
    let _e23 = t0_1;
    let _e24 = j_1;
    let _e25 = lag_1;
    let _e28 = glt_edgeAt((_e23 + (_e24 * _e25)));
    e0_ = _e28;
    let _e30 = t0_1;
    let _e31 = j_1;
    let _e34 = lag_1;
    let _e37 = glt_edgeAt((_e30 + ((_e31 + 1f) * _e34)));
    e1_ = _e37;
    let _e39 = uv_1;
    let _e40 = shift_1;
    let _e41 = e0_;
    let _e44 = glt_mirror((_e39 - (_e40 * _e41)));
    let _e45 = glt_getFromColor(_e44);
    a = _e45;
    let _e47 = uv_1;
    let _e48 = shift_1;
    let _e49 = e1_;
    let _e54 = glt_mirror((_e47 - (_e48 * (_e49 - 1f))));
    let _e55 = glt_getToColor(_e54);
    b = _e55;
    let _e57 = b;
    let _e58 = a;
    let _e59 = j_1;
    let _e62 = n_1;
    c = mix(_e57, _e58, vec4(pow(((_e59 + 0.5f) / _e62), 1.5f)));
    let _e76 = c;
    let _e78 = c;
    let _e82 = e1_;
    let _e83 = s_3;
    let _e92 = e1_;
    let _e93 = e0_;
    let _e101 = (_e78.xyz * (1f - ((0.25f * exp((-(max((_e82 - _e83), 0f)) / 0.02f))) * min(((_e92 - _e93) / 0.02f), 1f))));
    c.x = _e101.x;
    c.y = _e101.y;
    c.z = _e101.z;
    let _e108 = c;
    return _e108;
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var dl: f32 = 1f;
    var local_2: vec2<f32>;
    var d: vec2<f32>;
    var ext: f32;
    var shift_2: vec2<f32>;
    var s_4: f32;
    var n_2: f32 = 4f;
    var tr: f32 = 0.25f;
    var lag_2: f32;
    var local_3: f32;
    var t0_2: f32;
    var eIn: f32;
    var eOut: f32;
    var wIn: f32;
    var wOut: f32;
    var wGap: f32;
    var c_1: vec4<f32> = vec4(0f);
    var jf: f32 = 0f;
    var k: i32 = 1i;
    var m: f32;
    var j_2: f32;

    uv_3 = uv_2;
    let _e17 = dl;
    if (_e17 > 0.000001f) {
        let _e20 = dl;
        local_2 = (glt_direction / vec2(_e20));
    } else {
        local_2 = vec2<f32>(1f, 0f);
    }
    let _e27 = local_2;
    d = _e27;
    let _e29 = d;
    let _e32 = d;
    ext = (abs(_e29.x) + abs(_e32.y));
    let _e37 = d;
    let _e38 = ext;
    shift_2 = (_e37 * _e38);
    let _e42 = uv_3;
    let _e46 = d;
    let _e48 = ext;
    s_4 = (0.5f + (dot((_e42 - vec2(0.5f)), _e46) / _e48));
    let _e64 = tr;
    let _e65 = n_2;
    lag_2 = (_e64 / _e65);
    let _e68 = glt_progress;
    if (_e68 >= 1f) {
        local_3 = 1f;
    } else {
        let _e72 = glt_progress;
        let _e74 = tr;
        let _e77 = tr;
        local_3 = ((_e72 * (1f + _e74)) - _e77);
    }
    let _e80 = local_3;
    t0_2 = _e80;
    let _e82 = t0_2;
    let _e83 = glt_edgeAt(_e82);
    eIn = _e83;
    let _e85 = t0_2;
    let _e86 = tr;
    let _e88 = glt_edgeAt((_e85 + _e86));
    eOut = _e88;
    let _e91 = s_4;
    let _e92 = eIn;
    let _e93 = glt_past(_e91, _e92);
    wIn = (1f - _e93);
    let _e96 = s_4;
    let _e97 = eOut;
    let _e98 = glt_past(_e96, _e97);
    wOut = _e98;
    let _e101 = wIn;
    let _e103 = wOut;
    wGap = max(((1f - _e101) - _e103), 0f);
    let _e111 = wGap;
    if (_e111 > 0f) {
        {
            loop {
                let _e118 = k;
                if !((_e118 < glt_MAX_ECHOES)) {
                    break;
                }
                {
                    let _e124 = k;
                    m = f32(_e124);
                    let _e127 = m;
                    let _e128 = n_2;
                    if (_e127 >= _e128) {
                        break;
                    }
                    let _e130 = jf;
                    let _e131 = s_4;
                    let _e132 = t0_2;
                    let _e133 = m;
                    let _e134 = lag_2;
                    let _e137 = glt_edgeAt((_e132 + (_e133 * _e134)));
                    let _e138 = glt_past(_e131, _e137);
                    jf = (_e130 + _e138);
                }
                continuing {
                    let _e121 = k;
                    k = (_e121 + 1i);
                }
            }
            let _e140 = jf;
            j_2 = floor(_e140);
            let _e143 = uv_3;
            let _e144 = s_4;
            let _e145 = shift_2;
            let _e146 = j_2;
            let _e147 = t0_2;
            let _e148 = lag_2;
            let _e149 = n_2;
            let _e150 = glt_echoStep(_e143, _e144, _e145, _e146, _e147, _e148, _e149);
            c_1 = _e150;
            let _e151 = jf;
            let _e152 = j_2;
            if (_e151 > _e152) {
                let _e154 = c_1;
                let _e155 = uv_3;
                let _e156 = s_4;
                let _e157 = shift_2;
                let _e158 = j_2;
                let _e161 = t0_2;
                let _e162 = lag_2;
                let _e163 = n_2;
                let _e164 = glt_echoStep(_e155, _e156, _e157, (_e158 + 1f), _e161, _e162, _e163);
                let _e165 = jf;
                let _e166 = j_2;
                c_1 = mix(_e154, _e164, vec4((_e165 - _e166)));
            }
            let _e170 = c_1;
            let _e171 = wGap;
            c_1 = (_e170 * _e171);
        }
    }
    let _e173 = wIn;
    if (_e173 > 0f) {
        let _e176 = c_1;
        let _e177 = wIn;
        let _e178 = uv_3;
        let _e179 = shift_2;
        let _e180 = eIn;
        let _e185 = glt_mirror((_e178 - (_e179 * (_e180 - 1f))));
        let _e186 = glt_getToColor(_e185);
        c_1 = (_e176 + (_e177 * _e186));
    }
    let _e189 = wOut;
    if (_e189 > 0f) {
        let _e192 = c_1;
        let _e193 = wOut;
        let _e194 = uv_3;
        let _e195 = shift_2;
        let _e196 = eOut;
        let _e199 = glt_mirror((_e194 - (_e195 * _e196)));
        let _e200 = glt_getFromColor(_e199);
        c_1 = (_e192 + (_e193 * _e200));
    }
    let _e203 = c_1;
    return _e203;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
