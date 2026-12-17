// SPDX-License-Identifier: MIT
// Merger from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_strength: f32 = 0.05f;

const glt_turns: f32 = 2f;

const glt_burst: f32 = 0.45f;

const glt_body: vec4<f32> = vec4<f32>(0f, 0f, 0f, 1f);

const glt_PI: f32 = 3.1415927f;

const glt_MERGE: f32 = 0.56f;

const glt_SOFT: f32 = 0.08f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_orbit(x: f32) -> f32 {
    var x_1: f32;
    var end: f32 = 0.2492869f;
    var n: f32;

    x_1 = x;
    let _e21 = end;
    n = (0.7823462f - _e21);
    let _e29 = n;
    let _e32 = end;
    let _e35 = x_1;
    let _e40 = end;
    let _e42 = x_1;
    return ((12.566371f / _e29) * (((((0.55f * _e32) / glt_SOFT) * max((_e35 - glt_MERGE), 0f)) + _e40) - pow((max((glt_MERGE - _e42), 0f) + glt_SOFT), 0.55f)));
}

fn glt_scene(z: vec2<f32>, p_4: f32, asp: vec2<f32>, c1_: vec2<f32>, on: f32, M: f32) -> vec4<f32> {
    var z_1: vec2<f32>;
    var p_5: f32;
    var asp_1: vec2<f32>;
    var c1_1: vec2<f32>;
    var on_1: f32;
    var M_1: f32;
    var r: f32;
    var d: vec2<f32>;
    var x_2: f32;
    var o2_: f32;
    var d2_: vec2<f32>;
    var w: vec2<f32>;
    var after: f32;
    var amp: f32;
    var k: f32;
    var q: vec2<f32>;
    var front: f32;
    var flash: f32;
    var g1_: vec2<f32>;
    var g2_: vec2<f32>;
    var s: vec2<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var c: vec4<f32>;
    var hr: f32;
    var dark: f32;

    z_1 = z;
    p_5 = p_4;
    asp_1 = asp;
    c1_1 = c1_;
    on_1 = on;
    M_1 = M;
    let _e22 = z_1;
    r = length(_e22);
    let _e25 = z_1;
    let _e26 = r;
    d = (_e25 / vec2(max(_e26, 0.0001f)));
    let _e32 = p_5;
    let _e34 = r;
    x_2 = (_e32 - (0.22f * _e34));
    let _e39 = p_5;
    let _e41 = r;
    let _e44 = glt_orbit((_e39 - (0.4f * _e41)));
    o2_ = (2f * _e44);
    let _e47 = d;
    let _e49 = d;
    let _e52 = d;
    let _e54 = d;
    let _e59 = d;
    let _e62 = d;
    d2_ = vec2<f32>(((_e47.x * _e49.x) - (_e52.y * _e54.y)), ((2f * _e59.x) * _e62.y));
    let _e67 = d2_;
    let _e69 = o2_;
    let _e72 = d2_;
    let _e74 = o2_;
    let _e78 = d2_;
    let _e80 = o2_;
    let _e83 = d2_;
    let _e85 = o2_;
    w = vec2<f32>(((_e67.x * cos(_e69)) + (_e72.y * sin(_e74))), ((_e78.y * cos(_e80)) - (_e83.x * sin(_e85))));
    let _e91 = x_2;
    after = max((_e91 - glt_MERGE), 0f);
    let _e96 = on_1;
    let _e97 = after;
    let _e106 = x_2;
    let _e112 = r;
    amp = (((_e96 * exp((-(_e97) * 9f))) * (0.25f + (0.75f * smoothstep(0.1f, glt_MERGE, _e106)))) / (0.7f + _e112));
    let _e120 = x_2;
    let _e123 = w;
    let _e126 = amp;
    k = smoothstep(0.42f, 0.58f, (smoothstep(0.2f, 0.68f, _e120) + ((0.6f * _e123.x) * _e126)));
    let _e131 = z_1;
    let _e132 = amp;
    let _e134 = d;
    let _e135 = w;
    let _e138 = d;
    let _e141 = d;
    let _e144 = w;
    let _e151 = r;
    q = (_e131 + (((glt_strength * _e132) * ((_e134 * _e135.x) + (vec2<f32>(-(_e138.y), _e141.x) * _e144.y))) * smoothstep(0f, 0.15f, _e151)));
    let _e156 = x_2;
    front = (((_e156 - glt_MERGE) - 0.01f) / 0.022f);
    let _e163 = on_1;
    let _e165 = front;
    let _e167 = front;
    let _e173 = r;
    flash = (((glt_burst * _e163) * exp((-(_e165) * _e167))) / (0.6f + (1.4f * _e173)));
    let _e178 = q;
    let _e182 = flash;
    let _e184 = front;
    let _e186 = d;
    q = (_e178 - (((0.030000001f * _e182) * _e184) * _e186));
    let _e189 = z_1;
    let _e190 = c1_1;
    g1_ = (_e189 - _e190);
    let _e193 = z_1;
    let _e194 = c1_1;
    g2_ = (_e193 + _e194);
    let _e197 = q;
    let _e198 = M_1;
    let _e199 = g1_;
    let _e200 = g1_;
    let _e201 = g1_;
    let _e207 = g2_;
    let _e208 = g2_;
    let _e209 = g2_;
    q = (_e197 - (_e198 * ((_e199 / vec2((dot(_e200, _e201) + 0.00001f))) + (_e207 / vec2((dot(_e208, _e209) + 0.00001f))))));
    let _e220 = q;
    let _e221 = asp_1;
    let _e225 = ((_e220 / _e221) + vec2(0.5f));
    let _e227 = vec2(2f);
    s = (vec2(1f) - abs((vec2(1f) - (_e225 - (floor((_e225 / _e227)) * _e227)))));
    let _e238 = s;
    let _e239 = glt_getFromColor(_e238);
    a = _e239;
    let _e241 = s;
    let _e242 = glt_getToColor(_e241);
    b = _e242;
    let _e244 = a;
    let _e246 = a;
    let _e248 = (_e244.xyz * _e246.w);
    let _e249 = a;
    let _e255 = b;
    let _e257 = b;
    let _e259 = (_e255.xyz * _e257.w);
    let _e260 = b;
    let _e266 = k;
    c = mix(vec4<f32>(_e248.x, _e248.y, _e248.z, _e249.w), vec4<f32>(_e259.x, _e259.y, _e259.z, _e260.w), vec4(_e266));
    let _e270 = c;
    let _e272 = c;
    let _e276 = amp;
    let _e278 = w;
    let _e283 = flash;
    let _e288 = flash;
    let _e290 = c;
    let _e294 = ((_e272.xyz * ((1f + ((0.35f * _e276) * _e278.y)) + (0.5f * _e283))) + vec3(((0.25f * _e288) * _e290.w)));
    c.x = _e294.x;
    c.y = _e294.y;
    c.z = _e294.z;
    let _e302 = M_1;
    let _e304 = c1_1;
    let _e305 = c1_1;
    hr = (0.75f * sqrt((_e302 * (1f + exp((-(dot(_e304, _e305)) * 500f))))));
    let _e317 = M_1;
    let _e322 = hr;
    let _e325 = hr;
    let _e328 = g1_;
    let _e330 = g2_;
    dark = (min(1f, (_e317 * 2000f)) * (1f - smoothstep((_e322 * 0.88f), (_e325 + 0.00001f), min(length(_e328), length(_e330)))));
    let _e337 = c;
    let _e360 = dark;
    return mix(_e337, vec4<f32>(0f, 0f, 0f, 1f), vec4(_e360));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_6: f32;
    var asp_2: vec2<f32>;
    var on_2: f32;
    var u: f32;
    var o: f32;
    var c1_2: vec2<f32>;
    var M_2: f32;
    var sum: vec4<f32> = vec4(0f);
    var aa: f32;
    var i: i32 = 0i;
    var e: vec2<f32>;
    var local: vec4<f32>;

    uv_1 = uv;
    let _e12 = glt_progress;
    p_6 = _e12;
    let _e14 = glt_ratio;
    asp_2 = vec2<f32>(_e14, 1f);
    let _e20 = p_6;
    let _e25 = p_6;
    on_2 = (smoothstep(0f, 0.22f, _e20) * (1f - smoothstep(0.72f, 1f, _e25)));
    let _e30 = p_6;
    u = (max((glt_MERGE - _e30), 0f) / glt_MERGE);
    let _e36 = p_6;
    let _e37 = glt_orbit(_e36);
    o = _e37;
    let _e41 = glt_ratio;
    let _e44 = u;
    let _e50 = p_6;
    let _e53 = o;
    let _e55 = o;
    c1_2 = ((((0.3f * min(1f, _e41)) * pow(_e44, 0.4f)) * smoothstep(0f, 0.2f, _e50)) * vec2<f32>(cos(_e53), sin(_e55)));
    let _e61 = on_2;
    let _e66 = p_6;
    M_2 = ((0.0027f * _e61) * (1f - smoothstep(0.62f, 0.85f, _e66)));
    let _e75 = on_2;
    aa = (0.0022f * _e75);
    loop {
        let _e80 = i;
        if !((_e80 < 4i)) {
            break;
        }
        {
            let _e87 = i;
            let _e88 = f32(_e87);
            let _e94 = i;
            e = (vec2<f32>((_e88 - (floor((_e88 / 2f)) * 2f)), floor(((f32(_e94) / 2f) + 0.01f))) - vec2(0.5f));
            let _e106 = sum;
            let _e108 = uv_1;
            let _e112 = asp_2;
            let _e114 = aa;
            let _e115 = e;
            let _e118 = p_6;
            let _e119 = asp_2;
            let _e120 = c1_2;
            let _e121 = on_2;
            let _e122 = M_2;
            let _e123 = glt_scene((((_e108 - vec2(0.5f)) * _e112) + (_e114 * _e115)), _e118, _e119, _e120, _e121, _e122);
            sum = (_e106 + (0.25f * _e123));
        }
        continuing {
            let _e84 = i;
            i = (_e84 + 1i);
        }
    }
    let _e126 = sum;
    if (_e126.w > 0f) {
        let _e130 = sum;
        let _e132 = sum;
        let _e138 = min((_e130.xyz / vec3(_e132.w)), vec3(1f));
        let _e139 = sum;
        local = vec4<f32>(_e138.x, _e138.y, _e138.z, _e139.w);
    } else {
        local = vec4(0f);
    }
    let _e148 = local;
    return _e148;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
