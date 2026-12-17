// SPDX-License-Identifier: MIT
// Champagne from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_splashes: f32 = 7f;

const glt_fizz: f32 = 0.35f;

const glt_foam: vec4<f32> = vec4<f32>(1f, 0.97f, 0.88f, 1f);

const glt_spray: vec4<f32> = vec4<f32>(1f, 0.94f, 0.78f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash2_(p_4: vec2<f32>) -> vec2<f32> {
    var p_5: vec2<f32>;
    var q: vec3<f32>;

    p_5 = p_4;
    let _e9 = p_5;
    q = fract((vec3<f32>(_e9.xyx) * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e19 = q;
    let _e20 = q;
    let _e21 = q;
    q = (_e19 + vec3(dot(_e20, (_e21.yzx + vec3(33.33f)))));
    let _e29 = q;
    let _e31 = q;
    let _e34 = q;
    return fract(((_e29.xx + _e31.yz) * _e34.zy));
}

fn glt_vnoise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e9 = p_7;
    i = floor(_e9);
    let _e12 = p_7;
    f = fract(_e12);
    let _e15 = f;
    let _e16 = f;
    let _e20 = f;
    f = ((_e15 * _e16) * (vec2(3f) - (2f * _e20)));
    let _e25 = i;
    let _e26 = glt_hash2_(_e25);
    let _e28 = i;
    let _e33 = glt_hash2_((_e28 + vec2<f32>(1f, 0f)));
    let _e35 = f;
    let _e38 = i;
    let _e43 = glt_hash2_((_e38 + vec2<f32>(0f, 1f)));
    let _e45 = i;
    let _e49 = glt_hash2_((_e45 + vec2(1f)));
    let _e51 = f;
    let _e54 = f;
    return mix(mix(_e26.x, _e33.x, _e35.x), mix(_e43.x, _e49.x, _e51.x), _e54.y);
}

fn glt_streaks(ang: f32, rad: f32, cells: f32, seed: f32, flight: f32) -> f32 {
    var ang_1: f32;
    var rad_1: f32;
    var cells_1: f32;
    var seed_1: f32;
    var flight_1: f32;
    var ac: f32;
    var ci: f32;
    var h: vec2<f32>;
    var off: f32;
    var len: f32 = 0.09f;
    var u: f32;
    var k: vec2<f32>;
    var along: f32;
    var l: f32;
    var w: f32;
    var t: f32;
    var tail: f32;
    var hd: vec2<f32>;
    var head: f32;

    ang_1 = ang;
    rad_1 = rad;
    cells_1 = cells;
    seed_1 = seed;
    flight_1 = flight;
    let _e17 = ang_1;
    let _e18 = cells_1;
    ac = ((_e17 * _e18) / 3.14159f);
    let _e23 = ac;
    ci = floor(_e23);
    let _e26 = ci;
    let _e27 = seed_1;
    let _e29 = glt_hash2_(vec2<f32>(_e26, _e27));
    h = _e29;
    let _e31 = ac;
    let _e32 = ci;
    let _e37 = h;
    let _e43 = cells_1;
    let _e45 = rad_1;
    off = ((((((_e31 - _e32) - 0.2f) - (0.6f * _e37.x)) * 3.14159f) / _e43) * _e45);
    let _e50 = rad_1;
    let _e51 = flight_1;
    let _e54 = h;
    let _e60 = seed_1;
    let _e61 = ci;
    let _e63 = glt_hash2_(vec2<f32>(_e60, _e61));
    let _e65 = len;
    u = ((_e50 - (_e51 * (0.8f + (0.4f * _e54.y)))) - (_e63.x * _e65));
    let _e69 = ci;
    let _e70 = u;
    let _e71 = len;
    let _e74 = seed_1;
    let _e79 = glt_hash2_(vec2<f32>(_e69, (floor((_e70 / _e71)) + (_e74 * 13f))));
    k = _e79;
    let _e81 = u;
    let _e82 = len;
    let _e85 = len;
    along = (fract((_e81 / _e82)) * _e85);
    let _e90 = k;
    l = (0.03f + (0.05f * _e90.x));
    let _e97 = k;
    w = (0.002f + (0.003f * _e97.y));
    let _e102 = along;
    let _e103 = l;
    t = clamp((_e102 / _e103), 0f, 1f);
    let _e109 = t;
    let _e110 = off;
    let _e112 = off;
    let _e114 = w;
    let _e115 = w;
    let _e117 = t;
    tail = (_e109 * exp(((-(_e110) * _e112) / (((_e114 * _e115) * _e117) + 0.000001f))));
    let _e125 = along;
    let _e126 = l;
    let _e128 = off;
    hd = vec2<f32>((_e125 - _e126), _e128);
    let _e134 = hd;
    let _e136 = w;
    head = (1f - smoothstep(1f, 1.6f, (length(_e134) / _e136)));
    let _e141 = tail;
    let _e142 = head;
    let _e144 = along;
    let _e145 = l;
    let _e147 = w;
    let _e152 = k;
    return ((max(_e141, _e142) * step(_e144, (_e145 + (2f * _e147)))) * step(_e152.y, 0.75f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var P: vec2<f32>;
    var S: vec2<f32>;
    var p_8: vec2<f32>;
    var src: vec2<f32>;
    var near: f32 = 2.1000001f;
    var far: f32;
    var span: f32 = 0.65f;
    var n: f32;
    var cell: vec2<f32>;
    var field: f32 = 0f;
    var thick: f32 = 0f;
    var j: i32 = -1i;
    var i_1: i32;
    var c: vec2<f32>;
    var h_1: vec2<f32>;
    var o: vec2<f32>;
    var t0_: f32;
    var age: f32;
    var grow: f32;
    var d: vec2<f32>;
    var ang_2: f32;
    var lobes: f32;
    var r: f32;
    var rad_2: f32;
    var s: f32;
    var sheet: f32;
    var body: f32;
    var q_1: vec2<f32>;
    var bh: vec2<f32>;
    var bd: vec2<f32>;
    var br: f32;
    var bub: f32;
    var held: f32;
    var ring: f32;
    var shine: f32;
    var d_1: vec2<f32>;
    var radius: f32;
    var ang_3: f32;
    var front: f32;
    var tp: f32;
    var env: f32;
    var lead: f32;
    var flight_2: f32;
    var drops: f32;
    var top: f32;
    var base: f32;
    var dx: f32;
    var wd: f32;
    var froth: f32;
    var jet: f32;
    var cone: f32;
    var gloss: f32;
    var col: vec4<f32>;
    var cream: vec4<f32>;

    uv_1 = uv;
    let _e9 = uv_1;
    let _e10 = glt_getFromColor(_e9);
    a = _e10;
    let _e12 = uv_1;
    let _e13 = glt_getToColor(_e12);
    b = _e13;
    let _e15 = uv_1;
    let _e16 = glt_ratio;
    P = (_e15 * vec2<f32>(_e16, 1f));
    let _e22 = glt_ratio;
    S = vec2<f32>((0.5f * _e22), -0.05f);
    let _e28 = P;
    p_8 = (_e28 * glt_splashes);
    let _e31 = S;
    src = (_e31 * glt_splashes);
    let _e39 = glt_ratio;
    far = (length(vec2<f32>((0.5f * _e39), 1.05f)) * glt_splashes);
    let _e50 = p_8;
    let _e53 = glt_vnoise((_e50 * 1.7f));
    let _e56 = p_8;
    let _e62 = glt_vnoise(((_e56 * 4.1f) + vec2(3.7f)));
    let _e66 = p_8;
    let _e72 = glt_vnoise(((_e66 * 9.3f) + vec2(1.3f)));
    n = (((_e53 * 0.55f) + (_e62 * 0.3f)) + (_e72 * 0.15f));
    let _e77 = p_8;
    cell = floor(_e77);
    loop {
        let _e87 = j;
        if !((_e87 <= 1i)) {
            break;
        }
        {
            i_1 = -1i;
            loop {
                let _e97 = i_1;
                if !((_e97 <= 1i)) {
                    break;
                }
                {
                    let _e104 = cell;
                    let _e105 = i_1;
                    let _e107 = j;
                    c = (_e104 + vec2<f32>(f32(_e105), f32(_e107)));
                    let _e112 = c;
                    let _e113 = glt_hash2_(_e112);
                    h_1 = _e113;
                    let _e115 = c;
                    let _e120 = h_1;
                    o = ((_e115 + vec2(0.3f)) + (0.4f * _e120));
                    let _e124 = span;
                    let _e126 = o;
                    let _e127 = src;
                    let _e130 = near;
                    let _e133 = far;
                    let _e134 = near;
                    let _e138 = h_1;
                    t0_ = (_e124 * clamp((((0.85f * (length((_e126 - _e127)) - _e130)) / (_e133 - _e134)) + (0.15f * _e138.y)), 0f, 1f));
                    let _e147 = glt_progress;
                    let _e148 = t0_;
                    age = clamp(((_e147 - _e148) / glt_fizz), 0f, 1f);
                    let _e157 = age;
                    let _e160 = age;
                    let _e164 = age;
                    grow = (1f - (((1f - _e157) * (1f - _e160)) * (1f - _e164)));
                    let _e169 = p_8;
                    let _e170 = o;
                    d = (_e169 - _e170);
                    let _e173 = d;
                    let _e175 = d;
                    ang_2 = atan2(_e173.y, (_e175.x + 0.0001f));
                    let _e183 = ang_2;
                    let _e186 = h_1;
                    let _e195 = ang_2;
                    let _e198 = h_1;
                    lobes = ((1f + (0.07f * sin(((_e183 * 3f) + (_e186.x * 6.28f))))) + (0.05f * sin(((_e195 * 7f) - (_e198.y * 6.28f)))));
                    let _e207 = d;
                    let _e209 = lobes;
                    r = (length(_e207) / _e209);
                    let _e213 = grow;
                    rad_2 = (1.05f * _e213);
                    let _e217 = rad_2;
                    let _e220 = rad_2;
                    let _e221 = r;
                    let _e223 = n;
                    let _e226 = age;
                    let _e233 = age;
                    s = ((1f - smoothstep((_e217 - 0.12f), _e220, (_e221 + ((0.35f * _e223) * (1f - _e226))))) * step(0.001f, _e233));
                    let _e237 = field;
                    let _e238 = s;
                    field = max(_e237, _e238);
                    let _e240 = thick;
                    let _e241 = s;
                    let _e243 = age;
                    let _e248 = age;
                    thick = max(_e240, ((_e241 * (1f - _e243)) * (1f + (0.7f * _e248))));
                }
                continuing {
                    let _e101 = i_1;
                    i_1 = (_e101 + 1i);
                }
            }
        }
        continuing {
            let _e91 = j;
            j = (_e91 + 1i);
        }
    }
    let _e253 = n;
    let _e256 = n;
    let _e259 = thick;
    let _e265 = field;
    let _e270 = thick;
    sheet = ((smoothstep((_e253 - 0.18f), (_e256 + 0.12f), (_e259 * 1.4f)) * smoothstep(0f, 0.25f, _e265)) * smoothstep(0f, 0.06f, _e270));
    let _e274 = n;
    let _e277 = n;
    let _e280 = thick;
    body = smoothstep((_e274 - 0.1f), (_e277 + 0.5f), (_e280 * 1.4f));
    let _e285 = P;
    q_1 = (_e285 * 60f);
    let _e289 = q_1;
    let _e294 = glt_hash2_((floor(_e289) + vec2(7f)));
    bh = _e294;
    let _e296 = q_1;
    let _e302 = bh;
    bd = ((fract(_e296) - vec2(0.3f)) - (0.4f * _e302));
    let _e308 = bh;
    br = (0.1f + (0.15f * _e308.x));
    let _e313 = bd;
    let _e315 = br;
    bub = (length(_e313) / _e315);
    let _e318 = bh;
    let _e322 = bh;
    let _e328 = thick;
    let _e330 = sheet;
    held = (smoothstep((_e318.y * 0.9f), ((_e322.y * 0.9f) + 0.1f), _e328) * _e330);
    let _e336 = bub;
    let _e341 = bub;
    let _e344 = held;
    ring = (((1f - smoothstep(0.8f, 1f, _e336)) * smoothstep(0.4f, 0.8f, _e341)) * _e344);
    let _e350 = bd;
    let _e351 = br;
    let _e362 = held;
    shine = ((1f - smoothstep(0.1f, 0.4f, length(((_e350 / vec2(_e351)) + vec2<f32>(0.3f, -0.3f))))) * _e362);
    let _e365 = P;
    let _e366 = S;
    d_1 = (_e365 - _e366);
    let _e369 = d_1;
    radius = length(_e369);
    let _e372 = d_1;
    let _e374 = d_1;
    ang_3 = atan2(_e372.x, _e374.y);
    let _e380 = glt_ratio;
    let _e385 = glt_progress;
    let _e386 = span;
    front = mix(0.3f, length(vec2<f32>((0.5f * _e380), 1.05f)), clamp(((_e385 / _e386) / 0.85f), 0f, 1f));
    let _e395 = glt_progress;
    let _e396 = span;
    tp = (_e395 / _e396);
    let _e401 = glt_progress;
    let _e406 = tp;
    env = (smoothstep(0f, 0.05f, _e401) * (1f - smoothstep(0.6f, 1f, _e406)));
    let _e411 = front;
    let _e414 = front;
    let _e415 = radius;
    let _e418 = front;
    let _e419 = front;
    let _e422 = radius;
    lead = (smoothstep((_e411 - 0.2f), _e414, _e415) * (1f - smoothstep(_e418, (_e419 + 0.25f), _e422)));
    let _e427 = glt_progress;
    flight_2 = (_e427 * 4f);
    let _e431 = ang_3;
    let _e432 = radius;
    let _e435 = flight_2;
    let _e436 = glt_streaks(_e431, _e432, 48f, 1f, _e435);
    let _e437 = ang_3;
    let _e438 = radius;
    let _e441 = flight_2;
    let _e444 = glt_streaks(_e437, _e438, 77f, 2f, (_e441 * 1.2f));
    drops = (_e436 + _e444);
    let _e447 = front;
    let _e450 = glt_progress;
    top = (_e447 * smoothstep(0f, 0.1f, _e450));
    let _e457 = tp;
    base = ((1.6f * smoothstep(0.46f, 1f, _e457)) - 0.1f);
    let _e463 = d_1;
    let _e466 = d_1;
    let _e469 = d_1;
    let _e473 = glt_progress;
    dx = (_e463.x - ((0.04f * _e466.y) * sin(((_e469.y * 5f) - (_e473 * 18f)))));
    let _e483 = d_1;
    wd = (0.018f + (0.24f * _e483.y));
    let _e488 = dx;
    let _e489 = wd;
    let _e493 = d_1;
    let _e497 = flight_2;
    let _e502 = glt_vnoise(vec2<f32>(((_e488 / _e489) * 2.5f), ((_e493.y * 9f) - (_e497 * 6f))));
    let _e505 = dx;
    let _e508 = d_1;
    let _e512 = flight_2;
    let _e517 = glt_vnoise(vec2<f32>((_e505 * 70f), ((_e508.y * 22f) - (_e512 * 14f))));
    froth = ((_e502 * 0.6f) + (_e517 * 0.4f));
    let _e525 = dx;
    let _e527 = wd;
    let _e530 = froth;
    let _e535 = d_1;
    jet = (1f - smoothstep(0.75f, 0.95f, ((abs(_e525) / _e527) + ((0.8f * (_e530 - 0.5f)) * (0.3f + _e535.y)))));
    let _e543 = jet;
    let _e545 = top;
    let _e548 = top;
    let _e551 = d_1;
    let _e554 = froth;
    let _e559 = base;
    let _e562 = base;
    let _e565 = d_1;
    let _e568 = froth;
    jet = (_e543 * ((1f - smoothstep((_e545 - 0.35f), (_e548 - 0.05f), (_e551.y + (0.3f * _e554)))) * smoothstep((_e559 - 0.1f), (_e562 + 0.1f), (_e565.y - (0.1f * _e568)))));
    let _e577 = dx;
    let _e579 = wd;
    let _e584 = top;
    let _e587 = top;
    let _e590 = d_1;
    let _e595 = base;
    let _e598 = base;
    let _e601 = d_1;
    cone = (((1f - smoothstep(1f, 1.5f, (abs(_e577) / _e579))) * (1f - smoothstep((_e584 - 0.2f), (_e587 + 0.1f), _e590.y))) * smoothstep((_e595 - 0.1f), (_e598 + 0.2f), _e601.y));
    let _e606 = drops;
    let _e607 = env;
    let _e608 = lead;
    let _e611 = sheet;
    let _e615 = cone;
    drops = (_e606 * (_e607 * max((_e608 * (1f - (0.6f * _e611))), _e615)));
    let _e621 = dx;
    let _e622 = wd;
    let _e626 = d_1;
    let _e630 = flight_2;
    let _e635 = glt_vnoise(vec2<f32>(((_e621 / _e622) * 9f), ((_e626.y * 1.5f) - (_e630 * 4f))));
    let _e642 = dx;
    let _e643 = wd;
    gloss = ((0.8f + (0.14f * _e635)) + (0.06f * (1f - smoothstep(0f, 0.35f, abs(((_e642 / _e643) + 0.3f))))));
    let _e653 = a;
    let _e654 = b;
    let _e657 = field;
    col = mix(_e653, _e654, vec4(smoothstep(0.4f, 1f, _e657)));
    let _e664 = body;
    let _e668 = ring;
    let _e672 = shine;
    let _e675 = vec3((((0.86f + (0.08f * _e664)) - (0.1f * _e668)) + (0.06f * _e672)));
    cream = (glt_foam * vec4<f32>(_e675.x, _e675.y, _e675.z, 1f));
    let _e683 = col;
    let _e684 = cream;
    let _e685 = sheet;
    col = mix(_e683, _e684, vec4(_e685));
    let _e688 = col;
    let _e689 = drops;
    col = mix(_e688, glt_spray, vec4((clamp(_e689, 0f, 1f) * 0.9f)));
    let _e697 = col;
    let _e698 = gloss;
    let _e699 = vec3(_e698);
    let _e706 = jet;
    col = mix(_e697, (glt_spray * vec4<f32>(_e699.x, _e699.y, _e699.z, 1f)), vec4((_e706 * 0.92f)));
    let _e711 = col;
    return _e711;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
