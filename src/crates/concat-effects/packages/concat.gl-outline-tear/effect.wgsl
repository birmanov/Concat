// SPDX-License-Identifier: MIT
// OutlineTear from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_rim: f32 = 0.012f;

const glt_roughness: f32 = 0.025f;

const glt_paper: vec4<f32> = vec4<f32>(1f, 0.98f, 0.94f, 1f);

const glt_shadow: vec4<f32> = vec4<f32>(0f, 0f, 0f, 0.4f);

const glt_SPACING: f32 = 0.2f;

const glt_LO: f32 = 0.15f;

const glt_HI: f32 = 0.85f;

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
    let _e12 = p_5;
    let _e13 = glt_getFromColor(_e12);
    return dot(_e13.xyz, vec3<f32>(0.299f, 0.587f, 0.114f));
}

fn glt_knot(i: f32) -> f32 {
    var i_1: f32;
    var x: f32;
    var prev: f32;
    var sw: f32 = 0.0001f;
    var sy: f32 = 0.00005f;
    var j: i32 = 1i;
    var y: f32;
    var cur: f32;
    var m: f32;
    var d: f32;
    var w: f32;

    i_1 = i;
    let _e12 = i_1;
    let _e14 = glt_ratio;
    x = clamp(((_e12 * glt_SPACING) / _e14), 0f, 1f);
    let _e20 = x;
    let _e22 = glt_luma(vec2<f32>(_e20, glt_LO));
    prev = _e22;
    loop {
        let _e30 = j;
        if !((_e30 < 9i)) {
            break;
        }
        {
            let _e37 = j;
            y = mix(glt_LO, glt_HI, (f32(_e37) / 8f));
            let _e43 = x;
            let _e44 = y;
            let _e46 = glt_luma(vec2<f32>(_e43, _e44));
            cur = _e46;
            let _e48 = y;
            m = (_e48 - 0.043750003f);
            let _e59 = cur;
            let _e60 = prev;
            let _e66 = m;
            d = ((4f * abs((_e59 - _e60))) * (1f - (1.2f * abs((_e66 - 0.5f)))));
            let _e74 = d;
            let _e75 = d;
            let _e77 = d;
            let _e79 = d;
            w = (((_e74 * _e75) * _e77) * _e79);
            let _e82 = sw;
            let _e83 = w;
            sw = (_e82 + _e83);
            let _e85 = sy;
            let _e86 = w;
            let _e87 = m;
            sy = (_e85 + (_e86 * _e87));
            let _e90 = cur;
            prev = _e90;
        }
        continuing {
            let _e34 = j;
            j = (_e34 + 1i);
        }
    }
    let _e91 = sy;
    let _e92 = sw;
    return (_e91 / _e92);
}

fn glt_tri(x_1: f32) -> f32 {
    var x_2: f32;

    x_2 = x_1;
    let _e12 = x_2;
    return (abs((fract(_e12) - 0.5f)) - 0.25f);
}

fn glt_outline(x_3: f32) -> f32 {
    var x_4: f32;
    var u: f32;
    var i_2: f32;
    var f: f32;
    var a: f32;
    var b: f32;
    var c: f32;

    x_4 = x_3;
    let _e12 = x_4;
    let _e13 = glt_ratio;
    u = ((_e12 * _e13) / glt_SPACING);
    let _e17 = u;
    i_2 = floor((_e17 + 0.5f));
    let _e22 = u;
    let _e23 = i_2;
    f = ((_e22 - _e23) + 0.5f);
    let _e28 = i_2;
    let _e31 = glt_knot((_e28 - 1f));
    a = _e31;
    let _e33 = i_2;
    let _e34 = glt_knot(_e33);
    b = _e34;
    let _e36 = i_2;
    let _e39 = glt_knot((_e36 + 1f));
    c = _e39;
    let _e43 = f;
    let _e47 = f;
    let _e50 = a;
    let _e53 = f;
    let _e55 = f;
    let _e56 = f;
    let _e59 = b;
    let _e63 = f;
    let _e65 = f;
    let _e67 = c;
    return (((((0.5f * (1f - _e43)) * (1f - _e47)) * _e50) + (((0.5f + _e53) - (_e55 * _e56)) * _e59)) + (((0.5f * _e63) * _e65) * _e67));
}

fn glt_jag(x_5: f32) -> f32 {
    var x_6: f32;

    x_6 = x_5;
    let _e13 = x_6;
    let _e21 = x_6;
    let _e24 = x_6;
    let _e29 = glt_tri(((_e21 * 23f) + sin((_e24 * 7f))));
    let _e33 = x_6;
    let _e37 = x_6;
    let _e43 = glt_tri(((_e33 * 61f) + (0.6f * sin((_e37 * 17f)))));
    return (glt_roughness * (((0.2f * sin(((_e13 * 13f) + 1.1f))) + (0.5f * _e29)) + (0.25f * _e43)));
}

fn glt_fibers(x_7: f32, seed: f32) -> f32 {
    var x_8: f32;
    var seed_1: f32;

    x_8 = x_7;
    seed_1 = seed;
    let _e16 = x_8;
    let _e19 = seed_1;
    let _e25 = x_8;
    let _e28 = seed_1;
    let _e30 = glt_tri(((_e25 * 89f) + _e28));
    return (glt_rim * ((0.7f + (0.3f * sin(((_e16 * 41f) + _e19)))) + (0.4f * _e30)));
}

fn glt_torn(bg: vec4<f32>, col: vec4<f32>, e: f32, limit: f32, aa: f32, fiber: f32) -> vec4<f32> {
    var bg_1: vec4<f32>;
    var col_1: vec4<f32>;
    var e_1: f32;
    var limit_1: f32;
    var aa_1: f32;
    var fiber_1: f32;
    var c_1: vec4<f32>;

    bg_1 = bg;
    col_1 = col;
    e_1 = e;
    limit_1 = limit;
    aa_1 = aa;
    fiber_1 = fiber;
    let _e22 = col_1;
    let _e31 = e_1;
    let _e32 = aa_1;
    let _e44 = fiber_1;
    let _e47 = mix(_e22.xyz, vec3<f32>(1f, 0.98f, 0.94f), vec3(((clamp((0.5f + (_e31 / _e32)), 0f, 1f) * 1f) * _e44)));
    let _e48 = col_1;
    c_1 = vec4<f32>(_e47.x, _e47.y, _e47.z, _e48.w);
    let _e55 = bg_1;
    let _e56 = c_1;
    let _e58 = e_1;
    let _e59 = limit_1;
    let _e61 = aa_1;
    return mix(_e55, _e56, vec4(clamp((0.5f - ((_e58 - _e59) / _e61)), 0f, 1f)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_6: f32;
    var xr: f32;
    var y0_: f32;
    var edge: f32;
    var reach: f32 = 0.9065f;
    var move_: f32;
    var up: f32;
    var down: f32;
    var fiber_2: f32;
    var aa_2: f32 = 0.0015f;
    var ty: f32;
    var by: f32;
    var to: vec4<f32>;
    var d_1: f32;
    var sh: f32;
    var c_2: vec4<f32>;

    uv_1 = uv;
    let _e12 = glt_progress;
    p_6 = _e12;
    let _e14 = uv_1;
    let _e16 = glt_ratio;
    xr = (_e14.x * _e16);
    let _e19 = uv_1;
    let _e21 = glt_outline(_e19.x);
    y0_ = _e21;
    let _e23 = y0_;
    let _e24 = xr;
    let _e25 = glt_jag(_e24);
    edge = (_e23 + _e25);
    let _e40 = reach;
    let _e41 = p_6;
    let _e43 = p_6;
    let _e47 = p_6;
    move_ = (((_e40 * _e41) * _e43) * (0.2f + (0.8f * _e47)));
    let _e52 = move_;
    let _e56 = uv_1;
    let _e61 = p_6;
    up = (_e52 * (1f + ((0.12f * (1f - _e56.x)) * (1f - _e61))));
    let _e67 = move_;
    let _e70 = uv_1;
    let _e74 = p_6;
    down = (_e67 * (1f + ((0.12f * _e70.x) * (1f - _e74))));
    let _e82 = p_6;
    fiber_2 = smoothstep(0f, 0.15f, _e82);
    let _e87 = uv_1;
    let _e89 = up;
    ty = (_e87.y - _e89);
    let _e92 = uv_1;
    let _e94 = down;
    by = (_e92.y + _e94);
    let _e97 = uv_1;
    let _e98 = glt_getToColor(_e97);
    to = _e98;
    let _e101 = y0_;
    let _e102 = ty;
    let _e106 = by;
    let _e107 = y0_;
    d_1 = min((0.7f * (_e101 - _e102)), (1.5f * (_e106 - _e107)));
    let _e117 = fiber_2;
    let _e122 = p_6;
    let _e130 = d_1;
    sh = (((0.4f * _e117) * (1f - smoothstep(0.7f, 1f, _e122))) * (1f - smoothstep(-0.02f, 0.07f, _e130)));
    let _e135 = to;
    let _e143 = sh;
    let _e145 = mix(_e135.xyz, vec3<f32>(0f, 0f, 0f), vec3(_e143));
    let _e146 = to;
    c_2 = vec4<f32>(_e145.x, _e145.y, _e145.z, _e146.w);
    let _e153 = c_2;
    let _e154 = uv_1;
    let _e156 = by;
    let _e160 = glt_getFromColor(vec2<f32>(_e154.x, min(_e156, 1f)));
    let _e161 = by;
    let _e162 = edge;
    let _e164 = xr;
    let _e166 = glt_fibers(_e164, 2f);
    let _e169 = fiber_2;
    let _e173 = aa_2;
    let _e174 = fiber_2;
    let _e175 = glt_torn(_e153, _e160, (_e161 - _e162), (((_e166 * 1.4f) * _e169) + 0.003f), _e173, _e174);
    c_2 = _e175;
    let _e176 = c_2;
    let _e177 = uv_1;
    let _e179 = ty;
    let _e183 = glt_getFromColor(vec2<f32>(_e177.x, max(_e179, 0f)));
    let _e184 = edge;
    let _e185 = ty;
    let _e187 = xr;
    let _e189 = glt_fibers(_e187, 0f);
    let _e190 = fiber_2;
    let _e192 = aa_2;
    let _e193 = fiber_2;
    let _e194 = glt_torn(_e176, _e183, (_e184 - _e185), (_e189 * _e190), _e192, _e193);
    c_2 = _e194;
    let _e195 = c_2;
    return _e195;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
