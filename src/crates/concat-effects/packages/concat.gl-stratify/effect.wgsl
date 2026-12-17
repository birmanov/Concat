// SPDX-License-Identifier: MIT
// Stratify from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_shadow: f32 = 0.5f;

const glt_softness: f32 = 0.04f;

const glt_W: vec3<f32> = vec3<f32>(0.299f, 0.587f, 0.114f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_luma(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e8 = p_5;
    let _e9 = glt_getFromColor(_e8);
    return dot(_e9.xyz, glt_W);
}

fn glt_unit(r: f32) -> vec2<f32> {
    var r_1: f32;

    r_1 = r;
    let _e8 = r_1;
    let _e9 = glt_ratio;
    let _e13 = r_1;
    let _e14 = glt_ratio;
    return vec2<f32>((_e8 / max(_e9, 1f)), (_e13 * min(_e14, 1f)));
}

fn glt_around(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var d: vec2<f32>;
    var sum: f32 = 0f;
    var i: i32 = 0i;
    var a: f32;
    var q: vec2<f32>;

    p_7 = p_6;
    let _e9 = glt_unit(0.05f);
    d = _e9;
    loop {
        let _e15 = i;
        if !((_e15 < 5i)) {
            break;
        }
        {
            let _e23 = i;
            a = ((1.2566f * f32(_e23)) + 0.3f);
            let _e29 = p_7;
            let _e30 = d;
            let _e31 = a;
            let _e33 = a;
            q = (_e29 + (_e30 * vec2<f32>(cos(_e31), sin(_e33))));
            let _e39 = sum;
            let _e42 = q;
            let _e44 = vec2(2f);
            let _e54 = glt_luma((vec2(1f) - abs((vec2(1f) - (_e42 - (floor((_e42 / _e44)) * _e44))))));
            sum = (_e39 + _e54);
        }
        continuing {
            let _e19 = i;
            i = (_e19 + 1i);
        }
    }
    let _e57 = sum;
    return (0.2f * _e57);
}

fn glt_lightness(p_8: vec2<f32>, c: vec4<f32>, th: f32, soft: f32) -> f32 {
    var p_9: vec2<f32>;
    var c_1: vec4<f32>;
    var th_1: f32;
    var soft_1: f32;

    p_9 = p_8;
    c_1 = c;
    th_1 = th;
    soft_1 = soft;
    let _e14 = th_1;
    let _e15 = soft_1;
    let _e17 = th_1;
    let _e18 = soft_1;
    let _e22 = c_1;
    let _e26 = th_1;
    let _e27 = th_1;
    let _e30 = p_9;
    let _e31 = glt_around(_e30);
    return (smoothstep((_e14 - _e15), ((_e17 + _e18) + 0.0001f), dot(_e22.xyz, glt_W)) * smoothstep(_e26, (_e27 + 0.08f), _e31));
}

fn glt_inside(y: f32, aa: f32) -> f32 {
    var y_1: f32;
    var aa_1: f32;

    y_1 = y;
    aa_1 = aa;
    let _e10 = y_1;
    let _e12 = y_1;
    let _e15 = aa_1;
    return clamp(((min(_e10, (1f - _e12)) / _e15) + 0.5f), 0f, 1f);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var th_2: f32;
    var t: f32;
    var rise: f32;
    var sink: f32;
    var lift: f32;
    var aa_2: f32;
    var pL: vec2<f32>;
    var pD: vec2<f32>;
    var light: vec4<f32>;
    var dark: vec4<f32>;
    var mL: f32;
    var mD: f32;
    var wD: f32;
    var so: vec2<f32>;
    var sL: vec2<f32>;
    var sD: vec2<f32>;
    var shL: f32;
    var shD: f32;
    var to: vec4<f32>;

    uv_1 = uv;
    let _e11 = glt_luma(vec2(0.25f));
    let _e14 = glt_luma(vec2(0.75f));
    let _e19 = glt_luma(vec2<f32>(0.25f, 0.75f));
    let _e24 = glt_luma(vec2<f32>(0.75f, 0.25f));
    th_2 = (0.25f * (((_e11 + _e14) + _e19) + _e24));
    let _e28 = th_2;
    th_2 = clamp(_e28, 0.1f, 0.9f);
    let _e32 = glt_progress;
    t = _e32;
    let _e35 = t;
    let _e37 = t;
    let _e41 = t;
    rise = (((1.08f * _e35) * _e37) * (1.6f - (0.6f * _e41)));
    let _e47 = t;
    let _e49 = t;
    let _e51 = t;
    let _e54 = t;
    sink = ((((1.08f * _e47) * _e49) * _e51) * (2f - _e54));
    let _e59 = t;
    lift = sin((3.14159f * _e59));
    let _e66 = t;
    aa_2 = ((0.0015f * smoothstep(0f, 0.1f, _e66)) + 0.000001f);
    let _e72 = uv_1;
    let _e74 = rise;
    pL = (_e72 - vec2<f32>(0f, _e74));
    let _e78 = uv_1;
    let _e80 = sink;
    pD = (_e78 + vec2<f32>(0f, _e80));
    let _e84 = pL;
    let _e85 = glt_getFromColor(_e84);
    light = _e85;
    let _e87 = pD;
    let _e88 = glt_getFromColor(_e87);
    dark = _e88;
    let _e90 = pL;
    let _e92 = aa_2;
    let _e93 = glt_inside(_e90.y, _e92);
    let _e94 = pL;
    let _e95 = light;
    let _e96 = th_2;
    let _e97 = glt_lightness(_e94, _e95, _e96, glt_softness);
    mL = (_e93 * _e97);
    let _e100 = pD;
    let _e102 = aa_2;
    let _e103 = glt_inside(_e100.y, _e102);
    let _e105 = pD;
    let _e106 = dark;
    let _e107 = th_2;
    let _e108 = glt_lightness(_e105, _e106, _e107, glt_softness);
    mD = (_e103 * (1f - _e108));
    let _e112 = mD;
    let _e114 = mL;
    wD = min(_e112, (1f - _e114));
    let _e119 = glt_unit(1f);
    let _e125 = lift;
    so = ((_e119 * vec2<f32>(-0.012f, 0.02f)) * _e125);
    let _e128 = pL;
    let _e129 = so;
    sL = (_e128 + _e129);
    let _e132 = pD;
    let _e133 = so;
    sD = (_e132 + _e133);
    let _e136 = sL;
    let _e138 = aa_2;
    let _e139 = glt_inside(_e136.y, _e138);
    let _e140 = sL;
    let _e141 = sL;
    let _e142 = glt_getFromColor(_e141);
    let _e143 = th_2;
    let _e145 = glt_lightness(_e140, _e142, _e143, 0.1f);
    shL = (_e139 * _e145);
    let _e148 = sD;
    let _e150 = aa_2;
    let _e151 = glt_inside(_e148.y, _e150);
    let _e153 = sD;
    let _e154 = sD;
    let _e155 = glt_getFromColor(_e154);
    let _e156 = th_2;
    let _e158 = glt_lightness(_e153, _e155, _e156, 0.1f);
    shD = (_e151 * (1f - _e158));
    let _e162 = uv_1;
    let _e163 = glt_getToColor(_e162);
    to = _e163;
    let _e165 = to;
    let _e167 = to;
    let _e170 = lift;
    let _e172 = shL;
    let _e173 = shD;
    let _e177 = (_e167.xyz * (1f - ((glt_shadow * _e170) * max(_e172, _e173))));
    to.x = _e177.x;
    to.y = _e177.y;
    to.z = _e177.z;
    let _e184 = dark;
    let _e186 = dark;
    let _e189 = lift;
    let _e191 = shL;
    let _e194 = (_e186.xyz * (1f - ((glt_shadow * _e189) * _e191)));
    dark.x = _e194.x;
    dark.y = _e194.y;
    dark.z = _e194.z;
    let _e201 = to;
    let _e203 = mL;
    let _e205 = wD;
    let _e208 = dark;
    let _e209 = wD;
    let _e212 = light;
    let _e213 = mL;
    return (((_e201 * ((1f - _e203) - _e205)) + (_e208 * _e209)) + (_e212 * _e213));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
