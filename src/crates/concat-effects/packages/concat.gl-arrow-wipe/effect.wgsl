// SPDX-License-Identifier: MIT
// ArrowWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: vec2<f32> = vec2<f32>(1f, 0f);

const glt_notch: f32 = 0.4f;

const glt_width: f32 = 80f;

const glt_count: i32 = 1i;

const glt_origin: bool = false;

const glt_smoothness: f32 = 0.004f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_arrow(q: vec2<f32>, tip: f32, back: f32, tipN: vec2<f32>, notchN: vec2<f32>) -> f32 {
    var q_1: vec2<f32>;
    var tip_1: f32;
    var back_1: f32;
    var tipN_1: vec2<f32>;
    var notchN_1: vec2<f32>;
    var front: f32;
    var rear: f32;

    q_1 = q;
    tip_1 = tip;
    back_1 = back;
    tipN_1 = tipN;
    notchN_1 = notchN;
    let _e19 = q_1;
    let _e21 = tip_1;
    let _e23 = q_1;
    let _e26 = tipN_1;
    front = dot(vec2<f32>((_e19.x - _e21), _e23.y), _e26);
    let _e29 = back_1;
    let _e30 = q_1;
    let _e33 = q_1;
    let _e37 = notchN_1;
    rear = dot(vec2<f32>((_e29 - _e30.x), -(_e33.y)), _e37);
    let _e40 = front;
    let _e41 = rear;
    return max(_e40, _e41);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var local: vec2<f32>;
    var dir: vec2<f32>;
    var across: vec2<f32>;
    var p_4: vec2<f32>;
    var q_2: vec2<f32>;
    var s: f32 = 0.004f;
    var n: f32 = 0.4f;
    var h: f32 = 0.6981317f;
    var cot: f32;
    var tipN_2: vec2<f32>;
    var notchLen: f32;
    var notchN_2: vec2<f32>;
    var tipPad: f32;
    var c1_: vec2<f32>;
    var c2_: vec2<f32>;
    var k1_: vec2<f32>;
    var k2_: vec2<f32>;
    var e: f32;
    var r: f32;
    var tipMin: f32;
    var notchMax: f32;
    var body: f32;
    var cover: f32;
    var t: f32;
    var o: f32;
    var l: f32;
    var l0_: f32;
    var o0_: f32;
    var u: f32;
    var fly: f32;
    var grow: f32;
    var gap: f32;
    var d: f32;
    var i: i32 = 1i;
    var back_2: f32;
    var m: f32;
    var a: vec4<f32>;
    var b: vec4<f32>;
    var c: vec4<f32>;
    var local_1: vec4<f32>;

    uv_1 = uv;
    if true {
        local = vec2<f32>(1f, 0f);
    } else {
        local = vec2<f32>(1f, 0f);
    }
    let _e29 = local;
    dir = _e29;
    let _e31 = dir;
    let _e34 = dir;
    across = vec2<f32>(-(_e31.y), _e34.x);
    let _e38 = uv_1;
    let _e42 = glt_ratio;
    p_4 = ((_e38 - vec2(0.5f)) * vec2<f32>(_e42, 1f));
    let _e47 = p_4;
    let _e48 = dir;
    let _e50 = p_4;
    let _e51 = across;
    q_2 = vec2<f32>(dot(_e47, _e48), abs(dot(_e50, _e51)));
    let _e73 = h;
    let _e75 = h;
    cot = (cos(_e73) / sin(_e75));
    let _e79 = h;
    let _e81 = h;
    tipN_2 = vec2<f32>(sin(_e79), cos(_e81));
    let _e86 = n;
    let _e87 = cot;
    notchLen = length(vec2<f32>(1f, (_e86 * _e87)));
    let _e93 = n;
    let _e94 = cot;
    let _e97 = notchLen;
    notchN_2 = (vec2<f32>(1f, (_e93 * _e94)) / vec2(_e97));
    let _e101 = s;
    let _e102 = h;
    tipPad = (_e101 / sin(_e102));
    let _e107 = glt_ratio;
    c1_ = vec2<f32>((0.5f * _e107), 0.5f);
    let _e113 = glt_ratio;
    c2_ = vec2<f32>((0.5f * _e113), -0.5f);
    let _e119 = c1_;
    let _e120 = dir;
    let _e123 = c1_;
    let _e124 = across;
    k1_ = vec2<f32>(abs(dot(_e119, _e120)), abs(dot(_e123, _e124)));
    let _e129 = c2_;
    let _e130 = dir;
    let _e133 = c2_;
    let _e134 = across;
    k2_ = vec2<f32>(abs(dot(_e129, _e130)), abs(dot(_e133, _e134)));
    let _e139 = k1_;
    let _e141 = k2_;
    e = max(_e139.x, _e141.x);
    let _e146 = dir;
    let _e149 = glt_ratio;
    let _e151 = dir;
    r = (0.5f / max((abs(_e146.x) / _e149), abs(_e151.y)));
    let _e157 = k1_;
    let _e159 = k1_;
    let _e161 = cot;
    let _e164 = k2_;
    let _e166 = k2_;
    let _e168 = cot;
    let _e172 = tipPad;
    tipMin = (max((_e157.x + (_e159.y * _e161)), (_e164.x + (_e166.y * _e168))) + _e172);
    let _e175 = n;
    let _e176 = cot;
    let _e178 = k1_;
    let _e181 = k1_;
    let _e184 = n;
    let _e185 = cot;
    let _e187 = k2_;
    let _e190 = k2_;
    let _e194 = r;
    let _e197 = s;
    let _e198 = notchLen;
    notchMax = (min(min((((_e175 * _e176) * _e178.y) - _e181.x), (((_e184 * _e185) * _e187.y) - _e190.x)), -(_e194)) - (_e197 * _e198));
    let _e204 = n;
    body = (0.5f * (1f - _e204));
    let _e208 = tipMin;
    let _e209 = notchMax;
    let _e212 = body;
    cover = (max(_e208, -(_e209)) / _e212);
    let _e215 = glt_progress;
    t = _e215;
    if glt_origin {
        {
            o = 0f;
            let _e220 = cover;
            let _e221 = t;
            let _e225 = t;
            l = ((_e220 * _e221) * (0.4f + (0.6f * _e225)));
        }
    } else {
        {
            let _e231 = glt_ratio;
            let _e236 = h;
            l0_ = ((0.92f * min(1f, _e231)) / max(1f, (2f * tan(_e236))));
            let _e242 = e;
            let _e245 = tipPad;
            let _e248 = body;
            let _e249 = l0_;
            o0_ = ((-(_e242) - (2f * _e245)) - (_e248 * _e249));
            let _e254 = t;
            u = (1f - clamp((_e254 / 0.65f), 0f, 1f));
            let _e263 = u;
            let _e264 = u;
            let _e266 = u;
            fly = (1f - ((_e263 * _e264) * _e266));
            let _e270 = t;
            grow = clamp(((_e270 - 0.3f) / 0.7f), 0f, 1f);
            let _e279 = o0_;
            let _e281 = fly;
            o = mix(_e279, 0f, _e281);
            let _e283 = l0_;
            let _e284 = cover;
            let _e285 = grow;
            let _e286 = grow;
            let _e289 = grow;
            l = mix(_e283, _e284, ((_e285 * _e286) * (2f - _e289)));
        }
    }
    let _e294 = n;
    gap = ((1f - _e294) * 1.35f);
    let _e299 = q_2;
    let _e300 = o;
    let _e301 = body;
    let _e302 = l;
    let _e305 = o;
    let _e306 = body;
    let _e307 = l;
    let _e310 = tipN_2;
    let _e311 = notchN_2;
    let _e312 = glt_arrow(_e299, (_e300 + (_e301 * _e302)), (_e305 - (_e306 * _e307)), _e310, _e311);
    d = _e312;
    loop {
        let _e316 = i;
        if !((_e316 < 3i)) {
            break;
        }
        {
            let _e323 = i;
            if (_e323 < glt_count) {
                {
                    let _e325 = o;
                    let _e326 = i;
                    let _e328 = gap;
                    let _e330 = l;
                    back_2 = (_e325 - ((f32(_e326) * _e328) * _e330));
                    let _e334 = d;
                    let _e335 = q_2;
                    let _e336 = back_2;
                    let _e337 = body;
                    let _e338 = l;
                    let _e341 = back_2;
                    let _e342 = body;
                    let _e343 = l;
                    let _e346 = tipN_2;
                    let _e347 = notchN_2;
                    let _e348 = glt_arrow(_e335, (_e336 + (_e337 * _e338)), (_e341 - (_e342 * _e343)), _e346, _e347);
                    d = min(_e334, _e348);
                }
            }
        }
        continuing {
            let _e320 = i;
            i = (_e320 + 1i);
        }
    }
    let _e351 = s;
    let _e353 = s;
    let _e354 = d;
    let _e356 = s;
    let _e359 = t;
    m = (1f - smoothstep(-(_e351), _e353, (_e354 + ((2f * _e356) * (1f - _e359)))));
    let _e366 = uv_1;
    let _e367 = glt_getFromColor(_e366);
    a = _e367;
    let _e369 = uv_1;
    let _e370 = glt_getToColor(_e369);
    b = _e370;
    let _e372 = a;
    let _e374 = a;
    let _e376 = (_e372.xyz * _e374.w);
    let _e377 = a;
    let _e383 = b;
    let _e385 = b;
    let _e387 = (_e383.xyz * _e385.w);
    let _e388 = b;
    let _e394 = m;
    c = mix(vec4<f32>(_e376.x, _e376.y, _e376.z, _e377.w), vec4<f32>(_e387.x, _e387.y, _e387.z, _e388.w), vec4(_e394));
    let _e398 = c;
    if (_e398.w > 0f) {
        let _e402 = c;
        let _e404 = c;
        let _e407 = (_e402.xyz / vec3(_e404.w));
        let _e408 = c;
        local_1 = vec4<f32>(_e407.x, _e407.y, _e407.z, _e408.w);
    } else {
        local_1 = vec4(0f);
    }
    let _e417 = local_1;
    return _e417;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
