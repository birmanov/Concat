// SPDX-License-Identifier: MIT
// Cleave from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_direction: vec2<f32> = vec2<f32>(0f, -1f);

const glt_opening: f32 = 18f;

const glt_squash: f32 = 0.6f;

const glt_shading: f32 = 0.7f;

const glt_EDGE: f32 = 0.0025f;

const glt_FALLOFF: f32 = 0.11f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_zigzag(v: f32) -> f32 {
    var v_1: f32;

    v_1 = v;
    let _e11 = v_1;
    return ((abs((fract(_e11) - 0.5f)) * 4f) - 1f);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var S: vec2<f32>;
    var local: f32;
    var local_1: vec2<f32>;
    var D: vec2<f32>;
    var N: vec2<f32>;
    var q: vec2<f32>;
    var len: f32;
    var halfWidth: f32;
    var t: f32;
    var c: f32;
    var x: f32;
    var local_2: f32;
    var side: f32;
    var a: f32;
    var drive: f32;
    var tip: f32;
    var b: f32;
    var apart: f32;
    var k: f32 = 0.3249197f;
    var wedge: f32;
    var w: f32;
    var to: vec4<f32>;
    var shadow: f32;
    var d: f32;
    var bunch: f32;
    var fall: f32;
    var qf: vec2<f32>;
    var from_: vec4<f32>;
    var ridge: f32;
    var lip: f32;
    var light: f32;
    var grow: f32;
    var crackLen: f32;
    var ahead: f32;
    var xc: f32;
    var taper: f32;
    var width: f32;
    var m: f32;

    uv_1 = uv;
    let _e11 = glt_progress;
    p_4 = _e11;
    let _e13 = glt_ratio;
    S = vec2<f32>(_e13, 1f);
    if false {
        local_1 = vec2<f32>(0f, 0f);
    } else {
        if false {
            local = 1f;
        } else {
            local = -1f;
        }
        let _e42 = local;
        local_1 = vec2<f32>(0f, _e42);
    }
    let _e45 = local_1;
    D = _e45;
    let _e47 = D;
    let _e50 = D;
    N = vec2<f32>(-(_e47.y), _e50.x);
    let _e54 = uv_1;
    let _e58 = S;
    q = ((_e54 - vec2(0.5f)) * _e58);
    let _e61 = D;
    let _e64 = glt_ratio;
    let _e66 = D;
    len = ((abs(_e61.x) * _e64) + abs(_e66.y));
    let _e72 = D;
    let _e75 = glt_ratio;
    let _e77 = D;
    halfWidth = (0.5f * ((abs(_e72.y) * _e75) + abs(_e77.x)));
    let _e83 = q;
    let _e84 = D;
    let _e87 = len;
    t = (dot(_e83, _e84) + (0.5f * _e87));
    let _e91 = q;
    let _e92 = N;
    c = dot(_e91, _e92);
    let _e95 = c;
    x = abs(_e95);
    let _e98 = c;
    if (_e98 < 0f) {
        local_2 = -1f;
    } else {
        local_2 = 1f;
    }
    let _e105 = local_2;
    side = _e105;
    let _e107 = p_4;
    a = clamp((_e107 / 0.62f), 0f, 1f);
    let _e114 = a;
    let _e115 = a;
    let _e119 = a;
    drive = ((_e114 * _e115) * (3f - (2f * _e119)));
    let _e124 = len;
    let _e125 = drive;
    tip = (_e124 * _e125);
    let _e128 = p_4;
    b = clamp(((_e128 - 0.5f) / 0.5f), 0f, 1f);
    let _e137 = b;
    let _e138 = b;
    apart = (_e137 * _e138);
    let _e145 = k;
    let _e146 = tip;
    let _e147 = t;
    wedge = (_e145 * max((_e146 - _e147), 0f));
    let _e153 = wedge;
    let _e154 = halfWidth;
    let _e158 = len;
    let _e159 = t;
    let _e163 = apart;
    let _e166 = tip;
    let _e167 = t;
    w = (_e153 + ((((_e154 + 0.02f) + (0.3f * (_e158 - _e159))) * _e163) * clamp((1f + ((_e166 - _e167) / glt_EDGE)), 0f, 1f)));
    let _e177 = q;
    let _e178 = D;
    let _e179 = len;
    let _e182 = drive;
    let _e186 = S;
    let _e191 = glt_getToColor((((_e177 + ((_e178 * _e179) * (1f - _e182))) / _e186) + vec2(0.5f)));
    to = _e191;
    let _e196 = w;
    let _e197 = x;
    let _e211 = apart;
    let _e215 = w;
    let _e216 = x;
    shadow = (((0.48999998f * exp(((-(max((_e196 - _e197), 0f)) * 0.95105654f) / 0.035f))) * (1f - _e211)) * clamp((1f + ((_e215 - _e216) / glt_EDGE)), 0f, 1f));
    let _e225 = to;
    let _e227 = to;
    let _e230 = shadow;
    let _e232 = (_e227.xyz * (1f - _e230));
    to.x = _e232.x;
    to.y = _e232.y;
    to.z = _e232.z;
    let _e239 = x;
    let _e240 = w;
    d = max((_e239 - _e240), 0f);
    let _e245 = wedge;
    let _e248 = apart;
    bunch = ((_e245 * glt_squash) * (1f - _e248));
    let _e252 = d;
    fall = exp((-(_e252) / glt_FALLOFF));
    let _e257 = t;
    let _e259 = len;
    let _e262 = D;
    let _e264 = side;
    let _e265 = d;
    let _e266 = bunch;
    let _e268 = fall;
    let _e273 = N;
    qf = (((_e257 - (0.5f * _e259)) * _e262) + ((_e264 * (_e265 + (_e266 * (1f - _e268)))) * _e273));
    let _e277 = qf;
    let _e278 = S;
    let _e283 = glt_getFromColor(((_e277 / _e278) + vec2(0.5f)));
    from_ = _e283;
    let _e285 = bunch;
    let _e287 = fall;
    ridge = ((_e285 / glt_FALLOFF) * _e287);
    let _e293 = d;
    lip = (1f - smoothstep(0f, 0.012f, _e293));
    let _e299 = lip;
    let _e301 = ridge;
    let _e306 = ridge;
    let _e311 = lip;
    let _e316 = fall;
    light = (1f + (glt_shading * (((0.5f * _e299) * min(_e301, 1f)) - (((0.3f * min(_e306, 1.5f)) * (1f - _e311)) * (1f - (0.5f * _e316))))));
    let _e324 = p_4;
    grow = clamp((_e324 / 0.08f), 0f, 1f);
    let _e332 = grow;
    crackLen = (0.2f * _e332);
    let _e335 = t;
    let _e336 = tip;
    ahead = (_e335 - _e336);
    let _e339 = ahead;
    let _e342 = ahead;
    let _e343 = crackLen;
    if ((_e339 > 0f) && (_e342 < _e343)) {
        {
            let _e348 = ahead;
            let _e351 = t;
            let _e354 = glt_zigzag((_e351 * 21f));
            let _e357 = t;
            let _e362 = glt_zigzag(((_e357 * 57f) + 0.3f));
            xc = (smoothstep(0f, 0.02f, _e348) * ((0.006f * _e354) + (0.0025f * _e362)));
            let _e368 = ahead;
            let _e369 = crackLen;
            taper = (1f - (_e368 / _e369));
            let _e375 = taper;
            width = (0.0015f + (0.004f * _e375));
            let _e379 = light;
            let _e383 = width;
            let _e384 = width;
            let _e386 = c;
            let _e387 = xc;
            let _e393 = taper;
            let _e395 = grow;
            light = (_e379 * (1f - (((0.75f * (1f - smoothstep(_e383, (_e384 + glt_EDGE), abs((_e386 - _e387))))) * _e393) * _e395)));
        }
    }
    let _e399 = from_;
    let _e401 = from_;
    let _e403 = light;
    let _e404 = (_e401.xyz * _e403);
    from_.x = _e404.x;
    from_.y = _e404.y;
    from_.z = _e404.z;
    let _e414 = x;
    let _e415 = w;
    let _e423 = w;
    m = mix(1f, clamp((0.5f + ((0.5f * (_e414 - _e415)) / glt_EDGE)), 0f, 1f), clamp((_e423 / glt_EDGE), 0f, 1f));
    let _e430 = to;
    let _e431 = from_;
    let _e432 = m;
    return mix(_e430, _e431, vec4(_e432));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
