// SPDX-License-Identifier: MIT
// KeyholeWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_center: vec2<f32> = vec2<f32>(0.5f, 0.5f);

const glt_rim: f32 = 0.6f;

const glt_smoothness: f32 = 0.002f;

const glt_SLOT_HE: f32 = 0.23f;

const glt_SLOT_TOP: f32 = 0.085f;

const glt_SLOT_BOTTOM: f32 = 0.165f;

const glt_SLOT_ROUND: f32 = 0.025f;

const glt_GROW_Y: f32 = 0.1f;

const glt_BEVEL: f32 = 0.028f;

const glt_SHADE: f32 = 0.05f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_dot2_(v: vec2<f32>) -> f32 {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e15 = v_1;
    let _e16 = v_1;
    return dot(_e15, _e16);
}

fn glt_sdSlot(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var r1_: f32 = 0.14f;
    var r2_: f32 = 0.060000002f;
    var he: f32 = 0.205f;
    var k1_: vec2<f32>;
    var k2_: vec2<f32>;
    var local: f32;
    var ca: vec2<f32>;
    var cb: vec2<f32>;
    var local_1: f32;
    var s: f32;

    p_5 = p_4;
    let _e16 = p_5;
    p_5.y = (_e16.y - -0.17f);
    let _e33 = r2_;
    let _e34 = he;
    k1_ = vec2<f32>(_e33, _e34);
    let _e37 = r2_;
    let _e38 = r1_;
    let _e41 = he;
    k2_ = vec2<f32>((_e37 - _e38), (2f * _e41));
    let _e46 = p_5;
    p_5.x = abs(_e46.x);
    let _e49 = p_5;
    let _e51 = p_5;
    let _e53 = p_5;
    if (_e53.y < 0f) {
        let _e57 = r1_;
        local = _e57;
    } else {
        let _e58 = r2_;
        local = _e58;
    }
    let _e60 = local;
    let _e63 = p_5;
    let _e66 = he;
    ca = vec2<f32>((_e49.x - min(_e51.x, _e60)), (abs(_e63.y) - _e66));
    let _e70 = p_5;
    let _e71 = k1_;
    let _e73 = k2_;
    let _e74 = k1_;
    let _e75 = p_5;
    let _e77 = k2_;
    let _e79 = k2_;
    let _e80 = glt_dot2_(_e79);
    cb = ((_e70 - _e71) + (_e73 * clamp((dot((_e74 - _e75), _e77) / _e80), 0f, 1f)));
    let _e88 = cb;
    let _e92 = ca;
    if ((_e88.x < 0f) && (_e92.y < 0f)) {
        local_1 = -1f;
    } else {
        local_1 = 1f;
    }
    let _e101 = local_1;
    s = _e101;
    let _e103 = s;
    let _e104 = ca;
    let _e105 = glt_dot2_(_e104);
    let _e106 = cb;
    let _e107 = glt_dot2_(_e106);
    return ((_e103 * sqrt(min(_e105, _e107))) - glt_SLOT_ROUND);
}

fn glt_sdKeyhole(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;

    p_7 = p_6;
    let _e15 = p_7;
    let _e23 = p_7;
    let _e24 = glt_sdSlot(_e23);
    return min((length((_e15 - vec2<f32>(0f, 0.2f))) - 0.25f), _e24);
}

fn glt_reach(p_8: vec2<f32>) -> f32 {
    var p_9: vec2<f32>;
    var h: vec2<f32> = vec2<f32>(0f, 0.1f);
    var k: f32;
    var b: f32;

    p_9 = p_8;
    let _e30 = h;
    let _e31 = glt_dot2_(_e30);
    k = (0.0625f - _e31);
    let _e34 = p_9;
    let _e35 = h;
    b = dot(_e34, _e35);
    let _e38 = b;
    let _e39 = b;
    let _e41 = k;
    let _e42 = p_9;
    let _e43 = glt_dot2_(_e42);
    let _e47 = b;
    let _e49 = k;
    return ((sqrt(((_e38 * _e39) + (_e41 * _e43))) - _e47) / _e49);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a: vec4<f32>;
    var b_1: vec4<f32>;
    var asp: vec2<f32>;
    var c: vec2<f32>;
    var sm: f32 = 0.002f;
    var o: vec2<f32>;
    var lo: vec2<f32>;
    var hi: vec2<f32>;
    var full: f32;
    var p_10: f32;
    var s_1: f32;
    var q: vec2<f32>;
    var d: f32;
    var hole: f32;
    var fade: f32;
    var rimA: f32;
    var e: vec2<f32> = vec2<f32>(0.002f, 0f);
    var n: vec2<f32>;
    var lit: f32;
    var bevel: f32;
    var shade: f32;
    var wall: f32;
    var vign: f32;

    uv_1 = uv;
    let _e15 = uv_1;
    let _e16 = glt_getFromColor(_e15);
    a = _e16;
    let _e18 = uv_1;
    let _e19 = glt_getToColor(_e18);
    b_1 = _e19;
    let _e21 = glt_ratio;
    asp = vec2<f32>(_e21, 1f);
    let _e25 = asp;
    c = (glt_center * _e25);
    let _e32 = c;
    o = _e32;
    let _e34 = o;
    let _e37 = sm;
    lo = (-(_e34) - vec2((2.5f * _e37)));
    let _e42 = asp;
    let _e43 = o;
    let _e46 = sm;
    hi = ((_e42 - _e43) + vec2((2.5f * _e46)));
    let _e51 = lo;
    let _e52 = glt_reach(_e51);
    let _e53 = hi;
    let _e54 = glt_reach(_e53);
    let _e56 = lo;
    let _e58 = hi;
    let _e61 = glt_reach(vec2<f32>(_e56.x, _e58.y));
    let _e62 = hi;
    let _e64 = lo;
    let _e67 = glt_reach(vec2<f32>(_e62.x, _e64.y));
    full = max(max(_e52, _e54), max(_e61, _e67));
    let _e71 = glt_progress;
    p_10 = _e71;
    let _e73 = full;
    let _e74 = p_10;
    s_1 = (_e73 * _e74);
    let _e77 = s_1;
    if (_e77 <= 0f) {
        let _e80 = a;
        return _e80;
    }
    let _e81 = uv_1;
    let _e82 = asp;
    let _e84 = o;
    let _e86 = s_1;
    q = ((((_e81 * _e82) - _e84) / vec2(_e86)) + vec2<f32>(0f, 0.1f));
    let _e94 = q;
    let _e95 = glt_sdKeyhole(_e94);
    d = _e95;
    let _e98 = sm;
    let _e100 = sm;
    let _e101 = d;
    let _e102 = s_1;
    let _e104 = sm;
    hole = (1f - smoothstep(-(_e98), _e100, ((_e101 * _e102) + _e104)));
    let _e111 = p_10;
    let _e116 = p_10;
    fade = (smoothstep(0f, 0.08f, _e111) * (1f - smoothstep(0.7f, 1f, _e116)));
    let _e121 = fade;
    rimA = (glt_rim * _e121);
    let _e124 = rimA;
    if (_e124 > 0f) {
        {
            let _e131 = q;
            let _e132 = e;
            let _e134 = glt_sdKeyhole((_e131 + _e132));
            let _e135 = q;
            let _e136 = e;
            let _e138 = glt_sdKeyhole((_e135 - _e136));
            let _e140 = q;
            let _e141 = e;
            let _e144 = glt_sdKeyhole((_e140 + _e141.yx));
            let _e145 = q;
            let _e146 = e;
            let _e149 = glt_sdKeyhole((_e145 - _e146.yx));
            n = vec2<f32>((_e134 - _e138), (_e144 - _e149));
            let _e153 = n;
            let _e154 = n;
            lit = -(dot((_e153 / vec2(max(length(_e154), 0.000001f))), vec2<f32>(-0.35f, 0.94f)));
            let _e169 = d;
            bevel = (1f - smoothstep(0f, glt_BEVEL, _e169));
            let _e173 = d;
            shade = exp((-(max(_e173, 0f)) / glt_SHADE));
            let _e180 = a;
            let _e182 = a;
            let _e185 = rimA;
            let _e187 = shade;
            let _e189 = bevel;
            let _e192 = lit;
            let _e200 = (_e182.xyz * (1f - (_e185 * ((0.35f * _e187) + ((_e189 * 0.4f) * max(-(_e192), 0f))))));
            a.x = _e200.x;
            a.y = _e200.y;
            a.z = _e200.z;
            let _e207 = a;
            let _e209 = a;
            let _e211 = rimA;
            let _e212 = bevel;
            let _e214 = bevel;
            let _e218 = lit;
            let _e222 = a;
            let _e226 = (_e209.xyz + vec3((((((_e211 * _e212) * _e214) * 0.3f) * max(_e218, 0f)) * _e222.w)));
            a.x = _e226.x;
            a.y = _e226.y;
            a.z = _e226.z;
            let _e236 = q;
            let _e241 = glt_sdKeyhole((_e236 + vec2<f32>(0f, 0.05f)));
            wall = smoothstep(-0.03f, 0.03f, _e241);
            let _e244 = d;
            vign = exp((min(_e244, 0f) / glt_SHADE));
            let _e250 = b_1;
            let _e252 = b_1;
            let _e255 = rimA;
            let _e257 = wall;
            let _e260 = vign;
            let _e265 = (_e252.xyz * (1f - (_e255 * ((0.5f * _e257) + (0.3f * _e260)))));
            b_1.x = _e265.x;
            b_1.y = _e265.y;
            b_1.z = _e265.z;
        }
    }
    let _e272 = a;
    let _e273 = b_1;
    let _e274 = hole;
    return mix(_e272, _e273, vec4(_e274));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
