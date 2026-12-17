// SPDX-License-Identifier: MIT
// FullHouse from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_flash: f32 = 0.9f;

const glt_gridColor: vec4<f32> = vec4<f32>(0.05f, 0.05f, 0.08f, 1f);

const glt_FILL: f32 = 0.05f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var q: vec3<f32>;

    p_5 = p_4;
    let _e8 = p_5;
    q = fract((_e8.xyx * 0.1031f));
    let _e14 = q;
    let _e15 = q;
    let _e16 = q;
    q = (_e14 + vec3(dot(_e15, (_e16.yzx + vec3(33.33f)))));
    let _e24 = q;
    let _e26 = q;
    let _e29 = q;
    return fract(((_e24.x + _e26.y) * _e29.z));
}

fn glt_boxRank(b: vec2<f32>) -> f32 {
    var b_1: vec2<f32>;
    var i: f32;
    var lo: vec4<f32> = vec4<f32>(4f, 0f, 7f, 2f);
    var hi: vec4<f32> = vec4<f32>(8f, 1f, 5f, 3f);
    var local: vec4<f32>;
    var v: vec4<f32>;

    b_1 = b;
    let _e8 = b_1;
    let _e11 = b_1;
    i = (_e8.x + (3f * _e11.y));
    let _e28 = i;
    if (_e28 > 7.5f) {
        return 6f;
    }
    let _e32 = i;
    if (_e32 < 3.5f) {
        let _e35 = lo;
        local = _e35;
    } else {
        let _e36 = hi;
        local = _e36;
    }
    let _e38 = local;
    v = _e38;
    let _e40 = v;
    let _e49 = i;
    return dot(_e40, max(vec4(0f), (vec4(1f) - abs((vec4<f32>(0f, 1f, 2f, 3f) - vec4((_e49 - (floor((_e49 / 4f)) * 4f))))))));
}

fn glt_fillTime(c: vec2<f32>) -> f32 {
    var c_1: vec2<f32>;

    c_1 = c;
    let _e10 = c_1;
    let _e18 = glt_boxRank(floor(((_e10 + vec2(0.5f)) / vec2(3f))));
    let _e23 = c_1;
    let _e28 = glt_hash((_e23 + vec2<f32>(13f, 17f)));
    return (0.05f + (0.75f * (((_e18 / 8f) * 0.55f) + (_e28 * 0.45f))));
}

fn glt_pulse(t: f32) -> f32 {
    var t_1: f32;
    var x: f32;
    var local_1: f32;

    t_1 = t;
    let _e8 = glt_progress;
    let _e9 = t_1;
    x = ((_e8 - _e9) / 0.13f);
    let _e14 = x;
    let _e17 = x;
    if ((_e14 > 0f) && (_e17 < 1f)) {
        let _e22 = x;
        let _e25 = x;
        let _e30 = x;
        local_1 = (((1f - _e22) * (1f - _e25)) * smoothstep(0f, 0.15f, _e30));
    } else {
        local_1 = 0f;
    }
    let _e35 = local_1;
    return _e35;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var g: vec2<f32>;
    var c_2: vec2<f32>;
    var f: vec2<f32>;
    var b0_: vec2<f32>;
    var rowDone: f32 = 0f;
    var colDone: f32 = 0f;
    var boxDone: f32 = 0f;
    var i_1: i32 = 0i;
    var k: f32;
    var by: f32;
    var t_2: f32;
    var s: f32;
    var d: vec2<f32>;
    var hs: vec2<f32>;
    var r: f32;
    var q_1: vec2<f32>;
    var sd: f32;
    var local_2: f32;
    var into: f32;
    var env: f32;
    var from_: vec4<f32>;
    var col: vec4<f32>;
    var pr: f32;
    var pc: f32;
    var pb: f32;
    var sweepR: f32;
    var sweepC: f32;
    var glow: f32;
    var e: vec2<f32>;
    var bf: vec2<f32>;
    var thin: f32;
    var thick: f32;

    uv_1 = uv;
    let _e8 = uv_1;
    g = (_e8 * 9f);
    let _e12 = g;
    c_2 = min(floor(_e12), vec2(8f));
    let _e18 = g;
    let _e19 = c_2;
    f = (_e18 - _e19);
    let _e22 = c_2;
    b0_ = (floor(((_e22 + vec2(0.5f)) / vec2(3f))) * 3f);
    loop {
        let _e41 = i_1;
        if !((_e41 < 9i)) {
            break;
        }
        {
            let _e48 = i_1;
            k = f32(_e48);
            let _e51 = rowDone;
            let _e52 = k;
            let _e53 = c_2;
            let _e56 = glt_fillTime(vec2<f32>(_e52, _e53.y));
            rowDone = max(_e51, _e56);
            let _e58 = colDone;
            let _e59 = c_2;
            let _e61 = k;
            let _e63 = glt_fillTime(vec2<f32>(_e59.x, _e61));
            colDone = max(_e58, _e63);
            let _e65 = k;
            by = floor(((_e65 + 0.5f) / 3f));
            let _e72 = boxDone;
            let _e73 = b0_;
            let _e74 = k;
            let _e76 = by;
            let _e79 = by;
            let _e82 = glt_fillTime((_e73 + vec2<f32>((_e74 - (3f * _e76)), _e79)));
            boxDone = max(_e72, _e82);
        }
        continuing {
            let _e45 = i_1;
            i_1 = (_e45 + 1i);
        }
    }
    let _e84 = glt_progress;
    let _e85 = c_2;
    let _e86 = glt_fillTime(_e85);
    t_2 = clamp(((_e84 - _e86) / glt_FILL), 0f, 1f);
    let _e93 = t_2;
    let _e97 = t_2;
    s = (_e93 * (1f + (0.25f * sin((3.1415927f * _e97)))));
    let _e104 = f;
    let _e109 = glt_ratio;
    d = ((abs((_e104 - vec2(0.5f))) * vec2<f32>(_e109, 1f)) / vec2(9f));
    let _e117 = glt_ratio;
    let _e123 = s;
    hs = ((vec2<f32>(_e117, 1f) / vec2(18f)) * _e123);
    let _e128 = t_2;
    r = (0.012f * (1f - _e128));
    let _e132 = d;
    let _e133 = hs;
    let _e135 = r;
    q_1 = ((_e132 - _e133) + vec2(_e135));
    let _e139 = q_1;
    let _e144 = q_1;
    let _e146 = q_1;
    let _e152 = r;
    sd = ((length(max(_e139, vec2(0f))) + min(max(_e144.x, _e146.y), 0f)) - _e152);
    let _e155 = t_2;
    if (_e155 >= 1f) {
        local_2 = 1f;
    } else {
        let _e160 = sd;
        let _e168 = t_2;
        local_2 = (clamp((0.5f - (_e160 * 900f)), 0f, 1f) * step(0.0001f, _e168));
    }
    let _e172 = local_2;
    into = _e172;
    let _e176 = glt_progress;
    let _e181 = glt_progress;
    env = (smoothstep(0f, 0.05f, _e176) * (1f - smoothstep(0.88f, 1f, _e181)));
    let _e186 = uv_1;
    let _e187 = glt_getFromColor(_e186);
    from_ = _e187;
    let _e189 = from_;
    let _e191 = from_;
    let _e193 = from_;
    let _e202 = env;
    let _e208 = env;
    let _e211 = (mix(_e191.xyz, vec3(dot(_e193.xyz, vec3<f32>(0.3f, 0.59f, 0.11f))), vec3((0.6f * _e202))) * (1f - (0.3f * _e208)));
    from_.x = _e211.x;
    from_.y = _e211.y;
    from_.z = _e211.z;
    let _e218 = from_;
    let _e219 = uv_1;
    let _e220 = glt_getToColor(_e219);
    let _e221 = into;
    col = mix(_e218, _e220, vec4(_e221));
    let _e225 = rowDone;
    let _e227 = glt_pulse((_e225 + glt_FILL));
    pr = _e227;
    let _e229 = colDone;
    let _e231 = glt_pulse((_e229 + glt_FILL));
    pc = _e231;
    let _e233 = boxDone;
    let _e235 = glt_pulse((_e233 + glt_FILL));
    pb = _e235;
    let _e240 = uv_1;
    let _e242 = glt_progress;
    let _e243 = rowDone;
    sweepR = (1f - smoothstep(0f, 0.25f, abs((_e240.x - clamp((((_e242 - _e243) - glt_FILL) / 0.13f), 0f, 1f)))));
    let _e259 = uv_1;
    let _e263 = glt_progress;
    let _e264 = colDone;
    sweepC = (1f - smoothstep(0f, 0.25f, abs(((_e259.y - 1f) + clamp((((_e263 - _e264) - glt_FILL) / 0.13f), 0f, 1f)))));
    let _e277 = pr;
    let _e280 = sweepR;
    let _e284 = pc;
    let _e287 = sweepC;
    let _e292 = pb;
    glow = max(max((_e277 * (0.4f + (0.6f * _e280))), (_e284 * (0.4f + (0.6f * _e287)))), (_e292 * 0.8f));
    let _e297 = col;
    let _e299 = col;
    let _e305 = glow;
    let _e308 = mix(_e299.xyz, vec3<f32>(1f, 0.96f, 0.82f), vec3((glt_flash * _e305)));
    col.x = _e308.x;
    col.y = _e308.y;
    col.z = _e308.z;
    let _e315 = f;
    let _e317 = f;
    let _e321 = glt_ratio;
    e = (((min(_e315, (vec2(1f) - _e317)) * vec2<f32>(_e321, 1f)) / vec2(9f)) * 1080f);
    let _e331 = g;
    let _e334 = (_e331 + vec2(1.5f));
    let _e336 = vec2(3f);
    let _e345 = glt_ratio;
    bf = (((abs(((_e334 - (floor((_e334 / _e336)) * _e336)) - vec2(1.5f))) * vec2<f32>(_e345, 1f)) / vec2(9f)) * 1080f);
    let _e356 = e;
    let _e358 = e;
    thin = clamp((1.5f - min(_e356.x, _e358.y)), 0f, 1f);
    let _e367 = bf;
    let _e369 = bf;
    thick = clamp((3.5f - min(_e367.x, _e369.y)), 0f, 1f);
    let _e377 = col;
    let _e379 = col;
    let _e387 = env;
    let _e388 = thin;
    let _e391 = thick;
    let _e397 = mix(_e379.xyz, vec3<f32>(0.05f, 0.05f, 0.08f), vec3((_e387 * max((_e388 * 0.6f), (_e391 * 0.9f)))));
    col.x = _e397.x;
    col.y = _e397.y;
    col.z = _e397.z;
    let _e404 = col;
    return _e404;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
