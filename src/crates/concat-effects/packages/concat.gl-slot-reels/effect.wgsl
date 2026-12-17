// SPDX-License-Identifier: MIT
// SlotReels from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_reels: i32 = 5i;

const glt_blur: f32 = 0.6f;

const glt_stagger: f32 = 0.45f;

const glt_bounce: f32 = 0.5f;

const glt_separator: vec4<f32> = vec4<f32>(0.04f, 0.04f, 0.05f, 1f);

const glt_PI: f32 = 3.1415927f;

const glt_ARC: f32 = 1.15f;

const glt_SETTLE: f32 = 0.1f;

const glt_LINE: f32 = 0.006f;

const glt_EDGE: f32 = 0.0015f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_stopTime(i: f32, n: f32) -> f32 {
    var i_1: f32;
    var n_1: f32;
    var local: f32;
    var order: f32;

    i_1 = i;
    n_1 = n;
    let _e17 = n_1;
    if (_e17 > 1f) {
        let _e20 = i_1;
        let _e21 = n_1;
        local = (_e20 / (_e21 - 1f));
    } else {
        local = 1f;
    }
    let _e27 = local;
    order = _e27;
    let _e38 = order;
    return (0.9f * (1f - (0.45f * (1f - _e38))));
}

fn glt_reelOffset(t: f32, stopT: f32, turns: f32) -> f32 {
    var t_1: f32;
    var stopT_1: f32;
    var turns_1: f32;
    var amp: f32 = 0.035f;
    var v1_: f32;
    var u: f32;
    var g: f32;
    var b: f32;

    t_1 = t;
    stopT_1 = stopT;
    turns_1 = turns;
    let _e23 = amp;
    let _e25 = stopT_1;
    let _e27 = turns_1;
    v1_ = (((_e23 * glt_PI) * _e25) / (_e27 * glt_SETTLE));
    let _e31 = t_1;
    let _e32 = stopT_1;
    u = clamp((_e31 / _e32), 0f, 1f);
    let _e38 = u;
    let _e39 = u;
    let _e43 = u;
    let _e47 = v1_;
    let _e48 = u;
    let _e49 = u;
    let _e51 = u;
    let _e53 = u;
    let _e54 = u;
    g = (((_e38 * _e39) * (3f - (2f * _e43))) + (_e47 * (((_e48 * _e49) * _e51) - (_e53 * _e54))));
    let _e60 = t_1;
    let _e61 = stopT_1;
    b = clamp(((_e60 - _e61) / glt_SETTLE), 0f, 1f);
    let _e68 = turns_1;
    let _e69 = g;
    let _e71 = amp;
    let _e72 = b;
    let _e77 = b;
    let _e81 = b;
    return ((_e68 * _e69) + (((_e71 * sin((glt_PI * _e72))) * (1f - _e77)) * (1f - _e81)));
}

fn glt_reelSpeed(t_2: f32, stopT_2: f32, turns_2: f32) -> f32 {
    var t_3: f32;
    var stopT_3: f32;
    var turns_3: f32;
    var amp_1: f32 = 0.035f;
    var v1_1: f32;
    var u_1: f32;
    var b_1: f32;

    t_3 = t_2;
    stopT_3 = stopT_2;
    turns_3 = turns_2;
    let _e23 = amp_1;
    let _e25 = stopT_3;
    let _e27 = turns_3;
    v1_1 = (((_e23 * glt_PI) * _e25) / (_e27 * glt_SETTLE));
    let _e31 = t_3;
    let _e32 = stopT_3;
    if (_e31 < _e32) {
        {
            let _e34 = t_3;
            let _e35 = stopT_3;
            u_1 = max((_e34 / _e35), 0f);
            let _e40 = turns_3;
            let _e42 = u_1;
            let _e45 = u_1;
            let _e48 = v1_1;
            let _e49 = u_1;
            let _e52 = u_1;
            let _e59 = stopT_3;
            return ((_e40 * (((6f * _e42) * (1f - _e45)) + ((_e48 * _e49) * ((3f * _e52) - 2f)))) / _e59);
        }
    }
    let _e61 = t_3;
    let _e62 = stopT_3;
    b_1 = min(((_e61 - _e62) / glt_SETTLE), 1f);
    let _e68 = amp_1;
    let _e70 = b_1;
    let _e73 = b_1;
    let _e78 = b_1;
    let _e82 = b_1;
    return (((_e68 * (1f - _e70)) * (((glt_PI * cos((glt_PI * _e73))) * (1f - _e78)) - (2f * sin((glt_PI * _e82))))) / glt_SETTLE);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var n_2: f32 = 5f;
    var i_2: f32;
    var lx: f32;
    var stopT_4: f32;
    var turns_4: f32;
    var drum: f32;
    var y: f32;
    var theta: f32;
    var v: f32;
    var depth: f32;
    var px: f32;
    var off: f32;
    var speed: f32;
    var spread: f32;
    var c: vec4<f32> = vec4(0f);
    var wsum: f32 = 0f;
    var k: i32 = 0i;
    var f: f32;
    var w: f32;
    var vv: f32;
    var seg: f32;
    var q: vec2<f32>;
    var local_1: vec4<f32>;
    var s: vec4<f32>;
    var facing: f32;
    var env: f32;
    var reelW: f32;
    var persp: f32;
    var dSide: f32;
    var local_2: f32;
    var local_3: f32;
    var dInner: f32;
    var line: f32;
    var outside: f32;

    uv_1 = uv;
    let _e20 = uv_1;
    let _e22 = n_2;
    let _e25 = n_2;
    i_2 = min(floor((_e20.x * _e22)), (_e25 - 1f));
    let _e30 = uv_1;
    let _e32 = n_2;
    let _e34 = i_2;
    lx = ((_e30.x * _e32) - _e34);
    let _e37 = i_2;
    let _e38 = n_2;
    let _e39 = glt_stopTime(_e37, _e38);
    stopT_4 = _e39;
    let _e42 = stopT_4;
    turns_4 = ((2f * floor((_e42 * 4f))) + 1f);
    let _e52 = glt_progress;
    let _e55 = stopT_4;
    let _e56 = stopT_4;
    let _e58 = glt_progress;
    drum = (smoothstep(0f, 0.12f, _e52) * (1f - smoothstep(_e55, (_e56 + glt_SETTLE), _e58)));
    let _e64 = uv_1;
    y = ((2f * _e64.y) - 1f);
    let _e70 = y;
    theta = asin(clamp((_e70 * 0.91276395f), -1f, 1f));
    let _e80 = uv_1;
    let _e83 = theta;
    let _e89 = drum;
    v = mix(_e80.y, (0.5f + (_e83 / 2.3f)), _e89);
    let _e93 = theta;
    let _e96 = drum;
    depth = ((1f - cos(_e93)) * _e96);
    let _e100 = lx;
    let _e105 = depth;
    px = (0.5f + ((_e100 - 0.5f) * (1f + (0.2f * _e105))));
    let _e111 = glt_progress;
    let _e112 = stopT_4;
    let _e113 = turns_4;
    let _e114 = glt_reelOffset(_e111, _e112, _e113);
    let _e115 = turns_4;
    off = (_e114 - _e115);
    let _e118 = glt_progress;
    let _e119 = stopT_4;
    let _e120 = turns_4;
    let _e121 = glt_reelSpeed(_e118, _e119, _e120);
    speed = abs(_e121);
    let _e124 = speed;
    let _e130 = drum;
    spread = ((glt_blur * min((_e124 * 0.02f), 0.22f)) * _e130);
    loop {
        let _e140 = k;
        if !((_e140 < 8i)) {
            break;
        }
        {
            let _e147 = k;
            f = ((f32(_e147) / 7f) - 0.5f);
            let _e155 = f;
            w = (1f - abs(_e155));
            let _e159 = v;
            let _e160 = off;
            let _e162 = spread;
            let _e163 = f;
            vv = ((_e159 + _e160) + (_e162 * _e163));
            let _e167 = vv;
            seg = floor(_e167);
            let _e170 = i_2;
            let _e171 = px;
            let _e176 = n_2;
            let _e178 = vv;
            let _e179 = seg;
            q = vec2<f32>(((_e170 + clamp(_e171, 0f, 1f)) / _e176), (_e178 - _e179));
            let _e183 = seg;
            if ((_e183 - (floor((_e183 / 2f)) * 2f)) < 0.5f) {
                let _e191 = q;
                let _e192 = glt_getToColor(_e191);
                local_1 = _e192;
            } else {
                let _e193 = q;
                let _e194 = glt_getFromColor(_e193);
                local_1 = _e194;
            }
            let _e196 = local_1;
            s = _e196;
            let _e198 = s;
            let _e200 = s;
            let _e204 = drum;
            let _e207 = y;
            let _e208 = y;
            let _e215 = q;
            let _e218 = q;
            let _e226 = (_e200.xyz * (1f - (((0.6f * _e204) * (1f - (_e207 * _e208))) * (1f - smoothstep(0f, 0.02f, min(_e215.y, (1f - _e218.y)))))));
            s.x = _e226.x;
            s.y = _e226.y;
            s.z = _e226.z;
            let _e233 = c;
            let _e234 = w;
            let _e235 = s;
            c = (_e233 + (_e234 * _e235));
            let _e238 = wsum;
            let _e239 = w;
            wsum = (_e238 + _e239);
            let _e241 = spread;
            if (_e241 < 0.0001f) {
                break;
            }
        }
        continuing {
            let _e144 = k;
            k = (_e144 + 1i);
        }
    }
    let _e244 = c;
    let _e245 = wsum;
    c = (_e244 / vec4(_e245));
    let _e248 = theta;
    facing = cos(_e248);
    let _e251 = c;
    let _e253 = c;
    let _e258 = facing;
    let _e260 = facing;
    let _e263 = drum;
    let _e265 = (_e253.xyz * mix(1f, (0.25f + ((0.75f * _e258) * _e260)), _e263));
    c.x = _e265.x;
    c.y = _e265.y;
    c.z = _e265.z;
    let _e272 = c;
    let _e274 = c;
    let _e276 = drum;
    let _e279 = c;
    let _e284 = y;
    let _e288 = y;
    let _e295 = (_e274.xyz + vec3((((_e276 * 0.07f) * _e279.w) * exp(((-12f * (_e284 - 0.3f)) * (_e288 - 0.3f))))));
    c.x = _e295.x;
    c.y = _e295.y;
    c.z = _e295.z;
    let _e304 = glt_progress;
    let _e309 = glt_progress;
    env = (smoothstep(0f, 0.1f, _e304) * (1f - smoothstep(0.9f, 1f, _e309)));
    let _e314 = glt_ratio;
    let _e315 = n_2;
    reelW = (_e314 / _e315);
    let _e318 = reelW;
    let _e321 = depth;
    persp = (_e318 / (1f + (0.2f * _e321)));
    let _e326 = px;
    let _e328 = px;
    let _e331 = persp;
    dSide = (min(_e326, (1f - _e328)) * _e331);
    let _e334 = i_2;
    if (_e334 > 0.5f) {
        let _e337 = px;
        local_2 = _e337;
    } else {
        local_2 = 2f;
    }
    let _e340 = local_2;
    let _e341 = i_2;
    let _e342 = n_2;
    if (_e341 < (_e342 - 1.5f)) {
        let _e347 = px;
        local_3 = (1f - _e347);
    } else {
        local_3 = 2f;
    }
    let _e351 = local_3;
    let _e353 = persp;
    dInner = (min(_e340, _e351) * _e353);
    let _e367 = dInner;
    line = (1f - smoothstep(0.0015f, 0.0045f, _e367));
    let _e375 = dSide;
    outside = (1f - smoothstep(-0.0015f, 0f, _e375));
    let _e379 = c;
    let _e381 = c;
    let _e385 = env;
    let _e390 = reelW;
    let _e393 = dInner;
    let _e398 = (_e381.xyz * (1f - ((0.35f * _e385) * (1f - smoothstep(0f, ((0.03f * _e390) + glt_LINE), _e393)))));
    c.x = _e398.x;
    c.y = _e398.y;
    c.z = _e398.z;
    let _e405 = c;
    let _e406 = line;
    let _e407 = env;
    let _e409 = outside;
    return mix(_e405, glt_separator, vec4(max((_e406 * _e407), _e409)));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
