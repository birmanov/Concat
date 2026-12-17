// SPDX-License-Identifier: MIT
// WaveWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: vec2<f32> = vec2<f32>(1f, 0f);

const glt_curl: f32 = 0.3f;

const glt_foam: f32 = 0.6f;

const glt_refraction: f32 = 0.04f;

const glt_water: vec4<f32> = vec4<f32>(0.05f, 0.36f, 0.46f, 0.75f);

const glt_foamColor: vec4<f32> = vec4<f32>(1f, 1f, 1f, 1f);

const glt_PI: f32 = 3.1415927f;

const glt_AA: f32 = 0.002f;

const glt_TRAIL: f32 = 0.35f;

const glt_BAND: f32 = 0.4f;

const glt_REACH: f32 = 0.25f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash12_(v: vec2<f32>) -> f32 {
    var v_1: vec2<f32>;
    var v3_: vec3<f32>;

    v_1 = v;
    let _e16 = v_1;
    v3_ = fract((vec3<f32>(_e16.xyx) * 0.1031f));
    let _e23 = v3_;
    let _e24 = v3_;
    let _e25 = v3_;
    v3_ = (_e23 + vec3(dot(_e24, (_e25.yzx + vec3(33.33f)))));
    let _e33 = v3_;
    let _e35 = v3_;
    let _e38 = v3_;
    return fract(((_e33.x + _e35.y) * _e38.z));
}

fn glt_vnoise(v_2: vec2<f32>) -> f32 {
    var v_3: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    v_3 = v_2;
    let _e16 = v_3;
    i = floor(_e16);
    let _e19 = v_3;
    f = fract(_e19);
    let _e22 = f;
    let _e23 = f;
    let _e27 = f;
    f = ((_e22 * _e23) * (vec2(3f) - (2f * _e27)));
    let _e32 = i;
    let _e33 = glt_hash12_(_e32);
    let _e34 = i;
    let _e39 = glt_hash12_((_e34 + vec2<f32>(1f, 0f)));
    let _e40 = f;
    let _e43 = i;
    let _e48 = glt_hash12_((_e43 + vec2<f32>(0f, 1f)));
    let _e49 = i;
    let _e54 = glt_hash12_((_e49 + vec2<f32>(1f, 1f)));
    let _e55 = f;
    let _e58 = f;
    return mix(mix(_e33, _e39, _e40.x), mix(_e48, _e54, _e55.x), _e58.y);
}

fn glt_mirror(v_4: vec2<f32>) -> vec2<f32> {
    var v_5: vec2<f32>;

    v_5 = v_4;
    let _e18 = v_5;
    let _e20 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e18 - (floor((_e18 / _e20)) * _e20)))));
}

fn glt_droplets(q: vec2<f32>, cell: f32, density: f32, seed: f32) -> f32 {
    var q_1: vec2<f32>;
    var cell_1: f32;
    var density_1: f32;
    var seed_1: f32;
    var g: vec2<f32>;
    var id: vec2<f32>;
    var r: f32;
    var c: vec2<f32>;
    var px: f32;

    q_1 = q;
    cell_1 = cell;
    density_1 = density;
    seed_1 = seed;
    let _e22 = q_1;
    let _e23 = cell_1;
    g = (_e22 / vec2(_e23));
    let _e27 = g;
    id = floor(_e27);
    let _e30 = id;
    let _e31 = seed_1;
    let _e34 = glt_hash12_((_e30 + vec2(_e31)));
    let _e35 = density_1;
    if (_e34 >= _e35) {
        return 0f;
    }
    let _e40 = id;
    let _e41 = seed_1;
    let _e47 = glt_hash12_(((_e40 + vec2(_e41)) + vec2(4.7f)));
    r = (0.1f + (0.2f * _e47));
    let _e51 = id;
    let _e56 = r;
    let _e58 = id;
    let _e59 = seed_1;
    let _e65 = glt_hash12_(((_e58 + vec2(_e59)) + vec2(1.3f)));
    let _e66 = id;
    let _e67 = seed_1;
    let _e73 = glt_hash12_(((_e66 + vec2(_e67)) + vec2(8.1f)));
    c = ((_e51 + vec2(0.5f)) + ((0.45f - _e56) * ((vec2<f32>(_e65, _e73) * 2f) - vec2(1f))));
    let _e83 = cell_1;
    px = (glt_AA / _e83);
    let _e87 = r;
    let _e88 = px;
    let _e90 = r;
    let _e91 = px;
    let _e93 = g;
    let _e94 = c;
    return (1f - smoothstep((_e87 - _e88), (_e90 + _e91), length((_e93 - _e94))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t: f32;
    var local: vec2<f32>;
    var dir: vec2<f32>;
    var up: vec2<f32>;
    var e: f32;
    var w: f32;
    var p_4: vec2<f32>;
    var q_2: vec2<f32>;
    var E: f32;
    var R: f32 = 0.3f;
    var Rb: f32;
    var tipAngle: f32;
    var travel: f32;
    var C: vec2<f32>;
    var d: vec2<f32>;
    var r_1: f32;
    var ang: f32;
    var k: f32;
    var rIn: f32;
    var curled: bool;
    var s: f32;
    var face: f32;
    var behind: f32;
    var wet: f32;
    var local_1: f32;
    var local_2: f32;
    var lip: f32;
    var n: f32;
    var a: vec4<f32>;
    var gap: f32;
    var shade: f32;
    var fwd: f32;
    var zone: f32;
    var sq: vec2<f32>;
    var thin: f32;
    var spray: f32;
    var mist: f32;
    var band: f32;
    var bend: f32;
    var off: vec2<f32>;
    var b: vec4<f32>;
    var luma: f32;
    var tinted: vec3<f32>;
    var local_3: f32;
    var local_4: f32;
    var crest: f32;
    var churn: f32;
    var c_1: vec4<f32>;
    var local_5: vec4<f32>;

    uv_1 = uv;
    let _e16 = glt_progress;
    t = _e16;
    if true {
        local = vec2<f32>(1f, 0f);
    } else {
        local = vec2<f32>(1f, 0f);
    }
    let _e36 = local;
    dir = _e36;
    let _e38 = dir;
    let _e41 = dir;
    up = vec2<f32>(-(_e38.y), _e41.x);
    let _e45 = up;
    let _e49 = up;
    let _e53 = up;
    if ((_e45.y < 0f) || ((_e49.y == 0f) && (_e53.x > 0f))) {
        let _e59 = up;
        up = -(_e59);
    }
    let _e62 = dir;
    let _e65 = glt_ratio;
    let _e67 = dir;
    e = (0.5f * ((abs(_e62.x) * _e65) + abs(_e67.y)));
    let _e74 = up;
    let _e77 = glt_ratio;
    let _e79 = up;
    w = (0.5f * ((abs(_e74.x) * _e77) + abs(_e79.y)));
    let _e85 = uv_1;
    let _e89 = glt_ratio;
    let _e94 = w;
    p_4 = (((_e85 - vec2(0.5f)) * vec2<f32>(_e89, 1f)) / vec2((2f * _e94)));
    let _e99 = p_4;
    let _e100 = dir;
    let _e102 = p_4;
    let _e103 = up;
    q_2 = vec2<f32>(dot(_e99, _e100), (dot(_e102, _e103) + 0.5f));
    let _e109 = e;
    let _e111 = w;
    E = (_e109 / (2f * _e111));
    let _e120 = R;
    Rb = (0.5f * _e120);
    let _e127 = t;
    tipAngle = (glt_PI * (0.08f - (0.5f * smoothstep(0f, 0.85f, _e127))));
    let _e133 = t;
    let _e134 = t;
    let _e135 = t;
    let _e139 = t;
    travel = mix(_e133, ((_e134 * _e135) * (3f - (2f * _e139))), 0.25f);
    let _e146 = E;
    let _e148 = R;
    let _e151 = E;
    let _e152 = Rb;
    let _e156 = travel;
    let _e159 = R;
    C = vec2<f32>(mix(((-(_e146) - _e148) - glt_REACH), (((_e151 + _e152) + glt_TRAIL) + glt_BAND), _e156), (1.02f - _e159));
    let _e163 = q_2;
    let _e164 = C;
    d = (_e163 - _e164);
    let _e167 = d;
    if (_e167.x == 0f) {
        d.x = 0.000001f;
    }
    let _e173 = d;
    r_1 = length(_e173);
    let _e176 = d;
    let _e178 = d;
    ang = atan2(_e176.y, _e178.x);
    let _e182 = ang;
    let _e183 = tipAngle;
    let _e185 = tipAngle;
    k = clamp(((_e182 - _e183) / (glt_PI - _e185)), 0f, 1f);
    let _e192 = R;
    let _e193 = R;
    let _e194 = Rb;
    let _e198 = k;
    let _e201 = k;
    rIn = (_e192 - ((_e193 - _e194) * (1f - ((1f - _e198) * (1f - _e201)))));
    let _e208 = ang;
    let _e209 = tipAngle;
    curled = (_e208 >= _e209);
    let _e213 = q_2;
    let _e215 = C;
    s = (1f - clamp((_e213.y / _e215.y), 0f, 1f));
    let _e223 = C;
    let _e225 = Rb;
    let _e227 = s;
    let _e229 = s;
    face = ((_e223.x - _e225) - ((glt_TRAIL * _e227) * _e229));
    let _e233 = face;
    let _e234 = q_2;
    behind = (_e233 - _e234.x);
    let _e239 = curled;
    if _e239 {
        {
            let _e242 = r_1;
            let _e243 = rIn;
            let _e246 = ang;
            if (_e246 > 1.5707964f) {
                local_1 = 1f;
            } else {
                let _e255 = r_1;
                let _e256 = R;
                local_1 = (1f - smoothstep(-0.002f, glt_AA, (_e255 - _e256)));
            }
            let _e261 = local_1;
            wet = (smoothstep(-0.002f, glt_AA, (_e242 - _e243)) * _e261);
        }
    } else {
        {
            let _e265 = behind;
            wet = smoothstep(-0.002f, glt_AA, _e265);
        }
    }
    let _e267 = curled;
    if _e267 {
        let _e279 = ang;
        local_2 = (1f - smoothstep(1.2707963f, 2.0707965f, _e279));
    } else {
        local_2 = 0f;
    }
    let _e284 = local_2;
    lip = _e284;
    let _e286 = q_2;
    let _e293 = t;
    let _e296 = t;
    let _e300 = glt_vnoise(((_e286 * vec2<f32>(14f, 10f)) + vec2<f32>((-9f * _e293), (3f * _e296))));
    n = _e300;
    let _e302 = uv_1;
    let _e303 = glt_getFromColor(_e302);
    a = _e303;
    let _e305 = r_1;
    let _e306 = R;
    let _e308 = behind;
    gap = max(min((_e305 - _e306), -(_e308)), 0f);
    let _e315 = gap;
    let _e323 = gap;
    let _e329 = q_2;
    let _e334 = C;
    let _e337 = R;
    let _e340 = C;
    let _e343 = R;
    let _e346 = q_2;
    shade = ((((0.55f * exp((-(_e315) / 0.1f))) * (1f - smoothstep(0f, glt_REACH, _e323))) * smoothstep(0f, 0.6f, _e329.y)) * (1f - smoothstep((_e334.y + (0.2f * _e337)), (_e340.y + (1.1f * _e343)), _e346.y)));
    let _e352 = shade;
    let _e356 = R;
    let _e357 = r_1;
    shade = (_e352 + (0.25f * (1f - smoothstep(0f, _e356, _e357))));
    let _e362 = a;
    let _e364 = a;
    let _e367 = shade;
    let _e369 = (_e364.xyz * (1f - _e367));
    a.x = _e369.x;
    a.y = _e369.y;
    a.z = _e369.z;
    let _e376 = r_1;
    let _e377 = R;
    fwd = max((_e376 - _e377), 0f);
    let _e382 = tipAngle;
    let _e385 = tipAngle;
    let _e388 = ang;
    let _e392 = fwd;
    let _e397 = r_1;
    let _e398 = R;
    zone = ((smoothstep((_e382 - 0.4f), (_e385 + 0.2f), _e388) * (1f - smoothstep(0f, glt_REACH, _e392))) * step(0f, (_e397 - _e398)));
    let _e403 = d;
    let _e404 = t;
    sq = ((_e403 - (_e404 * vec2<f32>(0.5f, -0.25f))) * vec2<f32>(0.55f, 1f));
    let _e416 = fwd;
    thin = exp((-(_e416) / 0.12f));
    let _e422 = sq;
    let _e424 = thin;
    let _e427 = glt_droplets(_e422, 0.02f, (glt_foam * _e424), 1f);
    let _e429 = sq;
    let _e436 = thin;
    let _e439 = glt_droplets(((_e429 * 1.6f) + vec2(3.1f)), 0.02f, (glt_foam * _e436), 7f);
    spray = (_e427 + (0.6f * _e439));
    let _e443 = n;
    let _e445 = n;
    let _e447 = fwd;
    let _e455 = fwd;
    let _e461 = r_1;
    let _e462 = R;
    let _e466 = tipAngle;
    let _e467 = tipAngle;
    let _e470 = ang;
    mist = ((((((glt_foam * _e443) * _e445) * exp((-(_e447) / 0.06f))) * (1f - smoothstep(0f, glt_REACH, _e455))) * smoothstep(-0.002f, glt_AA, (_e461 - _e462))) * smoothstep(_e466, (_e467 + 0.3f), _e470));
    let _e474 = a;
    let _e476 = a;
    let _e489 = spray;
    let _e490 = zone;
    let _e492 = mist;
    let _e499 = mix(_e476.xyz, vec3<f32>(1f, 1f, 1f), vec3((1f * clamp(((_e489 * _e490) + _e492), 0f, 1f))));
    a.x = _e499.x;
    a.y = _e499.y;
    a.z = _e499.z;
    let _e508 = behind;
    let _e511 = lip;
    band = max((1f - smoothstep(0.05f, glt_BAND, _e508)), _e511);
    let _e514 = band;
    let _e516 = band;
    bend = ((glt_refraction * _e514) * _e516);
    let _e519 = bend;
    let _e520 = dir;
    let _e522 = q_2;
    let _e527 = q_2;
    let _e534 = t;
    let _e539 = up;
    let _e541 = q_2;
    let _e545 = t;
    off = (_e519 * ((_e520 * sin((((17f * _e522.y) + (2f * sin((9f * _e527.x)))) - (6f * _e534)))) + (_e539 * cos(((13f * _e541.x) - (5f * _e545))))));
    let _e553 = uv_1;
    let _e554 = off;
    let _e557 = w;
    let _e559 = glt_ratio;
    let _e564 = glt_mirror((_e553 + (((_e554 * 2f) * _e557) / vec2<f32>(_e559, 1f))));
    let _e565 = glt_getToColor(_e564);
    b = _e565;
    let _e567 = b;
    luma = dot(_e567.xyz, vec3<f32>(0.299f, 0.587f, 0.114f));
    let _e583 = luma;
    let _e589 = q_2;
    tinted = ((vec3<f32>(0.05f, 0.36f, 0.46f) * (0.4f + (0.9f * _e583))) * (1f + (0.6f * _e589.y)));
    let _e595 = tinted;
    let _e597 = lip;
    let _e600 = k;
    tinted = (_e595 + (((0.18f * _e597) * (1f - _e600)) * vec3<f32>(0.5f, 1f, 0.9f)));
    let _e609 = tinted;
    let _e612 = lip;
    let _e617 = r_1;
    let _e618 = rIn;
    tinted = (_e609 * (1f - ((0.35f * _e612) * (1f - smoothstep(0f, 0.06f, (_e617 - _e618))))));
    let _e625 = tinted;
    let _e627 = curled;
    if _e627 {
        let _e628 = k;
        let _e632 = r_1;
        let _e633 = rIn;
        local_3 = (_e628 * (1f - smoothstep(0f, 0.015f, (_e632 - _e633))));
    } else {
        let _e641 = behind;
        local_3 = (1f - smoothstep(0f, 0.015f, _e641));
    }
    let _e645 = local_3;
    tinted = (_e625 + ((0.35f * _e645) * vec3<f32>(0.7f, 0.95f, 1f)));
    let _e653 = b;
    let _e655 = b;
    let _e657 = tinted;
    let _e663 = band;
    let _e666 = mix(_e655.xyz, _e657, vec3((0.75f * _e663)));
    b.x = _e666.x;
    b.y = _e666.y;
    b.z = _e666.z;
    let _e673 = curled;
    if _e673 {
        let _e678 = n;
        let _e681 = R;
        let _e682 = r_1;
        let _e687 = tipAngle;
        let _e688 = tipAngle;
        let _e691 = ang;
        let _e705 = ang;
        local_4 = (((1f - smoothstep(0.01f, (0.02f + (0.12f * _e678)), abs((_e681 - _e682)))) * smoothstep(_e687, (_e688 + 0.4f), _e691)) * (1f - smoothstep(1.7707964f, 2.3707964f, _e705)));
    } else {
        local_4 = 0f;
    }
    let _e711 = local_4;
    crest = _e711;
    let _e717 = n;
    let _e720 = q_2;
    let _e727 = behind;
    let _e734 = n;
    churn = (((1f - smoothstep(0f, (0.15f + (0.1f * _e717)), _e720.y)) * (1f - smoothstep(0f, 0.3f, abs(_e727)))) * smoothstep(0.3f, 0.7f, _e734));
    let _e738 = b;
    let _e740 = b;
    let _e756 = crest;
    let _e757 = churn;
    let _e765 = mix(_e740.xyz, vec3<f32>(1f, 1f, 1f), vec3((1f * clamp((0.90000004f * (_e756 + _e757)), 0f, 1f))));
    b.x = _e765.x;
    b.y = _e765.y;
    b.z = _e765.z;
    let _e772 = a;
    let _e774 = a;
    let _e776 = (_e772.xyz * _e774.w);
    let _e777 = a;
    let _e783 = b;
    let _e785 = b;
    let _e787 = (_e783.xyz * _e785.w);
    let _e788 = b;
    let _e794 = wet;
    c_1 = mix(vec4<f32>(_e776.x, _e776.y, _e776.z, _e777.w), vec4<f32>(_e787.x, _e787.y, _e787.z, _e788.w), vec4(_e794));
    let _e798 = c_1;
    if (_e798.w > 0f) {
        let _e802 = c_1;
        let _e804 = c_1;
        let _e807 = (_e802.xyz / vec3(_e804.w));
        let _e808 = c_1;
        local_5 = vec4<f32>(_e807.x, _e807.y, _e807.z, _e808.w);
    } else {
        local_5 = vec4(0f);
    }
    let _e817 = local_5;
    return _e817;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
