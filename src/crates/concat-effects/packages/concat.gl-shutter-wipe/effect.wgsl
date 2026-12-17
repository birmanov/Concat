// SPDX-License-Identifier: MIT
// ShutterWipe from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_blades: i32 = 5i;

const glt_tilt: f32 = 0.06f;

const glt_gate: f32 = 0.035f;

const glt_color: vec4<f32> = vec4<f32>(0.09f, 0.09f, 0.1f, 1f);

const glt_STACK: f32 = 0.016f;

const glt_REST: f32 = 0.05f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var n: f32 = 5f;
    var h: f32;
    var pile: f32;
    var travel: f32;
    var t: vec2<f32>;
    var pos: vec2<f32>;
    var vel: vec2<f32>;
    var x: f32;
    var local: vec4<f32>;
    var col: vec4<f32>;
    var i: i32 = 0i;
    var k: f32;
    var v: f32;
    var d: f32;
    var aa: f32;
    var sh: f32;
    var l: f32;
    var lip: f32;
    var s: f32;
    var sheen: f32;
    var metal: vec3<f32>;
    var cover: f32;
    var g: f32;
    var c: vec2<f32>;
    var e: f32;
    var on: f32;
    var housing: vec3<f32>;

    uv_1 = uv;
    let _e18 = n;
    h = ((1.7f / _e18) + 0.02f);
    let _e23 = n;
    pile = ((_e23 - 1f) * glt_STACK);
    let _e33 = h;
    let _e35 = pile;
    travel = ((1.1f + _e33) + _e35);
    let _e38 = glt_progress;
    t = clamp(((vec2(_e38) - vec2<f32>(0f, 0.3f)) / vec2(0.7f)), vec2(0f), vec2(1f));
    let _e57 = pile;
    let _e61 = travel;
    let _e62 = t;
    let _e64 = t;
    let _e68 = t;
    pos = ((vec2(1.05f) + vec2<f32>(0f, _e57)) - (((_e61 * _e62) * _e64) * (vec2(3f) - (2f * _e68))));
    let _e75 = travel;
    let _e78 = t;
    let _e81 = t;
    vel = ((((_e75 * 6f) * _e78) * (vec2(1f) - _e81)) / vec2(0.7f));
    let _e89 = uv_1;
    let _e93 = glt_ratio;
    x = ((_e89.x - 0.5f) * _e93);
    let _e96 = glt_progress;
    if (_e96 < 0.5f) {
        let _e99 = uv_1;
        let _e100 = glt_getFromColor(_e99);
        local = _e100;
    } else {
        let _e101 = uv_1;
        let _e102 = glt_getToColor(_e101);
        local = _e102;
    }
    let _e104 = local;
    col = _e104;
    loop {
        let _e108 = i;
        if !((_e108 < 10i)) {
            break;
        }
        {
            let _e115 = i;
            let _e117 = n;
            k = (f32(_e115) / (_e117 - 1f));
            let _e122 = k;
            if (_e122 < 1.0001f) {
                {
                    let _e125 = vel;
                    let _e127 = vel;
                    let _e129 = k;
                    v = mix(_e125.x, _e127.y, _e129);
                    let _e132 = uv_1;
                    let _e134 = pos;
                    let _e136 = pos;
                    let _e138 = k;
                    let _e144 = v;
                    let _e146 = x;
                    d = ((_e132.y - mix(_e134.x, _e136.y, _e138)) + ((0.006f * _e144) * _e146));
                    let _e152 = v;
                    aa = (0.002f + (0.005f * _e152));
                    let _e160 = v;
                    let _e163 = d;
                    let _e168 = aa;
                    let _e170 = aa;
                    let _e171 = d;
                    sh = ((1f - smoothstep(0f, (0.03f + (0.012f * _e160)), -(_e163))) * (1f - smoothstep(-(_e168), _e170, _e171)));
                    let _e176 = col;
                    let _e178 = col;
                    let _e188 = sh;
                    let _e190 = sh;
                    let _e193 = (_e178.xyz * (1f - ((0.65f * _e188) * _e190)));
                    col.x = _e193.x;
                    col.y = _e193.y;
                    col.z = _e193.z;
                    let _e200 = d;
                    let _e201 = h;
                    l = clamp((_e200 / _e201), 0f, 1f);
                    let _e209 = d;
                    let _e214 = d;
                    lip = (smoothstep(0.003f, 0.007f, _e209) * (1f - smoothstep(0.007f, 0.014f, _e214)));
                    let _e219 = uv_1;
                    let _e221 = d;
                    let _e226 = x;
                    s = ((((_e219.y - _e221) - 0.55f) + (0.3f * _e226)) * 2.5f);
                    let _e233 = s;
                    let _e235 = s;
                    let _e240 = l;
                    let _e244 = l;
                    sheen = (((0.3f * exp((-(_e233) * _e235))) * (1f - _e240)) * (1f - _e244));
                    let _e256 = l;
                    let _e261 = lip;
                    let _e263 = sheen;
                    metal = ((vec3<f32>(0.09f, 0.09f, 0.1f) * (1.3f - (0.75f * _e256))) + ((((0.25f * _e261) + _e263) * vec3<f32>(0.63600004f, 0.63600004f, 0.64000005f)) * 1f));
                    let _e294 = metal;
                    let _e299 = d;
                    metal = (_e294 * (0.4f + (0.6f * smoothstep(0f, 0.005f, _e299))));
                    let _e304 = aa;
                    let _e306 = aa;
                    let _e307 = d;
                    let _e310 = h;
                    let _e311 = aa;
                    let _e313 = h;
                    let _e314 = aa;
                    let _e316 = d;
                    cover = (smoothstep(-(_e304), _e306, _e307) * (1f - smoothstep((_e310 - _e311), (_e313 + _e314), _e316)));
                    let _e321 = col;
                    let _e322 = metal;
                    let _e327 = clamp(_e322, vec3(0f), vec3(1f));
                    let _e337 = cover;
                    col = mix(_e321, vec4<f32>(_e327.x, _e327.y, _e327.z, 1f), vec4(_e337));
                }
            }
        }
        continuing {
            let _e112 = i;
            i = (_e112 + 1i);
        }
    }
    let _e342 = glt_progress;
    let _e348 = glt_progress;
    g = ((glt_gate * smoothstep(0f, 0.12f, _e342)) * (1f - smoothstep(0.88f, 1f, _e348)));
    let _e353 = uv_1;
    let _e358 = glt_ratio;
    let _e363 = glt_ratio;
    let _e369 = g;
    c = (((abs((_e353 - vec2(0.5f))) * vec2<f32>(_e358, 1f)) - vec2<f32>((0.5f * _e363), 0.5f)) + vec2((1.5f * _e369)));
    let _e374 = c;
    let _e379 = c;
    let _e381 = c;
    let _e388 = g;
    e = ((length(max(_e374, vec2(0f))) + min(max(_e379.x, _e381.y), 0f)) - (0.5f * _e388));
    let _e398 = glt_progress;
    let _e404 = glt_progress;
    on = ((smoothstep(0f, 0.002f, glt_gate) * smoothstep(0f, 0.04f, _e398)) * (1f - smoothstep(0.96f, 1f, _e404)));
    let _e409 = col;
    let _e411 = col;
    let _e421 = on;
    let _e425 = g;
    let _e430 = e;
    let _e434 = (_e411.xyz * (1f - ((0.5f * _e421) * smoothstep(((-0.4f * _e425) - 0.001f), 0f, _e430))));
    col.x = _e434.x;
    col.y = _e434.y;
    col.z = _e434.z;
    let _e450 = g;
    let _e454 = e;
    housing = min((vec3<f32>(0.09f, 0.09f, 0.1f) * (1.5f - smoothstep(0f, ((0.2f * _e450) + 0.001f), _e454))), vec3(1f));
    let _e462 = col;
    let _e463 = housing;
    let _e473 = on;
    let _e477 = e;
    return mix(_e462, vec4<f32>(_e463.x, _e463.y, _e463.z, 1f), vec4((_e473 * smoothstep(-0.002f, 0.002f, _e477))));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
