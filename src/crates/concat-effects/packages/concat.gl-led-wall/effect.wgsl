// SPDX-License-Identifier: MIT
// LedWall from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_cells: f32 = 24f;

const glt_glow: f32 = 0.6f;

const glt_flash: f32 = 0.7f;

const glt_zoom: f32 = 0.15f;

const glt_triads: bool = false;

const glt_direction: vec2<f32> = vec2<f32>(1f, 0f);

const glt_panel: vec4<f32> = vec4<f32>(0.02f, 0.02f, 0.025f, 1f);

const glt_RADIUS: f32 = 0.36f;

const glt_EDGE: f32 = 0.05f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash12_(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e14 = p_5;
    p3_ = fract((vec3<f32>(_e14.xyx) * 0.1031f));
    let _e21 = p3_;
    let _e22 = p3_;
    let _e23 = p3_;
    p3_ = (_e21 + vec3(dot(_e22, (_e23.yzx + vec3(33.33f)))));
    let _e31 = p3_;
    let _e33 = p3_;
    let _e36 = p3_;
    return fract(((_e31.x + _e33.y) * _e36.z));
}

fn glt_mirrored(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;
    var m: vec2<f32>;

    v_1 = v;
    let _e14 = v_1;
    let _e16 = vec2(2f);
    m = (_e14 - (floor((_e14 / _e16)) * _e16));
    let _e22 = m;
    let _e24 = m;
    let _e28 = m;
    return mix(_e22, (vec2(2f) - _e24), step(vec2(1f), _e28));
}

fn glt_disc(d: f32, r: f32) -> f32 {
    var d_1: f32;
    var r_1: f32;

    d_1 = d;
    r_1 = r;
    let _e17 = r_1;
    let _e19 = r_1;
    let _e21 = d_1;
    return (1f - smoothstep((_e17 - glt_EDGE), (_e19 + glt_EDGE), _e21));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var led: f32;
    var z: f32;
    var p_6: vec2<f32>;
    var aspect: vec2<f32>;
    var toCells: vec2<f32>;
    var q: vec2<f32>;
    var id: vec2<f32>;
    var local: vec2<f32>;
    var local_1: f32;
    var local_2: f32;
    var side: vec2<f32>;
    var local_3: vec2<f32>;
    var dir: vec2<f32>;
    var extent: f32;
    var own: vec4<f32> = vec4(0f);
    var ownSwitch: f32 = 0f;
    var halo: vec4<f32> = vec4(0f);
    var haloWeight: f32 = 0f;
    var i: i32 = 0i;
    var o: vec2<f32>;
    var c: vec2<f32>;
    var cuv: vec2<f32>;
    var s: f32;
    var when: f32;
    var sw: f32;
    var x: f32;
    var pop: f32;
    var suv: vec2<f32>;
    var col: vec4<f32>;
    var d_2: f32;
    var w: f32;
    var plain: vec4<f32>;
    var d_3: f32;
    var r_2: f32;
    var gap: vec4<f32>;
    var body: vec4<f32>;
    var sub: vec3<f32>;
    var m_1: f32;
    var k: f32;
    var lit: f32;
    var color: vec4<f32>;

    uv_1 = uv;
    let _e16 = glt_progress;
    let _e21 = glt_progress;
    led = (smoothstep(0f, 0.3f, _e16) * (1f - smoothstep(0.7f, 1f, _e21)));
    let _e32 = glt_progress;
    let _e38 = glt_progress;
    z = (1f + ((0.15f * smoothstep(0f, 0.45f, _e32)) * (1f - smoothstep(0.55f, 1f, _e38))));
    let _e45 = uv_1;
    let _e49 = z;
    p_6 = (vec2(0.5f) + ((_e45 - vec2(0.5f)) / vec2(_e49)));
    let _e55 = glt_ratio;
    aspect = vec2<f32>(_e55, 1f);
    let _e59 = aspect;
    let _e64 = glt_ratio;
    toCells = ((_e59 * 24f) / vec2(min(_e64, 1f)));
    let _e70 = p_6;
    let _e74 = toCells;
    q = ((_e70 - vec2(0.5f)) * _e74);
    let _e77 = q;
    id = floor((_e77 + vec2(0.5f)));
    let _e83 = q;
    let _e84 = id;
    local = (_e83 - _e84);
    let _e87 = local;
    if (_e87.x < 0f) {
        local_1 = -1f;
    } else {
        local_1 = 1f;
    }
    let _e95 = local_1;
    let _e96 = local;
    if (_e96.y < 0f) {
        local_2 = -1f;
    } else {
        local_2 = 1f;
    }
    let _e104 = local_2;
    side = vec2<f32>(_e95, _e104);
    if true {
        local_3 = vec2<f32>(1f, 0f);
    } else {
        local_3 = vec2<f32>(1f, 0f);
    }
    let _e125 = local_3;
    dir = _e125;
    let _e127 = dir;
    let _e130 = glt_ratio;
    let _e132 = dir;
    extent = ((abs(_e127.x) * _e130) + abs(_e132.y));
    loop {
        let _e149 = i;
        if !((_e149 < 4i)) {
            break;
        }
        {
            let _e156 = i;
            let _e159 = led;
            if ((_e156 > 0i) && ((glt_glow * _e159) <= 0f)) {
                break;
            }
            let _e164 = i;
            let _e165 = f32(_e164);
            let _e171 = i;
            let _e177 = side;
            o = (vec2<f32>((_e165 - (floor((_e165 / 2f)) * 2f)), floor((f32(_e171) / 2f))) * _e177);
            let _e180 = id;
            let _e181 = o;
            c = (_e180 + _e181);
            let _e184 = c;
            let _e185 = toCells;
            cuv = ((_e184 / _e185) + vec2(0.5f));
            let _e191 = cuv;
            let _e195 = z;
            let _e197 = aspect;
            let _e199 = dir;
            let _e201 = extent;
            s = clamp(((dot((((_e191 - vec2(0.5f)) * _e195) * _e197), _e199) / _e201) + 0.5f), 0f, 1f);
            let _e211 = s;
            let _e215 = c;
            let _e219 = glt_hash12_((_e215 + vec2(71f)));
            when = ((0.2f + (0.52f * _e211)) + (0.05f * (_e219 - 0.5f)));
            let _e225 = when;
            let _e228 = when;
            let _e231 = glt_progress;
            sw = smoothstep((_e225 - 0.012f), (_e228 + 0.012f), _e231);
            let _e234 = glt_progress;
            let _e235 = when;
            x = ((_e234 - _e235) / 0.018f);
            let _e240 = x;
            let _e242 = x;
            let _e246 = x;
            let _e250 = x;
            pop = (exp((-(_e240) * _e242)) - (0.5f * exp((-((_e246 + 1.6f)) * (_e250 + 1.6f)))));
            let _e258 = cuv;
            let _e259 = glt_mirrored(_e258);
            suv = _e259;
            let _e261 = suv;
            let _e262 = glt_getFromColor(_e261);
            let _e263 = suv;
            let _e264 = glt_getToColor(_e263);
            let _e265 = sw;
            col = mix(_e262, _e264, vec4(_e265));
            let _e269 = col;
            let _e271 = col;
            let _e277 = pop;
            let _e284 = pop;
            let _e289 = ((_e271.xyz * (1f + (0.97999996f * _e277))) + vec3((0.14f * max(_e284, 0f))));
            col.x = _e289.x;
            col.y = _e289.y;
            col.z = _e289.z;
            let _e296 = i;
            if (_e296 == 0i) {
                {
                    let _e299 = col;
                    own = _e299;
                    let _e300 = sw;
                    ownSwitch = _e300;
                }
            }
            let _e301 = local;
            let _e302 = o;
            d_2 = length((_e301 - _e302));
            let _e311 = d_2;
            let _e322 = pop;
            w = ((0.54f * exp((-6f * max((_e311 - glt_RADIUS), 0f)))) * (1f + (0.56f * max(_e322, 0f))));
            let _e329 = o;
            if (_e329.x != 0f) {
                let _e333 = w;
                let _e336 = local;
                w = (_e333 * smoothstep(0f, 0.2f, abs(_e336.x)));
            }
            let _e341 = o;
            if (_e341.y != 0f) {
                let _e345 = w;
                let _e348 = local;
                w = (_e345 * smoothstep(0f, 0.2f, abs(_e348.y)));
            }
            let _e353 = halo;
            let _e354 = w;
            let _e355 = col;
            halo = (_e353 + (_e354 * _e355));
            let _e358 = haloWeight;
            let _e359 = w;
            haloWeight = (_e358 + _e359);
        }
        continuing {
            let _e153 = i;
            i = (_e153 + 1i);
        }
    }
    let _e361 = p_6;
    let _e362 = glt_getFromColor(_e361);
    let _e363 = p_6;
    let _e364 = glt_getToColor(_e363);
    let _e365 = ownSwitch;
    plain = mix(_e362, _e364, vec4(_e365));
    let _e369 = local;
    d_3 = length(_e369);
    let _e375 = led;
    r_2 = mix(0.8f, glt_RADIUS, smoothstep(0f, 0.6f, _e375));
    let _e390 = own;
    gap = vec4<f32>(0.02f, 0.02f, 0.025f, (1f * _e390.w));
    let _e395 = haloWeight;
    if (_e395 > 0f) {
        {
            let _e398 = gap;
            let _e399 = halo;
            let _e400 = haloWeight;
            let _e403 = haloWeight;
            let _e404 = led;
            gap = mix(_e398, (_e399 / vec4(_e400)), vec4(clamp((_e403 * _e404), 0f, 1f)));
        }
    }
    let _e411 = own;
    body = _e411;
    if glt_triads {
        {
            let _e413 = local;
            let _e420 = glt_disc(length((_e413 - vec2<f32>(0f, 0.15f))), 0.2f);
            let _e421 = local;
            let _e430 = glt_disc(length((_e421 - vec2<f32>(-0.13f, -0.075f))), 0.2f);
            let _e431 = local;
            let _e439 = glt_disc(length((_e431 - vec2<f32>(0.13f, -0.075f))), 0.2f);
            sub = vec3<f32>(_e420, _e430, _e439);
            let _e442 = sub;
            let _e444 = sub;
            let _e446 = sub;
            m_1 = max(_e442.x, max(_e444.y, _e446.z));
            let _e451 = gap;
            let _e454 = m_1;
            let _e457 = own;
            let _e461 = sub;
            let _e463 = ((_e451.xyz * (1f - _e454)) + ((_e457.xyz * 1.5f) * _e461));
            let _e464 = gap;
            let _e466 = own;
            let _e468 = m_1;
            body = vec4<f32>(_e463.x, _e463.y, _e463.z, mix(_e464.w, _e466.w, _e468));
            let _e474 = r_2;
            r_2 = max(_e474, 0.45f);
        }
    } else {
        {
            let _e477 = d_3;
            k = clamp((_e477 / glt_RADIUS), 0f, 1f);
            let _e483 = body;
            let _e485 = body;
            let _e490 = k;
            let _e491 = k;
            let _e496 = (_e485.xyz * (0.8f + (0.45f * (1f - (_e490 * _e491)))));
            body.x = _e496.x;
            body.y = _e496.y;
            body.z = _e496.z;
        }
    }
    let _e505 = led;
    lit = smoothstep(0f, 0.8f, _e505);
    let _e508 = plain;
    let _e509 = body;
    let _e510 = lit;
    let _e512 = lit;
    let _e515 = d_3;
    body = mix(_e508, _e509, vec4((_e510 * mix(1f, _e512, smoothstep(0f, 0.7f, _e515)))));
    let _e521 = gap;
    let _e522 = body;
    let _e523 = d_3;
    let _e524 = r_2;
    let _e525 = glt_disc(_e523, _e524);
    color = mix(_e521, _e522, vec4(_e525));
    let _e529 = color;
    return clamp(_e529, vec4(0f), vec4(1f));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
