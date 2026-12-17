// SPDX-License-Identifier: MIT
// Pound from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_blows: f32 = 6f;

const glt_N: i32 = 8i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash11_(p_4: f32) -> f32 {
    var p_5: f32;

    p_5 = p_4;
    let _e7 = p_5;
    p_5 = fract((_e7 * 0.1031f));
    let _e11 = p_5;
    let _e12 = p_5;
    p_5 = (_e11 * (_e12 + 33.33f));
    let _e16 = p_5;
    let _e17 = p_5;
    let _e18 = p_5;
    p_5 = (_e16 * (_e17 + _e18));
    let _e21 = p_5;
    return fract(_e21);
}

fn glt_hash21_(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var q: vec3<f32>;

    p_7 = p_6;
    let _e7 = p_7;
    q = fract((_e7.xyx * 0.1031f));
    let _e13 = q;
    let _e14 = q;
    let _e15 = q;
    q = (_e13 + vec3(dot(_e14, (_e15.yzx + vec3(33.33f)))));
    let _e23 = q;
    let _e25 = q;
    let _e28 = q;
    return fract(((_e23.x + _e25.y) * _e28.z));
}

fn glt_noise(p_8: vec2<f32>) -> f32 {
    var p_9: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_9 = p_8;
    let _e7 = p_9;
    i = floor(_e7);
    let _e10 = p_9;
    f = fract(_e10);
    let _e13 = f;
    let _e14 = f;
    let _e18 = f;
    f = ((_e13 * _e14) * (vec2(3f) - (2f * _e18)));
    let _e23 = i;
    let _e24 = glt_hash21_(_e23);
    let _e25 = i;
    let _e30 = glt_hash21_((_e25 + vec2<f32>(1f, 0f)));
    let _e31 = f;
    let _e34 = i;
    let _e39 = glt_hash21_((_e34 + vec2<f32>(0f, 1f)));
    let _e40 = i;
    let _e44 = glt_hash21_((_e40 + vec2(1f)));
    let _e45 = f;
    let _e48 = f;
    return mix(mix(_e24, _e30, _e31.x), mix(_e39, _e44, _e45.x), _e48.y);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t: f32;
    var n: f32 = 6f;
    var p_10: vec2<f32>;
    var area: f32 = 1f;
    var jolt: f32 = 0f;
    var i_1: i32 = 0i;
    var k: f32;
    var t0_: f32;
    var s: f32;
    var hit: f32;
    var c: vec2<f32>;
    var R: f32;
    var d: vec2<f32>;
    var sc: f32;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var pores: f32;
    var thin: f32;

    uv_1 = uv;
    let _e7 = glt_progress;
    t = _e7;
    let _e16 = uv_1;
    let _e18 = glt_ratio;
    let _e20 = uv_1;
    p_10 = vec2<f32>((_e16.x * _e18), _e20.y);
    loop {
        let _e30 = i_1;
        if !((_e30 < glt_N)) {
            break;
        }
        {
            let _e39 = i_1;
            k = f32((7i - _e39));
            let _e43 = k;
            let _e44 = n;
            if (_e43 < _e44) {
                {
                    let _e48 = k;
                    let _e50 = n;
                    t0_ = (0.06f + ((0.7f * _e48) / _e50));
                    let _e54 = t;
                    let _e55 = t0_;
                    s = clamp(((_e54 - _e55) / 0.05f), 0f, 1f);
                    let _e63 = s;
                    let _e67 = s;
                    hit = (_e63 * (1f + (0.5f * sin((3.14159f * _e67)))));
                    let _e74 = jolt;
                    let _e75 = s;
                    let _e77 = s;
                    jolt = (_e74 + (_e75 * (1f - _e77)));
                    let _e84 = k;
                    let _e91 = glt_ratio;
                    let _e96 = k;
                    c = vec2<f32>(((0.2f + (0.6f * fract((0.31f + (_e84 * 0.618f))))) * _e91), (0.22f + (0.56f * fract((0.77f + (_e96 * 0.4142f))))));
                    let _e107 = k;
                    let _e112 = glt_hash11_(((_e107 * 5.7f) + 2f));
                    let _e116 = k;
                    let _e118 = n;
                    R = ((0.2f + (0.1f * _e112)) + ((0.3f * _e116) / _e118));
                    let _e122 = p_10;
                    let _e123 = c;
                    d = (_e122 - _e123);
                    let _e128 = hit;
                    let _e130 = d;
                    let _e131 = d;
                    let _e134 = R;
                    let _e135 = R;
                    sc = (1f - ((0.5f * _e128) * exp((-(dot(_e130, _e131)) / (_e134 * _e135)))));
                    let _e142 = area;
                    let _e143 = sc;
                    let _e144 = sc;
                    area = (_e142 * (_e143 * _e144));
                    let _e147 = c;
                    let _e148 = d;
                    let _e149 = sc;
                    p_10 = (_e147 + (_e148 * _e149));
                }
            }
        }
        continuing {
            let _e33 = i_1;
            i_1 = (_e33 + 1i);
        }
    }
    let _e153 = p_10;
    let _e156 = jolt;
    p_10.y = (_e153.y + (0.02f * _e156));
    let _e159 = p_10;
    let _e161 = glt_ratio;
    let _e165 = p_10;
    let _e171 = glt_getFromColor(vec2<f32>((_e159.x / _e161), (1f - abs((1f - _e165.y)))));
    a = _e171;
    let _e173 = uv_1;
    let _e174 = glt_getToColor(_e173);
    b = _e174;
    let _e177 = p_10;
    let _e180 = glt_noise((_e177 * 22f));
    let _e183 = p_10;
    let _e189 = glt_noise(((_e183 * 47f) + vec2(3f)));
    pores = ((0.6f * _e180) + (0.4f * _e189));
    let _e194 = area;
    let _e203 = t;
    thin = (clamp(((0.8f - _e194) * 1.6f), 0f, 1f) + (smoothstep(0.7f, 1f, _e203) * 1.2f));
    let _e209 = a;
    let _e210 = b;
    let _e211 = pores;
    let _e214 = pores;
    let _e217 = thin;
    return mix(_e209, _e210, vec4(smoothstep((_e211 - 0.04f), (_e214 + 0.04f), (_e217 - 0.05f))));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
