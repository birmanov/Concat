// SPDX-License-Identifier: MIT
// ColorPanelWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: vec2<f32> = vec2<f32>(1f, 0f);

const glt_panels: i32 = 3i;

const glt_color1_: vec4<f32> = vec4<f32>(0.98f, 0.76f, 0.22f, 1f);

const glt_color2_: vec4<f32> = vec4<f32>(0.93f, 0.33f, 0.36f, 1f);

const glt_color3_: vec4<f32> = vec4<f32>(0.16f, 0.2f, 0.42f, 1f);

const glt_stagger: f32 = 0.35f;

const glt_skew: f32 = 0.25f;

const glt_cut: f32 = 0.46f;

const glt_hold: f32 = 0.01f;

const glt_aa: f32 = 0.0015f;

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
    var s: f32;
    var u: f32;

    t_1 = t;
    let _e15 = t_1;
    s = clamp(_e15, 0f, 1f);
    let _e21 = s;
    let _e22 = s;
    let _e26 = s;
    u = (1f - ((_e21 * _e22) * (3f - (2f * _e26))));
    let _e33 = u;
    let _e34 = u;
    let _e36 = u;
    return (1f - ((_e33 * _e34) * _e36));
}

fn glt_cover(x: f32, back: f32, front: f32) -> f32 {
    var x_1: f32;
    var back_1: f32;
    var front_1: f32;

    x_1 = x;
    back_1 = back;
    front_1 = front;
    let _e19 = back_1;
    let _e21 = back_1;
    let _e23 = x_1;
    let _e26 = front_1;
    let _e28 = front_1;
    let _e30 = x_1;
    return (smoothstep((_e19 - glt_aa), (_e21 + glt_aa), _e23) * (1f - smoothstep((_e26 - glt_aa), (_e28 + glt_aa), _e30)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var local: vec2<f32>;
    var dir: vec2<f32>;
    var p_4: vec2<f32>;
    var k: f32 = 0.25f;
    var a: vec2<f32>;
    var x_2: f32;
    var e: f32;
    var start: f32;
    var span: f32;
    var local_1: i32;
    var local_2: i32;
    var n: i32;
    var m: f32;
    var st: f32 = 0.35f;
    var d: vec2<f32>;
    var front0_: f32;
    var back0_: f32;
    var c: vec4<f32>;
    var i: i32 = 1i;
    var t_2: vec2<f32>;
    var front_2: f32;
    var back_2: f32;
    var local_3: vec4<f32>;
    var local_4: vec4<f32>;

    uv_1 = uv;
    if true {
        local = vec2<f32>(1f, 0f);
    } else {
        local = vec2<f32>(1f, 0f);
    }
    let _e33 = local;
    dir = _e33;
    let _e35 = uv_1;
    let _e39 = glt_ratio;
    p_4 = ((_e35 - vec2(0.5f)) * vec2<f32>(_e39, 1f));
    let _e50 = dir;
    let _e51 = k;
    let _e52 = dir;
    let _e55 = dir;
    let _e61 = k;
    let _e62 = k;
    a = ((_e50 + (_e51 * vec2<f32>(-(_e52.y), _e55.x))) / vec2(sqrt((1f + (_e61 * _e62)))));
    let _e69 = p_4;
    let _e70 = a;
    x_2 = dot(_e69, _e70);
    let _e74 = a;
    let _e77 = glt_ratio;
    let _e79 = a;
    e = (0.5f * ((abs(_e74.x) * _e77) + abs(_e79.y)));
    let _e85 = e;
    start = (-(_e85) - 0.003f);
    let _e93 = e;
    span = (2f * (_e93 + 0.003f));
    if false {
        local_2 = 1i;
    } else {
        if false {
            local_1 = 3i;
        } else {
            local_1 = glt_panels;
        }
        let _e109 = local_1;
        local_2 = _e109;
    }
    let _e111 = local_2;
    n = _e111;
    let _e113 = n;
    m = f32((_e113 - 1i));
    let _e133 = m;
    let _e134 = st;
    d = (vec2<f32>(0.45000002f, 0.53f) / vec2((1f + (_e133 * _e134))));
    let _e140 = start;
    let _e141 = span;
    let _e142 = glt_progress;
    let _e143 = d;
    let _e146 = glt_ease((_e142 / _e143.x));
    front0_ = (_e140 + (_e141 * _e146));
    let _e150 = start;
    let _e151 = span;
    let _e152 = glt_progress;
    let _e155 = d;
    let _e158 = d;
    let _e161 = glt_ease((((_e152 - 1f) + _e155.y) / _e158.y));
    back0_ = (_e150 + (_e151 * _e161));
    let _e165 = uv_1;
    let _e166 = glt_getToColor(_e165);
    let _e167 = uv_1;
    let _e168 = glt_getFromColor(_e167);
    let _e170 = front0_;
    let _e171 = back0_;
    let _e174 = x_2;
    c = mix(_e166, _e168, vec4(step((0.5f * (_e170 + _e171)), _e174)));
    let _e179 = c;
    let _e180 = x_2;
    let _e181 = back0_;
    let _e182 = front0_;
    let _e183 = glt_cover(_e180, _e181, _e182);
    c = mix(_e179, glt_color1_, vec4(_e183));
    loop {
        let _e188 = i;
        if !((_e188 < 3i)) {
            break;
        }
        {
            let _e195 = i;
            let _e196 = n;
            if (_e195 < _e196) {
                {
                    let _e198 = i;
                    let _e200 = st;
                    let _e202 = d;
                    t_2 = ((f32(_e198) * _e200) * _e202);
                    let _e205 = start;
                    let _e206 = span;
                    let _e207 = glt_progress;
                    let _e208 = t_2;
                    let _e211 = d;
                    let _e214 = glt_ease(((_e207 - _e208.x) / _e211.x));
                    front_2 = (_e205 + (_e206 * _e214));
                    let _e218 = start;
                    let _e219 = span;
                    let _e220 = glt_progress;
                    let _e223 = d;
                    let _e226 = t_2;
                    let _e229 = d;
                    let _e232 = glt_ease(((((_e220 - 1f) + _e223.y) + _e226.y) / _e229.y));
                    back_2 = (_e218 + (_e219 * _e232));
                    let _e236 = c;
                    let _e237 = i;
                    if (_e237 == 1i) {
                        local_3 = glt_color2_;
                    } else {
                        local_3 = glt_color3_;
                    }
                    let _e241 = local_3;
                    let _e242 = x_2;
                    let _e243 = back_2;
                    let _e244 = front_2;
                    let _e245 = glt_cover(_e242, _e243, _e244);
                    c = mix(_e236, _e241, vec4(_e245));
                }
            }
        }
        continuing {
            let _e192 = i;
            i = (_e192 + 1i);
        }
    }
    let _e248 = c;
    if (_e248.w > 0f) {
        let _e252 = c;
        local_4 = _e252;
    } else {
        local_4 = vec4(0f);
    }
    let _e256 = local_4;
    return _e256;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
