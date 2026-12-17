// SPDX-License-Identifier: MIT
// StrobeToss from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_flashes: i32 = 7i;

const glt_pop: f32 = 0.5f;

const glt_dim: f32 = 0.35f;

const glt_border: vec4<f32> = vec4<f32>(0.96f, 0.95f, 0.92f, 1f);

const glt_MAX_FLASHES: i32 = 10i;

const glt_PI: f32 = 3.1415927f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_growth(t: f32) -> f32 {
    var t_1: f32;

    t_1 = t;
    let _e13 = t_1;
    return smoothstep(0.5f, 1f, _e13);
}

fn glt_pose(t_2: f32, box: vec2<f32>) -> vec4<f32> {
    var t_3: f32;
    var box_1: vec2<f32>;
    var u: f32;
    var g: f32;
    var a: f32;
    var r: vec2<f32>;
    var c: vec2<f32>;

    t_3 = t_2;
    box_1 = box;
    let _e15 = t_3;
    u = (1f - pow((1f - clamp((_e15 / 0.8f), 0f, 1f)), 1.6f));
    let _e26 = t_3;
    let _e27 = glt_growth(_e26);
    g = _e27;
    let _e35 = u;
    a = (3.4915926f - (3.3415928f * _e35));
    let _e40 = box_1;
    let _e44 = box_1;
    let _e53 = box_1;
    let _e58 = u;
    r = vec2<f32>(mix(((((0.5f * _e40.x) + (0.15f * length(_e44))) + 0.07f) / 0.93f), (0.31f * max(_e53.x, 1f)), sqrt(_e58)), 0.3f);
    let _e64 = r;
    let _e65 = a;
    let _e67 = a;
    c = ((_e64 * vec2<f32>(cos(_e65), sin(_e67))) + vec2<f32>(0f, 0.04f));
    let _e76 = c;
    let _e78 = g;
    let _e80 = (_e76 * (1f - _e78));
    let _e83 = g;
    let _e84 = g;
    let _e88 = u;
    let _e93 = g;
    let _e97 = g;
    let _e102 = u;
    return vec4<f32>(_e80.x, _e80.y, mix(0.3f, 1f, (_e83 * _e84)), ((((0.9f * (_e88 - 0.5f)) * (1f - _e93)) * (1f - _e97)) - (0.6f * (1f - _e102))));
}

fn glt_edgeDist(l: vec2<f32>, P: vec4<f32>, box_2: vec2<f32>) -> f32 {
    var l_1: vec2<f32>;
    var P_1: vec4<f32>;
    var box_3: vec2<f32>;
    var e: vec2<f32>;

    l_1 = l;
    P_1 = P;
    box_3 = box_2;
    let _e15 = l_1;
    let _e18 = box_3;
    let _e20 = P_1;
    e = (abs(_e15) - ((0.5f * _e18) * _e20.z));
    let _e25 = e;
    let _e27 = e;
    return max(_e25.x, _e27.y);
}

fn glt_card(acc: vec4<f32>, q: vec2<f32>, box_4: vec2<f32>, t_4: f32, age: f32, shadow: f32, flash: f32, px: f32) -> vec4<f32> {
    var acc_1: vec4<f32>;
    var q_1: vec2<f32>;
    var box_5: vec2<f32>;
    var t_5: f32;
    var age_1: f32;
    var shadow_1: f32;
    var flash_1: f32;
    var px_1: f32;
    var P_2: vec4<f32>;
    var k: f32;
    var c_1: f32;
    var s: f32;
    var rot: mat2x2<f32>;
    var l_2: vec2<f32>;
    var ds: f32;
    var d: f32;
    var aa: f32;
    var cov: f32;
    var col: vec4<f32>;

    acc_1 = acc;
    q_1 = q;
    box_5 = box_4;
    t_5 = t_4;
    age_1 = age;
    shadow_1 = shadow;
    flash_1 = flash;
    px_1 = px;
    let _e25 = t_5;
    let _e26 = box_5;
    let _e27 = glt_pose(_e25, _e26);
    P_2 = _e27;
    let _e30 = t_5;
    let _e31 = glt_growth(_e30);
    k = (1f - _e31);
    let _e34 = P_2;
    c_1 = cos(_e34.w);
    let _e38 = P_2;
    s = sin(_e38.w);
    let _e42 = c_1;
    let _e43 = s;
    let _e45 = s;
    let _e46 = c_1;
    rot = mat2x2<f32>(vec2<f32>(_e42, -(_e43)), vec2<f32>(_e45, _e46));
    let _e51 = rot;
    let _e52 = q_1;
    let _e53 = P_2;
    l_2 = (_e51 * (_e52 - _e53.xy));
    let _e58 = l_2;
    let _e59 = rot;
    let _e65 = k;
    let _e68 = P_2;
    let _e69 = box_5;
    let _e70 = glt_edgeDist((_e58 - ((_e59 * vec2<f32>(0.018f, -0.026f)) * _e65)), _e68, _e69);
    ds = _e70;
    let _e72 = acc_1;
    let _e74 = acc_1;
    let _e78 = shadow_1;
    let _e80 = k;
    let _e87 = ds;
    let _e92 = (_e74.xyz * (1f - (((0.5f * _e78) * sqrt(_e80)) * (1f - smoothstep(-0.02f, 0.03f, _e87)))));
    acc_1.x = _e92.x;
    acc_1.y = _e92.y;
    acc_1.z = _e92.z;
    let _e99 = l_2;
    let _e100 = P_2;
    let _e101 = box_5;
    let _e102 = glt_edgeDist(_e99, _e100, _e101);
    d = _e102;
    let _e104 = px_1;
    let _e105 = k;
    aa = (_e104 * clamp((_e105 * 12f), 0.0001f, 1f));
    let _e114 = d;
    let _e115 = aa;
    cov = clamp((0.5f - (_e114 / _e115)), 0f, 1f);
    let _e122 = l_2;
    let _e123 = box_5;
    let _e124 = P_2;
    let _e136 = glt_getToColor(clamp(((_e122 / (_e123 * _e124.z)) + vec2(0.5f)), vec2(0f), vec2(1f)));
    col = _e136;
    let _e138 = col;
    let _e140 = d;
    let _e142 = k;
    let _e146 = aa;
    col = mix(_e138, glt_border, vec4(clamp((0.5f + ((_e140 + (0.016f * sqrt(_e142))) / _e146)), 0f, 1f)));
    let _e154 = col;
    let _e156 = col;
    let _e160 = age_1;
    let _e165 = k;
    let _e168 = (_e156.xyz * (1f - ((0.3f * clamp(_e160, 0f, 1f)) * _e165)));
    col.x = _e168.x;
    col.y = _e168.y;
    col.z = _e168.z;
    let _e175 = col;
    let _e177 = col;
    let _e181 = flash_1;
    let _e182 = k;
    let _e185 = mix(_e177.xyz, vec3(1f), vec3((_e181 * _e182)));
    col.x = _e185.x;
    col.y = _e185.y;
    col.z = _e185.z;
    let _e192 = acc_1;
    let _e193 = col;
    let _e194 = cov;
    return mix(_e192, _e193, vec4(_e194));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var box_6: vec2<f32>;
    var q_2: vec2<f32>;
    var px_2: f32 = 0.002f;
    var p_4: f32;
    var acc_2: vec4<f32>;
    var n: f32 = 7f;
    var i: i32 = 1i;
    var t_6: f32;
    var age_2: f32;
    var last: f32;
    var flash_2: f32;

    uv_1 = uv;
    let _e11 = glt_ratio;
    box_6 = vec2<f32>(_e11, 1f);
    let _e15 = uv_1;
    let _e19 = box_6;
    q_2 = ((_e15 - vec2(0.5f)) * _e19);
    let _e24 = glt_progress;
    p_4 = _e24;
    let _e26 = uv_1;
    let _e27 = glt_getFromColor(_e26);
    acc_2 = _e27;
    let _e29 = acc_2;
    let _e31 = acc_2;
    let _e40 = p_4;
    let _e44 = (_e31.xyz * (1f - (0.35f * smoothstep(0f, 0.5f, _e40))));
    acc_2.x = _e44.x;
    acc_2.y = _e44.y;
    acc_2.z = _e44.z;
    loop {
        let _e60 = i;
        if !((_e60 <= glt_MAX_FLASHES)) {
            break;
        }
        {
            let _e66 = i;
            let _e68 = n;
            t_6 = (f32(_e66) / (_e68 + 1f));
            let _e73 = i;
            let _e75 = n;
            let _e77 = t_6;
            let _e78 = p_4;
            if ((f32(_e73) > _e75) || (_e77 > _e78)) {
                break;
            }
            let _e81 = p_4;
            let _e82 = t_6;
            let _e84 = n;
            age_2 = ((_e81 - _e82) * (_e84 + 1f));
            let _e89 = acc_2;
            let _e90 = q_2;
            let _e91 = box_6;
            let _e92 = t_6;
            let _e93 = age_2;
            let _e96 = age_2;
            let _e99 = px_2;
            let _e100 = glt_card(_e89, _e90, _e91, _e92, _e93, smoothstep(0f, 0.6f, _e96), 0f, _e99);
            acc_2 = _e100;
        }
        continuing {
            let _e63 = i;
            i = (_e63 + 1i);
        }
    }
    let _e101 = p_4;
    let _e102 = n;
    let _e107 = n;
    last = min(floor((_e101 * (_e102 + 1f))), _e107);
    let _e115 = last;
    let _e118 = p_4;
    let _e119 = n;
    let _e123 = last;
    flash_2 = ((0.5f * step(1f, _e115)) * exp((-(((_e118 * (_e119 + 1f)) - _e123)) * 9f)));
    let _e131 = acc_2;
    let _e132 = q_2;
    let _e133 = box_6;
    let _e134 = p_4;
    let _e139 = flash_2;
    let _e141 = px_2;
    let _e142 = glt_card(_e131, _e132, _e133, _e134, -1f, 1f, (0.6f * _e139), _e141);
    acc_2 = _e142;
    let _e143 = acc_2;
    let _e145 = acc_2;
    let _e148 = flash_2;
    let _e151 = p_4;
    let _e152 = glt_growth(_e151);
    let _e156 = (_e145.xyz + vec3(((0.15f * _e148) * (1f - _e152))));
    acc_2.x = _e156.x;
    acc_2.y = _e156.y;
    acc_2.z = _e156.z;
    let _e163 = acc_2;
    return _e163;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
