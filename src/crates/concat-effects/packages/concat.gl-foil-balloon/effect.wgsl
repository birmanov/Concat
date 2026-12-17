// SPDX-License-Identifier: MIT
// FoilBalloon from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_puff: f32 = 0.34f;

const glt_shine: f32 = 0.85f;

const glt_tumble: f32 = 0.6f;

const glt_sky: vec4<f32> = vec4<f32>(0.56f, 0.74f, 0.88f, 1f);

const glt_PI: f32 = 3.1415927f;

const glt_CAM: f32 = 2.4f;

const glt_SEAM: f32 = 0.022f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_outline(q: vec2<f32>, hs: vec2<f32>, air: f32) -> vec2<f32> {
    var q_1: vec2<f32>;
    var hs_1: vec2<f32>;
    var air_1: f32;
    var k: vec2<f32>;

    q_1 = q;
    hs_1 = hs;
    air_1 = air;
    let _e16 = q_1;
    let _e18 = hs_1;
    k = clamp((abs(_e16) / _e18), vec2(0f), vec2(1f));
    let _e26 = hs_1;
    let _e29 = air_1;
    let _e32 = k;
    let _e34 = k;
    return (_e26 * (vec2(1f) - ((0.13f * _e29) * (vec2(1f) - (_e32.yx * _e34.yx)))));
}

fn glt_tall(q_2: vec2<f32>, hs_2: vec2<f32>, air_2: f32) -> f32 {
    var q_3: vec2<f32>;
    var hs_3: vec2<f32>;
    var air_3: f32;
    var o: vec2<f32>;
    var k_1: vec2<f32>;
    var m: vec2<f32>;
    var b: f32;
    var dome: f32;
    var edge: vec2<f32>;
    var wx: f32;
    var wy: f32;

    q_3 = q_2;
    hs_3 = hs_2;
    air_3 = air_2;
    let _e16 = q_3;
    let _e17 = hs_3;
    let _e18 = air_3;
    let _e19 = glt_outline(_e16, _e17, _e18);
    let _e20 = air_3;
    o = (_e19 - vec2((glt_SEAM * _e20)));
    let _e25 = q_3;
    let _e27 = o;
    k_1 = min((abs(_e25) / _e27), vec2(1f));
    let _e34 = k_1;
    let _e35 = k_1;
    m = (vec2(1f) - (_e34 * _e35));
    let _e40 = m;
    let _e42 = m;
    b = (_e40.x * _e42.y);
    let _e47 = b;
    let _e49 = b;
    dome = ((1.45f * _e47) / (_e49 + 0.45f));
    let _e54 = o;
    let _e55 = q_3;
    edge = max((_e54 - abs(_e55)), vec2(0f));
    let _e62 = q_3;
    let _e67 = q_3;
    let _e75 = edge;
    let _e84 = edge;
    wx = ((sin(((_e62.x * 31f) + (2f * sin((_e67.x * 9f))))) * exp((-(_e75.y) * 11f))) * smoothstep(0f, 0.06f, _e84.y));
    let _e89 = q_3;
    let _e94 = q_3;
    let _e104 = edge;
    let _e113 = edge;
    wy = ((sin(((_e89.y * 31f) + (2f * sin(((_e94.y * 11f) + 1f))))) * exp((-(_e104.x) * 11f))) * smoothstep(0f, 0.06f, _e113.x));
    let _e118 = air_3;
    let _e120 = dome;
    let _e124 = wx;
    let _e125 = wy;
    let _e130 = b;
    return (_e118 * ((0.004f + (glt_puff * _e120)) + ((0.018f * (_e124 + _e125)) * smoothstep(0f, 0.1f, _e130))));
}

fn glt_balloon(q_4: vec3<f32>, hs_4: vec2<f32>, air_4: f32) -> f32 {
    var q_5: vec3<f32>;
    var hs_5: vec2<f32>;
    var air_5: f32;
    var d: vec2<f32>;

    q_5 = q_4;
    hs_5 = hs_4;
    air_5 = air_4;
    let _e16 = q_5;
    let _e19 = q_5;
    let _e21 = hs_5;
    let _e22 = air_5;
    let _e23 = glt_outline(_e19.xy, _e21, _e22);
    d = (abs(_e16.xy) - _e23);
    let _e27 = q_5;
    let _e30 = q_5;
    let _e32 = hs_5;
    let _e33 = air_5;
    let _e34 = glt_tall(_e30.xy, _e32, _e33);
    let _e37 = d;
    let _e39 = d;
    return max((0.4f * (abs(_e27.z) - _e34)), max(_e37.x, _e39.y));
}

fn glt_room(r: vec3<f32>) -> vec3<f32> {
    var r_1: vec3<f32>;
    var box: f32;
    var strip: f32;

    r_1 = r;
    let _e14 = r_1;
    let _e17 = r_1;
    box = smoothstep(0.72f, 0.8f, (_e14.y + (0.25f * _e17.x)));
    let _e26 = r_1;
    let _e31 = r_1;
    let _e41 = r_1;
    strip = ((1f - smoothstep(0f, 0.1f, abs(((_e26.x + 0.55f) - (0.2f * _e31.y))))) * smoothstep(-0.4f, 0.2f, _e41.y));
    let _e63 = r_1;
    let _e71 = box;
    let _e76 = strip;
    return (((mix(vec3<f32>(0.252f, 0.333f, 0.396f), vec3(1f), vec3(smoothstep(-0.5f, 0.9f, _e63.y))) * 0.6f) + vec3((0.6f * _e71))) + vec3((0.6f * _e76)));
}

fn glt_pm(c: vec4<f32>) -> vec4<f32> {
    var c_1: vec4<f32>;

    c_1 = c;
    let _e12 = c_1;
    let _e14 = c_1;
    let _e16 = (_e12.xyz * _e14.w);
    let _e17 = c_1;
    return vec4<f32>(_e16.x, _e16.y, _e16.z, _e17.w);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var fill: f32;
    var air_6: f32;
    var hs_6: vec2<f32>;
    var ph: f32;
    var aloft: f32;
    var s: vec2<f32>;
    var roll: f32;
    var nod: f32;
    var a: vec3<f32>;
    var co: vec3<f32>;
    var si: vec3<f32>;
    var my: mat3x3<f32>;
    var mx: mat3x3<f32>;
    var mz: mat3x3<f32>;
    var m_1: mat3x3<f32>;
    var rd: vec3<f32>;
    var o_1: vec3<f32>;
    var d_1: vec3<f32>;
    var box_1: vec3<f32>;
    var id: vec3<f32>;
    var tA: vec3<f32>;
    var tB: vec3<f32>;
    var near: vec3<f32>;
    var far: vec3<f32>;
    var t: f32;
    var end: f32;
    var closest: f32 = 1000f;
    var at: f32;
    var i: i32 = 0i;
    var b_1: f32;
    var cover: f32;
    var bg: vec4<f32>;
    var local: vec4<f32>;
    var q_6: vec3<f32>;
    var out2_: vec2<f32>;
    var u: vec2<f32>;
    var local_1: f32;
    var side: f32;
    var tex: vec4<f32>;
    var e: vec2<f32> = vec2<f32>(0.006f, 0f);
    var n: vec3<f32>;
    var w: vec3<f32>;
    var env: vec3<f32>;
    var fres: f32;
    var rim: vec2<f32>;
    var edge_1: f32;
    var crease: f32;
    var local_2: f32;
    var crimp: f32;
    var foil: vec3<f32>;
    var c_2: vec4<f32>;
    var local_3: vec4<f32>;

    uv_1 = uv;
    let _e12 = glt_progress;
    p_4 = _e12;
    let _e16 = p_4;
    let _e19 = p_4;
    let _e33 = p_4;
    fill = (smoothstep(0f, 0.34f, _e16) + ((0.05f * sin(((clamp((_e19 / 0.34f), 0f, 1f) * glt_PI) * 4f))) * (1f - smoothstep(0.2f, 0.34f, _e33))));
    let _e39 = fill;
    let _e43 = p_4;
    air_6 = clamp((_e39 * (1f - smoothstep(0.7f, 1f, _e43))), 0f, 1f);
    let _e52 = glt_ratio;
    hs_6 = (0.5f * vec2<f32>(_e52, 1f));
    let _e59 = p_4;
    ph = (glt_PI * smoothstep(0.2f, 0.84f, _e59));
    let _e63 = ph;
    aloft = sin(_e63);
    let _e66 = uv_1;
    let _e70 = glt_ratio;
    let _e76 = air_6;
    let _e80 = aloft;
    s = (((_e66 - vec2(0.5f)) * vec2<f32>(_e70, 1f)) * ((1f + (0.1f * _e76)) + (0.45f * _e80)));
    let _e86 = s;
    let _e91 = air_6;
    let _e93 = p_4;
    s.y = (_e86.y - ((0.030000001f * _e91) * sin((_e93 * 13f))));
    let _e100 = aloft;
    let _e102 = ph;
    let _e108 = air_6;
    let _e110 = p_4;
    roll = (glt_tumble * (((0.45f * _e100) * cos((_e102 * 0.8f))) + ((0.05f * _e108) * sin((_e110 * 11f)))));
    let _e119 = aloft;
    let _e121 = ph;
    let _e129 = air_6;
    let _e131 = p_4;
    nod = (glt_tumble * (((0.75f * _e119) * sin(((_e121 * 1.5f) - 0.4f))) + ((0.1f * _e129) * sin((_e131 * 9f)))));
    let _e139 = ph;
    let _e140 = nod;
    let _e141 = roll;
    a = vec3<f32>(_e139, _e140, _e141);
    let _e144 = a;
    co = cos(_e144);
    let _e147 = a;
    si = sin(_e147);
    let _e150 = co;
    let _e153 = si;
    let _e158 = si;
    let _e162 = co;
    my = mat3x3<f32>(vec3<f32>(_e150.x, 0f, _e153.x), vec3<f32>(0f, 1f, 0f), vec3<f32>(-(_e158.x), 0f, _e162.x));
    let _e173 = co;
    let _e175 = si;
    let _e178 = si;
    let _e181 = co;
    mx = mat3x3<f32>(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, _e173.y, _e175.y), vec3<f32>(0f, -(_e178.y), _e181.y));
    let _e188 = co;
    let _e190 = si;
    let _e193 = si;
    let _e196 = co;
    mz = mat3x3<f32>(vec3<f32>(_e188.z, _e190.z, 0f), vec3<f32>(-(_e193.z), _e196.z, 0f), vec3<f32>(0f, 0f, 1f));
    let _e207 = my;
    let _e208 = mx;
    let _e210 = mz;
    m_1 = ((_e207 * _e208) * _e210);
    let _e213 = s;
    rd = normalize(vec3<f32>(_e213.x, _e213.y, -2.4f));
    let _e221 = m_1;
    o_1 = (_e221 * vec3<f32>(0f, 0f, 2.4f));
    let _e228 = m_1;
    let _e229 = rd;
    d_1 = (_e228 * _e229);
    let _e232 = hs_6;
    let _e233 = air_6;
    box_1 = vec3<f32>(_e232.x, _e232.y, ((_e233 * 0.4f) + 0.01f));
    let _e246 = d_1;
    let _e256 = d_1;
    id = ((vec3(1f) / ((step(vec3(0f), _e246) * 2f) - vec3(1f))) / max(abs(_e256), vec3(0.00001f)));
    let _e263 = box_1;
    let _e265 = o_1;
    let _e267 = id;
    tA = ((-(_e263) - _e265) * _e267);
    let _e270 = box_1;
    let _e271 = o_1;
    let _e273 = id;
    tB = ((_e270 - _e271) * _e273);
    let _e276 = tA;
    let _e277 = tB;
    near = min(_e276, _e277);
    let _e280 = tA;
    let _e281 = tB;
    far = max(_e280, _e281);
    let _e284 = near;
    let _e286 = near;
    let _e289 = near;
    t = (max(max(_e284.x, _e286.y), _e289.z) - 0.02f);
    let _e295 = far;
    let _e297 = far;
    let _e300 = far;
    end = (min(min(_e295.x, _e297.y), _e300.z) + 0.02f);
    let _e308 = t;
    at = _e308;
    loop {
        let _e312 = i;
        if !((_e312 < 72i)) {
            break;
        }
        {
            let _e319 = o_1;
            let _e320 = d_1;
            let _e321 = t;
            let _e324 = hs_6;
            let _e325 = air_6;
            let _e326 = glt_balloon((_e319 + (_e320 * _e321)), _e324, _e325);
            b_1 = _e326;
            let _e328 = b_1;
            let _e329 = closest;
            if (_e328 < _e329) {
                {
                    let _e331 = b_1;
                    closest = _e331;
                    let _e332 = t;
                    at = _e332;
                }
            }
            let _e333 = b_1;
            let _e336 = t;
            let _e337 = end;
            if ((_e333 < 0.0002f) || (_e336 > _e337)) {
                break;
            }
            let _e340 = t;
            let _e341 = b_1;
            t = (_e340 + max((_e341 * 0.9f), 0.0006f));
        }
        continuing {
            let _e316 = i;
            i = (_e316 + 1i);
        }
    }
    let _e350 = closest;
    cover = (1f - smoothstep(0.0005f, 0.0025f, _e350));
    let _e377 = uv_1;
    let _e380 = mix(vec3<f32>(0.476f, 0.629f, 0.748f), mix(vec3<f32>(0.56f, 0.74f, 0.88f), vec3(1f), vec3(0.45f)), vec3(_e377.y));
    let _e390 = glt_pm(vec4<f32>(_e380.x, _e380.y, _e380.z, 1f));
    bg = _e390;
    let _e392 = cover;
    if (_e392 <= 0f) {
        let _e395 = bg;
        if (_e395.w > 0f) {
            let _e399 = bg;
            let _e401 = bg;
            let _e404 = (_e399.xyz / vec3(_e401.w));
            let _e405 = bg;
            local = vec4<f32>(_e404.x, _e404.y, _e404.z, _e405.w);
        } else {
            local = vec4(0f);
        }
        let _e414 = local;
        return _e414;
    }
    let _e415 = o_1;
    let _e416 = d_1;
    let _e417 = at;
    let _e418 = closest;
    let _e423 = d_1;
    q_6 = (_e415 + (_e416 * (_e417 + ((min(_e418, 0.0004f) * 2.5f) / max(abs(_e423.z), 0.2f)))));
    let _e433 = q_6;
    let _e435 = hs_6;
    let _e436 = air_6;
    let _e437 = glt_outline(_e433.xy, _e435, _e436);
    out2_ = _e437;
    let _e439 = q_6;
    let _e441 = out2_;
    u = clamp((((_e439.xy / _e441) * 0.5f) + vec2(0.5f)), vec2(0f), vec2(1f));
    let _e454 = air_6;
    if (_e454 > 0f) {
        let _e460 = q_6;
        local_1 = smoothstep(-0.0015f, 0.0015f, _e460.z);
    } else {
        let _e464 = o_1;
        local_1 = step(0f, _e464.z);
    }
    let _e468 = local_1;
    side = _e468;
    let _e471 = o_1;
    let _e474 = side;
    let _e477 = air_6;
    side = mix(step(0f, _e471.z), _e474, smoothstep(0f, 0.05f, _e477));
    let _e481 = u;
    let _e484 = u;
    let _e487 = glt_getToColor(vec2<f32>((1f - _e481.x), _e484.y));
    let _e488 = glt_pm(_e487);
    let _e489 = u;
    let _e490 = glt_getFromColor(_e489);
    let _e491 = glt_pm(_e490);
    let _e492 = side;
    tex = mix(_e488, _e491, vec4(_e492));
    let _e500 = q_6;
    let _e502 = e;
    let _e505 = hs_6;
    let _e506 = air_6;
    let _e507 = glt_tall((_e500.xy - _e502.xy), _e505, _e506);
    let _e508 = q_6;
    let _e510 = e;
    let _e513 = hs_6;
    let _e514 = air_6;
    let _e515 = glt_tall((_e508.xy + _e510.xy), _e513, _e514);
    let _e517 = q_6;
    let _e519 = e;
    let _e522 = hs_6;
    let _e523 = air_6;
    let _e524 = glt_tall((_e517.xy - _e519.yx), _e522, _e523);
    let _e525 = q_6;
    let _e527 = e;
    let _e530 = hs_6;
    let _e531 = air_6;
    let _e532 = glt_tall((_e525.xy + _e527.yx), _e530, _e531);
    let _e535 = e;
    n = vec3<f32>((_e507 - _e515), (_e524 - _e532), (2f * _e535.x));
    let _e540 = n;
    let _e541 = _e540.xy;
    let _e542 = n;
    let _e545 = side;
    n = normalize(vec3<f32>(_e541.x, _e541.y, ((_e542.z * ((2f * _e545) - 1f)) + 0.00001f)));
    let _e556 = n;
    let _e557 = m_1;
    w = (_e556 * _e557);
    let _e560 = rd;
    let _e561 = w;
    let _e563 = glt_room(reflect(_e560, _e561));
    env = _e563;
    let _e568 = w;
    let _e569 = rd;
    fres = (0.2f + (0.8f * pow((1f - clamp(dot(_e568, -(_e569)), 0f, 1f)), 3f)));
    let _e581 = out2_;
    let _e582 = q_6;
    rim = (_e581 - abs(_e582.xy));
    let _e587 = rim;
    let _e589 = rim;
    edge_1 = min(_e587.x, _e589.y);
    let _e593 = edge_1;
    crease = exp((-(abs((_e593 - glt_SEAM))) * 160f));
    let _e605 = edge_1;
    let _e608 = rim;
    let _e610 = rim;
    if (_e608.x < _e610.y) {
        let _e613 = q_6;
        local_2 = _e613.y;
    } else {
        let _e615 = q_6;
        local_2 = _e615.x;
    }
    let _e618 = local_2;
    crimp = ((1f - smoothstep(0.013200001f, glt_SEAM, _e605)) * sin((_e618 * 260f)));
    let _e624 = tex;
    let _e628 = env;
    let _e635 = crease;
    let _e639 = crimp;
    let _e643 = env;
    let _e644 = env;
    let _e646 = fres;
    let _e650 = tex;
    foil = (((_e624.xyz * (vec3(0.42f) + (0.78f * _e628))) * ((1f - (0.3f * _e635)) + (0.06f * _e639))) + ((((_e643 * _e644) * _e646) * 0.34f) * _e650.w));
    let _e655 = tex;
    let _e657 = foil;
    let _e660 = air_6;
    let _e664 = mix(_e655.xyz, _e657, vec3((smoothstep(0f, 0.4f, _e660) * glt_shine)));
    let _e665 = tex;
    c_2 = vec4<f32>(_e664.x, _e664.y, _e664.z, _e665.w);
    let _e672 = bg;
    let _e673 = c_2;
    let _e674 = cover;
    c_2 = mix(_e672, _e673, vec4(_e674));
    let _e677 = c_2;
    if (_e677.w > 0f) {
        let _e681 = c_2;
        let _e683 = c_2;
        let _e689 = min((_e681.xyz / vec3(_e683.w)), vec3(1f));
        let _e690 = c_2;
        local_3 = vec4<f32>(_e689.x, _e689.y, _e689.z, _e690.w);
    } else {
        local_3 = vec4(0f);
    }
    let _e699 = local_3;
    return _e699;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
