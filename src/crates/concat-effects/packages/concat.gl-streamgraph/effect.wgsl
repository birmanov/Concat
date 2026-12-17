// SPDX-License-Identifier: MIT
// Streamgraph from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_swell: f32 = 0.9f;

const glt_line: f32 = 0.012f;

const glt_lineColor: vec4<f32> = vec4<f32>(0.97f, 0.96f, 0.93f, 1f);

const glt_N: i32 = 5i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_ease(t: f32) -> f32 {
    var t_1: f32;

    t_1 = t;
    let _e9 = t_1;
    t_1 = clamp(_e9, 0f, 1f);
    let _e13 = t_1;
    let _e14 = t_1;
    let _e18 = t_1;
    return ((_e13 * _e14) * (3f - (2f * _e18)));
}

fn glt_grow(i: f32, x: f32, t_2: f32) -> f32 {
    var i_1: f32;
    var x_1: f32;
    var t_3: f32;
    var lag: f32;

    i_1 = i;
    x_1 = x;
    t_3 = t_2;
    let _e16 = x_1;
    let _e19 = i_1;
    let _e27 = x_1;
    let _e30 = i_1;
    lag = ((0.1f + (0.07f * sin(((2.3f * _e16) + (1.7f * _e19))))) + (0.03f * sin(((5.1f * _e27) - (2.9f * _e30)))));
    let _e37 = t_3;
    let _e40 = i_1;
    let _e41 = (3f * _e40);
    let _e49 = lag;
    let _e53 = glt_ease((((_e37 - (0.09f * (_e41 - (floor((_e41 / 5f)) * 5f)))) - _e49) / 0.34f));
    return _e53;
}

fn glt_data(i_2: f32, x_2: f32, t_4: f32, env: f32) -> f32 {
    var i_3: f32;
    var x_3: f32;
    var t_5: f32;
    var env_1: f32;
    var w: f32;

    i_3 = i_2;
    x_3 = x_2;
    t_5 = t_4;
    env_1 = env;
    let _e16 = x_3;
    let _e19 = i_3;
    let _e23 = t_5;
    let _e29 = x_3;
    let _e32 = i_3;
    let _e36 = t_5;
    w = (sin((((1.9f * _e16) + (2.4f * _e19)) - (4f * _e23))) + (0.6f * sin((((3.7f * _e29) - (1.3f * _e32)) - (6f * _e36)))));
    let _e43 = env_1;
    let _e47 = w;
    return exp((((glt_swell * _e43) * 0.6f) * _e47));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t_6: f32;
    var x_4: f32;
    var env_2: f32;
    var total: f32 = 0f;
    var k: i32 = 0i;
    var i_4: f32;
    var s: f32;
    var y: f32;
    var acc: f32 = 0f;
    var edge: f32 = 1000f;
    var c: vec4<f32> = vec4(0f);
    var k_1: i32 = 0i;
    var i_5: f32;
    var s_1: f32;
    var hf: f32;
    var ht: f32;
    var y0_: f32;
    var y1_: f32;
    var y2_: f32;
    var local: vec4<f32>;
    var g: f32;
    var m: f32;

    uv_1 = uv;
    let _e9 = glt_progress;
    t_6 = _e9;
    let _e11 = uv_1;
    let _e13 = glt_ratio;
    x_4 = (_e11.x * _e13);
    let _e17 = t_6;
    env_2 = sin((3.14159f * _e17));
    loop {
        let _e25 = k;
        if !((_e25 < glt_N)) {
            break;
        }
        {
            let _e31 = k;
            i_4 = f32(_e31);
            let _e34 = i_4;
            let _e35 = x_4;
            let _e36 = t_6;
            let _e37 = glt_grow(_e34, _e35, _e36);
            s = _e37;
            let _e39 = total;
            let _e40 = i_4;
            let _e41 = x_4;
            let _e42 = t_6;
            let _e43 = env_2;
            let _e44 = glt_data(_e40, _e41, _e42, _e43);
            let _e46 = s;
            let _e49 = i_4;
            let _e52 = x_4;
            let _e53 = t_6;
            let _e54 = env_2;
            let _e55 = glt_data((_e49 + 7f), _e52, _e53, _e54);
            let _e56 = s;
            total = (_e39 + ((_e44 * (1f - _e46)) + (_e55 * _e56)));
        }
        continuing {
            let _e28 = k;
            k = (_e28 + 1i);
        }
    }
    let _e60 = uv_1;
    let _e62 = total;
    y = (_e60.y * _e62);
    loop {
        let _e74 = k_1;
        if !((_e74 < glt_N)) {
            break;
        }
        {
            let _e80 = k_1;
            i_5 = f32(_e80);
            let _e83 = i_5;
            let _e84 = x_4;
            let _e85 = t_6;
            let _e86 = glt_grow(_e83, _e84, _e85);
            s_1 = _e86;
            let _e88 = i_5;
            let _e89 = x_4;
            let _e90 = t_6;
            let _e91 = env_2;
            let _e92 = glt_data(_e88, _e89, _e90, _e91);
            let _e94 = s_1;
            hf = (_e92 * (1f - _e94));
            let _e98 = i_5;
            let _e101 = x_4;
            let _e102 = t_6;
            let _e103 = env_2;
            let _e104 = glt_data((_e98 + 7f), _e101, _e102, _e103);
            let _e105 = s_1;
            ht = (_e104 * _e105);
            let _e108 = acc;
            y0_ = _e108;
            let _e110 = acc;
            let _e111 = hf;
            y1_ = (_e110 + _e111);
            let _e114 = y1_;
            let _e115 = ht;
            y2_ = (_e114 + _e115);
            let _e118 = y;
            let _e119 = y0_;
            let _e121 = y;
            let _e122 = y2_;
            if ((_e118 >= _e119) && (_e121 < _e122)) {
                {
                    let _e125 = y;
                    let _e126 = y1_;
                    if (_e125 < _e126) {
                        let _e128 = uv_1;
                        let _e130 = i_5;
                        let _e131 = y;
                        let _e132 = y0_;
                        let _e134 = hf;
                        let _e143 = glt_getFromColor(vec2<f32>(_e128.x, ((_e130 + ((_e131 - _e132) / max(_e134, 0.00001f))) / 5f)));
                        local = _e143;
                    } else {
                        let _e144 = uv_1;
                        let _e146 = i_5;
                        let _e147 = y;
                        let _e148 = y1_;
                        let _e150 = ht;
                        let _e159 = glt_getToColor(vec2<f32>(_e144.x, ((_e146 + ((_e147 - _e148) / max(_e150, 0.00001f))) / 5f)));
                        local = _e159;
                    }
                    let _e161 = local;
                    c = _e161;
                }
            }
            let _e162 = k_1;
            if (_e162 > 0i) {
                let _e165 = edge;
                let _e166 = y;
                let _e167 = y0_;
                edge = min(_e165, abs((_e166 - _e167)));
            }
            let _e171 = edge;
            let _e172 = y;
            let _e173 = y1_;
            edge = min(_e171, abs((_e172 - _e173)));
            let _e177 = y2_;
            acc = _e177;
        }
        continuing {
            let _e77 = k_1;
            k_1 = (_e77 + 1i);
        }
    }
    let _e178 = y;
    let _e179 = acc;
    if (_e178 >= _e179) {
        let _e181 = uv_1;
        let _e185 = glt_getToColor(vec2<f32>(_e181.x, 1f));
        c = _e185;
    }
    let _e186 = edge;
    let _e187 = total;
    edge = (_e186 / _e187);
    let _e192 = env_2;
    g = (0.006f * _e192);
    let _e195 = g;
    let _e198 = g;
    let _e201 = edge;
    let _e207 = g;
    m = ((smoothstep((_e195 - 0.003f), (_e198 + 0.003f), _e201) + 1f) - smoothstep(0f, 0.003f, _e207));
    let _e211 = c;
    let _e212 = m;
    return mix(glt_lineColor, _e211, vec4(clamp(_e212, 0f, 1f)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
