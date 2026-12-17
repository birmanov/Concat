// SPDX-License-Identifier: MIT
// GoldenSpiral from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_lines: f32 = 0.85f;

const glt_lineColor: vec4<f32> = vec4<f32>(1f, 0.95f, 0.85f, 1f);

const glt_PIECES: i32 = 12i;

const glt_PHI: f32 = 1.618034f;

const glt_HALF_PI: f32 = 1.5707963f;

const glt_DECAY: f32 = 0.64f;

const glt_DUR0_: f32 = 0.35086f;

const glt_PX: f32 = 0.004f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var s: f32;
    var asp: vec2<f32>;
    var P: vec2<f32>;
    var lo: vec2<f32> = vec2(0f);
    var hi: vec2<f32>;
    var local: vec2<f32>;
    var e: vec2<f32>;
    var dur: f32 = glt_DUR0_;
    var t0_: f32 = 0f;
    var mask: f32;
    var ink: f32 = 0f;
    var shade: f32 = 0f;
    var i: i32 = 0i;
    var ax: vec2<f32>;
    var sz: vec2<f32>;
    var L: f32;
    var S: f32;
    var rn: f32;
    var cut: f32;
    var bl: vec2<f32>;
    var tr: vec2<f32>;
    var f: vec2<f32>;
    var psz: vec2<f32>;
    var pivot: vec2<f32>;
    var q: vec2<f32>;
    var ext: vec2<f32>;
    var a: f32;
    var th: f32;
    var h: vec2<f32>;
    var dist: f32;
    var busy: f32;
    var hand: f32;
    var l: vec2<f32>;
    var g: f32;
    var arcDist: f32;
    var arc: f32;
    var inner: vec2<f32>;
    var grid: f32;
    var c: vec4<f32>;
    var w: f32;
    var alpha: f32;

    uv_1 = uv;
    let _e13 = glt_progress;
    let _e14 = glt_progress;
    let _e15 = glt_progress;
    let _e19 = glt_progress;
    s = mix(_e13, ((_e14 * _e15) * (3f - (2f * _e19))), 0.5f);
    let _e26 = glt_ratio;
    asp = vec2<f32>(_e26, 1f);
    let _e30 = uv_1;
    let _e31 = asp;
    P = (_e30 * _e31);
    let _e37 = asp;
    hi = _e37;
    let _e39 = glt_ratio;
    if (_e39 >= 1f) {
        local = vec2<f32>(-1f, 0f);
    } else {
        local = vec2<f32>(0f, 1f);
    }
    let _e50 = local;
    e = _e50;
    let _e57 = s;
    mask = smoothstep(0.97f, 1f, _e57);
    loop {
        let _e66 = i;
        if !((_e66 < glt_PIECES)) {
            break;
        }
        {
            let _e72 = e;
            ax = abs(_e72);
            let _e75 = hi;
            let _e76 = lo;
            sz = (_e75 - _e76);
            let _e79 = sz;
            let _e80 = ax;
            L = dot(_e79, _e80);
            let _e83 = sz;
            let _e85 = ax;
            S = dot(_e83, (vec2(1f) - _e85));
            let _e91 = L;
            let _e92 = S;
            rn = max((glt_PHI - (0.4f * ((_e91 / _e92) - glt_PHI))), 1.2f);
            let _e100 = L;
            let _e101 = S;
            let _e102 = rn;
            cut = (_e100 - (_e101 / _e102));
            let _e106 = lo;
            bl = _e106;
            let _e108 = hi;
            tr = _e108;
            let _e110 = e;
            let _e112 = e;
            if ((_e110.x + _e112.y) < 0f) {
                {
                    let _e117 = hi;
                    let _e118 = lo;
                    let _e119 = cut;
                    let _e122 = ax;
                    tr = mix(_e117, (_e118 + vec2(_e119)), _e122);
                    let _e124 = lo;
                    let _e125 = lo;
                    let _e126 = cut;
                    let _e129 = ax;
                    lo = mix(_e124, (_e125 + vec2(_e126)), _e129);
                }
            } else {
                {
                    let _e131 = lo;
                    let _e132 = hi;
                    let _e133 = cut;
                    let _e136 = ax;
                    bl = mix(_e131, (_e132 - vec2(_e133)), _e136);
                    let _e138 = hi;
                    let _e139 = hi;
                    let _e140 = cut;
                    let _e143 = ax;
                    hi = mix(_e138, (_e139 - vec2(_e140)), _e143);
                }
            }
            let _e145 = e;
            let _e147 = e;
            f = vec2<f32>(_e145.y, -(_e147.x));
            let _e152 = P;
            let _e153 = bl;
            let _e156 = P;
            let _e157 = tr;
            if (all((_e152 >= _e153)) && all((_e156 <= _e157))) {
                {
                    let _e161 = tr;
                    let _e162 = bl;
                    psz = (_e161 - _e162);
                    let _e166 = bl;
                    let _e167 = tr;
                    let _e171 = psz;
                    let _e173 = e;
                    let _e174 = f;
                    pivot = ((0.5f * (_e166 + _e167)) - ((0.5f * _e171) * (_e173 + _e174)));
                    let _e179 = P;
                    let _e180 = pivot;
                    let _e182 = e;
                    let _e184 = P;
                    let _e185 = pivot;
                    let _e187 = f;
                    q = vec2<f32>(dot((_e179 - _e180), _e182), dot((_e184 - _e185), _e187));
                    let _e191 = psz;
                    let _e192 = ax;
                    let _e194 = psz;
                    let _e196 = ax;
                    ext = vec2<f32>(dot(_e191, _e192), dot(_e194, (vec2(1f) - _e196)));
                    let _e202 = s;
                    let _e203 = t0_;
                    let _e205 = dur;
                    a = clamp(((_e202 - _e203) / _e205), 0f, 1f);
                    let _e211 = a;
                    th = (_e211 * glt_HALF_PI);
                    let _e214 = th;
                    let _e216 = th;
                    h = vec2<f32>(cos(_e214), sin(_e216));
                    let _e220 = q;
                    let _e222 = h;
                    let _e225 = q;
                    let _e227 = h;
                    dist = ((_e220.x * _e222.y) - (_e225.y * _e227.x));
                    let _e234 = dist;
                    let _e236 = a;
                    mask = smoothstep(-0.004f, glt_PX, (_e234 + (glt_PX * ((2f * _e236) - 1f))));
                    let _e244 = a;
                    let _e247 = a;
                    busy = ((4f * _e244) * (1f - _e247));
                    let _e251 = busy;
                    let _e252 = dist;
                    let _e260 = mask;
                    shade = ((_e251 * exp((min(_e252, 0f) * 25f))) * (1f - _e260));
                    let _e265 = dist;
                    let _e270 = q;
                    let _e271 = h;
                    let _e275 = busy;
                    hand = (((1f - smoothstep(0f, glt_PX, abs(_e265))) * step(0f, dot(_e270, _e271))) * _e275);
                    let _e278 = q;
                    let _e279 = ext;
                    l = (_e278 / _e279);
                    let _e282 = l;
                    g = length(_e282);
                    let _e285 = g;
                    let _e288 = g;
                    let _e290 = l;
                    let _e291 = ext;
                    arcDist = (((_e285 - 1f) * _e288) / max(length((_e290 / _e291)), 0.0001f));
                    let _e300 = arcDist;
                    let _e306 = dist;
                    arc = ((1f - smoothstep(0f, glt_PX, abs(_e300))) * smoothstep(-0.004f, glt_PX, _e306));
                    let _e310 = P;
                    let _e311 = bl;
                    let _e313 = bl;
                    let _e318 = tr;
                    let _e319 = P;
                    let _e321 = asp;
                    let _e325 = tr;
                    inner = min(((_e310 - _e311) + step(_e313, vec2(0.0001f))), ((_e318 - _e319) + step((_e321 - vec2(0.0001f)), _e325)));
                    let _e333 = inner;
                    let _e335 = inner;
                    grid = (0.6f * (1f - smoothstep(0f, glt_PX, min(_e333.x, _e335.y))));
                    let _e342 = grid;
                    let _e343 = arc;
                    let _e345 = hand;
                    ink = max(max(_e342, _e343), _e345);
                    break;
                }
            }
            let _e347 = f;
            e = _e347;
            let _e348 = t0_;
            let _e349 = dur;
            t0_ = (_e348 + _e349);
            let _e351 = dur;
            dur = (_e351 * glt_DECAY);
        }
        continuing {
            let _e69 = i;
            i = (_e69 + 1i);
        }
    }
    let _e353 = uv_1;
    let _e354 = glt_getFromColor(_e353);
    let _e357 = shade;
    let _e360 = vec3((1f - (0.4f * _e357)));
    let _e367 = uv_1;
    let _e368 = glt_getToColor(_e367);
    let _e369 = mask;
    c = mix((_e354 * vec4<f32>(_e360.x, _e360.y, _e360.z, 1f)), _e368, vec4(_e369));
    let _e373 = ink;
    let _e383 = s;
    let _e386 = s;
    w = (((((_e373 * glt_lines) * 1f) * 4f) * _e383) * (1f - _e386));
    let _e390 = c;
    let _e393 = w;
    alpha = mix(_e390.w, 1f, _e393);
    let _e396 = c;
    let _e404 = w;
    let _e405 = alpha;
    let _e410 = mix(_e396.xyz, vec3<f32>(1f, 0.95f, 0.85f), vec3((_e404 / max(_e405, 0.000001f))));
    let _e411 = alpha;
    return vec4<f32>(_e410.x, _e410.y, _e410.z, _e411);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
