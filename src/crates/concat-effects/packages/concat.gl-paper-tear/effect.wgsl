// SPDX-License-Identifier: MIT
// PaperTear from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_roughness: f32 = 0.12f;

const glt_tilt: f32 = 0.1f;

const glt_rim: f32 = 0.012f;

const glt_paper: vec4<f32> = vec4<f32>(1f, 0.98f, 0.94f, 1f);

const glt_shadow: vec4<f32> = vec4<f32>(0f, 0f, 0f, 0.35f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_tri(x: f32) -> f32 {
    var x_1: f32;

    x_1 = x;
    let _e10 = x_1;
    return (abs((fract(_e10) - 0.5f)) - 0.25f);
}

fn glt_meander(y: f32) -> f32 {
    var y_1: f32;

    y_1 = y;
    let _e11 = glt_ratio;
    let _e14 = y_1;
    let _e22 = y_1;
    return ((0.5f * _e11) + (glt_roughness * ((0.5f * sin(((_e14 * 4.7f) + 1.3f))) + (0.25f * sin(((_e22 * 11.3f) + 4.1f))))));
}

fn glt_tear(y_2: f32) -> f32 {
    var y_3: f32;

    y_3 = y_2;
    let _e10 = y_3;
    let _e11 = glt_meander(_e10);
    let _e13 = y_3;
    let _e21 = y_3;
    let _e24 = y_3;
    let _e29 = glt_tri(((_e21 * 19f) + sin((_e24 * 7f))));
    let _e33 = y_3;
    let _e37 = y_3;
    let _e43 = glt_tri(((_e33 * 47f) + (0.6f * sin((_e37 * 13f)))));
    return (_e11 + (glt_roughness * (((0.1f * sin(((_e13 * 29f) + 0.7f))) + (0.35f * _e29)) + (0.12f * _e43))));
}

fn glt_fibers(y_4: f32, seed: f32) -> f32 {
    var y_5: f32;
    var seed_1: f32;

    y_5 = y_4;
    seed_1 = seed;
    let _e14 = y_5;
    let _e17 = seed_1;
    let _e23 = y_5;
    let _e26 = seed_1;
    let _e28 = glt_tri(((_e23 * 83f) + _e26));
    return (glt_rim * ((0.7f + (0.3f * sin(((_e14 * 37f) + _e17)))) + (0.4f * _e28)));
}

fn glt_unfold(q: vec2<f32>, away: f32, lean: f32) -> vec2<f32> {
    var q_1: vec2<f32>;
    var away_1: f32;
    var lean_1: f32;

    q_1 = q;
    away_1 = away;
    lean_1 = lean;
    let _e14 = q_1;
    let _e16 = away_1;
    let _e18 = lean_1;
    let _e19 = q_1;
    let _e23 = q_1;
    return vec2<f32>(((_e14.x + _e16) + (_e18 * _e19.y)), _e23.y);
}

fn glt_torn(bg: vec4<f32>, col: vec4<f32>, e: f32, limit: f32, aa: f32) -> vec4<f32> {
    var bg_1: vec4<f32>;
    var col_1: vec4<f32>;
    var e_1: f32;
    var limit_1: f32;
    var aa_1: f32;
    var c: vec4<f32>;

    bg_1 = bg;
    col_1 = col;
    e_1 = e;
    limit_1 = limit;
    aa_1 = aa;
    let _e18 = col_1;
    let _e27 = e_1;
    let _e28 = aa_1;
    let _e41 = mix(_e18.xyz, vec3<f32>(1f, 0.98f, 0.94f), vec3((clamp((0.5f + (_e27 / _e28)), 0f, 1f) * 1f)));
    let _e42 = col_1;
    c = vec4<f32>(_e41.x, _e41.y, _e41.z, _e42.w);
    let _e49 = bg_1;
    let _e50 = c;
    let _e52 = e_1;
    let _e53 = limit_1;
    let _e55 = aa_1;
    return mix(_e49, _e50, vec4(clamp((0.5f - ((_e52 - _e53) / _e55)), 0f, 1f)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var away_2: f32;
    var lean_2: f32;
    var fiber: f32;
    var aa_2: f32;
    var q_2: vec2<f32>;
    var l: vec2<f32>;
    var r: vec2<f32>;
    var el: f32;
    var er: f32;
    var sq: vec2<f32>;
    var dl: f32;
    var dr: f32;
    var to: vec4<f32>;
    var sh: f32;
    var c_1: vec4<f32>;

    uv_1 = uv;
    let _e10 = glt_progress;
    p_4 = _e10;
    let _e12 = p_4;
    let _e13 = p_4;
    let _e16 = glt_ratio;
    away_2 = ((_e12 * _e13) * ((((0.5f * _e16) + 0.1f) + glt_roughness) + 0.024f));
    let _e27 = p_4;
    let _e30 = p_4;
    lean_2 = ((glt_tilt * _e27) * (2f - _e30));
    let _e36 = p_4;
    fiber = smoothstep(0f, 0.15f, _e36);
    let _e40 = fiber;
    aa_2 = ((0.002f * _e40) + 0.000001f);
    let _e45 = uv_1;
    let _e47 = glt_ratio;
    let _e49 = uv_1;
    q_2 = vec2<f32>((_e45.x * _e47), _e49.y);
    let _e53 = q_2;
    let _e54 = away_2;
    let _e55 = lean_2;
    let _e56 = glt_unfold(_e53, _e54, _e55);
    l = _e56;
    let _e58 = glt_ratio;
    let _e59 = q_2;
    let _e62 = q_2;
    let _e65 = away_2;
    let _e66 = lean_2;
    let _e67 = glt_unfold(vec2<f32>((_e58 - _e59.x), _e62.y), _e65, _e66);
    r = _e67;
    let _e69 = l;
    let _e71 = l;
    let _e73 = glt_tear(_e71.y);
    el = (_e69.x - _e73);
    let _e76 = r;
    let _e78 = glt_ratio;
    let _e79 = r;
    let _e81 = glt_tear(_e79.y);
    er = (_e76.x - (_e78 - _e81));
    let _e85 = q_2;
    sq = (_e85 - vec2<f32>(0.01f, 0f));
    let _e91 = sq;
    let _e92 = away_2;
    let _e93 = lean_2;
    let _e94 = glt_unfold(_e91, _e92, _e93);
    let _e96 = sq;
    let _e98 = glt_meander(_e96.y);
    dl = (_e94.x - _e98);
    let _e101 = glt_ratio;
    let _e102 = sq;
    let _e105 = sq;
    let _e108 = away_2;
    let _e109 = lean_2;
    let _e110 = glt_unfold(vec2<f32>((_e101 - _e102.x), _e105.y), _e108, _e109);
    let _e112 = glt_ratio;
    let _e113 = sq;
    let _e115 = glt_meander(_e113.y);
    dr = (_e110.x - (_e112 - _e115));
    let _e119 = uv_1;
    let _e120 = glt_getToColor(_e119);
    to = _e120;
    let _e131 = dl;
    let _e132 = dr;
    sh = (0.35f * (1f - smoothstep(-0.02f, 0.08f, min(_e131, _e132))));
    let _e138 = to;
    let _e146 = sh;
    let _e148 = mix(_e138.xyz, vec3<f32>(0f, 0f, 0f), vec3(_e146));
    let _e149 = to;
    c_1 = vec4<f32>(_e148.x, _e148.y, _e148.z, _e149.w);
    let _e156 = r;
    if (_e156.x >= 0f) {
        {
            let _e160 = c_1;
            let _e162 = r;
            let _e164 = glt_ratio;
            let _e167 = r;
            let _e170 = glt_getFromColor(vec2<f32>((1f - (_e162.x / _e164)), _e167.y));
            let _e171 = er;
            let _e172 = r;
            let _e175 = glt_fibers(_e172.y, 2f);
            let _e178 = fiber;
            let _e180 = aa_2;
            let _e181 = glt_torn(_e160, _e170, _e171, ((_e175 * 1.5f) * _e178), _e180);
            c_1 = _e181;
        }
    }
    let _e182 = l;
    if (_e182.x >= 0f) {
        {
            let _e186 = c_1;
            let _e187 = l;
            let _e189 = glt_ratio;
            let _e191 = l;
            let _e194 = glt_getFromColor(vec2<f32>((_e187.x / _e189), _e191.y));
            let _e195 = el;
            let _e196 = l;
            let _e199 = glt_fibers(_e196.y, 0f);
            let _e200 = fiber;
            let _e202 = aa_2;
            let _e203 = glt_torn(_e186, _e194, _e195, (_e199 * _e200), _e202);
            c_1 = _e203;
        }
    }
    let _e204 = c_1;
    return _e204;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
