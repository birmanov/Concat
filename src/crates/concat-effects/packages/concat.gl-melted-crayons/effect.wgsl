// SPDX-License-Identifier: MIT
// MeltedCrayons from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_crayons: f32 = 8f;

const glt_wax: f32 = 0.75f;

const glt_colorA: vec4<f32> = vec4<f32>(0.92f, 0.18f, 0.22f, 1f);

const glt_colorB: vec4<f32> = vec4<f32>(1f, 0.8f, 0.15f, 1f);

const glt_colorC: vec4<f32> = vec4<f32>(0.15f, 0.45f, 0.95f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash3_(n: f32) -> vec3<f32> {
    var n_1: f32;
    var p_4: vec3<f32>;

    n_1 = n;
    let _e10 = n_1;
    p_4 = fract((vec3(_e10) * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e19 = p_4;
    let _e20 = p_4;
    let _e21 = p_4;
    p_4 = (_e19 + vec3(dot(_e20, (_e21.yzx + vec3(33.33f)))));
    let _e29 = p_4;
    let _e31 = p_4;
    let _e34 = p_4;
    return fract(((_e29.xxy + _e31.yzz) * _e34.zyx));
}

fn glt_crayonColor(k: f32) -> vec4<f32> {
    var k_1: f32;
    var u: f32;
    var c: vec4<f32>;

    k_1 = k;
    let _e10 = k_1;
    u = (fract(((_e10 * 0.382f) + 0.05f)) * 3f);
    let _e19 = u;
    c = mix(glt_colorA, glt_colorB, vec4(clamp(_e19, 0f, 1f)));
    let _e26 = c;
    let _e27 = u;
    c = mix(_e26, glt_colorC, vec4(clamp((_e27 - 1f), 0f, 1f)));
    let _e35 = c;
    let _e36 = u;
    return mix(_e35, glt_colorA, vec4(clamp((_e36 - 2f), 0f, 1f)));
}

fn glt_smin(a: f32, b: f32, k_2: f32) -> f32 {
    var a_1: f32;
    var b_1: f32;
    var k_3: f32;
    var h: f32;

    a_1 = a;
    b_1 = b;
    k_3 = k_2;
    let _e16 = b_1;
    let _e17 = a_1;
    let _e20 = k_3;
    h = clamp((0.5f + ((0.5f * (_e16 - _e17)) / _e20)), 0f, 1f);
    let _e27 = b_1;
    let _e28 = a_1;
    let _e29 = h;
    let _e31 = k_3;
    let _e32 = h;
    let _e35 = h;
    return (mix(_e27, _e28, _e29) - ((_e31 * _e32) * (1f - _e35)));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e12 = v_1;
    let _e14 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e12 - (floor((_e12 / _e14)) * _e14)))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t: f32;
    var sp: f32;
    var x: f32;
    var y: f32;
    var cx: f32;
    var k0_: f32;
    var e: f32;
    var base: f32;
    var sheet: f32;
    var dS: f32;
    var dD: f32 = 1000f;
    var dq: f32 = 0f;
    var dcol: vec4<f32> = vec4(0f);
    var aa: f32 = 0.0015f;
    var i: i32 = -1i;
    var k_4: f32;
    var kcol: vec4<f32>;
    var j: i32;
    var g: vec3<f32>;
    var r: f32;
    var xc: f32;
    var tip: f32;
    var rb: f32;
    var s: f32;
    var rr: f32;
    var d: f32;
    var hd: f32;
    var dd: f32;
    var mask: f32;
    var inDrip: f32;
    var fresh: f32;
    var rim: f32;
    var bead: f32;
    var off: vec2<f32>;
    var a_2: vec4<f32>;
    var b_2: vec4<f32>;
    var c0_: f32;
    var col: vec4<f32>;
    var lum: f32;
    var stained: vec3<f32>;

    uv_1 = uv;
    let _e10 = glt_progress;
    t = _e10;
    let _e12 = glt_ratio;
    sp = (max(_e12, 1f) / glt_crayons);
    let _e17 = uv_1;
    let _e19 = glt_ratio;
    x = (_e17.x * _e19);
    let _e23 = uv_1;
    y = (1f - _e23.y);
    let _e27 = x;
    let _e28 = sp;
    cx = (_e27 / _e28);
    let _e31 = cx;
    k0_ = floor(_e31);
    let _e34 = t;
    let _e37 = t;
    e = (_e34 * (0.45f + (0.55f * _e37)));
    let _e45 = e;
    base = mix(-0.02f, 1.08f, _e45);
    let _e48 = base;
    let _e50 = cx;
    let _e58 = x;
    let _e66 = t;
    sheet = (_e48 + (((0.035f * sin(((_e50 * 6.2832f) + 1.3f))) + (0.02f * sin(((_e58 * 7.1f) + 2f)))) * min((_e66 * 6f), 1f)));
    let _e74 = y;
    let _e75 = sheet;
    dS = (_e74 - _e75);
    loop {
        let _e90 = i;
        if !((_e90 <= 1i)) {
            break;
        }
        {
            let _e97 = k0_;
            let _e98 = i;
            k_4 = (_e97 + f32(_e98));
            let _e102 = k_4;
            let _e103 = glt_crayonColor(_e102);
            kcol = _e103;
            j = 0i;
            loop {
                let _e107 = j;
                if !((_e107 < 2i)) {
                    break;
                }
                {
                    let _e114 = k_4;
                    let _e117 = j;
                    let _e122 = glt_hash3_((((_e114 * 2f) + f32(_e117)) + 17f));
                    g = _e122;
                    let _e124 = sp;
                    let _e127 = g;
                    let _e133 = j;
                    r = ((_e124 * mix(0.07f, 0.13f, _e127.x)) * (1f - (0.4f * f32(_e133))));
                    let _e139 = k_4;
                    let _e142 = j;
                    let _e150 = g;
                    let _e156 = sp;
                    xc = ((((_e139 + 0.5f) + ((f32(_e142) - 0.5f) * 0.5f)) + (0.2f * (_e150.y - 0.5f))) * _e156);
                    let _e159 = xc;
                    let _e161 = y;
                    let _e164 = g;
                    let _e172 = y;
                    let _e175 = g;
                    let _e183 = sp;
                    xc = (_e159 + (((0.006f * sin(((_e161 * 9f) + (_e164.z * 6.28f)))) + (0.003f * sin(((_e172 * 23f) + (_e175.x * 6.28f))))) * min((_e183 * 4f), 1f)));
                    let _e190 = base;
                    let _e193 = g;
                    let _e196 = t;
                    let _e199 = t;
                    tip = (_e190 + ((mix(0.2f, 1f, _e193.z) * _e196) * (2f - _e199)));
                    let _e204 = r;
                    rb = (_e204 * 1.35f);
                    let _e208 = tip;
                    let _e209 = y;
                    s = (_e208 - _e209);
                    let _e212 = rb;
                    let _e213 = r;
                    let _e214 = rb;
                    let _e216 = rb;
                    let _e218 = s;
                    rr = mix(_e212, _e213, smoothstep(_e214, (3f * _e216), _e218));
                    let _e222 = x;
                    let _e223 = xc;
                    let _e225 = y;
                    let _e226 = y;
                    let _e227 = base;
                    let _e230 = tip;
                    let _e231 = rb;
                    let _e234 = tip;
                    let _e235 = rb;
                    let _e241 = rr;
                    d = (length(vec2<f32>((_e222 - _e223), (_e225 - clamp(_e226, min((_e227 - 0.2f), (_e230 - _e231)), (_e234 - _e235))))) - _e241);
                    let _e246 = dD;
                    let _e247 = d;
                    hd = clamp((0.5f + ((0.5f * (_e246 - _e247)) / 0.01f)), 0f, 1f);
                    let _e257 = dq;
                    let _e258 = x;
                    let _e259 = xc;
                    let _e261 = rr;
                    let _e267 = hd;
                    dq = mix(_e257, clamp(((_e258 - _e259) / _e261), -1f, 1f), _e267);
                    let _e269 = dcol;
                    let _e270 = kcol;
                    let _e271 = hd;
                    dcol = mix(_e269, _e270, vec4(_e271));
                    let _e274 = dD;
                    let _e275 = d;
                    let _e277 = glt_smin(_e274, _e275, 0.01f);
                    dD = _e277;
                }
                continuing {
                    let _e111 = j;
                    j = (_e111 + 1i);
                }
            }
        }
        continuing {
            let _e94 = i;
            i = (_e94 + 1i);
        }
    }
    let _e278 = dS;
    let _e279 = dD;
    let _e281 = glt_smin(_e278, _e279, 0.03f);
    dd = _e281;
    let _e284 = aa;
    let _e286 = aa;
    let _e287 = dd;
    mask = (1f - smoothstep(-(_e284), _e286, _e287));
    let _e295 = dD;
    let _e296 = dS;
    inDrip = (1f - smoothstep(-0.02f, 0f, (_e295 - _e296)));
    let _e305 = dS;
    let _e311 = inDrip;
    let _e314 = t;
    let _e315 = t;
    let _e317 = t;
    fresh = (mix((0.4f - (0.4f * smoothstep(0f, 0.25f, -(_e305)))), 1f, _e311) * (1f - ((_e314 * _e315) * _e317)));
    let _e325 = dd;
    rim = smoothstep(-0.03f, 0f, _e325);
    let _e329 = dq;
    let _e330 = dq;
    bead = sqrt((1f - (_e329 * _e330)));
    let _e335 = dq;
    let _e336 = bead;
    let _e338 = inDrip;
    let _e340 = glt_ratio;
    let _e342 = rim;
    let _e345 = inDrip;
    let _e352 = fresh;
    off = (((vec2<f32>((((_e335 * _e336) * _e338) / _e340), (-(_e342) * (1f - _e345))) * 0.015f) * glt_wax) * _e352);
    let _e355 = uv_1;
    let _e356 = glt_getFromColor(_e355);
    a_2 = _e356;
    let _e358 = uv_1;
    let _e359 = off;
    let _e361 = glt_mirror((_e358 + _e359));
    let _e362 = glt_getToColor(_e361);
    b_2 = _e362;
    let _e364 = cx;
    c0_ = floor((_e364 - 0.5f));
    let _e369 = c0_;
    let _e370 = glt_crayonColor(_e369);
    let _e371 = c0_;
    let _e374 = glt_crayonColor((_e371 + 1f));
    let _e377 = cx;
    let _e380 = c0_;
    col = mix(_e370, _e374, vec4(smoothstep(0.3f, 0.7f, ((_e377 - 0.5f) - _e380))));
    let _e386 = col;
    let _e387 = dcol;
    let _e388 = inDrip;
    col = mix(_e386, _e387, vec4(_e388));
    let _e391 = b_2;
    lum = dot(_e391.xyz, vec3<f32>(0.299f, 0.587f, 0.114f));
    let _e399 = col;
    let _e403 = lum;
    let _e408 = bead;
    let _e410 = dq;
    let _e413 = inDrip;
    stained = ((_e399.xyz * (0.5f + (0.65f * _e403))) + vec3((((0.1f * _e408) * -(_e410)) * _e413)));
    let _e418 = b_2;
    let _e420 = b_2;
    let _e422 = stained;
    let _e423 = col;
    let _e426 = fresh;
    let _e431 = mix(_e420.xyz, _e422, vec3((((glt_wax * _e423.w) * _e426) * 0.8f)));
    b_2.x = _e431.x;
    b_2.y = _e431.y;
    b_2.z = _e431.z;
    let _e438 = a_2;
    let _e439 = b_2;
    let _e440 = mask;
    return mix(_e438, _e439, vec4(_e440));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
