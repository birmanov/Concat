// SPDX-License-Identifier: MIT
// QuadtreeBlocks from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_tolerance: f32 = 0.05f;

const glt_seams: f32 = 0.35f;

const glt_LEVELS: i32 = 7i;

const glt_AA: f32 = 0.0015f;

const glt_SEAM: f32 = 0.0025f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_img(P: vec2<f32>, incoming: bool) -> vec4<f32> {
    var P_1: vec2<f32>;
    var incoming_1: bool;
    var uv: vec2<f32>;
    var local: vec4<f32>;

    P_1 = P;
    incoming_1 = incoming;
    let _e12 = P_1;
    let _e14 = glt_ratio;
    let _e16 = P_1;
    uv = vec2<f32>((_e12.x / _e14), _e16.y);
    let _e20 = incoming_1;
    if _e20 {
        let _e21 = uv;
        let _e22 = glt_getToColor(_e21);
        local = _e22;
    } else {
        let _e23 = uv;
        let _e24 = glt_getFromColor(_e23);
        local = _e24;
    }
    let _e26 = local;
    return _e26;
}

fn glt_seamLine(P_2: vec2<f32>, s: vec2<f32>) -> f32 {
    var P_3: vec2<f32>;
    var s_1: vec2<f32>;
    var frame: vec2<f32>;
    var lo: vec2<f32>;
    var hi: vec2<f32>;
    var q: vec2<f32> = vec2(1f);

    P_3 = P_2;
    s_1 = s;
    let _e12 = glt_ratio;
    frame = vec2<f32>(_e12, 1f);
    let _e16 = P_3;
    let _e17 = s_1;
    let _e20 = s_1;
    lo = (floor((_e16 / _e17)) * _e20);
    let _e23 = lo;
    let _e24 = s_1;
    hi = (_e23 + _e24);
    let _e30 = lo;
    if (_e30.x > glt_AA) {
        let _e34 = P_3;
        let _e36 = lo;
        q.x = (_e34.x - _e36.x);
    }
    let _e39 = hi;
    let _e41 = frame;
    if (_e39.x < (_e41.x - glt_AA)) {
        let _e46 = q;
        let _e48 = hi;
        let _e50 = P_3;
        q.x = min(_e46.x, (_e48.x - _e50.x));
    }
    let _e54 = lo;
    if (_e54.y > glt_AA) {
        let _e58 = P_3;
        let _e60 = lo;
        q.y = (_e58.y - _e60.y);
    }
    let _e63 = hi;
    let _e65 = frame;
    if (_e63.y < (_e65.y - glt_AA)) {
        let _e70 = q;
        let _e72 = hi;
        let _e74 = P_3;
        q.y = min(_e70.y, (_e72.y - _e74.y));
    }
    let _e85 = q;
    let _e87 = q;
    return (1f - smoothstep(0.0009999999f, 0.0039999997f, min(_e85.x, _e87.y)));
}

fn glt_tree(P_4: vec2<f32>, s0_: vec2<f32>, incoming_2: bool, thr: f32, dmax: f32, seamFade: f32) -> vec4<f32> {
    var P_5: vec2<f32>;
    var s0_1: vec2<f32>;
    var incoming_3: bool;
    var thr_1: f32;
    var dmax_1: f32;
    var seamFade_1: f32;
    var s_2: vec2<f32>;
    var col: vec4<f32> = vec4(0f);
    var acc: f32 = 1f;
    var seam: f32 = 0f;
    var l: i32 = 0i;
    var c: vec2<f32>;
    var h: vec2<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var d: vec4<f32>;
    var e: vec4<f32>;
    var mean: vec4<f32>;
    var v: vec4<f32>;
    var spread: f32;
    var split: f32;

    P_5 = P_4;
    s0_1 = s0_;
    incoming_3 = incoming_2;
    thr_1 = thr;
    dmax_1 = dmax;
    seamFade_1 = seamFade;
    let _e20 = s0_1;
    s_2 = _e20;
    loop {
        let _e31 = l;
        if !((_e31 < glt_LEVELS)) {
            break;
        }
        {
            let _e37 = P_5;
            let _e38 = s_2;
            let _e44 = s_2;
            c = ((floor((_e37 / _e38)) + vec2(0.5f)) * _e44);
            let _e48 = s_2;
            h = (0.25f * _e48);
            let _e51 = c;
            let _e52 = h;
            let _e54 = incoming_3;
            let _e55 = glt_img((_e51 - _e52), _e54);
            a = _e55;
            let _e57 = c;
            let _e58 = h;
            let _e60 = h;
            let _e65 = incoming_3;
            let _e66 = glt_img((_e57 + vec2<f32>(_e58.x, -(_e60.y))), _e65);
            b = _e66;
            let _e68 = c;
            let _e69 = h;
            let _e72 = h;
            let _e76 = incoming_3;
            let _e77 = glt_img((_e68 + vec2<f32>(-(_e69.x), _e72.y)), _e76);
            d = _e77;
            let _e79 = c;
            let _e80 = h;
            let _e82 = incoming_3;
            let _e83 = glt_img((_e79 + _e80), _e82);
            e = _e83;
            let _e86 = a;
            let _e87 = b;
            let _e89 = d;
            let _e91 = e;
            mean = (0.25f * (((_e86 + _e87) + _e89) + _e91));
            let _e95 = a;
            let _e96 = mean;
            let _e99 = b;
            let _e100 = mean;
            let _e104 = d;
            let _e105 = mean;
            let _e109 = e;
            let _e110 = mean;
            v = (((abs((_e95 - _e96)) + abs((_e99 - _e100))) + abs((_e104 - _e105))) + abs((_e109 - _e110)));
            let _e115 = v;
            spread = dot(_e115, vec4(0.0625f));
            let _e120 = seam;
            let _e121 = acc;
            let _e124 = s_2;
            let _e128 = P_5;
            let _e129 = s_2;
            let _e130 = glt_seamLine(_e128, _e129);
            seam = max(_e120, ((_e121 * smoothstep(0.008f, 0.04f, _e124.y)) * _e130));
            let _e133 = thr_1;
            let _e135 = thr_1;
            let _e139 = spread;
            let _e143 = dmax_1;
            let _e144 = l;
            split = (smoothstep(_e133, ((1.35f * _e135) + 0.003f), _e139) * smoothstep(0.2f, 0.8f, (_e143 - f32(_e144))));
            let _e150 = l;
            if (_e150 == 6i) {
                split = 0f;
            }
            let _e156 = col;
            let _e157 = acc;
            let _e159 = split;
            let _e162 = mean;
            col = (_e156 + ((_e157 * (1f - _e159)) * _e162));
            let _e165 = acc;
            let _e166 = split;
            acc = (_e165 * _e166);
            let _e168 = acc;
            if (_e168 <= 0f) {
                break;
            }
            let _e171 = s_2;
            s_2 = (_e171 * 0.5f);
        }
        continuing {
            let _e34 = l;
            l = (_e34 + 1i);
        }
    }
    let _e174 = col;
    let _e176 = col;
    let _e179 = seamFade_1;
    let _e181 = seam;
    let _e184 = (_e176.xyz * (1f - ((glt_seams * _e179) * _e181)));
    col.x = _e184.x;
    col.y = _e184.y;
    col.z = _e184.z;
    let _e191 = col;
    return _e191;
}

fn glt_transition(uv_1: vec2<f32>) -> vec4<f32> {
    var uv_2: vec2<f32>;
    var P_6: vec2<f32>;
    var u: f32;
    var coarse: f32;
    var thr_2: f32;
    var dmax_2: f32;
    var seamFade_2: f32;
    var local_1: vec2<f32>;
    var s0_2: vec2<f32>;
    var t: f32;
    var cell: vec2<f32>;
    var h_1: f32;
    var flip: f32;
    var col_1: vec4<f32>;
    var local_2: vec4<f32>;
    var real: vec4<f32>;

    uv_2 = uv_1;
    let _e10 = uv_2;
    let _e12 = glt_ratio;
    let _e14 = uv_2;
    let _e19 = glt_ratio;
    P_6 = clamp(vec2<f32>((_e10.x * _e12), _e14.y), vec2(0f), (vec2<f32>(_e19, 1f) - vec2(0.0001f)));
    let _e29 = glt_progress;
    u = (1f - abs(((2f * _e29) - 1f)));
    let _e36 = u;
    let _e37 = u;
    let _e38 = u;
    let _e42 = u;
    coarse = mix(_e36, ((_e37 * _e38) * (3f - (2f * _e42))), 0.5f);
    let _e51 = coarse;
    let _e53 = coarse;
    thr_2 = (glt_tolerance * (0.08f + ((4f * _e51) * _e53)));
    let _e61 = coarse;
    dmax_2 = ((7f * (1f - _e61)) + 0.2f);
    let _e69 = u;
    seamFade_2 = smoothstep(0f, 0.25f, _e69);
    let _e72 = glt_ratio;
    if (_e72 >= 1f) {
        let _e75 = glt_ratio;
        let _e77 = glt_ratio;
        local_1 = vec2<f32>((_e75 / floor(((2f * _e77) + 0.5f))), 0.5f);
    } else {
        let _e86 = glt_ratio;
        let _e90 = glt_ratio;
        local_1 = vec2<f32>((0.5f * _e86), (1f / floor(((2f / _e90) + 0.5f))));
    }
    let _e98 = local_1;
    s0_2 = _e98;
    let _e100 = glt_progress;
    t = ((_e100 - 0.4f) / 0.2f);
    let _e106 = P_6;
    let _e107 = s0_2;
    cell = floor((_e106 / _e107));
    let _e111 = cell;
    let _e113 = glt_ratio;
    let _e114 = s0_2;
    let _e121 = cell;
    h_1 = fract(((((_e111.y * floor(((_e113 / _e114.x) + 0.5f))) + _e121.x) * 0.618034f) + 0.31f));
    let _e131 = h_1;
    let _e134 = h_1;
    let _e138 = t;
    flip = smoothstep((0.75f * _e131), ((0.75f * _e134) + 0.25f), _e138);
    let _e142 = flip;
    if (_e142 <= 0f) {
        {
            let _e145 = P_6;
            let _e146 = s0_2;
            let _e148 = thr_2;
            let _e149 = dmax_2;
            let _e150 = seamFade_2;
            let _e151 = glt_tree(_e145, _e146, false, _e148, _e149, _e150);
            col_1 = _e151;
        }
    } else {
        let _e152 = flip;
        if (_e152 >= 1f) {
            {
                let _e155 = P_6;
                let _e156 = s0_2;
                let _e158 = thr_2;
                let _e159 = dmax_2;
                let _e160 = seamFade_2;
                let _e161 = glt_tree(_e155, _e156, true, _e158, _e159, _e160);
                col_1 = _e161;
            }
        } else {
            {
                let _e162 = P_6;
                let _e163 = s0_2;
                let _e165 = thr_2;
                let _e166 = dmax_2;
                let _e167 = seamFade_2;
                let _e168 = glt_tree(_e162, _e163, false, _e165, _e166, _e167);
                let _e169 = P_6;
                let _e170 = s0_2;
                let _e172 = thr_2;
                let _e173 = dmax_2;
                let _e174 = seamFade_2;
                let _e175 = glt_tree(_e169, _e170, true, _e172, _e173, _e174);
                let _e176 = flip;
                col_1 = mix(_e168, _e175, vec4(_e176));
            }
        }
    }
    let _e179 = glt_progress;
    if (_e179 < 0.5f) {
        let _e182 = uv_2;
        let _e183 = glt_getFromColor(_e182);
        local_2 = _e183;
    } else {
        let _e184 = uv_2;
        let _e185 = glt_getToColor(_e184);
        local_2 = _e185;
    }
    let _e187 = local_2;
    real = _e187;
    let _e189 = real;
    let _e190 = col_1;
    let _e193 = u;
    return mix(_e189, _e190, vec4(smoothstep(0f, 0.18f, _e193)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
