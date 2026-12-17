// SPDX-License-Identifier: MIT
// Toggles from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_flip: f32 = 0.08f;

const glt_background: vec4<f32> = vec4<f32>(0.06f, 0.06f, 0.07f, 1f);

const glt_GRID: vec2<f32> = vec2<f32>(6f, 4f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_press(k: i32) -> f32 {
    var k_1: i32;
    var local: vec4<f32>;
    var v: vec4<f32>;
    var local_1: i32;
    var i: i32;
    var local_2: f32;
    var local_3: f32;
    var local_4: f32;

    k_1 = k;
    let _e8 = k_1;
    if (_e8 < 4i) {
        local = vec4<f32>(8f, 23f, 0f, 15f);
    } else {
        local = vec4<f32>(9f, 18f, 5f, 14f);
    }
    let _e22 = local;
    v = _e22;
    let _e24 = k_1;
    if (_e24 < 4i) {
        let _e27 = k_1;
        local_1 = _e27;
    } else {
        let _e28 = k_1;
        local_1 = (_e28 - 4i);
    }
    let _e32 = local_1;
    i = _e32;
    let _e34 = i;
    if (_e34 == 0i) {
        let _e37 = v;
        local_4 = _e37.x;
    } else {
        let _e39 = i;
        if (_e39 == 1i) {
            let _e42 = v;
            local_3 = _e42.y;
        } else {
            let _e44 = i;
            if (_e44 == 2i) {
                let _e47 = v;
                local_2 = _e47.z;
            } else {
                let _e49 = v;
                local_2 = _e49.w;
            }
            let _e52 = local_2;
            local_3 = _e52;
        }
        let _e54 = local_3;
        local_4 = _e54;
    }
    let _e56 = local_4;
    return _e56;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var local_5: vec2<f32>;
    var st: vec2<f32>;
    var frame: vec2<f32>;
    var cell: vec2<f32>;
    var q: vec2<f32>;
    var gap: f32;
    var spacing: f32 = 0.84000003f;
    var turns: f32 = 0f;
    var f: f32 = 0f;
    var pressed: f32 = 0f;
    var k_2: i32 = 0i;
    var id: f32;
    var pc: vec2<f32>;
    var d: vec2<f32>;
    var dist: f32;
    var t0_: f32;
    var x: f32;
    var e: f32;
    var c: f32;
    var s: f32;
    var sy: f32;
    var lq: vec2<f32>;
    var odd: f32;
    var m: vec2<f32>;
    var inside: f32;
    var g: vec2<f32>;
    var local_6: vec2<f32>;
    var suv: vec2<f32>;
    var local_7: vec4<f32>;
    var col: vec4<f32>;

    uv_1 = uv;
    let _e8 = glt_ratio;
    if (_e8 < 1f) {
        let _e11 = uv_1;
        local_5 = _e11.yx;
    } else {
        let _e13 = uv_1;
        local_5 = _e13;
    }
    let _e15 = local_5;
    st = _e15;
    let _e17 = glt_ratio;
    let _e19 = glt_ratio;
    frame = vec2<f32>(max(_e17, (1f / _e19)), 1f);
    let _e25 = st;
    cell = min(floor((_e25 * glt_GRID)), vec2<f32>(5f, 3f));
    let _e40 = st;
    let _e42 = cell;
    q = ((_e40 * glt_GRID) - _e42);
    let _e47 = glt_progress;
    let _e52 = glt_progress;
    gap = (smoothstep(0f, 0.04f, _e47) * (1f - smoothstep(0.96f, 1f, _e52)));
    loop {
        let _e69 = k_2;
        if !((_e69 < 8i)) {
            break;
        }
        {
            let _e76 = k_2;
            let _e77 = glt_press(_e76);
            id = _e77;
            let _e79 = id;
            let _e87 = id;
            pc = vec2<f32>((_e79 - (floor((_e79 / 6f)) * 6f)), floor((_e87 / 6f)));
            let _e95 = pc;
            let _e96 = cell;
            d = abs((_e95 - _e96));
            let _e100 = d;
            let _e102 = d;
            dist = (_e100.x + _e102.y);
            let _e106 = dist;
            if (_e106 < 1.5f) {
                {
                    let _e110 = k_2;
                    let _e112 = spacing;
                    let _e117 = dist;
                    t0_ = ((0.06f + ((f32(_e110) * _e112) / 8f)) + ((_e117 * glt_flip) * 0.3f));
                    let _e123 = glt_progress;
                    let _e124 = t0_;
                    x = clamp(((_e123 - _e124) / glt_flip), 0f, 1f);
                    let _e131 = turns;
                    let _e133 = x;
                    turns = (_e131 + step(1f, _e133));
                    let _e136 = x;
                    let _e139 = x;
                    if ((_e136 > 0f) && (_e139 < 1f)) {
                        let _e143 = x;
                        f = _e143;
                    }
                    let _e144 = dist;
                    if (_e144 < 0.5f) {
                        let _e147 = pressed;
                        let _e149 = glt_progress;
                        let _e150 = t0_;
                        pressed = max(_e147, sin((3.1415927f * clamp((((_e149 - _e150) + 0.032f) / 0.064f), 0f, 1f))));
                    }
                }
            }
        }
        continuing {
            let _e73 = k_2;
            k_2 = (_e73 + 1i);
        }
    }
    let _e168 = f;
    e = smoothstep(0f, 1f, _e168);
    let _e172 = e;
    c = cos((3.1415927f * _e172));
    let _e176 = c;
    let _e180 = pressed;
    s = (abs(_e176) * (1f - (0.1f * _e180)));
    let _e187 = pressed;
    let _e192 = e;
    sy = ((1f - (0.1f * _e187)) - (0.06f * sin((3.1415927f * _e192))));
    let _e198 = q;
    let _e202 = s;
    let _e205 = sy;
    lq = (((_e198 - vec2(0.5f)) / vec2<f32>(max(_e202, 0.0001f), _e205)) + vec2(0.5f));
    let _e212 = turns;
    let _e214 = e;
    let _e216 = (_e212 + step(0.5f, _e214));
    odd = (_e216 - (floor((_e216 / 2f)) * 2f));
    let _e223 = lq;
    let _e225 = lq;
    let _e229 = frame;
    m = ((min(_e223, (vec2(1f) - _e225)) * _e229) / glt_GRID);
    let _e233 = m;
    let _e235 = m;
    let _e242 = gap;
    inside = clamp((((min(_e233.x, _e235.y) / 0.002f) + 0.5f) - (_e242 * 2f)), 0f, 1f);
    let _e251 = inside;
    let _e252 = gap;
    let _e254 = lq;
    let _e256 = q;
    let _e260 = lq;
    let _e262 = q;
    inside = mix(1f, _e251, max(_e252, step(0.001f, (abs((_e254.x - _e256.x)) + abs((_e260.y - _e262.y))))));
    let _e270 = cell;
    let _e271 = lq;
    g = clamp(((_e270 + _e271) / glt_GRID), vec2(0f), vec2(1f));
    let _e280 = glt_ratio;
    if (_e280 < 1f) {
        let _e283 = g;
        local_6 = _e283.yx;
    } else {
        let _e285 = g;
        local_6 = _e285;
    }
    let _e287 = local_6;
    suv = _e287;
    let _e289 = odd;
    if (_e289 > 0.5f) {
        let _e292 = suv;
        let _e293 = glt_getToColor(_e292);
        local_7 = _e293;
    } else {
        let _e294 = suv;
        let _e295 = glt_getFromColor(_e294);
        local_7 = _e295;
    }
    let _e297 = local_7;
    col = _e297;
    let _e299 = col;
    let _e301 = col;
    let _e305 = c;
    let _e309 = (_e301.xyz * (0.6f + (0.4f * abs(_e305))));
    col.x = _e309.x;
    col.y = _e309.y;
    col.z = _e309.z;
    let _e316 = col;
    let _e317 = inside;
    return mix(glt_background, _e316, vec4(_e317));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
