// SPDX-License-Identifier: MIT
// EqualizerWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_bars: i32 = 16i;

const glt_bounce: f32 = 0.3f;

const glt_segments: i32 = 24i;

const glt_capColor: vec4<f32> = vec4<f32>(1f, 1f, 1f, 1f);

const glt_PI: f32 = 3.1415927f;

const glt_AA: f32 = 0.0015f;

const glt_CAP: f32 = 0.012f;

const glt_CAP_GAP: f32 = 0.008f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash11_(n: f32) -> f32 {
    var n_1: f32;

    n_1 = n;
    let _e13 = n_1;
    n_1 = fract((_e13 * 0.1031f));
    let _e17 = n_1;
    let _e18 = n_1;
    n_1 = (_e17 * (_e18 + 33.33f));
    let _e22 = n_1;
    let _e23 = n_1;
    let _e24 = n_1;
    n_1 = (_e22 * (_e23 + _e24));
    let _e27 = n_1;
    return fract(_e27);
}

fn glt_level(i: f32, k: vec4<f32>, lead: f32, t: f32, amp: f32) -> f32 {
    var i_1: f32;
    var k_1: vec4<f32>;
    var lead_1: f32;
    var t_1: f32;
    var amp_1: f32;
    var env: f32;
    var ramp: f32;
    var base: f32;
    var w: f32;
    var osc: f32;

    i_1 = i;
    k_1 = k;
    lead_1 = lead;
    t_1 = t;
    amp_1 = amp;
    let _e21 = t_1;
    t_1 = clamp(_e21, 0f, 1f);
    let _e25 = t_1;
    env = sin((glt_PI * _e25));
    let _e29 = t_1;
    let _e30 = t_1;
    let _e34 = t_1;
    ramp = ((_e29 * _e30) * (3f - (2f * _e34)));
    let _e42 = t_1;
    let _e43 = ramp;
    base = mix(-0.03f, 1.04f, mix(_e42, _e43, 0.3f));
    let _e51 = t_1;
    w = (6.2831855f * _e51);
    let _e55 = w;
    let _e56 = k_1;
    let _e59 = k_1;
    let _e65 = w;
    let _e66 = k_1;
    let _e69 = k_1;
    let _e76 = w;
    let _e80 = i_1;
    osc = (((0.5f * sin(((_e55 * _e56.x) + _e59.y))) + (0.3f * sin(((_e65 * _e66.z) + _e69.w)))) + (0.2f * sin(((_e76 * 2.2f) - (0.55f * _e80)))));
    let _e87 = base;
    let _e88 = amp_1;
    let _e89 = env;
    let _e91 = osc;
    let _e92 = lead_1;
    return (_e87 + ((_e88 * _e89) * (_e91 + _e92)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var local: i32;
    var n_2: f32;
    var amp_2: f32 = 0.3f;
    var x: f32;
    var i_2: f32;
    var fx: f32;
    var aaX: f32;
    var k_2: vec4<f32>;
    var lead_2: f32;
    var h: f32;
    var peak: f32;
    var j: i32 = 1i;
    var dt: f32;
    var fall: f32;
    var capY: f32;
    var open: f32;
    var gap: f32;
    var side: f32;
    var inGap: f32;
    var barX: f32;
    var b: vec4<f32>;
    var fill: f32;
    var lit: f32;
    var segs: f32 = 24f;
    var above: f32;
    var seam: f32;
    var aaS: f32;
    var across: f32;
    var m: f32;
    var a: vec4<f32>;
    var beside: f32;
    var under: f32;
    var c: vec4<f32>;
    var cap: f32;
    var local_1: vec4<f32>;

    uv_1 = uv;
    if false {
        local = 1i;
    } else {
        local = glt_bars;
    }
    let _e18 = local;
    n_2 = f32(_e18);
    let _e25 = uv_1;
    let _e27 = n_2;
    x = (_e25.x * _e27);
    let _e30 = x;
    let _e32 = n_2;
    i_2 = min(floor(_e30), (_e32 - 1f));
    let _e37 = x;
    let _e38 = i_2;
    fx = (_e37 - _e38);
    let _e41 = n_2;
    let _e43 = glt_ratio;
    aaX = ((glt_AA * _e41) / _e43);
    let _e48 = i_2;
    let _e51 = glt_hash11_((_e48 + 3f));
    let _e57 = i_2;
    let _e58 = glt_hash11_(_e57);
    let _e62 = i_2;
    let _e65 = glt_hash11_((_e62 + 7f));
    let _e71 = i_2;
    let _e74 = glt_hash11_((_e71 + 11f));
    k_2 = vec4<f32>((3f + (1.5f * _e51)), (6.2831855f * _e58), (5.5f + (2f * _e65)), (6.2831855f * _e74));
    let _e79 = i_2;
    let _e82 = glt_hash11_((_e79 + 19f));
    lead_2 = (0.35f * (_e82 - 0.5f));
    let _e87 = i_2;
    let _e88 = k_2;
    let _e89 = lead_2;
    let _e90 = glt_progress;
    let _e91 = amp_2;
    let _e92 = glt_level(_e87, _e88, _e89, _e90, _e91);
    h = _e92;
    let _e94 = h;
    peak = _e94;
    loop {
        let _e98 = j;
        if !((_e98 < 12i)) {
            break;
        }
        {
            let _e105 = j;
            dt = (f32(_e105) * 0.012f);
            let _e110 = dt;
            fall = max((_e110 - 0.03f), 0f);
            let _e116 = peak;
            let _e117 = i_2;
            let _e118 = k_2;
            let _e119 = lead_2;
            let _e120 = glt_progress;
            let _e121 = dt;
            let _e123 = amp_2;
            let _e124 = glt_level(_e117, _e118, _e119, (_e120 - _e121), _e123);
            let _e126 = fall;
            let _e128 = fall;
            peak = max(_e116, (_e124 - ((60f * _e126) * _e128)));
        }
        continuing {
            let _e102 = j;
            j = (_e102 + 1i);
        }
    }
    let _e132 = peak;
    capY = (_e132 + glt_CAP_GAP);
    let _e138 = glt_progress;
    open = (1f - smoothstep(0.72f, 0.97f, _e138));
    let _e143 = open;
    gap = (0.09f * _e143);
    let _e146 = fx;
    let _e148 = fx;
    side = min(_e146, (1f - _e148));
    let _e152 = gap;
    let _e153 = side;
    let _e156 = aaX;
    let _e164 = gap;
    let _e165 = aaX;
    inGap = (clamp((((_e152 - _e153) / (2f * _e156)) + 0.5f), 0f, 1f) * min((_e164 / _e165), 1f));
    let _e172 = inGap;
    barX = (1f - _e172);
    let _e175 = uv_1;
    let _e176 = glt_getToColor(_e175);
    b = _e176;
    if true {
        {
            let _e186 = h;
            let _e187 = segs;
            let _e189 = uv_1;
            let _e191 = segs;
            above = ((_e186 * _e187) - floor((_e189.y * _e191)));
            let _e196 = above;
            fill = clamp(_e196, 0f, 1f);
            let _e201 = above;
            lit = (1f - clamp((_e201 - 1f), 0f, 1f));
            let _e208 = uv_1;
            let _e210 = segs;
            seam = (abs((fract((_e208.y * _e210)) - 0.5f)) * 2f);
            let _e219 = segs;
            aaS = ((glt_AA * _e219) * 2f);
            let _e224 = b;
            let _e226 = b;
            let _e230 = open;
            let _e233 = aaS;
            let _e236 = aaS;
            let _e238 = seam;
            let _e242 = (_e226.xyz * (1f - ((0.38f * _e230) * smoothstep((0.78f - _e233), (0.78f + _e236), _e238))));
            b.x = _e242.x;
            b.y = _e242.y;
            b.z = _e242.z;
        }
    } else {
        {
            let _e250 = h;
            let _e252 = h;
            let _e254 = uv_1;
            fill = (1f - smoothstep((_e250 - glt_AA), (_e252 + glt_AA), _e254.y));
            let _e261 = h;
            let _e262 = uv_1;
            lit = (1f - smoothstep(0f, 0.04f, (_e261 - _e262.y)));
        }
    }
    let _e267 = b;
    let _e269 = b;
    let _e272 = open;
    let _e274 = lit;
    let _e277 = b;
    let _e282 = (_e269.xyz + (((0.2f * _e272) * _e274) * (vec3(1f) - _e277.xyz)));
    b.x = _e282.x;
    b.y = _e282.y;
    b.z = _e282.z;
    let _e290 = fx;
    across = ((2f * _e290) - 1f);
    let _e295 = b;
    let _e297 = b;
    let _e301 = open;
    let _e303 = across;
    let _e305 = across;
    let _e308 = (_e297.xyz * (1f - (((0.15f * _e301) * _e303) * _e305)));
    b.x = _e308.x;
    b.y = _e308.y;
    b.z = _e308.z;
    let _e315 = barX;
    let _e316 = fill;
    m = (_e315 * _e316);
    let _e319 = uv_1;
    let _e320 = glt_getFromColor(_e319);
    a = _e320;
    let _e324 = gap;
    let _e325 = gap;
    let _e326 = side;
    let _e331 = h;
    let _e334 = h;
    let _e337 = uv_1;
    beside = ((1f - smoothstep(0f, _e324, (_e325 - _e326))) * (1f - smoothstep((_e331 - 0.01f), (_e334 + 0.01f), _e337.y)));
    let _e343 = barX;
    let _e344 = capY;
    let _e347 = capY;
    let _e348 = uv_1;
    let _e353 = capY;
    let _e355 = capY;
    let _e357 = uv_1;
    under = ((_e343 * smoothstep((_e344 - 0.025f), _e347, _e348.y)) * (1f - smoothstep((_e353 - glt_AA), (_e355 + glt_AA), _e357.y)));
    let _e363 = a;
    let _e365 = a;
    let _e368 = open;
    let _e370 = inGap;
    let _e372 = beside;
    let _e375 = under;
    let _e380 = (_e365.xyz * (1f - (_e368 * (((0.35f * _e370) * _e372) + (0.4f * _e375)))));
    a.x = _e380.x;
    a.y = _e380.y;
    a.z = _e380.z;
    let _e387 = a;
    let _e389 = a;
    let _e391 = (_e387.xyz * _e389.w);
    let _e392 = a;
    let _e398 = b;
    let _e400 = b;
    let _e402 = (_e398.xyz * _e400.w);
    let _e403 = b;
    let _e409 = m;
    c = mix(vec4<f32>(_e391.x, _e391.y, _e391.z, _e392.w), vec4<f32>(_e402.x, _e402.y, _e402.z, _e403.w), vec4(_e409));
    let _e413 = barX;
    let _e414 = capY;
    let _e416 = capY;
    let _e418 = uv_1;
    let _e423 = capY;
    let _e426 = capY;
    let _e429 = uv_1;
    cap = ((_e413 * smoothstep((_e414 - glt_AA), (_e416 + glt_AA), _e418.y)) * (1f - smoothstep(((_e423 + glt_CAP) - glt_AA), ((_e426 + glt_CAP) + glt_AA), _e429.y)));
    let _e435 = cap;
    let _e443 = glt_progress;
    let _e449 = glt_progress;
    cap = (_e435 * ((1f * smoothstep(0f, 0.05f, _e443)) * (1f - smoothstep(0.95f, 1f, _e449))));
    let _e454 = c;
    let _e463 = cap;
    c = mix(_e454, vec4<f32>(1f, 1f, 1f, 1f), vec4(_e463));
    let _e466 = c;
    if (_e466.w > 0f) {
        let _e470 = c;
        let _e472 = c;
        let _e475 = (_e470.xyz / vec3(_e472.w));
        let _e476 = c;
        local_1 = vec4<f32>(_e475.x, _e475.y, _e475.z, _e476.w);
    } else {
        local_1 = vec4(0f);
    }
    let _e485 = local_1;
    return _e485;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
