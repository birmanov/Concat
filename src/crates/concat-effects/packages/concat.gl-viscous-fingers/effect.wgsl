// SPDX-License-Identifier: MIT
// ViscousFingers from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_center: vec2<f32> = vec2<f32>(0.5f, 0.5f);

const glt_fingers: i32 = 5i;

const glt_TAU: f32 = 6.2831855f;

const glt_AA: f32 = 0.0025f;

const glt_R0_: f32 = 0.07f;

const glt_LIGHT: vec3<f32> = vec3<f32>(-0.4511f, 0.5514f, 0.7018f);

const glt_HALFWAY: vec3<f32> = vec3<f32>(-0.2445f, 0.2989f, 0.9224f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_vfHash(p_4: f32) -> f32 {
    var p_5: f32;

    p_5 = p_4;
    let _e12 = p_5;
    p_5 = fract((_e12 * 0.1031f));
    let _e16 = p_5;
    let _e17 = p_5;
    p_5 = (_e16 * (_e17 + 33.33f));
    let _e21 = p_5;
    let _e22 = p_5;
    let _e23 = p_5;
    p_5 = (_e21 * (_e22 + _e23));
    let _e26 = p_5;
    return fract(_e26);
}

fn glt_vfCap(r: f32, lim: f32, w: f32) -> f32 {
    var r_1: f32;
    var lim_1: f32;
    var w_1: f32;
    var x: f32;

    r_1 = r;
    lim_1 = lim;
    w_1 = w;
    let _e16 = lim_1;
    let _e17 = r_1;
    let _e19 = w_1;
    x = clamp(((_e16 - _e17) / max(_e19, 0.0001f)), 0f, 1f);
    let _e27 = x;
    let _e29 = x;
    return sqrt((_e27 * (2f - _e29)));
}

fn glt_vfMirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e14 = v_1;
    let _e16 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e14 - (floor((_e14 / _e16)) * _e16)))));
}

fn glt_vfSplit(c: f32, l: f32, s: f32) -> f32 {
    var c_1: f32;
    var l_1: f32;
    var s_1: f32;

    c_1 = c;
    l_1 = l;
    s_1 = s;
    let _e16 = s_1;
    let _e20 = c_1;
    let _e22 = l_1;
    let _e27 = glt_vfHash(((_e20 + (97f * _e22)) + 11.7f));
    return ((glt_R0_ * _e16) * (0.8f + (0.4f * _e27)));
}

fn glt_vfFinger(l_2: f32, n: f32, c_2: f32, a: f32, r_2: f32, n0_: f32, Rt: f32, fill: f32) -> f32 {
    var l_3: f32;
    var n_1: f32;
    var c_3: f32;
    var a_1: f32;
    var r_3: f32;
    var n0_1: f32;
    var Rt_1: f32;
    var fill_1: f32;
    var g: f32 = 1f;
    var ck: f32;
    var lk: f32;
    var k: i32 = 0i;
    var split: f32;
    var local: f32;
    var rs: f32;
    var cell: f32;
    var local_1: f32;
    var fork: f32;
    var local_2: f32;
    var ac: f32;
    var tip: f32;
    var w_2: f32;
    var local_3: f32;
    var end: f32;

    l_3 = l_2;
    n_1 = n;
    c_3 = c_2;
    a_1 = a;
    r_3 = r_2;
    n0_1 = n0_;
    Rt_1 = Rt;
    fill_1 = fill;
    let _e28 = c_3;
    ck = _e28;
    let _e30 = l_3;
    lk = _e30;
    loop {
        let _e34 = k;
        if !((_e34 < 5i)) {
            break;
        }
        {
            let _e41 = lk;
            if (_e41 < 0f) {
                break;
            }
            let _e44 = g;
            let _e47 = ck;
            let _e49 = lk;
            let _e54 = glt_vfHash(((_e47 + (97f * _e49)) + 3.1f));
            g = min(_e44, (0.68f + (0.32f * _e54)));
            let _e58 = ck;
            ck = floor((_e58 * 0.5f));
            let _e62 = lk;
            lk = (_e62 - 1f);
        }
        continuing {
            let _e38 = k;
            k = (_e38 + 1i);
        }
    }
    let _e65 = c_3;
    let _e66 = l_3;
    let _e68 = n_1;
    let _e70 = n0_1;
    let _e72 = glt_vfSplit(_e65, _e66, ((2f * _e68) / _e70));
    split = _e72;
    let _e74 = l_3;
    if (_e74 < 0.5f) {
        local = 0f;
    } else {
        let _e78 = c_3;
        let _e82 = l_3;
        let _e85 = n_1;
        let _e86 = n0_1;
        let _e88 = glt_vfSplit(floor((_e78 * 0.5f)), (_e82 - 1f), (_e85 / _e86));
        let _e95 = n_1;
        local = (_e88 * (1f - (3.7699115f / _e95)));
    }
    let _e100 = local;
    rs = _e100;
    let _e102 = r_3;
    let _e104 = n_1;
    cell = ((glt_TAU * _e102) / _e104);
    let _e107 = l_3;
    if (_e107 < 0.5f) {
        local_1 = 1f;
    } else {
        let _e111 = rs;
        let _e112 = rs;
        let _e114 = split;
        let _e115 = rs;
        let _e119 = r_3;
        local_1 = smoothstep(_e111, (_e112 + (0.6f * (_e114 - _e115))), _e119);
    }
    let _e122 = local_1;
    fork = _e122;
    let _e124 = c_3;
    if ((_e124 - (floor((_e124 / 2f)) * 2f)) < 0.5f) {
        local_2 = 0.5f;
    } else {
        local_2 = -0.5f;
    }
    let _e136 = local_2;
    let _e138 = fork;
    ac = (_e136 * (1f - _e138));
    let _e142 = Rt_1;
    let _e143 = g;
    let _e145 = fill_1;
    tip = (_e142 * mix(_e143, 1f, _e145));
    let _e153 = tip;
    let _e154 = r_3;
    let _e159 = fill_1;
    let _e162 = fork;
    let _e165 = cell;
    let _e170 = fill_1;
    w_2 = (((mix(mix(0.2f, 0.3f, smoothstep(0f, 0.3f, (_e153 - _e154))), 0.56f, _e159) * (2f - _e162)) * _e165) + (0.0075f * _e170));
    let _e174 = l_3;
    if (_e174 < 3.5f) {
        let _e177 = tip;
        let _e178 = split;
        let _e179 = w_2;
        local_3 = min(_e177, (_e178 + _e179));
    } else {
        let _e182 = tip;
        local_3 = _e182;
    }
    let _e184 = local_3;
    end = _e184;
    let _e186 = a_1;
    let _e187 = ac;
    let _e190 = cell;
    let _e192 = w_2;
    let _e193 = r_3;
    let _e194 = end;
    let _e195 = w_2;
    let _e196 = glt_vfCap(_e193, _e194, _e195);
    let _e199 = r_3;
    let _e200 = end;
    let _e202 = rs;
    let _e203 = r_3;
    return max(((abs((_e186 - _e187)) * _e190) - (_e192 * _e196)), max((_e199 - _e200), (_e202 - _e203)));
}

fn glt_vfField(q: vec2<f32>, Rt_2: f32, fill_2: f32) -> f32 {
    var q_1: vec2<f32>;
    var Rt_3: f32;
    var fill_3: f32;
    var r_4: f32;
    var local_4: f32;
    var th: f32;
    var n0_2: f32 = 5f;
    var dist: f32;
    var n_2: f32;
    var l_4: i32 = 0i;
    var fl: f32;
    var x_1: f32;
    var c_4: f32;
    var a_2: f32;
    var local_5: f32;
    var side: f32;

    q_1 = q;
    Rt_3 = Rt_2;
    fill_3 = fill_2;
    let _e16 = q_1;
    r_4 = length(_e16);
    let _e19 = q_1;
    let _e21 = q_1;
    let _e22 = q_1;
    if (dot(_e21, _e22) > 0f) {
        let _e26 = q_1;
        local_4 = _e26.x;
    } else {
        local_4 = 1f;
    }
    let _e30 = local_4;
    th = ((atan2(_e19.y, _e30) / glt_TAU) + 0.5f);
    let _e36 = th;
    let _e38 = r_4;
    let _e41 = th;
    let _e49 = r_4;
    let _e52 = th;
    let _e61 = r_4;
    th = (_e36 + (((0.012f * sin(((_e38 * 11f) + ((glt_TAU * _e41) * 3f)))) + (0.007f * sin(((_e49 * 23f) - ((glt_TAU * _e52) * 7f))))) / (0.3f + _e61)));
    let _e68 = r_4;
    let _e69 = Rt_3;
    dist = (_e68 - min(_e69, glt_R0_));
    let _e73 = n0_2;
    n_2 = _e73;
    loop {
        let _e77 = l_4;
        if !((_e77 < 5i)) {
            break;
        }
        {
            let _e84 = l_4;
            fl = f32(_e84);
            let _e87 = th;
            let _e88 = n_2;
            x_1 = (_e87 * _e88);
            let _e91 = x_1;
            c_4 = floor(_e91);
            let _e94 = x_1;
            let _e95 = c_4;
            a_2 = ((_e94 - _e95) - 0.5f);
            let _e100 = a_2;
            if (_e100 < 0f) {
                local_5 = -1f;
            } else {
                local_5 = 1f;
            }
            let _e107 = local_5;
            side = _e107;
            let _e109 = dist;
            let _e110 = fl;
            let _e111 = n_2;
            let _e112 = c_4;
            let _e113 = n_2;
            let _e118 = a_2;
            let _e119 = r_4;
            let _e120 = n0_2;
            let _e121 = Rt_3;
            let _e122 = fill_3;
            let _e123 = glt_vfFinger(_e110, _e111, (_e112 - (floor((_e112 / _e113)) * _e113)), _e118, _e119, _e120, _e121, _e122);
            dist = min(_e109, _e123);
            let _e125 = dist;
            let _e126 = fl;
            let _e127 = n_2;
            let _e128 = c_4;
            let _e129 = side;
            let _e130 = (_e128 + _e129);
            let _e131 = n_2;
            let _e136 = a_2;
            let _e137 = side;
            let _e139 = r_4;
            let _e140 = n0_2;
            let _e141 = Rt_3;
            let _e142 = fill_3;
            let _e143 = glt_vfFinger(_e126, _e127, (_e130 - (floor((_e130 / _e131)) * _e131)), (_e136 - _e137), _e139, _e140, _e141, _e142);
            dist = min(_e125, _e143);
            let _e145 = n_2;
            n_2 = (_e145 * 2f);
        }
        continuing {
            let _e81 = l_4;
            l_4 = (_e81 + 1i);
        }
    }
    let _e148 = dist;
    return _e148;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var asp: vec2<f32>;
    var q_2: vec2<f32>;
    var dir: vec2<f32>;
    var rmax: f32;
    var t: f32;
    var Rt_4: f32;
    var fill_4: f32;
    var grow: f32;
    var EPS: vec2<f32> = vec2<f32>(0.002f, 0f);
    var d: f32;
    var grad: vec2<f32>;
    var gdir: vec2<f32>;
    var slope: f32;
    var nrm: vec3<f32>;
    var diffuse: f32;
    var spec: f32;
    var suv: vec2<f32>;
    var oil: vec4<f32>;
    var air: vec4<f32>;

    uv_1 = uv;
    let _e12 = glt_ratio;
    asp = vec2<f32>(_e12, 1f);
    let _e16 = uv_1;
    let _e18 = asp;
    q_2 = ((_e16 - glt_center) * _e18);
    let _e21 = q_2;
    let _e22 = q_2;
    dir = (_e21 / vec2(max(length(_e22), 0.0001f)));
    let _e47 = asp;
    rmax = length((vec2<f32>(0.5f, 0.5f) * _e47));
    let _e51 = glt_progress;
    t = _e51;
    let _e53 = t;
    let _e54 = rmax;
    Rt_4 = ((_e53 * (_e54 + 0.1f)) / 0.55f);
    let _e61 = t;
    fill_4 = clamp(((_e61 - 0.45f) / 0.55f), 0f, 1f);
    let _e72 = Rt_4;
    let _e75 = fill_4;
    let _e76 = fill_4;
    grow = (smoothstep(0f, 0.08f, _e72) * (1f - (_e75 * _e76)));
    let _e85 = q_2;
    let _e86 = Rt_4;
    let _e87 = fill_4;
    let _e88 = glt_vfField(_e85, _e86, _e87);
    d = _e88;
    let _e90 = q_2;
    let _e91 = EPS;
    let _e93 = Rt_4;
    let _e94 = fill_4;
    let _e95 = glt_vfField((_e90 + _e91), _e93, _e94);
    let _e96 = d;
    let _e98 = q_2;
    let _e99 = EPS;
    let _e102 = Rt_4;
    let _e103 = fill_4;
    let _e104 = glt_vfField((_e98 + _e99.yx), _e102, _e103);
    let _e105 = d;
    let _e108 = EPS;
    grad = (vec2<f32>((_e95 - _e96), (_e104 - _e105)) / vec2(_e108.x));
    let _e113 = grad;
    let _e114 = grad;
    gdir = (_e113 / vec2(max(length(_e114), 0.0001f)));
    let _e122 = d;
    let _e130 = grow;
    slope = ((0.4f * exp((-(max(_e122, 0f)) / 0.01f))) * _e130);
    let _e133 = slope;
    let _e135 = gdir;
    let _e136 = (-(_e133) * _e135);
    nrm = normalize(vec3<f32>(_e136.x, _e136.y, 1f));
    let _e145 = nrm;
    diffuse = max((1f + (0.9f * (dot(_e145, glt_LIGHT) - 0.7018f))), 0f);
    let _e157 = nrm;
    spec = max((pow(max(dot(_e157, glt_HALFWAY), 0f), 40f) - 0.039515886f), 0f);
    let _e173 = uv_1;
    let _e174 = dir;
    let _e177 = d;
    let _e185 = grow;
    let _e187 = asp;
    suv = (_e173 - ((((_e174 * 0.03f) * exp((-(max(_e177, 0f)) / 0.05f))) * _e185) / _e187));
    let _e191 = suv;
    let _e192 = glt_vfMirror(_e191);
    let _e193 = glt_getFromColor(_e192);
    oil = _e193;
    let _e195 = oil;
    let _e197 = oil;
    let _e199 = diffuse;
    let _e202 = spec;
    let _e204 = oil;
    let _e208 = ((_e197.xyz * _e199) + vec3(((0.4f * _e202) * _e204.w)));
    oil.x = _e208.x;
    oil.y = _e208.y;
    oil.z = _e208.z;
    let _e215 = uv_1;
    let _e216 = glt_getToColor(_e215);
    air = _e216;
    let _e218 = air;
    let _e220 = air;
    let _e224 = grow;
    let _e226 = d;
    let _e234 = (_e220.xyz * (1f - ((0.35f * _e224) * exp((min(_e226, 0f) / 0.006f)))));
    air.x = _e234.x;
    air.y = _e234.y;
    air.z = _e234.z;
    let _e241 = air;
    let _e242 = oil;
    let _e248 = d;
    return mix(_e241, _e242, vec4(smoothstep(-0.005f, 0f, _e248)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
