// SPDX-License-Identifier: MIT
// HoneyDrip from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_snap: f32 = 0.55f;

const glt_gloss: f32 = 0.7f;

const glt_AMBER: vec3<f32> = vec3<f32>(1f, 0.6f, 0.18f);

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
    let _e14 = b_1;
    let _e15 = a_1;
    let _e18 = k_1;
    h = clamp((0.5f + ((0.5f * (_e14 - _e15)) / _e18)), 0f, 1f);
    let _e25 = b_1;
    let _e26 = a_1;
    let _e27 = h;
    let _e29 = k_1;
    let _e30 = h;
    let _e33 = h;
    return (mix(_e25, _e26, _e27) - ((_e29 * _e30) * (1f - _e33)));
}

fn glt_capsule(p_4: vec2<f32>, y0_: f32, y1_: f32, r: f32) -> f32 {
    var p_5: vec2<f32>;
    var y0_1: f32;
    var y1_1: f32;
    var r_1: f32;

    p_5 = p_4;
    y0_1 = y0_;
    y1_1 = y1_;
    r_1 = r;
    let _e14 = p_5;
    let _e16 = p_5;
    let _e18 = p_5;
    let _e20 = y0_1;
    let _e21 = y1_1;
    let _e26 = r_1;
    return (length(vec2<f32>(_e14.x, (_e16.y - clamp(_e18.y, _e20, _e21)))) - _e26);
}

fn glt_dropSd(p_6: vec2<f32>, d: vec3<f32>) -> f32 {
    var p_7: vec2<f32>;
    var d_1: vec3<f32>;
    var q: vec2<f32>;

    p_7 = p_6;
    d_1 = d;
    let _e10 = p_7;
    let _e12 = d_1;
    let _e16 = d_1;
    q = ((_e10 - vec2<f32>(0f, _e12.x)) / _e16.yz);
    let _e21 = q;
    let _e25 = q;
    q.x = (_e21.x / (1f + (0.22f * clamp(_e25.y, -1f, 1f))));
    let _e34 = q;
    let _e38 = d_1;
    let _e40 = d_1;
    return ((length(_e34) - 1f) * min(_e38.y, _e40.z));
}

fn glt_honey(p_8: vec2<f32>, b_2: vec4<f32>, d_2: vec3<f32>, k_2: f32, kc: f32) -> f32 {
    var p_9: vec2<f32>;
    var b_3: vec4<f32>;
    var d_3: vec3<f32>;
    var k_3: f32;
    var kc_1: f32;
    var upper: f32;
    var lower: f32;

    p_9 = p_8;
    b_3 = b_2;
    d_3 = d_2;
    k_3 = k_2;
    kc_1 = kc;
    let _e16 = p_9;
    let _e18 = b_3;
    let _e21 = p_9;
    let _e22 = b_3;
    let _e24 = b_3;
    let _e27 = b_3;
    let _e30 = b_3;
    let _e32 = b_3;
    let _e34 = glt_capsule(_e21, min((_e22.x + _e24.w), _e27.y), _e30.y, _e32.w);
    let _e35 = k_3;
    let _e36 = glt_smin((_e16.y - _e18.x), _e34, _e35);
    upper = _e36;
    let _e38 = p_9;
    let _e39 = b_3;
    let _e41 = d_3;
    let _e43 = b_3;
    let _e45 = glt_capsule(_e38, _e39.z, _e41.x, _e43.w);
    let _e46 = p_9;
    let _e47 = d_3;
    let _e48 = glt_dropSd(_e46, _e47);
    let _e49 = k_3;
    let _e50 = glt_smin(_e45, _e48, _e49);
    lower = _e50;
    let _e52 = upper;
    let _e53 = lower;
    let _e54 = kc_1;
    let _e55 = glt_smin(_e52, _e53, _e54);
    return _e55;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t: f32;
    var W: f32;
    var sn: f32 = 0.55f;
    var u: f32;
    var s: f32;
    var after: f32;
    var rel: f32;
    var aPre: f32;
    var a_2: f32;
    var rx: f32;
    var ry: f32;
    var c0_: f32;
    var fall: f32;
    var c: f32;
    var rn: f32;
    var k_4: f32;
    var ys: f32;
    var yu: f32;
    var yl: f32;
    var kc_2: f32;
    var b_4: vec4<f32>;
    var d_4: vec3<f32>;
    var p_10: vec2<f32>;
    var sd: f32;
    var e: vec2<f32> = vec2<f32>(0.002f, 0f);
    var g: vec2<f32>;
    var top: f32;
    var vTop: f32;
    var local: f32;
    var local_1: f32;
    var v: f32;
    var lo: f32 = 0f;
    var hi: f32;
    var i: i32 = 0i;
    var m: f32;
    var wb: f32;
    var w: f32;
    var sx: f32;
    var env: f32;
    var depth: f32;
    var h_1: f32;
    var nOut: vec2<f32>;
    var n: vec3<f32>;
    var src: vec2<f32>;
    var img: vec4<f32>;
    var l: vec3<f32> = vec3<f32>(-0.40092316f, 0.55126935f, 0.7316848f);
    var dif: f32;
    var rs: f32;
    var bulk: f32;
    var thick: f32;
    var glow: f32;
    var amt: f32;
    var col: vec3<f32>;
    var aa: f32 = 0.006f;
    var inside: f32;
    var bg: vec4<f32>;

    uv_1 = uv;
    let _e8 = glt_progress;
    t = _e8;
    let _e11 = glt_ratio;
    W = (0.5f * _e11);
    let _e19 = t;
    let _e20 = sn;
    let _e22 = sn;
    u = (min(_e19, _e20) / _e22);
    let _e25 = u;
    let _e27 = u;
    s = (_e25 * (2f - _e27));
    let _e31 = t;
    let _e32 = sn;
    let _e37 = sn;
    after = (max((_e31 - _e32), 0f) / (1f - _e37));
    let _e43 = after;
    rel = smoothstep(0f, 1f, (_e43 * 2.5f));
    let _e50 = s;
    aPre = mix(1.06f, 0.2f, _e50);
    let _e53 = aPre;
    let _e58 = after;
    let _e63 = aPre;
    let _e66 = after;
    let _e71 = after;
    a_2 = (mix(_e53, -0.12f, smoothstep(0f, 1f, (_e58 * 1.25f))) - (((_e63 * 0.25f) * sin((_e66 * 9f))) * exp((-(_e71) * 5f))));
    let _e79 = W;
    let _e83 = W;
    let _e87 = s;
    rx = mix((_e79 + 0.15f), min((0.5f * _e83), 0.22f), _e87);
    let _e92 = rx;
    let _e98 = s;
    ry = mix(0.55f, min(((1.25f * _e92) + 0.04f), 0.3f), _e98);
    let _e103 = ry;
    let _e105 = s;
    let _e106 = s;
    c0_ = mix(0.58f, (0.95f - _e103), (_e105 * _e106));
    let _e111 = c0_;
    let _e113 = ry;
    let _e115 = after;
    let _e119 = after;
    fall = ((((1.06f - _e111) + _e113) * _e115) * (0.15f + (0.85f * _e119)));
    let _e124 = c0_;
    let _e125 = fall;
    c = (_e124 + _e125);
    let _e128 = W;
    let _e130 = s;
    let _e136 = rel;
    rn = (mix(_e128, 0.013f, pow(_e130, 0.6f)) * (1f + (0.6f * _e136)));
    let _e143 = s;
    let _e144 = s;
    k_4 = mix(0.32f, 0.09f, (_e143 * _e144));
    let _e148 = aPre;
    let _e149 = c0_;
    let _e150 = ry;
    ys = mix(_e148, (_e149 - _e150), 0.45f);
    let _e155 = ys;
    let _e156 = a_2;
    let _e159 = after;
    yu = mix(_e155, _e156, smoothstep(0f, 1f, (_e159 * 3f)));
    let _e165 = ys;
    let _e166 = c0_;
    let _e168 = ry;
    let _e173 = after;
    let _e178 = fall;
    yl = (mix(_e165, (_e166 - (0.8f * _e168)), smoothstep(0f, 1f, (_e173 * 1.2f))) + _e178);
    let _e181 = k_4;
    let _e185 = after;
    kc_2 = ((_e181 * (1f - smoothstep(0f, 1f, (_e185 * 12f)))) + 0.0001f);
    let _e194 = a_2;
    let _e195 = yu;
    let _e196 = yl;
    let _e197 = rn;
    b_4 = vec4<f32>(_e194, _e195, _e196, _e197);
    let _e200 = c;
    let _e201 = rx;
    let _e202 = ry;
    d_4 = vec3<f32>(_e200, _e201, _e202);
    let _e205 = uv_1;
    let _e209 = glt_ratio;
    let _e212 = uv_1;
    p_10 = vec2<f32>(((_e205.x - 0.5f) * _e209), (1f - _e212.y));
    let _e217 = p_10;
    let _e218 = b_4;
    let _e219 = d_4;
    let _e220 = k_4;
    let _e221 = kc_2;
    let _e222 = glt_honey(_e217, _e218, _e219, _e220, _e221);
    sd = _e222;
    let _e228 = p_10;
    let _e229 = e;
    let _e232 = b_4;
    let _e233 = d_4;
    let _e234 = k_4;
    let _e235 = kc_2;
    let _e236 = glt_honey((_e228 + _e229.xy), _e232, _e233, _e234, _e235);
    let _e237 = p_10;
    let _e238 = e;
    let _e241 = b_4;
    let _e242 = d_4;
    let _e243 = k_4;
    let _e244 = kc_2;
    let _e245 = glt_honey((_e237 - _e238.xy), _e241, _e242, _e243, _e244);
    let _e247 = p_10;
    let _e248 = e;
    let _e251 = b_4;
    let _e252 = d_4;
    let _e253 = k_4;
    let _e254 = kc_2;
    let _e255 = glt_honey((_e247 + _e248.yx), _e251, _e252, _e253, _e254);
    let _e256 = p_10;
    let _e257 = e;
    let _e260 = b_4;
    let _e261 = d_4;
    let _e262 = k_4;
    let _e263 = kc_2;
    let _e264 = glt_honey((_e256 - _e257.yx), _e260, _e261, _e262, _e263);
    let _e268 = e;
    g = (vec2<f32>((_e236 - _e245), (_e255 - _e264)) / vec2((2f * _e268.x)));
    let _e274 = c;
    let _e275 = ry;
    let _e277 = a_2;
    top = max((_e274 - _e275), _e277);
    let _e280 = aPre;
    let _e283 = aPre;
    let _e286 = top;
    let _e287 = a_2;
    vTop = (_e280 + ((0.1f * (1f - _e283)) * clamp(((_e286 - _e287) / 0.1f), 0f, 1f)));
    let _e297 = p_10;
    let _e299 = a_2;
    if (_e297.y < _e299) {
        let _e301 = p_10;
        let _e303 = aPre;
        let _e305 = a_2;
        local_1 = ((_e301.y + _e303) - _e305);
    } else {
        let _e307 = p_10;
        let _e309 = top;
        if (_e307.y < _e309) {
            let _e311 = aPre;
            let _e312 = vTop;
            let _e313 = p_10;
            let _e315 = a_2;
            let _e317 = top;
            let _e318 = a_2;
            local = mix(_e311, _e312, ((_e313.y - _e315) / max((_e317 - _e318), 0.0001f)));
        } else {
            let _e324 = vTop;
            let _e326 = p_10;
            let _e328 = top;
            let _e330 = c;
            let _e331 = ry;
            let _e333 = top;
            local = mix(_e324, 1f, clamp(((_e326.y - _e328) / ((_e330 + _e331) - _e333)), 0f, 1f));
        }
        let _e341 = local;
        local_1 = _e341;
    }
    let _e343 = local_1;
    v = _e343;
    let _e347 = W;
    hi = _e347;
    loop {
        let _e351 = i;
        if !((_e351 < 10i)) {
            break;
        }
        {
            let _e359 = lo;
            let _e360 = hi;
            m = (0.5f * (_e359 + _e360));
            let _e364 = m;
            let _e365 = p_10;
            let _e368 = b_4;
            let _e369 = d_4;
            let _e370 = k_4;
            let _e371 = kc_2;
            let _e372 = glt_honey(vec2<f32>(_e364, _e365.y), _e368, _e369, _e370, _e371);
            if (_e372 < 0f) {
                let _e375 = m;
                lo = _e375;
            } else {
                let _e376 = m;
                hi = _e376;
            }
        }
        continuing {
            let _e355 = i;
            i = (_e355 + 1i);
        }
    }
    let _e378 = lo;
    let _e379 = hi;
    wb = (0.5f * (_e378 + _e379));
    let _e383 = W;
    let _e384 = wb;
    let _e385 = a_2;
    let _e386 = a_2;
    let _e388 = k_4;
    let _e391 = p_10;
    w = mix(_e383, _e384, smoothstep(_e385, (_e386 + (1.5f * _e388)), _e391.y));
    let _e396 = p_10;
    let _e398 = w;
    let _e399 = w;
    let _e400 = rx;
    let _e401 = W;
    sx = clamp((_e396.x / max(mix(_e398, max(_e399, min(_e400, _e401)), 0.6f), 0.001f)), -1f, 1f);
    let _e414 = s;
    let _e418 = after;
    env = (_e414 * (1f - smoothstep(0f, 1f, _e418)));
    let _e423 = sd;
    let _e426 = wb;
    depth = clamp((-(_e423) / clamp((0.6f * _e426), 0.012f, 0.18f)), 0f, 1f);
    let _e436 = depth;
    let _e438 = depth;
    h_1 = sqrt((_e436 * (2f - _e438)));
    let _e443 = g;
    let _e447 = w;
    let _e451 = p_10;
    let _e456 = g;
    let _e460 = g;
    nOut = (vec2<f32>((_e443.x * smoothstep(0f, ((0.3f * _e447) + 0.001f), abs(_e451.x))), -(_e456.y)) / vec2(max(length(_e460), 0.001f)));
    let _e467 = nOut;
    let _e469 = depth;
    let _e472 = s;
    let _e474 = (((_e467 * (1f - _e469)) * _e472) * glt_gloss);
    let _e476 = h_1;
    let _e479 = s;
    n = normalize(vec3<f32>(_e474.x, _e474.y, mix(1f, max(_e476, 0.05f), (_e479 * glt_gloss))));
    let _e489 = sx;
    let _e493 = v;
    let _e496 = n;
    src = (vec2<f32>((0.5f + (0.5f * _e489)), (1f - _e493)) - (_e496.xy * 0.03f));
    let _e502 = uv_1;
    let _e503 = src;
    let _e504 = s;
    let _e512 = glt_getFromColor(clamp(mix(_e502, _e503, vec2(_e504)), vec2(0f), vec2(1f)));
    img = _e512;
    let _e527 = n;
    let _e528 = l;
    let _e530 = l;
    dif = (1f + (0.45f * ((dot(_e527, _e528) / _e530.z) - 1f)));
    let _e538 = l;
    let _e540 = n;
    rs = max(dot(reflect(-(_e538), _e540), vec3<f32>(0f, 0f, 1f)), 0f);
    let _e552 = wb;
    let _e554 = a_2;
    let _e555 = a_2;
    let _e556 = k_4;
    let _e558 = p_10;
    bulk = (smoothstep(0.02f, 0.12f, _e552) * smoothstep(_e554, (_e555 + _e556), _e558.y));
    let _e563 = depth;
    let _e564 = bulk;
    thick = (_e563 * _e564);
    let _e567 = bulk;
    let _e570 = depth;
    let _e576 = depth;
    let _e580 = nOut;
    let _e581 = l;
    glow = (((_e567 * smoothstep(0f, 0.3f, _e570)) * (1f - smoothstep(0.3f, 1f, _e576))) * max(dot(_e580, -(_e581.xy)), 0f));
    let _e589 = s;
    amt = (glt_gloss * _e589);
    let _e592 = img;
    let _e595 = dif;
    let _e596 = amt;
    col = (_e592.xyz * mix(1f, _e595, _e596));
    let _e600 = col;
    let _e601 = amt;
    let _e604 = thick;
    col = (_e600 * exp(((-(_e601) * (0.08f + _e604)) * vec3<f32>(0f, 0.45f, 1.2f))));
    let _e614 = col;
    let _e622 = amt;
    let _e625 = h_1;
    let _e629 = h_1;
    col = (_e614 * mix(vec3(1f), vec3<f32>(0.55f, 0.32f, 0.1f), vec3((((0.7f * _e622) * (1f - _e625)) * (1f - _e629)))));
    let _e635 = col;
    let _e636 = amt;
    let _e638 = glow;
    let _e641 = rs;
    let _e647 = rs;
    col = (_e635 + (_e636 * ((((1.3f * _e638) * glt_AMBER) + vec3(pow(_e641, 50f))) + ((0.12f * pow(_e647, 8f)) * glt_AMBER))));
    let _e655 = img;
    let _e657 = col;
    img.x = _e657.x;
    img.y = _e657.y;
    img.z = _e657.z;
    let _e667 = sd;
    let _e668 = aa;
    inside = clamp((0.5f - (_e667 / _e668)), 0f, 1f);
    let _e675 = uv_1;
    let _e676 = glt_getToColor(_e675);
    bg = _e676;
    let _e678 = bg;
    let _e680 = bg;
    let _e684 = env;
    let _e686 = sd;
    let _e695 = (_e680.xyz * (1f - ((0.45f * _e684) * exp((-(max(_e686, 0f)) * 16f)))));
    bg.x = _e695.x;
    bg.y = _e695.y;
    bg.z = _e695.z;
    let _e702 = bg;
    let _e703 = img;
    let _e704 = inside;
    return mix(_e702, _e703, vec4(_e704));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
