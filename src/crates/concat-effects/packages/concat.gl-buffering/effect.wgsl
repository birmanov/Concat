// SPDX-License-Identifier: MIT
// Buffering from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_gooeyness: f32 = 0.08f;

const glt_AA: f32 = 0.003f;

const glt_PI: f32 = 3.1415927f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_smin(a: f32, b: f32, k: f32) -> f32 {
    var a_1: f32;
    var b_1: f32;
    var k_1: f32;
    var h: f32;

    a_1 = a;
    b_1 = b;
    k_1 = k;
    let _e12 = k_1;
    let _e13 = a_1;
    let _e14 = b_1;
    let _e20 = k_1;
    h = (max((_e12 - abs((_e13 - _e14))), 0f) / _e20);
    let _e23 = a_1;
    let _e24 = b_1;
    let _e26 = h;
    let _e27 = h;
    let _e29 = k_1;
    return (min(_e23, _e24) - (((_e26 * _e27) * _e29) * 0.25f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var sc: f32;
    var p_4: vec2<f32>;
    var t: f32;
    var gather: f32;
    var swell: f32;
    var gap: f32;
    var amp: f32;
    var r0_: f32;
    var reach: f32;
    var r: f32;
    var goo: f32 = 0.08f;
    var d: f32 = 1000f;
    var i: i32 = 0i;
    var f: f32;
    var ph: f32;
    var s: f32;
    var hop: f32;
    var st: f32;
    var c: vec2<f32>;
    var q: vec2<f32>;
    var m: f32;
    var zu: vec2<f32>;

    uv_1 = uv;
    let _e8 = glt_ratio;
    sc = min((_e8 / 1.4f), 1f);
    let _e14 = uv_1;
    let _e18 = glt_ratio;
    let _e22 = sc;
    p_4 = (((_e14 - vec2(0.5f)) * vec2<f32>(_e18, 1f)) / vec2(_e22));
    let _e26 = glt_progress;
    t = _e26;
    let _e30 = t;
    gather = smoothstep(0.25f, 0.75f, _e30);
    let _e35 = t;
    swell = smoothstep(0.5f, 1f, _e35);
    let _e40 = gather;
    gap = mix(0.25f, 0.15f, _e40);
    let _e47 = t;
    amp = (0.2f * (1f - smoothstep(0.45f, 0.8f, _e47)));
    let _e57 = t;
    let _e61 = gather;
    r0_ = (mix(-0.03f, 0.075f, smoothstep(0f, 0.12f, _e57)) + (0.02f * _e61));
    let _e66 = glt_ratio;
    let _e68 = sc;
    let _e73 = sc;
    reach = (length(vec2<f32>((((0.5f * _e66) / _e68) - 0.3f), (0.5f / _e73))) - 0.085f);
    let _e80 = r0_;
    let _e81 = swell;
    let _e82 = swell;
    let _e84 = reach;
    r = (_e80 + ((_e81 * _e82) * _e84));
    loop {
        let _e96 = i;
        if !((_e96 < 5i)) {
            break;
        }
        {
            let _e103 = i;
            f = (f32(_e103) - 2f);
            let _e109 = t;
            let _e112 = f;
            ph = ((2.6f * _e109) - (0.11f * (_e112 + 2f)));
            let _e121 = ph;
            s = sin((6.2831855f * _e121));
            let _e125 = s;
            hop = max(_e125, 0f);
            let _e130 = amp;
            let _e137 = ph;
            let _e142 = hop;
            let _e149 = s;
            st = (1f + ((_e130 / 0.2f) * (((0.3f * abs(cos((6.2831855f * _e137)))) * min((_e142 * 4f), 1f)) - (0.25f * max(-(_e149), 0f)))));
            let _e158 = f;
            let _e159 = gap;
            let _e161 = amp;
            let _e162 = hop;
            c = vec2<f32>((_e158 * _e159), (_e161 * (_e162 - 0.4f)));
            let _e168 = p_4;
            let _e169 = c;
            let _e171 = st;
            let _e173 = st;
            q = ((_e168 - _e169) * vec2<f32>(_e171, (1f / _e173)));
            let _e178 = d;
            let _e179 = q;
            let _e181 = r;
            let _e183 = goo;
            let _e184 = glt_smin(_e178, (length(_e179) - _e181), _e183);
            d = _e184;
        }
        continuing {
            let _e100 = i;
            i = (_e100 + 1i);
        }
    }
    let _e188 = d;
    m = (1f - smoothstep(-0.003f, glt_AA, _e188));
    let _e193 = uv_1;
    let _e199 = swell;
    zu = (vec2(0.5f) + ((_e193 - vec2(0.5f)) / vec2(mix(1.12f, 1f, _e199))));
    let _e206 = uv_1;
    let _e207 = glt_getFromColor(_e206);
    let _e208 = zu;
    let _e209 = glt_getToColor(_e208);
    let _e210 = m;
    return mix(_e207, _e209, vec4(_e210));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
