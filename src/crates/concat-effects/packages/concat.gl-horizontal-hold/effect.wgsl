// SPDX-License-Identifier: MIT
// HorizontalHold from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_slips: i32 = 3i;

const glt_shear: f32 = 1.25f;

const glt_barWidth: f32 = 0.14f;

const glt_barColor: vec4<f32> = vec4<f32>(0.02f, 0.02f, 0.03f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_slipCount() -> f32 {
    return 3f;
}

fn glt_stream(x: f32, y: f32, unsync: f32) -> vec4<f32> {
    var x_1: f32;
    var y_1: f32;
    var unsync_1: f32;
    var period: f32 = 1.14f;
    var n: f32;
    var xm: f32;
    var q: vec2<f32>;
    var local: vec4<f32>;
    var c: vec4<f32>;
    var d: f32;
    var g: f32;
    var soft: f32;

    x_1 = x;
    y_1 = y;
    unsync_1 = unsync;
    let _e17 = x_1;
    let _e18 = period;
    n = floor((_e17 / _e18));
    let _e22 = x_1;
    let _e23 = n;
    let _e24 = period;
    xm = (_e22 - (_e23 * _e24));
    let _e28 = xm;
    let _e31 = y_1;
    q = vec2<f32>(min(_e28, 1f), _e31);
    let _e34 = n;
    let _e36 = glt_slipCount();
    if (_e34 >= floor(((0.5f * _e36) + 0.5f))) {
        let _e42 = q;
        let _e43 = glt_getToColor(_e42);
        local = _e43;
    } else {
        let _e44 = q;
        let _e45 = glt_getFromColor(_e44);
        local = _e45;
    }
    let _e47 = local;
    c = _e47;
    let _e49 = xm;
    let _e51 = xm;
    d = min(_e49, (1f - _e51));
    let _e56 = d;
    g = max((1f - (_e56 / 0.05f)), 0f);
    let _e63 = c;
    let _e65 = c;
    let _e68 = unsync_1;
    let _e70 = g;
    let _e72 = g;
    let _e74 = c;
    let _e78 = (_e65.xyz + vec3(((((0.3f * _e68) * _e70) * _e72) * _e74.w)));
    c.x = _e78.x;
    c.y = _e78.y;
    c.z = _e78.z;
    let _e86 = unsync_1;
    soft = (min((0.012f * _e86), 0.07f) + 0.00001f);
    let _e95 = c;
    let _e96 = d;
    let _e97 = soft;
    return mix(glt_barColor, _e95, vec4(clamp((_e96 / _e97), 0f, 1f)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var period_1: f32 = 1.14f;
    var t: f32;
    var err: f32;
    var slip: f32;
    var u: f32;
    var lock: f32;
    var tilt: f32;
    var unsync_2: f32;
    var ripple: f32;
    var x_2: f32;
    var blur: f32;
    var c_1: vec4<f32>;
    var i: i32 = 0i;

    uv_1 = uv;
    let _e13 = glt_progress;
    t = min((_e13 / 0.88f), 1f);
    let _e20 = t;
    let _e22 = t;
    let _e25 = t;
    let _e29 = t;
    err = ((((16f * _e20) * _e22) * (1f - _e25)) * (1f - _e29));
    let _e33 = t;
    let _e34 = t;
    let _e36 = t;
    let _e38 = t;
    let _e39 = t;
    slip = (((_e33 * _e34) * _e36) * ((_e38 * ((_e39 * 6f) - 15f)) + 10f));
    let _e49 = glt_progress;
    u = clamp(((_e49 - 0.74f) / 0.26f), 0f, 1f);
    let _e58 = u;
    let _e60 = u;
    let _e64 = u;
    lock = ((_e58 * (1f - _e60)) * (1f - _e64));
    let _e74 = lock;
    let _e77 = u;
    tilt = ((-0.625f * _e74) * sin((9.42478f * _e77)));
    let _e82 = err;
    let _e84 = lock;
    unsync_2 = min((_e82 + (3f * _e84)), 1f);
    let _e91 = uv_1;
    let _e95 = glt_progress;
    let _e102 = uv_1;
    let _e106 = glt_progress;
    ripple = ((0.012f * sin(((_e91.y * 9f) + (_e95 * 40f)))) + (0.005f * sin(((_e102.y * 31f) - (_e106 * 70f)))));
    let _e114 = uv_1;
    let _e116 = period_1;
    let _e117 = glt_slipCount();
    let _e118 = slip;
    let _e120 = err;
    let _e123 = uv_1;
    let _e128 = tilt;
    let _e130 = uv_1;
    let _e137 = err;
    let _e138 = ripple;
    x_2 = ((_e114.x + (_e116 * (((_e117 * _e118) + ((glt_shear * _e120) * (1f - _e123.y))) + (_e128 * (1f - _e130.y))))) + (_e137 * _e138));
    let _e143 = err;
    let _e145 = glt_slipCount();
    blur = ((0.002f * _e143) * _e145);
    let _e148 = x_2;
    let _e149 = uv_1;
    let _e151 = unsync_2;
    let _e152 = glt_stream(_e148, _e149.y, _e151);
    c_1 = _e152;
    let _e154 = blur;
    if (_e154 > 0f) {
        {
            loop {
                let _e159 = i;
                if !((_e159 < 4i)) {
                    break;
                }
                {
                    let _e166 = c_1;
                    let _e167 = x_2;
                    let _e168 = blur;
                    let _e169 = i;
                    let _e175 = uv_1;
                    let _e177 = unsync_2;
                    let _e178 = glt_stream((_e167 + (_e168 * (f32(_e169) - 1.5f))), _e175.y, _e177);
                    c_1 = (_e166 + _e178);
                }
                continuing {
                    let _e163 = i;
                    i = (_e163 + 1i);
                }
            }
            let _e180 = c_1;
            c_1 = (_e180 / vec4(5f));
        }
    }
    let _e184 = c_1;
    let _e186 = c_1;
    let _e189 = unsync_2;
    let _e192 = uv_1;
    let _e201 = (_e186.xyz * (1f - (_e189 * (0.1f + (0.08f * sin((_e192.y * 480f)))))));
    c_1.x = _e201.x;
    c_1.y = _e201.y;
    c_1.z = _e201.z;
    let _e208 = c_1;
    return _e208;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
