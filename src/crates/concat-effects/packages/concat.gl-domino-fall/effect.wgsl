// SPDX-License-Identifier: MIT
// DominoFall from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_count: i32 = 12i;

const glt_reverse: bool = false;

const glt_knock: f32 = 0.2f;

const glt_lean: f32 = 0.8f;

const glt_perspective: f32 = 0.8f;

const glt_shading: f32 = 0.6f;

const glt_PI: f32 = 3.1415927f;

const glt_EDGE: f32 = 0.0015f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_knockPart() -> f32 {
    return 0.2f;
}

fn glt_fallTime(j: f32, n: f32) -> f32 {
    var j_1: f32;
    var n_1: f32;
    var k: f32;
    var d: f32;

    j_1 = j;
    n_1 = n;
    let _e15 = glt_knockPart();
    k = _e15;
    let _e19 = n_1;
    let _e22 = k;
    d = (1f / (1f + ((_e19 - 1f) * _e22)));
    let _e27 = glt_progress;
    let _e28 = j_1;
    let _e29 = k;
    let _e31 = d;
    let _e34 = d;
    return clamp(((_e27 - ((_e28 * _e29) * _e31)) / _e34), 0f, 1f);
}

fn glt_fallAngle(t: f32) -> f32 {
    var t_1: f32;

    t_1 = t;
    let _e16 = t_1;
    let _e20 = t_1;
    return ((1.5707964f * _e16) * (0.2f + (0.8f * _e20)));
}

fn glt_slatPoint(j_2: f32, n_2: f32, w: f32, xc: f32, y: f32) -> vec4<f32> {
    var j_3: f32;
    var n_3: f32;
    var w_1: f32;
    var xc_1: f32;
    var y_1: f32;
    var none: vec4<f32> = vec4<f32>(0f, 0f, -1f, 0f);
    var t_2: f32;
    var a: f32;
    var c: f32;
    var s: f32;
    var eye: vec3<f32>;
    var dir: vec3<f32>;
    var den: f32;
    var r: f32;
    var hit: vec3<f32>;
    var h: f32;
    var side: f32;

    j_3 = j_2;
    n_3 = n_2;
    w_1 = w;
    xc_1 = xc;
    y_1 = y;
    let _e28 = j_3;
    let _e31 = j_3;
    let _e32 = n_3;
    if ((_e28 < 0f) || (_e31 > (_e32 - 1f))) {
        let _e37 = none;
        return _e37;
    }
    let _e38 = j_3;
    let _e39 = n_3;
    let _e40 = glt_fallTime(_e38, _e39);
    t_2 = _e40;
    let _e42 = t_2;
    if (_e42 >= 1f) {
        let _e45 = none;
        return _e45;
    }
    let _e46 = t_2;
    let _e47 = glt_fallAngle(_e46);
    a = _e47;
    let _e49 = a;
    c = cos(_e49);
    let _e52 = a;
    s = sin(_e52);
    let _e55 = j_3;
    let _e58 = w_1;
    let _e61 = c;
    eye = vec3<f32>(((_e55 + 0.5f) * _e58), (0.5f * _e61), -1.25f);
    let _e71 = xc_1;
    let _e72 = y_1;
    let _e75 = eye;
    dir = (vec3<f32>(_e71, _e72, 0f) - _e75);
    let _e78 = dir;
    let _e80 = c;
    let _e82 = dir;
    let _e84 = s;
    den = ((_e78.z * _e80) - (_e82.y * _e84));
    let _e88 = den;
    if (_e88 <= 0f) {
        let _e91 = none;
        return _e91;
    }
    let _e92 = eye;
    let _e94 = s;
    let _e96 = eye;
    let _e98 = c;
    let _e101 = den;
    r = (((_e92.y * _e94) - (_e96.z * _e98)) / _e101);
    let _e104 = eye;
    let _e105 = r;
    let _e106 = dir;
    hit = (_e104 + (_e105 * _e106));
    let _e110 = hit;
    let _e112 = c;
    let _e114 = hit;
    let _e116 = s;
    h = ((_e110.y * _e112) + (_e114.z * _e116));
    let _e120 = r;
    let _e123 = h;
    if ((_e120 <= 0f) || (_e123 < 0f)) {
        let _e127 = none;
        return _e127;
    }
    let _e132 = w_1;
    let _e134 = t_2;
    let _e135 = glt_knockPart();
    let _e140 = h;
    side = (((0.8f * _e132) * min((_e134 / _e135), 1f)) * _e140);
    let _e143 = hit;
    let _e145 = side;
    let _e147 = j_3;
    let _e148 = w_1;
    let _e151 = h;
    let _e152 = t_2;
    let _e153 = a;
    return vec4<f32>(((_e143.x - _e145) - (_e147 * _e148)), _e151, _e152, _e153);
}

fn glt_drawSlat(color: vec4<f32>, j_4: f32, pt: vec4<f32>, front: vec4<f32>, w_2: f32) -> vec4<f32> {
    var color_1: vec4<f32>;
    var j_5: f32;
    var pt_1: vec4<f32>;
    var front_1: vec4<f32>;
    var w_3: f32;
    var t_3: f32;
    var s_1: f32;
    var d_1: f32;
    var m: f32;
    var local: f32;
    var e: f32;
    var sx: f32;
    var local_1: f32;
    var img: vec4<f32>;
    var shade: f32;
    var reach: f32;

    color_1 = color;
    j_5 = j_4;
    pt_1 = pt;
    front_1 = front;
    w_3 = w_2;
    let _e21 = pt_1;
    t_3 = _e21.z;
    let _e24 = t_3;
    if (_e24 < 0f) {
        let _e27 = color_1;
        return _e27;
    }
    let _e28 = pt_1;
    s_1 = sin(_e28.w);
    let _e32 = pt_1;
    let _e34 = w_3;
    let _e35 = pt_1;
    d_1 = min(_e32.x, (_e34 - _e35.x));
    let _e41 = t_3;
    if (_e41 <= 0f) {
        {
            let _e44 = d_1;
            let _e47 = pt_1;
            if ((_e44 >= 0f) && (_e47.y <= 1f)) {
                local = 1f;
            } else {
                local = 0f;
            }
            let _e55 = local;
            m = _e55;
        }
    } else {
        {
            let _e57 = t_3;
            let _e66 = pt_1;
            let _e69 = s_1;
            e = ((glt_EDGE * min((10f * _e57), 1f)) * (1f + ((0.8f * _e66.y) * _e69)));
            let _e74 = d_1;
            let _e75 = e;
            let _e83 = pt_1;
            let _e86 = pt_1;
            let _e92 = e;
            m = (clamp(((_e74 / _e75) + 0.5f), 0f, 1f) * clamp(((((1f - _e83.y) * max(cos(_e86.w), 0.05f)) / _e92) + 0.5f), 0f, 1f));
        }
    }
    let _e100 = m;
    if (_e100 <= 0f) {
        let _e103 = color_1;
        return _e103;
    }
    let _e104 = j_5;
    let _e105 = w_3;
    let _e107 = pt_1;
    let _e110 = w_3;
    let _e113 = glt_ratio;
    sx = (((_e104 * _e105) + clamp(_e107.x, 0f, _e110)) / _e113);
    if glt_reverse {
        let _e117 = sx;
        local_1 = (1f - _e117);
    } else {
        let _e119 = sx;
        local_1 = _e119;
    }
    let _e121 = local_1;
    let _e122 = pt_1;
    let _e127 = glt_getFromColor(vec2<f32>(_e121, min(_e122.y, 1f)));
    img = _e127;
    let _e130 = s_1;
    let _e134 = pt_1;
    shade = (1f - ((glt_shading * _e130) * (0.4f + (0.6f * _e134.y))));
    let _e141 = front_1;
    let _e145 = front_1;
    let _e147 = t_3;
    let _e150 = front_1;
    if (((_e141.z >= 0f) && (_e145.z < _e147)) && (_e150.x < 0f)) {
        {
            let _e156 = front_1;
            reach = clamp((1f - ((_e156.y - 1f) / 0.05f)), 0f, 1f);
            let _e167 = shade;
            let _e172 = front_1;
            let _e175 = w_3;
            let _e180 = reach;
            let _e182 = t_3;
            let _e183 = front_1;
            let _e186 = glt_knockPart();
            shade = (_e167 * (1f - (((0.36f * exp((_e172.x / (0.15f * _e175)))) * _e180) * min(((_e182 - _e183.z) / _e186), 1f))));
        }
    }
    let _e193 = img;
    let _e195 = img;
    let _e197 = shade;
    let _e198 = (_e195.xyz * _e197);
    img.x = _e198.x;
    img.y = _e198.y;
    img.z = _e198.z;
    let _e205 = color_1;
    let _e206 = img;
    let _e207 = m;
    return mix(_e205, _e206, vec4(_e207));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var local_2: i32;
    var n_4: f32;
    var w_4: f32;
    var local_3: f32;
    var xc_2: f32;
    var col: f32;
    var color_2: vec4<f32>;
    var t0_: f32;
    var cur: vec4<f32>;

    uv_1 = uv;
    if false {
        local_2 = 1i;
    } else {
        local_2 = glt_count;
    }
    let _e18 = local_2;
    n_4 = f32(_e18);
    let _e21 = glt_ratio;
    let _e22 = n_4;
    w_4 = (_e21 / _e22);
    if glt_reverse {
        let _e26 = uv_1;
        local_3 = (1f - _e26.x);
    } else {
        let _e29 = uv_1;
        local_3 = _e29.x;
    }
    let _e32 = local_3;
    let _e33 = glt_ratio;
    xc_2 = (_e32 * _e33);
    let _e36 = xc_2;
    let _e37 = w_4;
    let _e41 = n_4;
    col = clamp(floor((_e36 / _e37)), 0f, (_e41 - 1f));
    let _e46 = uv_1;
    let _e47 = glt_getToColor(_e46);
    color_2 = _e47;
    let _e49 = col;
    let _e50 = n_4;
    let _e51 = glt_fallTime(_e49, _e50);
    t0_ = _e51;
    let _e53 = color_2;
    let _e55 = color_2;
    let _e61 = t0_;
    let _e64 = t0_;
    let _e69 = uv_1;
    let _e75 = (_e55.xyz * (1f - (((1.44f * _e61) * (1f - _e64)) * exp((-40f * _e69.y)))));
    color_2.x = _e75.x;
    color_2.y = _e75.y;
    color_2.z = _e75.z;
    let _e82 = col;
    let _e83 = n_4;
    let _e84 = w_4;
    let _e85 = xc_2;
    let _e86 = uv_1;
    let _e88 = glt_slatPoint(_e82, _e83, _e84, _e85, _e86.y);
    cur = _e88;
    let _e90 = color_2;
    let _e91 = col;
    let _e94 = col;
    let _e97 = n_4;
    let _e98 = w_4;
    let _e99 = xc_2;
    let _e100 = uv_1;
    let _e102 = glt_slatPoint((_e94 - 1f), _e97, _e98, _e99, _e100.y);
    let _e103 = cur;
    let _e104 = w_4;
    let _e105 = glt_drawSlat(_e90, (_e91 - 1f), _e102, _e103, _e104);
    color_2 = _e105;
    let _e106 = color_2;
    let _e107 = col;
    let _e108 = cur;
    let _e109 = col;
    let _e112 = n_4;
    let _e113 = w_4;
    let _e114 = xc_2;
    let _e115 = uv_1;
    let _e117 = glt_slatPoint((_e109 + 1f), _e112, _e113, _e114, _e115.y);
    let _e118 = w_4;
    let _e119 = glt_drawSlat(_e106, _e107, _e108, _e117, _e118);
    color_2 = _e119;
    let _e120 = color_2;
    return _e120;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
