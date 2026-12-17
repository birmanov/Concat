// SPDX-License-Identifier: MIT
// EuclidSquares from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_glide: f32 = 1f;

const glt_vividness: f32 = 0.6f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_vivid(c: vec4<f32>, k: f32) -> vec4<f32> {
    var c_1: vec4<f32>;
    var k_1: f32;
    var g: f32;

    c_1 = c;
    k_1 = k;
    let _e9 = c_1;
    g = dot(_e9.xyz, vec3(0.333f));
    let _e15 = g;
    let _e16 = c_1;
    let _e18 = g;
    let _e22 = k_1;
    let _e32 = clamp((vec3(_e15) + ((_e16.xyz - vec3(_e18)) * (1f + (glt_vividness * _e22)))), vec3(0f), vec3(1f));
    let _e33 = c_1;
    return vec4<f32>(_e32.x, _e32.y, _e32.z, _e33.w);
}

fn glt_paint(uv: vec2<f32>, c_2: vec2<f32>, r: vec2<f32>, k_2: f32, incoming: bool) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var c_3: vec2<f32>;
    var r_1: vec2<f32>;
    var k_3: f32;
    var incoming_1: bool;
    var acc: vec4<f32> = vec4(0f);
    var total: f32 = 0f;
    var i: i32 = 0i;
    var o: vec2<f32>;
    var q: vec2<f32>;
    var local: vec4<f32>;
    var t: vec4<f32>;
    var w: f32;

    uv_1 = uv;
    c_3 = c_2;
    r_1 = r;
    k_3 = k_2;
    incoming_1 = incoming;
    let _e20 = r_1;
    let _e23 = k_3;
    r_1 = (_e20 * smoothstep(0.6f, 1f, _e23));
    loop {
        let _e28 = i;
        if !((_e28 < 8i)) {
            break;
        }
        {
            let _e38 = i;
            o = (fract((vec2<f32>(0.754878f, 0.56984f) * (f32(_e38) + 0.5f))) - vec2(0.5f));
            let _e48 = uv_1;
            let _e49 = c_3;
            let _e50 = o;
            let _e51 = r_1;
            let _e54 = k_3;
            q = mix(_e48, (_e49 + (_e50 * _e51)), vec2(_e54));
            let _e58 = incoming_1;
            if _e58 {
                let _e59 = q;
                let _e60 = glt_getToColor(_e59);
                local = _e60;
            } else {
                let _e61 = q;
                let _e62 = glt_getFromColor(_e61);
                local = _e62;
            }
            let _e64 = local;
            t = _e64;
            let _e67 = t;
            let _e69 = t;
            let _e71 = t;
            let _e76 = t;
            let _e78 = t;
            let _e80 = t;
            w = ((0.15f + max(_e67.x, max(_e69.y, _e71.z))) - min(_e76.x, min(_e78.y, _e80.z)));
            let _e86 = acc;
            let _e87 = t;
            let _e89 = t;
            let _e91 = (_e87.xyz * _e89.w);
            let _e92 = t;
            let _e98 = w;
            acc = (_e86 + (vec4<f32>(_e91.x, _e91.y, _e91.z, _e92.w) * _e98));
            let _e101 = total;
            let _e102 = w;
            total = (_e101 + _e102);
        }
        continuing {
            let _e32 = i;
            i = (_e32 + 1i);
        }
    }
    let _e104 = acc;
    let _e106 = acc;
    let _e111 = (_e104.xyz / vec3(max(_e106.w, 0.00001f)));
    let _e112 = acc;
    let _e114 = total;
    let _e120 = k_3;
    let _e121 = glt_vivid(vec4<f32>(_e111.x, _e111.y, _e111.z, (_e112.w / _e114)), _e120);
    return _e121;
}

fn glt_squareAt(uv_2: vec2<f32>) -> vec4<f32> {
    var uv_3: vec2<f32>;
    var a: vec2<f32>;
    var tall: bool;
    var local_1: vec2<f32>;
    var L: vec2<f32>;
    var local_2: vec2<f32>;
    var P: vec2<f32>;
    var t_1: f32;
    var x0_: f32;
    var side: f32;
    var org: vec2<f32>;
    var C: vec2<f32>;
    var s: vec2<f32>;
    var wh: vec2<f32>;
    var p_4: vec2<f32>;
    var o_1: vec2<f32> = vec2(0f);
    var size: f32 = 0f;
    var i_1: i32 = 0i;
    var wide: bool;
    var m: f32;
    var local_3: f32;
    var n: f32;
    var local_4: f32;
    var k_4: f32;
    var local_5: vec2<f32>;
    var dir: vec2<f32>;
    var c_4: vec2<f32>;
    var loc: vec2<f32>;
    var big: f32;
    var open: f32;
    var fresh: bool;
    var local_6: f32;
    var k_5: f32;
    var col: vec4<f32>;

    uv_3 = uv_2;
    let _e7 = glt_ratio;
    a = vec2<f32>(_e7, 1f);
    let _e11 = glt_ratio;
    tall = (_e11 < 1f);
    let _e15 = tall;
    if _e15 {
        let _e16 = a;
        local_1 = _e16.yx;
    } else {
        let _e18 = a;
        local_1 = _e18;
    }
    let _e20 = local_1;
    L = _e20;
    let _e22 = tall;
    if _e22 {
        let _e23 = uv_3;
        let _e24 = a;
        local_2 = (_e23 * _e24).yx;
    } else {
        let _e27 = uv_3;
        let _e28 = a;
        local_2 = (_e27 * _e28);
    }
    let _e31 = local_2;
    P = _e31;
    let _e34 = glt_progress;
    t_1 = mix(0.5f, _e34, glt_glide);
    let _e37 = L;
    let _e42 = t_1;
    x0_ = (_e37.x * (0.5f + (0.2f * sin(((3f * _e42) - 0.5f)))));
    let _e51 = x0_;
    let _e52 = P;
    side = step(_e51, _e52.x);
    let _e56 = side;
    let _e57 = x0_;
    org = vec2<f32>((_e56 * _e57), 0f);
    let _e63 = x0_;
    let _e64 = L;
    let _e66 = x0_;
    let _e68 = side;
    L.x = mix(_e63, (_e64.x - _e66), _e68);
    let _e70 = L;
    let _e74 = t_1;
    let _e79 = side;
    let _e84 = t_1;
    let _e89 = side;
    C = (_e70 * (vec2(0.5f) + (0.36f * vec2<f32>(sin((((4.2f * _e74) - 2.4f) + (2.4f * _e79))), cos((((3.3f * _e84) - 2.6f) + (2f * _e89)))))));
    let _e99 = P;
    let _e100 = org;
    P = (_e99 - _e100);
    let _e102 = C;
    let _e103 = P;
    s = step(_e102, _e103);
    let _e106 = C;
    let _e107 = L;
    let _e108 = C;
    let _e110 = s;
    wh = mix(_e106, (_e107 - _e108), _e110);
    let _e113 = P;
    let _e114 = L;
    let _e115 = P;
    let _e117 = s;
    p_4 = abs(mix(_e113, (_e114 - _e115), _e117));
    loop {
        let _e128 = i_1;
        if !((_e128 < 12i)) {
            break;
        }
        {
            let _e135 = wh;
            let _e137 = wh;
            wide = (_e135.x > _e137.y);
            let _e141 = wh;
            let _e143 = wh;
            m = max(min(_e141.x, _e143.y), 0.001f);
            let _e149 = wide;
            if _e149 {
                let _e150 = wh;
                local_3 = _e150.x;
            } else {
                let _e152 = wh;
                local_3 = _e152.y;
            }
            let _e155 = local_3;
            let _e156 = m;
            n = floor(((_e155 / _e156) + 0.0001f));
            let _e162 = wide;
            if _e162 {
                let _e163 = p_4;
                let _e165 = o_1;
                local_4 = (_e163.x - _e165.x);
            } else {
                let _e168 = p_4;
                let _e170 = o_1;
                local_4 = (_e168.y - _e170.y);
            }
            let _e174 = local_4;
            let _e175 = m;
            k_4 = floor((_e174 / _e175));
            let _e179 = wide;
            if _e179 {
                local_5 = vec2<f32>(1f, 0f);
            } else {
                local_5 = vec2<f32>(0f, 1f);
            }
            let _e187 = local_5;
            dir = _e187;
            let _e189 = m;
            size = _e189;
            let _e190 = o_1;
            let _e191 = dir;
            let _e192 = k_4;
            let _e193 = n;
            let _e196 = m;
            o_1 = (_e190 + ((_e191 * min(_e192, _e193)) * _e196));
            let _e199 = k_4;
            let _e200 = n;
            if (_e199 < _e200) {
                break;
            }
            let _e202 = wh;
            let _e203 = dir;
            let _e204 = n;
            let _e206 = m;
            wh = (_e202 - ((_e203 * _e204) * _e206));
            let _e209 = wh;
            let _e211 = wh;
            if (min(_e209.x, _e211.y) < 0.004f) {
                break;
            }
        }
        continuing {
            let _e132 = i_1;
            i_1 = (_e132 + 1i);
        }
    }
    let _e216 = o_1;
    let _e218 = size;
    c_4 = (_e216 + vec2((0.5f * _e218)));
    let _e223 = p_4;
    let _e224 = c_4;
    let _e227 = size;
    loc = (abs((_e223 - _e224)) / vec2(_e227));
    let _e231 = c_4;
    let _e232 = L;
    let _e233 = c_4;
    let _e235 = s;
    let _e237 = org;
    c_4 = (mix(_e231, (_e232 - _e233), _e235) + _e237);
    let _e239 = tall;
    if _e239 {
        let _e240 = c_4;
        c_4 = _e240.yx;
    }
    let _e243 = size;
    big = clamp((1f + (log2((_e243 / 0.5f)) / 5f)), 0f, 1f);
    let _e256 = glt_progress;
    let _e260 = big;
    open = smoothstep(0f, 0.2f, ((_e256 - 0.26f) - (0.28f * _e260)));
    let _e265 = loc;
    let _e267 = loc;
    let _e271 = open;
    fresh = (max(_e265.x, _e267.y) < (0.52f * _e271));
    let _e275 = fresh;
    if _e275 {
        let _e279 = glt_progress;
        local_6 = (1f - smoothstep(0.68f, 0.98f, _e279));
    } else {
        let _e284 = glt_progress;
        local_6 = smoothstep(0.02f, 0.32f, _e284);
    }
    let _e287 = local_6;
    k_5 = _e287;
    let _e289 = uv_3;
    let _e290 = c_4;
    let _e291 = a;
    let _e294 = size;
    let _e296 = a;
    let _e299 = k_5;
    let _e300 = fresh;
    let _e301 = glt_paint(_e289, (_e290 / _e291), (vec2((0.85f * _e294)) / _e296), _e299, _e300);
    col = _e301;
    let _e303 = col;
    let _e305 = col;
    let _e307 = (_e303.xyz * _e305.w);
    let _e308 = col;
    return vec4<f32>(_e307.x, _e307.y, _e307.z, _e308.w);
}

fn glt_transition(uv_4: vec2<f32>) -> vec4<f32> {
    var uv_5: vec2<f32>;
    var e: vec2<f32>;
    var s_1: vec4<f32>;

    uv_5 = uv_4;
    let _e8 = glt_ratio;
    let _e15 = glt_progress;
    let _e17 = glt_progress;
    e = ((vec2(0.0011f) / vec2<f32>(_e8, 1f)) * smoothstep(0f, 0.1f, min(_e15, (1f - _e17))));
    let _e23 = uv_5;
    let _e24 = e;
    let _e30 = glt_squareAt((_e23 + (_e24 * vec2<f32>(0.5f, 1f))));
    let _e31 = uv_5;
    let _e32 = e;
    let _e39 = glt_squareAt((_e31 + (_e32 * vec2<f32>(-1f, 0.5f))));
    let _e41 = uv_5;
    let _e42 = e;
    let _e48 = glt_squareAt((_e41 - (_e42 * vec2<f32>(0.5f, 1f))));
    let _e50 = uv_5;
    let _e51 = e;
    let _e58 = glt_squareAt((_e50 - (_e51 * vec2<f32>(-1f, 0.5f))));
    s_1 = (((_e30 + _e39) + _e48) + _e58);
    let _e61 = s_1;
    let _e63 = s_1;
    let _e68 = (_e61.xyz / vec3(max(_e63.w, 0.00001f)));
    let _e70 = s_1;
    return vec4<f32>(_e68.x, _e68.y, _e68.z, (0.25f * _e70.w));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
