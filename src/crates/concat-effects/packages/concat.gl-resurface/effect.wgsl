// SPDX-License-Identifier: MIT
// Resurface from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_laps: f32 = 4f;

const glt_gloss: f32 = 0.7f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_lapPos(q: vec2<f32>, k: f32, bw: f32) -> f32 {
    var q_1: vec2<f32>;
    var k_1: f32;
    var bw_1: f32;
    var inset: f32;
    var h: vec2<f32>;
    var per: f32;
    var s: f32;
    var local: f32;
    var local_1: f32;

    q_1 = q;
    k_1 = k;
    bw_1 = bw;
    let _e11 = k_1;
    let _e14 = bw_1;
    inset = ((_e11 + 0.5f) * _e14);
    let _e18 = glt_ratio;
    let _e22 = inset;
    h = max((vec2<f32>((0.5f * _e18), 0.5f) - vec2(_e22)), vec2(0.001f));
    let _e30 = h;
    let _e32 = h;
    per = (4f * (_e30.x + _e32.y));
    let _e39 = q_1;
    let _e44 = glt_ratio;
    let _e46 = q_1;
    if ((0.5f - abs(_e39.y)) < ((0.5f * _e44) - abs(_e46.x))) {
        {
            let _e51 = q_1;
            if (_e51.y < 0f) {
                let _e55 = q_1;
                let _e57 = h;
                let _e62 = h;
                local = clamp((_e55.x + _e57.x), 0f, (2f * _e62.x));
            } else {
                let _e67 = h;
                let _e71 = h;
                let _e75 = h;
                let _e77 = q_1;
                let _e82 = h;
                local = (((2f * _e67.x) + (2f * _e71.y)) + clamp((_e75.x - _e77.x), 0f, (2f * _e82.x)));
            }
            let _e88 = local;
            s = _e88;
        }
    } else {
        {
            let _e89 = q_1;
            if (_e89.x > 0f) {
                let _e94 = h;
                let _e97 = q_1;
                let _e99 = h;
                let _e104 = h;
                local_1 = ((2f * _e94.x) + clamp((_e97.y + _e99.y), 0f, (2f * _e104.y)));
            } else {
                let _e110 = h;
                let _e114 = h;
                let _e118 = h;
                let _e120 = q_1;
                let _e125 = h;
                local_1 = (((4f * _e110.x) + (2f * _e114.y)) + clamp((_e118.y - _e120.y), 0f, (2f * _e125.y)));
            }
            let _e131 = local_1;
            s = _e131;
        }
    }
    let _e132 = k_1;
    let _e133 = s;
    let _e134 = h;
    let _e136 = (_e133 - _e134.x);
    let _e137 = per;
    let _e142 = per;
    return (_e132 + ((_e136 - (floor((_e136 / _e137)) * _e137)) / _e142));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var q_2: vec2<f32>;
    var n: f32 = 4f;
    var bw_2: f32;
    var edge: f32;
    var f: f32;
    var k_2: f32;
    var fr: f32;
    var head: f32;
    var w: f32 = 0.012f;
    var s0_: f32;
    var local_2: f32;
    var kn: f32;
    var s1_: f32;
    var px: f32;
    var local_3: f32;
    var bl: f32;
    var s_1: f32;
    var flip: f32;
    var age: f32;
    var wet: f32;
    var a: vec4<f32>;
    var rip: vec2<f32>;
    var b: vec4<f32>;
    var sheen: f32;
    var wb: vec3<f32>;
    var sq: f32;
    var squeegee: vec3<f32>;
    var col: vec3<f32>;

    uv_1 = uv;
    let _e7 = glt_progress;
    p_4 = _e7;
    let _e9 = uv_1;
    let _e13 = glt_ratio;
    q_2 = ((_e9 - vec2(0.5f)) * vec2<f32>(_e13, 1f));
    let _e26 = glt_ratio;
    let _e30 = n;
    bw_2 = ((0.5f * min(_e26, 1f)) / _e30);
    let _e34 = glt_ratio;
    let _e36 = q_2;
    let _e41 = q_2;
    edge = min(((0.5f * _e34) - abs(_e36.x)), (0.5f - abs(_e41.y)));
    let _e47 = edge;
    let _e48 = bw_2;
    f = (_e47 / _e48);
    let _e51 = f;
    let _e53 = n;
    k_2 = min(floor(_e51), (_e53 - 1f));
    let _e58 = f;
    let _e59 = k_2;
    fr = (_e58 - _e59);
    let _e62 = n;
    let _e65 = p_4;
    let _e66 = p_4;
    let _e67 = p_4;
    let _e71 = p_4;
    head = (((_e62 + 0.12f) * mix(_e65, ((_e66 * _e67) * (3f - (2f * _e71))), 0.5f)) - 0.06f);
    let _e83 = q_2;
    let _e84 = k_2;
    let _e85 = bw_2;
    let _e86 = glt_lapPos(_e83, _e84, _e85);
    s0_ = _e86;
    let _e88 = k_2;
    let _e89 = fr;
    if (_e89 < 0.5f) {
        local_2 = -1f;
    } else {
        local_2 = 1f;
    }
    let _e96 = local_2;
    let _e99 = n;
    kn = clamp((_e88 + _e96), 0f, (_e99 - 1f));
    let _e104 = q_2;
    let _e105 = kn;
    let _e106 = bw_2;
    let _e107 = glt_lapPos(_e104, _e105, _e106);
    s1_ = _e107;
    let _e110 = bw_2;
    px = (0.002f / _e110);
    let _e113 = kn;
    let _e114 = k_2;
    if (_e113 != _e114) {
        let _e119 = px;
        let _e120 = fr;
        let _e122 = fr;
        local_3 = (0.5f - (0.5f * smoothstep(0f, _e119, min(_e120, (1f - _e122)))));
    } else {
        local_3 = 0f;
    }
    let _e130 = local_3;
    bl = _e130;
    let _e132 = s0_;
    let _e133 = s1_;
    let _e134 = bl;
    s_1 = mix(_e132, _e133, _e134);
    let _e137 = w;
    let _e139 = w;
    let _e140 = head;
    let _e141 = s_1;
    flip = smoothstep(-(_e137), _e139, (_e140 - _e141));
    let _e145 = head;
    let _e146 = s_1;
    age = max((_e145 - _e146), 0f);
    let _e151 = age;
    let _e157 = flip;
    let _e162 = p_4;
    wet = (((glt_gloss * exp((-(_e151) * 2.2f))) * _e157) * (1f - smoothstep(0.75f, 1f, _e162)));
    let _e167 = uv_1;
    let _e168 = glt_getFromColor(_e167);
    a = _e168;
    let _e171 = wet;
    let _e174 = q_2;
    let _e178 = p_4;
    let _e183 = q_2;
    rip = ((0.004f * _e171) * vec2<f32>(sin(((140f * _e174.y) + (30f * _e178))), cos((120f * _e183.x))));
    let _e192 = uv_1;
    let _e193 = rip;
    let _e201 = glt_getToColor((vec2(1f) - abs((vec2(1f) - abs((_e192 + _e193))))));
    b = _e201;
    let _e206 = q_2;
    let _e209 = q_2;
    sheen = (0.5f + (0.5f * sin((5f * (_e206.x - (0.6f * _e209.y))))));
    let _e218 = b;
    let _e224 = wet;
    let _e227 = sheen;
    wb = mix(_e218.xyz, vec3<f32>(0.9f, 0.95f, 1f), vec3((_e224 * (0.15f + (0.3f * _e227)))));
    let _e234 = head;
    let _e235 = s_1;
    let _e238 = w;
    sq = ((_e234 - _e235) / (2.5f * _e238));
    let _e244 = sq;
    let _e246 = sq;
    let _e255 = p_4;
    squeegee = (((vec3(1f) * exp((-(_e244) * _e246))) * 0.6f) * (1f - smoothstep(0.9f, 1f, _e255)));
    let _e260 = a;
    let _e262 = wb;
    let _e263 = flip;
    let _e266 = squeegee;
    let _e267 = flip;
    col = (mix(_e260.xyz, _e262, vec3(_e263)) + (_e266 * _e267));
    let _e271 = col;
    let _e274 = min(_e271, vec3(1f));
    let _e275 = a;
    let _e277 = b;
    let _e279 = flip;
    return vec4<f32>(_e274.x, _e274.y, _e274.z, mix(_e275.w, _e277.w, _e279));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
