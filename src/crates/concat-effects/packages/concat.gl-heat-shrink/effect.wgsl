// SPDX-License-Identifier: MIT
// HeatShrink from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_bead: f32 = 0.6f;

const glt_creases: f32 = 0.6f;

const glt_heat: f32 = 0.6f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_mirror(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;

    p_5 = p_4;
    let _e10 = p_5;
    let _e12 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e10 - (floor((_e10 / _e12)) * _e12)))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var asp: vec2<f32>;
    var q: vec2<f32>;
    var reach: f32;
    var K: f32 = 0.012f;
    var dmin: f32 = 100000f;
    var sw: f32 = 0f;
    var sg: f32 = 0f;
    var sR: f32 = 0f;
    var scr: f32 = 0f;
    var pk: f32 = 0f;
    var hot: f32 = 0f;
    var ssrc: vec2<f32> = vec2(0f);
    var sn: vec2<f32> = vec2(0f);
    var pull: vec2<f32> = vec2(0f);
    var i: i32 = 0i;
    var fi: f32;
    var cu: vec2<f32>;
    var c: vec2<f32>;
    var t0_: f32;
    var x: f32;
    var rl: vec2<f32>;
    var r: f32;
    var n: vec2<f32>;
    var a: f32;
    var wob: f32;
    var R: f32;
    var g: f32;
    var d: f32;
    var w: f32;
    var u: f32;
    var r0_: f32;
    var pre: f32;
    var fall: f32;
    var fold: f32;
    var cr: f32;
    var wt: f32;
    var sc: f32;
    var ds: f32;
    var g_1: f32;
    var R_1: f32;
    var cr_1: f32;
    var grad: vec2<f32>;
    var w_1: f32;
    var u_1: f32;
    var src: vec2<f32>;
    var film: vec4<f32>;
    var bwid: f32;
    var e: f32;
    var bh: f32;
    var L: vec2<f32> = vec2<f32>(-0.6f, 0.8f);
    var slope: f32;
    var lit: f32;
    var spec: f32;
    var col: vec3<f32>;
    var to: vec4<f32>;
    var sd: f32;
    var inside: f32;

    uv_1 = uv;
    let _e8 = glt_ratio;
    asp = vec2<f32>(_e8, 1f);
    let _e12 = uv_1;
    let _e16 = asp;
    q = ((_e12 - vec2(0.5f)) * _e16);
    let _e20 = asp;
    let _e24 = glt_ratio;
    reach = (((0.36f * length(_e20)) + (0.12f * min(_e24, 1f))) + 0.07f);
    loop {
        let _e59 = i;
        if !((_e59 < 5i)) {
            break;
        }
        {
            let _e66 = i;
            fi = f32(_e66);
            let _e71 = fi;
            let _e81 = fi;
            cu = vec2<f32>((0.5f + (0.34f * cos(((_e71 * 2.4f) + 0.7f)))), (0.5f + (0.3f * sin(((_e81 * 2.4f) + 0.7f)))));
            let _e91 = i;
            if (_e91 == 0i) {
                cu = vec2<f32>(0.42f, 0.56f);
            }
            let _e97 = cu;
            let _e101 = asp;
            c = ((_e97 - vec2(0.5f)) * _e101);
            let _e105 = fi;
            t0_ = (0.03f + (_e105 * 0.1f));
            let _e110 = glt_progress;
            let _e111 = t0_;
            let _e114 = t0_;
            x = clamp(((_e110 - _e111) / (1f - _e114)), 0f, 1f);
            let _e121 = q;
            let _e122 = c;
            rl = (_e121 - _e122);
            let _e125 = rl;
            r = length(_e125);
            let _e128 = rl;
            let _e129 = r;
            n = (_e128 / vec2(max(_e129, 0.0001f)));
            let _e135 = rl;
            let _e137 = rl;
            a = atan2(_e135.y, (_e137.x + 0.000001f));
            let _e145 = a;
            let _e147 = fi;
            let _e155 = a;
            let _e157 = fi;
            let _e166 = a;
            let _e168 = fi;
            wob = (((0.1f * sin(((3f * _e145) + (_e147 * 1.7f)))) + (0.06f * sin(((5f * _e155) + (_e157 * 4.1f))))) + (0.03f * sin(((11f * _e166) + _e168))));
            let _e174 = reach;
            let _e175 = x;
            let _e179 = x;
            let _e184 = wob;
            R = (((_e174 * _e175) * (0.3f + (0.7f * _e179))) * (1f + _e184));
            let _e190 = R;
            g = smoothstep(0f, 0.025f, _e190);
            let _e193 = r;
            let _e194 = R;
            let _e198 = g;
            d = ((_e193 - _e194) + (0.06f * (1f - _e198)));
            let _e205 = R;
            w = (0.03f + (0.25f * _e205));
            let _e209 = r;
            let _e210 = R;
            let _e212 = w;
            u = clamp(((_e209 - _e210) / _e212), 0f, 1f);
            let _e218 = r;
            let _e219 = u;
            let _e220 = u;
            let _e224 = u;
            let _e228 = R;
            let _e229 = w;
            let _e232 = g;
            let _e233 = r;
            let _e234 = R;
            let _e236 = w;
            r0_ = mix(_e218, (((_e219 * _e220) * (3f - (2f * _e224))) * (_e228 + _e229)), (_e232 * step((_e233 - _e234), _e236)));
            let _e241 = t0_;
            let _e244 = t0_;
            let _e245 = glt_progress;
            let _e248 = t0_;
            let _e249 = t0_;
            let _e252 = glt_progress;
            let _e258 = glt_progress;
            pre = ((smoothstep((_e241 - 0.12f), _e244, _e245) * (1f - smoothstep(_e248, (_e249 + 0.2f), _e252))) * smoothstep(0f, 0.05f, _e258));
            let _e262 = r;
            let _e264 = r;
            let _e269 = pre;
            let _e273 = g;
            fall = (((exp(((-(_e262) * _e264) / 0.012f)) * _e269) * glt_heat) * (1f - _e273));
            let _e277 = a;
            let _e281 = a;
            let _e284 = fi;
            let _e290 = r;
            fold = sin((((_e277 * 7f) + (1.5f * sin(((_e281 * 3f) + _e284)))) + (8f * _e290)));
            let _e295 = pull;
            let _e296 = rl;
            let _e297 = fall;
            let _e301 = fold;
            pull = (_e295 + ((_e296 * _e297) * (0.35f + (0.08f * _e301))));
            let _e306 = a;
            let _e310 = a;
            let _e317 = d;
            let _e322 = w;
            let _e327 = g;
            cr = ((sin(((_e306 * 46f) + (3f * sin((_e310 * 7f))))) * exp((-(max(_e317, 0f)) / (0.5f * _e322)))) * _e327);
            let _e330 = pk;
            let _e331 = fold;
            let _e332 = fall;
            let _e336 = r;
            pk = (_e330 + ((_e331 * _e332) * smoothstep(0.01f, 0.08f, _e336)));
            let _e340 = hot;
            let _e341 = fall;
            hot = (_e340 + _e341);
            let _e343 = d;
            let _e344 = dmin;
            let _e345 = d;
            let _e349 = K;
            wt = exp((-((_e343 - min(_e344, _e345))) / _e349));
            let _e353 = dmin;
            let _e354 = d;
            let _e356 = dmin;
            let _e357 = d;
            let _e361 = K;
            sc = exp((-((max(_e353, _e354) - min(_e356, _e357))) / _e361));
            let _e365 = d;
            let _e366 = dmin;
            if (_e365 < _e366) {
                {
                    let _e368 = sw;
                    let _e369 = sc;
                    sw = (_e368 * _e369);
                    let _e371 = sg;
                    let _e372 = sc;
                    sg = (_e371 * _e372);
                    let _e374 = sR;
                    let _e375 = sc;
                    sR = (_e374 * _e375);
                    let _e377 = scr;
                    let _e378 = sc;
                    scr = (_e377 * _e378);
                    let _e380 = ssrc;
                    let _e381 = sc;
                    ssrc = (_e380 * _e381);
                    let _e383 = sn;
                    let _e384 = sc;
                    sn = (_e383 * _e384);
                    let _e386 = d;
                    dmin = _e386;
                }
            }
            let _e387 = sw;
            let _e388 = wt;
            sw = (_e387 + _e388);
            let _e390 = sg;
            let _e391 = wt;
            let _e392 = g;
            sg = (_e390 + (_e391 * _e392));
            let _e395 = sR;
            let _e396 = wt;
            let _e397 = R;
            sR = (_e395 + (_e396 * _e397));
            let _e400 = scr;
            let _e401 = wt;
            let _e402 = cr;
            scr = (_e400 + (_e401 * _e402));
            let _e405 = ssrc;
            let _e406 = wt;
            let _e407 = c;
            let _e408 = n;
            let _e409 = r0_;
            ssrc = (_e405 + (_e406 * (_e407 + (_e408 * _e409))));
            let _e414 = sn;
            let _e415 = wt;
            let _e416 = n;
            sn = (_e414 + (_e415 * _e416));
        }
        continuing {
            let _e63 = i;
            i = (_e63 + 1i);
        }
    }
    let _e419 = dmin;
    let _e420 = K;
    let _e421 = sw;
    ds = (_e419 - (_e420 * log(_e421)));
    let _e426 = sg;
    let _e427 = sw;
    g_1 = (_e426 / _e427);
    let _e430 = sR;
    let _e431 = sw;
    R_1 = (_e430 / _e431);
    let _e434 = scr;
    let _e435 = sw;
    cr_1 = ((_e434 / _e435) * glt_creases);
    let _e439 = sn;
    let _e440 = sw;
    grad = (_e439 / vec2(_e440));
    let _e446 = R_1;
    w_1 = (0.03f + (0.25f * _e446));
    let _e450 = ds;
    let _e451 = w_1;
    u_1 = clamp((_e450 / _e451), 0f, 1f);
    let _e457 = ssrc;
    let _e458 = sw;
    let _e461 = pull;
    let _e463 = q;
    let _e467 = glt_progress;
    let _e472 = q;
    let _e476 = glt_progress;
    let _e484 = hot;
    src = (((_e457 / vec2(_e458)) + _e461) + ((vec2<f32>(sin(((_e463.y * 70f) - (_e467 * 24f))), sin(((_e472.x * 55f) + (_e476 * 19f)))) * 0.006f) * _e484));
    let _e488 = src;
    let _e489 = asp;
    let _e494 = glt_mirror(((_e488 / _e489) + vec2(0.5f)));
    let _e495 = glt_getFromColor(_e494);
    film = _e495;
    let _e499 = R_1;
    let _e505 = g_1;
    bwid = ((((0.008f + (0.045f * min(_e499, 0.5f))) * glt_bead) * _e505) + 0.0001f);
    let _e510 = ds;
    let _e511 = bwid;
    let _e513 = bwid;
    e = ((_e510 - _e511) / _e513);
    let _e516 = e;
    let _e518 = e;
    bh = (exp((-(_e516) * _e518)) * smoothstep(0f, 0.1f, glt_bead));
    let _e538 = e;
    let _e540 = bh;
    let _e542 = grad;
    let _e543 = L;
    slope = (((-2f * _e538) * _e540) * dot(_e542, _e543));
    let _e547 = slope;
    let _e550 = g_1;
    let _e552 = cr_1;
    let _e556 = bh;
    let _e560 = pk;
    lit = ((((_e547 * 0.25f) * _e550) + ((_e552 * 0.1f) * (0.4f + _e556))) + ((_e560 * glt_creases) * 0.15f));
    let _e567 = slope;
    let _e573 = g_1;
    spec = ((pow(max(0f, _e567), 4f) * 0.7f) * _e573);
    let _e576 = film;
    let _e580 = bh;
    let _e582 = g_1;
    let _e585 = slope;
    let _e592 = lit;
    let _e595 = spec;
    col = (((_e576.xyz * (1f - (((0.25f * _e580) * _e582) * (1f - max(_e585, 0f))))) + vec3(_e592)) + vec3(_e595));
    let _e599 = col;
    let _e600 = col;
    let _e608 = u_1;
    let _e611 = g_1;
    col = mix(_e599, (_e600 * vec3<f32>(1.03f, 0.98f, 0.92f)), vec3(((0.2f * (1f - _e608)) * _e611)));
    let _e615 = uv_1;
    let _e616 = glt_getToColor(_e615);
    to = _e616;
    let _e618 = ds;
    let _e621 = bwid;
    sd = (min(_e618, 0f) / ((_e621 * 1.5f) + 0.004f));
    let _e628 = to;
    let _e630 = to;
    let _e634 = sd;
    let _e636 = sd;
    let _e640 = g_1;
    let _e644 = grad;
    let _e645 = L;
    let _e656 = (_e630.xyz * (1f - (((0.35f * exp((-(_e634) * _e636))) * _e640) * (0.2f + (0.8f * clamp((dot(_e644, _e645) + 0.3f), 0f, 1f))))));
    to.x = _e656.x;
    to.y = _e656.y;
    to.z = _e656.z;
    let _e667 = ds;
    inside = (1f - smoothstep(-0.0015f, 0.0015f, _e667));
    let _e671 = col;
    let _e676 = clamp(_e671, vec3(0f), vec3(1f));
    let _e677 = film;
    let _e683 = to;
    let _e684 = inside;
    return mix(vec4<f32>(_e676.x, _e676.y, _e676.z, _e677.w), _e683, vec4(_e684));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
