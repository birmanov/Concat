// SPDX-License-Identifier: MIT
// Captcha from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_tiles: f32 = 3f;

const glt_span: f32 = 0.35f;

const glt_gutter: vec4<f32> = vec4<f32>(1f, 1f, 1f, 1f);

const glt_badge: vec4<f32> = vec4<f32>(0.1f, 0.45f, 0.91f, 1f);

const glt_PI: f32 = 3.1415927f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_segment(p_4: vec2<f32>, a: vec2<f32>, b: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var a_1: vec2<f32>;
    var b_1: vec2<f32>;
    var pa: vec2<f32>;
    var ba: vec2<f32>;

    p_5 = p_4;
    a_1 = a;
    b_1 = b;
    let _e14 = p_5;
    let _e15 = a_1;
    pa = (_e14 - _e15);
    let _e18 = b_1;
    let _e19 = a_1;
    ba = (_e18 - _e19);
    let _e22 = pa;
    let _e23 = ba;
    let _e24 = pa;
    let _e25 = ba;
    let _e27 = ba;
    let _e28 = ba;
    return length((_e22 - (_e23 * clamp((dot(_e24, _e25) / dot(_e27, _e28)), 0f, 1f))));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var portrait: bool;
    var local: vec2<f32>;
    var st: vec2<f32>;
    var aspect: f32;
    var rows: f32 = 3f;
    var grid: vec2<f32>;
    var cell: vec2<f32>;
    var shape: vec2<f32>;
    var q: vec2<f32>;
    var halfSize: vec2<f32>;
    var px: f32;
    var gap: f32;
    var rank: f32;
    var t0_: f32;
    var u: f32;
    var dip: f32;
    var scale: f32;
    var wash: f32;
    var lq: vec2<f32>;
    var tuv: vec2<f32>;
    var img: vec4<f32>;
    var d: vec2<f32>;
    var inside: f32;
    var col: vec4<f32>;
    var pop: f32;
    var local_1: vec2<f32>;
    var corner: vec2<f32>;
    var bq: vec2<f32>;
    var r: f32;
    var disc: f32;
    var ta: vec2<f32>;
    var tb: vec2<f32>;
    var tc: vec2<f32>;
    var tick: f32;
    var mark: f32;

    uv_1 = uv;
    let _e10 = glt_ratio;
    portrait = (_e10 < 1f);
    let _e14 = portrait;
    if _e14 {
        let _e15 = uv_1;
        local = _e15.yx;
    } else {
        let _e17 = uv_1;
        local = _e17;
    }
    let _e19 = local;
    st = _e19;
    let _e21 = glt_ratio;
    let _e23 = glt_ratio;
    aspect = max(_e21, (1f / _e23));
    let _e34 = rows;
    let _e35 = aspect;
    let _e40 = rows;
    grid = vec2<f32>(floor(((_e34 * _e35) + 0.5f)), _e40);
    let _e43 = st;
    let _e44 = grid;
    let _e47 = grid;
    cell = min(floor((_e43 * _e44)), (_e47 - vec2(1f)));
    let _e53 = aspect;
    let _e54 = grid;
    let _e57 = grid;
    shape = vec2<f32>(((_e53 * _e54.y) / _e57.x), 1f);
    let _e63 = st;
    let _e64 = grid;
    let _e66 = cell;
    let _e71 = shape;
    q = ((((_e63 * _e64) - _e66) - vec2(0.5f)) * _e71);
    let _e75 = shape;
    halfSize = (0.5f * _e75);
    let _e78 = grid;
    px = (_e78.y / 500f);
    let _e86 = glt_progress;
    let _e92 = glt_progress;
    gap = ((0.04f * smoothstep(0f, 0.08f, _e86)) * (1f - smoothstep(0.92f, 1f, _e92)));
    let _e97 = cell;
    let _e99 = grid;
    let _e102 = cell;
    rank = fract((((_e97.y * _e99.x) + _e102.x) * 0.618034f));
    let _e113 = rank;
    t0_ = (0.02f + (0.61f * _e113));
    let _e117 = glt_progress;
    let _e118 = t0_;
    u = clamp(((_e117 - _e118) / glt_span), 0f, 1f);
    let _e127 = u;
    dip = sin((glt_PI * smoothstep(0f, 1f, _e127)));
    let _e134 = dip;
    let _e137 = gap;
    scale = ((1f - (0.2f * _e134)) - _e137);
    let _e143 = u;
    let _e149 = u;
    wash = ((0.7f * smoothstep(0.25f, 0.5f, _e143)) * (1f - smoothstep(0.5f, 0.8f, _e149)));
    let _e154 = q;
    let _e155 = scale;
    lq = (_e154 / vec2(_e155));
    let _e159 = cell;
    let _e163 = lq;
    let _e164 = shape;
    let _e173 = grid;
    tuv = (((_e159 + vec2(0.5f)) + clamp((_e163 / _e164), vec2(-0.5f), vec2(0.5f))) / _e173);
    let _e176 = portrait;
    if _e176 {
        let _e177 = tuv;
        tuv = _e177.yx;
    }
    let _e179 = tuv;
    let _e180 = glt_getFromColor(_e179);
    let _e181 = tuv;
    let _e182 = glt_getToColor(_e181);
    let _e185 = u;
    img = mix(_e180, _e182, vec4(smoothstep(0.38f, 0.62f, _e185)));
    let _e190 = lq;
    let _e192 = halfSize;
    d = (abs(_e190) - _e192);
    let _e198 = px;
    let _e200 = d;
    let _e202 = d;
    let _e205 = scale;
    inside = (1f - smoothstep(0f, (2f * _e198), (max(_e200.x, _e202.y) * _e205)));
    let _e210 = img;
    let _e211 = wash;
    let _e214 = inside;
    col = mix(glt_gutter, mix(_e210, glt_gutter, vec4(_e211)), vec4(_e214));
    let _e220 = u;
    let _e225 = u;
    pop = (smoothstep(0.03f, 0.2f, _e220) * (1f - smoothstep(0.38f, 0.5f, _e225)));
    let _e230 = portrait;
    if _e230 {
        local_1 = vec2<f32>(1f, -1f);
    } else {
        local_1 = vec2<f32>(-1f, 1f);
    }
    let _e240 = local_1;
    corner = _e240;
    let _e242 = q;
    let _e243 = corner;
    let _e244 = halfSize;
    let _e245 = scale;
    bq = (_e242 - (_e243 * ((_e244 * _e245) - vec2(0.1f))));
    let _e253 = portrait;
    if _e253 {
        let _e254 = bq;
        bq = _e254.yx;
    }
    let _e259 = pop;
    let _e263 = pop;
    r = (0.085f * ((0.6f + (0.4f * _e259)) + (0.15f * sin((glt_PI * _e263)))));
    let _e271 = r;
    let _e272 = px;
    let _e274 = r;
    let _e275 = px;
    let _e277 = bq;
    let _e281 = pop;
    disc = ((1f - smoothstep((_e271 - _e272), (_e274 + _e275), length(_e277))) * _e281);
    let _e284 = r;
    ta = (_e284 * vec2<f32>(-0.45f, 0f));
    let _e291 = r;
    tb = (_e291 * vec2<f32>(-0.12f, -0.35f));
    let _e299 = r;
    tc = (_e299 * vec2<f32>(0.48f, 0.32f));
    let _e305 = bq;
    let _e306 = ta;
    let _e307 = tb;
    let _e308 = glt_segment(_e305, _e306, _e307);
    let _e309 = bq;
    let _e310 = tb;
    let _e311 = tc;
    let _e312 = glt_segment(_e309, _e310, _e311);
    tick = min(_e308, _e312);
    let _e317 = r;
    let _e319 = px;
    let _e322 = r;
    let _e324 = px;
    let _e326 = tick;
    mark = (1f - smoothstep(((0.11f * _e317) - _e319), ((0.11f * _e322) + _e324), _e326));
    let _e330 = col;
    let _e331 = mark;
    let _e334 = disc;
    return mix(_e330, mix(glt_badge, glt_gutter, vec4(_e331)), vec4(_e334));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
