// SPDX-License-Identifier: MIT
// Centrifuge from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_separation: f32 = 0.85f;

const glt_spin: f32 = 0.3f;

const glt_twist: f32 = 1.5f;

const glt_TAPS: i32 = 16i;

const glt_SOFT: f32 = 0.1f;

const glt_TAU: f32 = 6.2831855f;

const glt_BLUR: i32 = 6i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e14 = v_1;
    let _e16 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e14 - (floor((_e14 / _e16)) * _e16)))));
}

fn glt_toUv(r: f32, a: f32) -> vec2<f32> {
    var r_1: f32;
    var a_1: f32;

    r_1 = r;
    a_1 = a;
    let _e14 = a_1;
    let _e16 = a_1;
    let _e19 = r_1;
    let _e21 = glt_ratio;
    let _e28 = glt_mirror((((vec2<f32>(cos(_e14), sin(_e16)) * _e19) / vec2<f32>(_e21, 1f)) + vec2(0.5f)));
    return _e28;
}

fn glt_luma(c: vec3<f32>) -> f32 {
    var c_1: vec3<f32>;

    c_1 = c;
    let _e12 = c_1;
    return dot(_e12, vec3<f32>(0.299f, 0.587f, 0.114f));
}

fn glt_letGo(l: f32, range: vec2<f32>, r0_: f32, rmax: f32) -> f32 {
    var l_1: f32;
    var range_1: vec2<f32>;
    var r0_1: f32;
    var rmax_1: f32;
    var tone: f32;
    var o: f32;

    l_1 = l;
    range_1 = range;
    r0_1 = r0_;
    rmax_1 = rmax;
    let _e18 = l_1;
    let _e19 = range_1;
    let _e22 = range_1;
    let _e24 = range_1;
    tone = clamp(((_e18 - _e19.x) / max((_e22.y - _e24.x), 0.05f)), 0f, 1f);
    let _e35 = tone;
    let _e41 = r0_1;
    let _e42 = rmax_1;
    o = ((mix(0.5f, _e35, glt_separation) * 0.8f) + (0.2f * (1f - min((_e41 / _e42), 1f))));
    let _e51 = o;
    return (glt_SOFT + (0.84f * _e51));
}

fn glt_flight(t: f32, rmax_2: f32, p_4: f32) -> f32 {
    var t_1: f32;
    var rmax_3: f32;
    var p_5: f32;
    var s: f32;

    t_1 = t;
    rmax_3 = rmax_2;
    p_5 = p_4;
    let _e16 = p_5;
    let _e17 = t_1;
    s = max((_e16 - _e17), 0f);
    let _e23 = rmax_3;
    let _e25 = s;
    let _e27 = s;
    return (((24f * _e23) * _e25) * _e27);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_6: f32;
    var q: vec2<f32>;
    var r_2: f32;
    var a_2: f32;
    var rmax_4: f32;
    var s0_: f32;
    var s1_: f32;
    var s2_: f32;
    var s3_: f32;
    var s4_: f32;
    var range_2: vec2<f32>;
    var at: vec2<f32>;
    var smear: f32;
    var here: vec4<f32> = vec4(0f);
    var k: i32 = 0i;
    var o_1: vec2<f32>;
    var l_2: f32;
    var t_2: f32;
    var stay: f32;
    var reach: f32;
    var streak: vec4<f32> = vec4(0f);
    var wsum: f32 = 0f;
    var gap: f32;
    var i: i32 = 0i;
    var d: f32;
    var r0_2: f32;
    var c_2: vec4<f32>;
    var f: f32;
    var tail: f32;
    var w: f32;
    var local: vec4<f32>;
    var flung: vec4<f32>;
    var under: vec4<f32>;

    uv_1 = uv;
    let _e12 = glt_progress;
    p_6 = _e12;
    let _e14 = uv_1;
    let _e18 = glt_ratio;
    q = ((_e14 - vec2(0.5f)) * vec2<f32>(_e18, 1f));
    let _e23 = q;
    r_2 = length(_e23);
    let _e26 = q;
    let _e28 = q;
    let _e34 = p_6;
    let _e36 = p_6;
    a_2 = (atan2(_e26.y, _e28.x) - ((1.8849558f * _e34) * _e36));
    let _e41 = glt_ratio;
    rmax_4 = (0.5f * length(vec2<f32>(_e41, 1f)));
    let _e49 = glt_getFromColor(vec2(0.5f));
    let _e51 = glt_luma(_e49.xyz);
    s0_ = _e51;
    let _e56 = glt_getFromColor(vec2<f32>(0.25f, 0.25f));
    let _e58 = glt_luma(_e56.xyz);
    s1_ = _e58;
    let _e63 = glt_getFromColor(vec2<f32>(0.75f, 0.25f));
    let _e65 = glt_luma(_e63.xyz);
    s2_ = _e65;
    let _e70 = glt_getFromColor(vec2<f32>(0.25f, 0.75f));
    let _e72 = glt_luma(_e70.xyz);
    s3_ = _e72;
    let _e77 = glt_getFromColor(vec2<f32>(0.75f, 0.75f));
    let _e79 = glt_luma(_e77.xyz);
    s4_ = _e79;
    let _e81 = s0_;
    let _e82 = s1_;
    let _e84 = s2_;
    let _e85 = s3_;
    let _e88 = s4_;
    let _e90 = s0_;
    let _e91 = s1_;
    let _e93 = s2_;
    let _e94 = s3_;
    let _e97 = s4_;
    range_2 = vec2<f32>(min(min(min(_e81, _e82), min(_e84, _e85)), _e88), max(max(max(_e90, _e91), max(_e93, _e94)), _e97));
    let _e101 = r_2;
    let _e102 = a_2;
    let _e103 = glt_toUv(_e101, _e102);
    at = _e103;
    let _e110 = p_6;
    smear = (0.15079646f * _e110);
    loop {
        let _e118 = k;
        if !((_e118 < glt_BLUR)) {
            break;
        }
        {
            let _e124 = here;
            let _e125 = r_2;
            let _e126 = a_2;
            let _e127 = k;
            let _e136 = smear;
            let _e139 = glt_toUv(_e125, (_e126 + (((f32(_e127) / 5f) - 0.5f) * _e136)));
            let _e140 = glt_getFromColor(_e139);
            here = (_e124 + _e140);
        }
        continuing {
            let _e121 = k;
            k = (_e121 + 1i);
        }
    }
    let _e142 = here;
    here = (_e142 / vec4(6f));
    let _e149 = glt_ratio;
    o_1 = (vec2(0.05f) / vec2<f32>(_e149, 1f));
    let _e155 = here;
    let _e157 = glt_luma(_e155.xyz);
    let _e160 = at;
    let _e161 = o_1;
    let _e163 = glt_mirror((_e160 + _e161));
    let _e164 = glt_getFromColor(_e163);
    let _e166 = at;
    let _e167 = o_1;
    let _e169 = glt_mirror((_e166 - _e167));
    let _e170 = glt_getFromColor(_e169);
    let _e173 = at;
    let _e174 = o_1;
    let _e176 = o_1;
    let _e181 = glt_mirror((_e173 + vec2<f32>(_e174.x, -(_e176.y))));
    let _e182 = glt_getFromColor(_e181);
    let _e185 = at;
    let _e186 = o_1;
    let _e188 = o_1;
    let _e193 = glt_mirror((_e185 - vec2<f32>(_e186.x, -(_e188.y))));
    let _e194 = glt_getFromColor(_e193);
    let _e197 = glt_luma((((_e164.xyz + _e170.xyz) + _e182.xyz) + _e194.xyz));
    l_2 = ((0.2f * _e157) + (0.2f * _e197));
    let _e201 = l_2;
    let _e202 = range_2;
    let _e203 = r_2;
    let _e204 = rmax_4;
    let _e205 = glt_letGo(_e201, _e202, _e203, _e204);
    t_2 = _e205;
    let _e208 = t_2;
    let _e210 = t_2;
    let _e212 = p_6;
    stay = (1f - smoothstep((_e208 - glt_SOFT), (_e210 + glt_SOFT), _e212));
    let _e217 = rmax_4;
    let _e218 = p_6;
    let _e219 = glt_flight(0f, _e217, _e218);
    let _e221 = rmax_4;
    reach = min(_e219, (0.32f * _e221));
    let _e230 = reach;
    gap = max((_e230 / 16f), 0.001f);
    loop {
        let _e239 = i;
        if !((_e239 < glt_TAPS)) {
            break;
        }
        {
            let _e245 = i;
            let _e252 = reach;
            d = (((f32(_e245) + 1f) / 16f) * _e252);
            let _e255 = r_2;
            let _e256 = d;
            r0_2 = (_e255 - _e256);
            let _e259 = r0_2;
            if (_e259 < 0f) {
                break;
            }
            let _e262 = r0_2;
            let _e263 = a_2;
            let _e264 = d;
            let _e266 = r0_2;
            let _e271 = i;
            let _e272 = f32(_e271);
            let _e280 = smear;
            let _e283 = glt_toUv(_e262, ((_e263 + ((glt_twist * _e264) / (_e266 + 0.3f))) + (((_e272 - (floor((_e272 / 2f)) * 2f)) - 0.5f) * _e280)));
            let _e284 = glt_getFromColor(_e283);
            c_2 = _e284;
            let _e286 = c_2;
            let _e288 = glt_luma(_e286.xyz);
            let _e289 = range_2;
            let _e290 = r0_2;
            let _e291 = rmax_4;
            let _e292 = glt_letGo(_e288, _e289, _e290, _e291);
            let _e294 = rmax_4;
            let _e295 = p_6;
            let _e296 = glt_flight((_e292 - glt_SOFT), _e294, _e295);
            f = _e296;
            let _e299 = f;
            let _e302 = gap;
            tail = ((0.7f * _e299) + (2f * _e302));
            let _e306 = f;
            let _e307 = tail;
            let _e309 = f;
            let _e311 = tail;
            let _e314 = d;
            let _e317 = f;
            let _e318 = gap;
            let _e320 = f;
            let _e321 = gap;
            let _e323 = d;
            w = (smoothstep((_e306 - _e307), (_e309 - (0.4f * _e311)), _e314) * (1f - smoothstep((_e317 - _e318), (_e320 + _e321), _e323)));
            let _e328 = w;
            let _e330 = gap;
            let _e331 = f;
            let _e335 = gap;
            let _e337 = r0_2;
            let _e342 = rmax_4;
            let _e345 = rmax_4;
            let _e347 = f;
            w = (_e328 * ((smoothstep(0f, _e330, _e331) * smoothstep(0f, (2f * _e335), _e337)) * (1f - smoothstep((0.03f * _e342), (0.3f * _e345), _e347))));
            let _e352 = streak;
            let _e353 = c_2;
            let _e354 = w;
            streak = (_e352 + (_e353 * _e354));
            let _e357 = wsum;
            let _e358 = w;
            wsum = (_e357 + _e358);
        }
        continuing {
            let _e242 = i;
            i = (_e242 + 1i);
        }
    }
    let _e360 = wsum;
    if (_e360 > 0f) {
        let _e363 = streak;
        let _e364 = wsum;
        local = (_e363 / vec4(_e364));
    } else {
        local = vec4(0f);
    }
    let _e370 = local;
    flung = _e370;
    let _e372 = uv_1;
    let _e373 = glt_getToColor(_e372);
    let _e374 = flung;
    let _e375 = wsum;
    under = mix(_e373, _e374, vec4(min(_e375, 1f)));
    let _e381 = under;
    let _e382 = here;
    let _e383 = stay;
    return mix(_e381, _e382, vec4(_e383));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
