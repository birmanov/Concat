// SPDX-License-Identifier: MIT
// HingedSquares from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_cells: i32 = 5i;

const glt_shading: f32 = 0.6f;

const glt_zoom: f32 = 0.5f;

const glt_PI: f32 = 3.1415927f;

const glt_EDGE: f32 = 0.0012f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_rot(v: vec2<f32>, cs: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;
    var cs_1: vec2<f32>;

    v_1 = v;
    cs_1 = cs;
    let _e12 = cs_1;
    let _e14 = v_1;
    let _e17 = cs_1;
    let _e19 = v_1;
    let _e23 = cs_1;
    let _e26 = v_1;
    let _e29 = cs_1;
    let _e31 = v_1;
    return vec2<f32>(((_e12.x * _e14.x) + (_e17.y * _e19.y)), ((-(_e23.y) * _e26.x) + (_e29.x * _e31.y)));
}

fn glt_node(i: f32) -> vec2<f32> {
    var i_1: f32;

    i_1 = i;
    let _e10 = i_1;
    let _e16 = i_1;
    return vec2<f32>((_e10 - (floor((_e10 / 2f)) * 2f)), floor((_e16 * 0.5f)));
}

fn glt_parity(n: vec2<f32>) -> f32 {
    var n_1: vec2<f32>;
    var local: f32;

    n_1 = n;
    let _e10 = n_1;
    let _e12 = n_1;
    let _e14 = (_e10.x + _e12.y);
    if ((_e14 - (floor((_e14 / 2f)) * 2f)) < 0.5f) {
        local = 1f;
    } else {
        local = -1f;
    }
    let _e26 = local;
    return _e26;
}

fn glt_nearest(w: vec2<f32>, g: vec2<f32>, spacing: f32, off: vec2<f32>, cs_2: vec2<f32>) -> vec4<f32> {
    var w_1: vec2<f32>;
    var g_1: vec2<f32>;
    var spacing_1: f32;
    var off_1: vec2<f32>;
    var cs_3: vec2<f32>;
    var best: vec4<f32> = vec4<f32>(0f, 0f, 100000f, 0f);
    var i_2: i32 = 0i;
    var n_2: vec2<f32>;
    var l: vec2<f32>;
    var q: vec2<f32>;
    var d: f32;

    w_1 = w;
    g_1 = g;
    spacing_1 = spacing;
    off_1 = off;
    cs_3 = cs_2;
    loop {
        let _e26 = i_2;
        if !((_e26 < 4i)) {
            break;
        }
        {
            let _e33 = g_1;
            let _e34 = i_2;
            let _e36 = glt_node(f32(_e34));
            n_2 = (_e33 + _e36);
            let _e39 = w_1;
            let _e40 = n_2;
            let _e41 = off_1;
            let _e43 = spacing_1;
            let _e46 = cs_3;
            let _e48 = n_2;
            let _e49 = glt_parity(_e48);
            let _e50 = cs_3;
            let _e54 = glt_rot((_e39 - ((_e40 + _e41) * _e43)), vec2<f32>(_e46.x, (_e49 * _e50.y)));
            l = _e54;
            let _e56 = l;
            q = (abs(_e56) - vec2(0.5f));
            let _e62 = q;
            let _e67 = q;
            let _e69 = q;
            d = (length(max(_e62, vec2(0f))) + min(max(_e67.x, _e69.y), 0f));
            let _e76 = d;
            let _e77 = best;
            if (_e76 < _e77.z) {
                let _e80 = l;
                let _e81 = d;
                let _e82 = i_2;
                best = vec4<f32>(_e80.x, _e80.y, _e81, f32(_e82));
            }
        }
        continuing {
            let _e30 = i_2;
            i_2 = (_e30 + 1i);
        }
    }
    let _e87 = best;
    return _e87;
}

fn glt_gap(w_2: vec2<f32>, g_2: vec2<f32>, spacing_2: f32, off_2: vec2<f32>, cs_4: vec2<f32>) -> vec3<f32> {
    var w_3: vec2<f32>;
    var g_3: vec2<f32>;
    var spacing_3: f32;
    var off_3: vec2<f32>;
    var cs_5: vec2<f32>;
    var best_1: vec3<f32> = vec3<f32>(0f, 0f, 0f);
    var r: f32 = 100000f;
    var i_3: i32 = 0i;
    var n_3: vec2<f32>;
    var v_2: vec2<f32>;
    var local_1: vec2<f32>;
    var h: vec2<f32>;
    var ri: f32;

    w_3 = w_2;
    g_3 = g_2;
    spacing_3 = spacing_2;
    off_3 = off_2;
    cs_5 = cs_4;
    loop {
        let _e27 = i_3;
        if !((_e27 < 4i)) {
            break;
        }
        {
            let _e34 = g_3;
            let _e35 = i_3;
            let _e37 = glt_node(f32(_e35));
            n_3 = (_e34 + _e37);
            let _e40 = w_3;
            let _e41 = n_3;
            let _e42 = off_3;
            let _e44 = spacing_3;
            v_2 = (_e40 - ((_e41 + _e42) * _e44));
            let _e48 = n_3;
            let _e49 = glt_parity(_e48);
            if (_e49 > 0f) {
                let _e52 = cs_5;
                local_1 = _e52.yx;
            } else {
                let _e54 = cs_5;
                local_1 = _e54;
            }
            let _e56 = local_1;
            h = _e56;
            let _e58 = v_2;
            let _e61 = h;
            let _e64 = v_2;
            let _e67 = h;
            ri = ((abs(_e58.x) * _e61.y) + (abs(_e64.y) * _e67.x));
            let _e72 = ri;
            let _e73 = r;
            if (_e72 < _e73) {
                {
                    let _e75 = ri;
                    r = _e75;
                    let _e76 = v_2;
                    let _e78 = n_3;
                    let _e79 = glt_parity(_e78);
                    let _e83 = glt_rot(_e76, vec2<f32>(0.7071068f, (_e79 * 0.7071068f)));
                    let _e84 = i_3;
                    best_1 = vec3<f32>(_e83.x, _e83.y, f32(_e84));
                }
            }
        }
        continuing {
            let _e31 = i_3;
            i_3 = (_e31 + 1i);
        }
    }
    let _e89 = best_1;
    return _e89;
}

fn glt_toUV(c: vec2<f32>, n_4: f32) -> vec2<f32> {
    var c_1: vec2<f32>;
    var n_5: f32;
    var uv: vec2<f32>;

    c_1 = c;
    n_5 = n_4;
    let _e12 = c_1;
    let _e13 = n_5;
    let _e14 = glt_ratio;
    uv = ((_e12 / (_e13 * vec2<f32>(_e14, 1f))) + vec2(0.5f));
    let _e23 = uv;
    let _e26 = (_e23 + vec2(1f));
    let _e28 = vec2(2f);
    return abs(((_e26 - (floor((_e26 / _e28)) * _e28)) - vec2(1f)));
}

fn glt_transition(uv_1: vec2<f32>) -> vec4<f32> {
    var uv_2: vec2<f32>;
    var n_6: f32 = 5f;
    var e: f32;
    var a: f32;
    var th: f32;
    var cs_6: vec2<f32>;
    var spacing_4: f32;
    var scale: f32;
    var w_4: vec2<f32>;
    var first: bool;
    var local_2: vec2<f32>;
    var offF: vec2<f32>;
    var offB: vec2<f32>;
    var gF: vec2<f32>;
    var gB: vec2<f32>;
    var f: vec4<f32>;
    var b: vec3<f32>;
    var nf: vec2<f32>;
    var nb: vec2<f32>;
    var uvF: vec2<f32>;
    var uvB: vec2<f32>;
    var local_3: vec4<f32>;
    var colF: vec4<f32>;
    var local_4: vec4<f32>;
    var colB: vec4<f32>;
    var depth: f32;
    var ws: vec2<f32>;
    var sh: vec4<f32>;
    var local_5: vec2<f32>;
    var side: vec2<f32>;
    var facing: f32;
    var rim: f32;
    var aa: f32;
    var seal: f32;
    var cover: f32;

    uv_2 = uv_1;
    let _e15 = glt_progress;
    let _e16 = glt_progress;
    let _e20 = glt_progress;
    e = ((_e15 * _e16) * (3f - (2f * _e20)));
    let _e28 = e;
    a = (1.5707964f * _e28);
    let _e31 = a;
    let _e35 = a;
    th = min(_e31, (1.5707964f - _e35));
    let _e39 = th;
    let _e41 = th;
    cs_6 = vec2<f32>(cos(_e39), sin(_e41));
    let _e45 = cs_6;
    let _e47 = cs_6;
    spacing_4 = (_e45.x + _e47.y);
    let _e51 = n_6;
    let _e53 = spacing_4;
    scale = (_e51 * mix(1f, _e53, 0.5f));
    let _e61 = uv_2;
    let _e65 = glt_ratio;
    let _e69 = scale;
    w_4 = (((_e61 - vec2(0.5f)) * vec2<f32>(_e65, 1f)) * _e69);
    let _e72 = a;
    first = (_e72 < 0.7853982f);
    let _e78 = first;
    if _e78 {
        local_2 = vec2(0f);
    } else {
        local_2 = vec2(0.5f);
    }
    let _e84 = local_2;
    offF = _e84;
    let _e88 = offF;
    offB = (vec2(0.5f) - _e88);
    let _e91 = w_4;
    let _e92 = spacing_4;
    let _e95 = offF;
    gF = floor(((_e91 / vec2(_e92)) - _e95));
    let _e99 = w_4;
    let _e100 = spacing_4;
    let _e103 = offB;
    gB = floor(((_e99 / vec2(_e100)) - _e103));
    let _e107 = w_4;
    let _e108 = gF;
    let _e109 = spacing_4;
    let _e110 = offF;
    let _e111 = cs_6;
    let _e112 = glt_nearest(_e107, _e108, _e109, _e110, _e111);
    f = _e112;
    let _e114 = w_4;
    let _e115 = gB;
    let _e116 = spacing_4;
    let _e117 = offB;
    let _e118 = cs_6;
    let _e119 = glt_gap(_e114, _e115, _e116, _e117, _e118);
    b = _e119;
    let _e121 = gF;
    let _e122 = f;
    let _e124 = glt_node(_e122.w);
    nf = (_e121 + _e124);
    let _e127 = gB;
    let _e128 = b;
    let _e130 = glt_node(_e128.z);
    nb = (_e127 + _e130);
    let _e133 = nf;
    let _e134 = offF;
    let _e136 = f;
    let _e139 = n_6;
    let _e140 = glt_toUV(((_e133 + _e134) + _e136.xy), _e139);
    uvF = _e140;
    let _e142 = nb;
    let _e143 = offB;
    let _e145 = b;
    let _e148 = n_6;
    let _e149 = glt_toUV(((_e142 + _e143) + _e145.xy), _e148);
    uvB = _e149;
    let _e151 = first;
    if _e151 {
        let _e152 = uvF;
        let _e153 = glt_getFromColor(_e152);
        local_3 = _e153;
    } else {
        let _e154 = uvF;
        let _e155 = glt_getToColor(_e154);
        local_3 = _e155;
    }
    let _e157 = local_3;
    colF = _e157;
    let _e159 = first;
    if _e159 {
        let _e160 = uvB;
        let _e161 = glt_getToColor(_e160);
        local_4 = _e161;
    } else {
        let _e162 = uvB;
        let _e163 = glt_getFromColor(_e162);
        local_4 = _e163;
    }
    let _e165 = local_4;
    colB = _e165;
    let _e172 = th;
    depth = (0.6f * sin((4f * _e172)));
    let _e177 = depth;
    if (_e177 > 0f) {
        {
            let _e180 = w_4;
            let _e185 = depth;
            ws = (_e180 - (vec2<f32>(0.12f, -0.12f) * _e185));
            let _e189 = ws;
            let _e190 = ws;
            let _e191 = spacing_4;
            let _e194 = offF;
            let _e197 = spacing_4;
            let _e198 = offF;
            let _e199 = cs_6;
            let _e200 = glt_nearest(_e189, floor(((_e190 / vec2(_e191)) - _e194)), _e197, _e198, _e199);
            sh = _e200;
            let _e202 = colB;
            let _e204 = colB;
            let _e208 = depth;
            let _e214 = sh;
            let _e220 = (_e204.xyz * (1f - ((0.75f * _e208) * (1f - smoothstep(-0.12f, 0.25f, _e214.z)))));
            colB.x = _e220.x;
            colB.y = _e220.y;
            colB.z = _e220.z;
        }
    }
    let _e227 = f;
    let _e230 = f;
    if (abs(_e227.x) > abs(_e230.y)) {
        let _e234 = f;
        local_5 = vec2<f32>(sign(_e234.x), 0f);
    } else {
        let _e240 = f;
        local_5 = vec2<f32>(0f, sign(_e240.y));
    }
    let _e245 = local_5;
    side = _e245;
    let _e247 = side;
    let _e248 = cs_6;
    let _e250 = nf;
    let _e251 = glt_parity(_e250);
    let _e253 = cs_6;
    let _e257 = glt_rot(_e247, vec2<f32>(_e248.x, (-(_e251) * _e253.y)));
    facing = dot(_e257, vec2<f32>(-0.7071f, 0.7071f));
    let _e268 = f;
    rim = smoothstep(-0.07f, -0.01f, _e268.z);
    let _e272 = colF;
    let _e274 = colF;
    let _e278 = depth;
    let _e280 = rim;
    let _e282 = facing;
    let _e285 = (_e274.xyz * (1f + (((0.35f * _e278) * _e280) * _e282)));
    colF.x = _e285.x;
    colF.y = _e285.y;
    colF.z = _e285.z;
    let _e292 = scale;
    aa = (glt_EDGE * _e292);
    let _e295 = aa;
    let _e299 = aa;
    let _e301 = cs_6;
    seal = (_e295 * (1f - smoothstep(0f, (3f * _e299), _e301.y)));
    let _e308 = aa;
    let _e310 = aa;
    let _e311 = f;
    let _e313 = seal;
    cover = (1f - smoothstep(-(_e308), _e310, (_e311.z - _e313)));
    let _e318 = colB;
    let _e319 = colF;
    let _e320 = cover;
    return mix(_e318, _e319, vec4(_e320));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
