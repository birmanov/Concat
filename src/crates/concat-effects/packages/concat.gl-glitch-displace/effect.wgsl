// SPDX-License-Identifier: MIT
// GlitchDisplace from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by Matt DesLauriers; license: MIT. Translated from GLSL to WGSL for Concat.

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_random(co: vec2<f32>) -> f32 {
    var co_1: vec2<f32>;
    var a: f32 = 12.9898f;
    var b: f32 = 78.233f;
    var c: f32 = 43758.547f;
    var dt: f32;
    var sn: f32;

    co_1 = co;
    let _e11 = co_1;
    let _e13 = a;
    let _e14 = b;
    dt = dot(_e11.xy, vec2<f32>(_e13, _e14));
    let _e18 = dt;
    sn = (_e18 - (floor((_e18 / 3.14f)) * 3.14f));
    let _e25 = sn;
    let _e27 = c;
    return fract((sin(_e25) * _e27));
}

fn glt_voronoi(x: vec2<f32>) -> f32 {
    var x_1: vec2<f32>;
    var p_4: vec2<f32>;
    var f: vec2<f32>;
    var res: f32 = 8f;
    var j: f32 = -1f;
    var i: f32;
    var b_1: vec2<f32>;
    var r: vec2<f32>;
    var d: f32;

    x_1 = x;
    let _e5 = x_1;
    p_4 = floor(_e5);
    let _e8 = x_1;
    f = fract(_e8);
    loop {
        let _e16 = j;
        if !((_e16 <= 1f)) {
            break;
        }
        i = -1f;
        loop {
            let _e26 = i;
            if !((_e26 <= 1f)) {
                break;
            }
            {
                let _e33 = i;
                let _e34 = j;
                b_1 = vec2<f32>(_e33, _e34);
                let _e37 = b_1;
                let _e38 = f;
                let _e40 = p_4;
                let _e41 = b_1;
                let _e43 = glt_random((_e40 + _e41));
                r = ((_e37 - _e38) + vec2(_e43));
                let _e47 = r;
                let _e48 = r;
                d = dot(_e47, _e48);
                let _e51 = res;
                let _e52 = d;
                res = min(_e51, _e52);
            }
            continuing {
                let _e30 = i;
                i = (_e30 + 1f);
            }
        }
        continuing {
            let _e20 = j;
            j = (_e20 + 1f);
        }
    }
    let _e54 = res;
    return sqrt(_e54);
}

fn glt_displace(tex: vec4<f32>, texCoord: vec2<f32>, dotDepth: f32, textureDepth: f32, strength: f32) -> vec2<f32> {
    var tex_1: vec4<f32>;
    var texCoord_1: vec2<f32>;
    var dotDepth_1: f32;
    var textureDepth_1: f32;
    var strength_1: f32;
    var b_2: f32;
    var g: f32;
    var r_1: f32;
    var dt_1: vec4<f32>;
    var dis: vec4<f32>;
    var res_uv: vec2<f32>;

    tex_1 = tex;
    texCoord_1 = texCoord;
    dotDepth_1 = dotDepth;
    textureDepth_1 = textureDepth;
    strength_1 = strength;
    let _e14 = texCoord_1;
    let _e19 = glt_voronoi(((0.003f * _e14) + vec2(2f)));
    b_2 = _e19;
    let _e22 = texCoord_1;
    let _e24 = glt_voronoi((0.2f * _e22));
    g = _e24;
    let _e26 = texCoord_1;
    let _e30 = glt_voronoi((_e26 - vec2(1f)));
    r_1 = _e30;
    let _e32 = tex_1;
    dt_1 = (_e32 * 1f);
    let _e36 = dt_1;
    let _e37 = dotDepth_1;
    let _e42 = tex_1;
    let _e43 = textureDepth_1;
    dis = (((_e36 * _e37) + vec4(1f)) - (_e42 * _e43));
    let _e48 = dis;
    let _e52 = textureDepth_1;
    let _e53 = dotDepth_1;
    dis.x = ((_e48.x - 1f) + (_e52 * _e53));
    let _e57 = dis;
    let _e61 = textureDepth_1;
    let _e62 = dotDepth_1;
    dis.y = ((_e57.y - 1f) + (_e61 * _e62));
    let _e66 = dis;
    let _e68 = strength_1;
    dis.x = (_e66.x * _e68);
    let _e71 = dis;
    let _e73 = strength_1;
    dis.y = (_e71.y * _e73);
    let _e75 = texCoord_1;
    res_uv = _e75;
    let _e78 = res_uv;
    let _e80 = dis;
    res_uv.x = ((_e78.x + _e80.x) - 0f);
    let _e86 = res_uv;
    let _e88 = dis;
    res_uv.y = (_e86.y + _e88.y);
    let _e91 = res_uv;
    return _e91;
}

fn glt_ease1_(t: f32) -> f32 {
    var t_1: f32;
    var local: f32;
    var local_1: f32;

    t_1 = t;
    let _e5 = t_1;
    let _e8 = t_1;
    if ((_e5 == 0f) || (_e8 == 1f)) {
        let _e12 = t_1;
        local_1 = _e12;
    } else {
        let _e13 = t_1;
        if (_e13 < 0.5f) {
            let _e19 = t_1;
            local = (0.5f * pow(2f, ((20f * _e19) - 10f)));
        } else {
            let _e29 = t_1;
            local = ((-0.5f * pow(2f, (10f - (_e29 * 20f)))) + 1f);
        }
        let _e38 = local;
        local_1 = _e38;
    }
    let _e40 = local_1;
    return _e40;
}

fn glt_ease2_(t_2: f32) -> f32 {
    var t_3: f32;
    var local_2: f32;

    t_3 = t_2;
    let _e5 = t_3;
    if (_e5 == 1f) {
        let _e8 = t_3;
        local_2 = _e8;
    } else {
        let _e13 = t_3;
        local_2 = (1f - pow(2f, (-10f * _e13)));
    }
    let _e18 = local_2;
    return _e18;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_5: vec2<f32>;
    var color1_: vec4<f32>;
    var color2_: vec4<f32>;
    var disp: vec2<f32>;
    var disp2_: vec2<f32>;
    var dColor1_: vec4<f32>;
    var dColor2_: vec4<f32>;
    var val: f32;
    var gray: vec3<f32>;

    uv_1 = uv;
    let _e5 = uv_1;
    p_5 = (_e5.xy / vec2(1f));
    let _e12 = p_5;
    let _e13 = glt_getFromColor(_e12);
    color1_ = _e13;
    let _e15 = p_5;
    let _e16 = glt_getToColor(_e15);
    color2_ = _e16;
    let _e18 = color1_;
    let _e19 = p_5;
    let _e23 = glt_progress;
    let _e24 = glt_ease1_(_e23);
    let _e26 = glt_displace(_e18, _e19, 0.33f, 0.7f, (1f - _e24));
    disp = _e26;
    let _e28 = color2_;
    let _e29 = p_5;
    let _e32 = glt_progress;
    let _e33 = glt_ease2_(_e32);
    let _e34 = glt_displace(_e28, _e29, 0.33f, 0.5f, _e33);
    disp2_ = _e34;
    let _e36 = disp;
    let _e37 = glt_getToColor(_e36);
    dColor1_ = _e37;
    let _e39 = disp2_;
    let _e40 = glt_getFromColor(_e39);
    dColor2_ = _e40;
    let _e42 = glt_progress;
    let _e43 = glt_ease1_(_e42);
    val = _e43;
    let _e45 = dColor2_;
    let _e46 = dColor1_;
    gray = vec3(dot(min(_e45, _e46).xyz, vec3<f32>(0.299f, 0.587f, 0.114f)));
    let _e56 = gray;
    let _e58 = (_e56 * 2f);
    let _e59 = dColor2_;
    dColor2_ = vec4<f32>(_e58.x, _e58.y, _e58.z, _e59.w);
    let _e65 = color1_;
    let _e66 = dColor2_;
    let _e69 = glt_progress;
    color1_ = mix(_e65, _e66, vec4(smoothstep(0f, 0.5f, _e69)));
    let _e73 = color2_;
    let _e74 = dColor1_;
    let _e77 = glt_progress;
    color2_ = mix(_e73, _e74, vec4(smoothstep(1f, 0.5f, _e77)));
    let _e81 = color1_;
    let _e82 = color2_;
    let _e83 = val;
    return mix(_e81, _e82, vec4(_e83));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
