// SPDX-License-Identifier: MIT
// IrisFold from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_sides: i32 = 5i;

const glt_rounds: i32 = 3i;

const glt_twist: f32 = 0.16f;

const glt_shading: f32 = 0.6f;

const glt_PI: f32 = 3.1415927f;

const glt_AA: f32 = 0.004f;

const glt_D: f32 = 1.8f;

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
    var aspect: vec2<f32>;
    var q: vec2<f32>;
    var R: f32;
    var ns: f32 = 5f;
    var N: f32;
    var L: f32;
    var tt: f32;
    var deco: f32;
    var w0_: f32;
    var turn: f32;
    var rot: vec2<f32>;
    var n: vec2<f32> = vec2<f32>(0.9553365f, 0.29552022f);
    var col: vec4<f32>;
    var to: vec4<f32>;
    var i: i32 = 0i;
    var k: f32;
    var s: f32;
    var lift: f32;
    var e: f32;
    var target_: f32;
    var d: f32;
    var local: f32;
    var landed: f32;
    var m: f32;
    var reach: f32;
    var sh: f32;
    var b: vec4<f32>;
    var local_1: f32;

    uv_1 = uv;
    let _e12 = glt_ratio;
    aspect = vec2<f32>(_e12, 1f);
    let _e16 = uv_1;
    let _e20 = aspect;
    q = ((_e16 - vec2(0.5f)) * _e20);
    let _e24 = aspect;
    R = (0.5f * length(_e24));
    let _e34 = ns;
    N = (_e34 * 3f);
    let _e42 = N;
    let _e43 = ns;
    L = (_e42 - _e43);
    let _e46 = glt_progress;
    let _e54 = L;
    let _e56 = ns;
    tt = (pow(clamp((_e46 / 0.9f), 0f, 1f), 0.85f) * ((_e54 + (0.4f * (_e56 - 1f))) + glt_D));
    let _e67 = glt_progress;
    deco = (glt_shading * (1f - smoothstep(0.88f, 1f, _e67)));
    let _e73 = R;
    w0_ = (0.6f * _e73);
    let _e79 = ns;
    turn = ((6.2831855f / _e79) + glt_twist);
    let _e83 = turn;
    let _e85 = turn;
    rot = vec2<f32>(cos(_e83), sin(_e85));
    let _e95 = uv_1;
    let _e96 = glt_getFromColor(_e95);
    col = _e96;
    let _e98 = uv_1;
    let _e99 = glt_getToColor(_e98);
    to = _e99;
    loop {
        let _e103 = i;
        if !((_e103 < 30i)) {
            break;
        }
        {
            let _e110 = i;
            k = f32(_e110);
            let _e113 = k;
            let _e114 = N;
            if (_e113 >= _e114) {
                break;
            }
            let _e116 = tt;
            let _e117 = k;
            let _e118 = L;
            let _e120 = k;
            let _e121 = L;
            s = clamp(((_e116 - min(_e117, (_e118 + (0.4f * (_e120 - _e121))))) / glt_D), 0f, 1f);
            let _e132 = s;
            if (_e132 <= 0f) {
                break;
            }
            let _e136 = s;
            lift = (1f - _e136);
            let _e140 = lift;
            let _e141 = lift;
            let _e143 = lift;
            e = (1f - ((_e140 * _e141) * _e143));
            let _e148 = R;
            let _e152 = k;
            let _e155 = L;
            target_ = mix((0.68f * _e148), -0.03f, min(((_e152 + 1f) / (_e155 + 1f)), 1f));
            let _e163 = q;
            let _e164 = n;
            let _e166 = target_;
            let _e168 = R;
            let _e171 = target_;
            let _e174 = e;
            d = ((dot(_e163, _e164) - _e166) - (((_e168 + 0.06f) - _e171) * (1f - _e174)));
            let _e179 = k;
            let _e180 = ns;
            if (_e179 < _e180) {
                local = 1f;
            } else {
                let _e185 = s;
                local = smoothstep(0.7f, 1f, _e185);
            }
            let _e188 = local;
            landed = _e188;
            let _e192 = d;
            let _e195 = w0_;
            let _e197 = w0_;
            let _e199 = d;
            let _e203 = landed;
            m = (smoothstep(-0.004f, glt_AA, _e192) * mix((1f - smoothstep((_e195 - glt_AA), (_e197 + glt_AA), _e199)), 1f, _e203));
            let _e209 = lift;
            reach = (0.025f + (0.03f * _e209));
            let _e215 = reach;
            let _e216 = d;
            let _e220 = d;
            let _e225 = landed;
            let _e230 = reach;
            let _e232 = d;
            let _e233 = w0_;
            let _e238 = w0_;
            let _e239 = d;
            sh = (((1f - smoothstep(0f, _e215, -(_e216))) * step(_e220, 0f)) + (((1f - _e225) * (1f - smoothstep(0f, (0.6f * _e230), (_e232 - _e233)))) * step(_e238, _e239)));
            let _e244 = col;
            let _e246 = col;
            let _e251 = lift;
            let _e254 = deco;
            let _e256 = sh;
            let _e258 = sh;
            let _e261 = (_e246.xyz * (1f - ((((0.4f + (0.2f * _e251)) * _e254) * _e256) * _e258)));
            col.x = _e261.x;
            col.y = _e261.y;
            col.z = _e261.z;
            let _e268 = to;
            b = _e268;
            let _e270 = b;
            let _e272 = b;
            let _e277 = deco;
            let _e279 = b;
            let _e282 = d;
            let _e291 = mix(_e272.xyz, vec3(1f), vec3((((0.35f * _e277) * _e279.w) * exp((-(max(_e282, 0f)) / 0.005f)))));
            b.x = _e291.x;
            b.y = _e291.y;
            b.z = _e291.z;
            let _e298 = b;
            let _e300 = b;
            let _e303 = deco;
            let _e306 = w0_;
            let _e307 = d;
            let _e310 = k;
            if ((_e310 - (floor((_e310 / 2f)) * 2f)) < 0.5f) {
                local_1 = 1f;
            } else {
                local_1 = 0.5f;
            }
            let _e321 = local_1;
            let _e324 = lift;
            let _e329 = (_e300.xyz * (1f - (_e303 * (((0.12f * smoothstep(0f, _e306, _e307)) * _e321) + (0.1f * _e324)))));
            b.x = _e329.x;
            b.y = _e329.y;
            b.z = _e329.z;
            let _e336 = col;
            let _e337 = b;
            let _e338 = m;
            col = mix(_e336, _e337, vec4(_e338));
            let _e341 = n;
            let _e343 = rot;
            let _e346 = n;
            let _e348 = rot;
            let _e352 = n;
            let _e354 = rot;
            let _e357 = n;
            let _e359 = rot;
            n = vec2<f32>(((_e341.x * _e343.x) - (_e346.y * _e348.y)), ((_e352.x * _e354.y) + (_e357.y * _e359.x)));
        }
        continuing {
            let _e107 = i;
            i = (_e107 + 1i);
        }
    }
    let _e364 = col;
    return _e364;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
