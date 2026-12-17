// SPDX-License-Identifier: MIT
// EyeBlink from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_blur: f32 = 0.5f;

const glt_softness: f32 = 0.12f;

const glt_blinks: i32 = 1i;

const glt_color: vec4<f32> = vec4<f32>(0.03f, 0.02f, 0.02f, 1f);

const glt_TAPS: i32 = 16i;

const glt_CURVE: f32 = 0.25f;

const glt_MEET: f32 = 0.44f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e14 = v_1;
    let _e16 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e14 - (floor((_e14 / _e16)) * _e16)))));
}

fn glt_lidBlink(t: f32, c: f32, wc: f32, wo: f32, hold: f32) -> f32 {
    var t_1: f32;
    var c_1: f32;
    var wc_1: f32;
    var wo_1: f32;
    var hold_1: f32;
    var local: f32;

    t_1 = t;
    c_1 = c;
    wc_1 = wc;
    wo_1 = wo;
    hold_1 = hold;
    let _e21 = hold_1;
    let _e22 = t_1;
    let _e23 = c_1;
    if (_e22 < _e23) {
        let _e25 = wc_1;
        local = _e25;
    } else {
        let _e26 = wo_1;
        local = _e26;
    }
    let _e28 = local;
    let _e29 = t_1;
    let _e30 = c_1;
    return (1f - smoothstep(_e21, _e28, abs((_e29 - _e30))));
}

fn glt_image(uv: vec2<f32>, incoming: bool) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var incoming_1: bool;
    var local_1: vec4<f32>;
    var c_2: vec4<f32>;

    uv_1 = uv;
    incoming_1 = incoming;
    let _e14 = incoming_1;
    if _e14 {
        let _e15 = uv_1;
        let _e16 = glt_getToColor(_e15);
        local_1 = _e16;
    } else {
        let _e17 = uv_1;
        let _e18 = glt_getFromColor(_e17);
        local_1 = _e18;
    }
    let _e20 = local_1;
    c_2 = _e20;
    let _e22 = c_2;
    let _e24 = c_2;
    let _e26 = (_e22.xyz * _e24.w);
    let _e27 = c_2;
    return vec4<f32>(_e26.x, _e26.y, _e26.z, _e27.w);
}

fn glt_transition(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var two: bool = false;
    var local_2: f32;
    var cut: f32;
    var local_3: f32;
    var closed: f32;
    var incoming_2: bool;
    var soft: f32 = 0.12f;
    var x: f32;
    var rim: f32;
    var y: f32;
    var d: f32;
    var s: f32;
    var lid: f32;
    var local_4: f32;
    var f: f32;
    var c_3: vec4<f32>;
    var local_5: vec4<f32>;
    var r: f32;
    var i: i32 = 0i;
    var k: f32;
    var a: f32;
    var o: vec2<f32>;
    var local_6: vec4<f32>;

    uv_3 = uv_2;
    let _e16 = two;
    if _e16 {
        local_2 = 0.3f;
    } else {
        local_2 = 0.42f;
    }
    let _e20 = local_2;
    cut = _e20;
    let _e22 = two;
    if _e22 {
        let _e23 = glt_progress;
        let _e24 = cut;
        let _e28 = glt_lidBlink(_e23, _e24, 0.26f, 0.26f, 0.015f);
        let _e29 = glt_progress;
        let _e34 = glt_lidBlink(_e29, 0.7f, 0.14f, 0.24f, 0.01f);
        local_3 = max(_e28, _e34);
    } else {
        let _e36 = glt_progress;
        let _e37 = cut;
        let _e41 = glt_lidBlink(_e36, _e37, 0.36f, 0.5f, 0.02f);
        local_3 = _e41;
    }
    let _e43 = local_3;
    closed = _e43;
    let _e45 = glt_progress;
    let _e46 = cut;
    incoming_2 = (_e45 >= _e46);
    let _e55 = uv_3;
    x = ((2f * _e55.x) - 1f);
    let _e62 = closed;
    let _e68 = x;
    let _e70 = x;
    rim = (((1f - _e62) * 1.56f) - ((glt_CURVE * _e68) * _e70));
    let _e74 = uv_3;
    y = (_e74.y - glt_MEET);
    let _e78 = rim;
    let _e79 = y;
    let _e84 = y;
    d = (_e78 - max((_e79 / 0.56f), (-(_e84) / glt_MEET)));
    let _e92 = soft;
    let _e93 = d;
    s = (1f - smoothstep(0f, _e92, _e93));
    let _e97 = s;
    let _e98 = s;
    lid = (_e97 * _e98);
    let _e101 = lid;
    if (_e101 >= 1f) {
        return glt_color;
    }
    let _e104 = glt_progress;
    let _e105 = cut;
    if (_e104 < _e105) {
        let _e107 = glt_progress;
        let _e108 = cut;
        local_4 = (_e107 / _e108);
    } else {
        let _e111 = glt_progress;
        let _e114 = cut;
        local_4 = ((1f - _e111) / (1f - _e114));
    }
    let _e118 = local_4;
    f = _e118;
    let _e120 = f;
    f = clamp(_e120, 0f, 1f);
    let _e124 = f;
    let _e126 = f;
    let _e129 = closed;
    f = (max((_e124 * (2f - _e126)), _e129) * glt_blur);
    let _e133 = f;
    if (_e133 <= 0f) {
        {
            let _e136 = incoming_2;
            if _e136 {
                let _e137 = uv_3;
                let _e138 = glt_getToColor(_e137);
                local_5 = _e138;
            } else {
                let _e139 = uv_3;
                let _e140 = glt_getFromColor(_e139);
                local_5 = _e140;
            }
            let _e142 = local_5;
            c_3 = _e142;
        }
    } else {
        {
            let _e144 = f;
            r = (0.025f * _e144);
            c_3 = vec4(0f);
            loop {
                let _e151 = i;
                if !((_e151 < glt_TAPS)) {
                    break;
                }
                {
                    let _e157 = i;
                    k = (f32(_e157) + 0.5f);
                    let _e163 = k;
                    a = (2.39996f * _e163);
                    let _e166 = k;
                    let _e171 = a;
                    let _e173 = a;
                    let _e177 = r;
                    o = ((sqrt((_e166 / 16f)) * vec2<f32>(cos(_e171), sin(_e173))) * _e177);
                    let _e180 = c_3;
                    let _e181 = uv_3;
                    let _e182 = o;
                    let _e184 = glt_ratio;
                    let _e190 = glt_mirror((_e181 + (_e182 * vec2<f32>((1f / _e184), 1f))));
                    let _e191 = incoming_2;
                    let _e192 = glt_image(_e190, _e191);
                    c_3 = (_e180 + _e192);
                }
                continuing {
                    let _e154 = i;
                    i = (_e154 + 1i);
                }
            }
            let _e194 = c_3;
            c_3 = (_e194 / vec4(16f));
            let _e199 = c_3;
            if (_e199.w > 0f) {
                let _e203 = c_3;
                let _e205 = c_3;
                let _e208 = (_e203.xyz / vec3(_e205.w));
                let _e209 = c_3;
                local_6 = vec4<f32>(_e208.x, _e208.y, _e208.z, _e209.w);
            } else {
                local_6 = vec4(0f);
            }
            let _e218 = local_6;
            c_3 = _e218;
            let _e219 = c_3;
            let _e221 = c_3;
            let _e225 = f;
            let _e228 = (_e221.xyz * (1f - (0.35f * _e225)));
            c_3.x = _e228.x;
            c_3.y = _e228.y;
            c_3.z = _e228.z;
        }
    }
    let _e235 = c_3;
    let _e236 = lid;
    return mix(_e235, glt_color, vec4(_e236));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
