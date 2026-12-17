// SPDX-License-Identifier: MIT
// Luminol from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_interval: f32 = 1f;

const glt_dim: f32 = 0.35f;

const glt_glow: vec4<f32> = vec4<f32>(0.25f, 0.65f, 1f, 1f);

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
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e8 = p_5;
    p3_ = fract((vec3<f32>(_e8.xyx) * 0.1031f));
    let _e15 = p3_;
    let _e16 = p3_;
    let _e17 = p3_;
    p3_ = (_e15 + vec3(dot(_e16, (_e17.yzx + vec3(33.33f)))));
    let _e25 = p3_;
    let _e27 = p3_;
    let _e30 = p3_;
    return fract(((_e25.x + _e27.y) * _e30.z));
}

fn glt_vnoise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e8 = p_7;
    i = floor(_e8);
    let _e11 = p_7;
    f = fract(_e11);
    let _e14 = f;
    let _e15 = f;
    let _e19 = f;
    f = ((_e14 * _e15) * (vec2(3f) - (2f * _e19)));
    let _e24 = i;
    let _e25 = glt_hash(_e24);
    let _e26 = i;
    let _e31 = glt_hash((_e26 + vec2<f32>(1f, 0f)));
    let _e32 = f;
    let _e35 = i;
    let _e40 = glt_hash((_e35 + vec2<f32>(0f, 1f)));
    let _e41 = i;
    let _e45 = glt_hash((_e41 + vec2(1f)));
    let _e46 = f;
    let _e49 = f;
    return mix(mix(_e25, _e31, _e32.x), mix(_e40, _e45, _e46.x), _e49.y);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_8: vec2<f32>;
    var a0_: vec4<f32>;
    var b0_: vec4<f32>;
    var dark: f32;
    var lights: f32;
    var mist: f32 = 0f;
    var spray: f32 = 0f;
    var fresh: f32 = 0f;
    var rough: f32;
    var i_1: i32 = 0i;
    var fi: f32;
    var c: vec2<f32>;
    var t0_: f32;
    var age: f32;
    var R: f32;
    var d: f32;
    var on: f32;
    var blot: f32;
    var fleck: f32;
    var l: f32;
    var drops: f32;
    var lum: vec3<f32>;
    var room: vec3<f32>;
    var col: vec3<f32>;

    uv_1 = uv;
    let _e8 = uv_1;
    let _e9 = glt_ratio;
    p_8 = (_e8 * vec2<f32>(_e9, 1f));
    let _e14 = uv_1;
    let _e15 = glt_getFromColor(_e14);
    a0_ = _e15;
    let _e17 = uv_1;
    let _e18 = glt_getToColor(_e17);
    b0_ = _e18;
    let _e22 = glt_progress;
    dark = smoothstep(0f, 0.3f, _e22);
    let _e27 = glt_progress;
    lights = smoothstep(0.42f, 1f, _e27);
    let _e36 = p_8;
    let _e39 = glt_vnoise((_e36 * 7f));
    let _e42 = p_8;
    let _e45 = glt_vnoise((_e42 * 19f));
    rough = ((_e39 * 0.6f) + (_e45 * 0.4f));
    loop {
        let _e52 = i_1;
        if !((_e52 < 7i)) {
            break;
        }
        {
            let _e59 = i_1;
            fi = f32(_e59);
            let _e62 = fi;
            let _e65 = glt_hash(vec2<f32>(_e62, 3.7f));
            let _e70 = fi;
            let _e73 = glt_hash(vec2<f32>(_e70, 11.7f));
            let _e79 = glt_ratio;
            c = (vec2<f32>(((_e65 * 0.8f) + 0.1f), ((_e73 * 0.7f) + 0.15f)) * vec2<f32>(_e79, 1f));
            let _e85 = fi;
            t0_ = (0.03f + ((_e85 * 0.058f) * glt_interval));
            let _e91 = glt_progress;
            let _e92 = t0_;
            age = clamp(((_e91 - _e92) / 0.45f), 0f, 1f);
            let _e102 = age;
            let _e105 = age;
            let _e110 = fi;
            let _e113 = glt_hash(vec2<f32>(_e110, 1.3f));
            R = (((0.25f + (0.55f * _e102)) * sqrt(_e105)) * (0.8f + (0.4f * _e113)));
            let _e118 = p_8;
            let _e119 = c;
            let _e122 = R;
            d = (length((_e118 - _e119)) / max(_e122, 0.001f));
            let _e129 = age;
            on = smoothstep(0f, 0.04f, _e129);
            let _e134 = d;
            let _e136 = rough;
            let _e142 = on;
            blot = (smoothstep(1f, 0.55f, (_e134 + (0.45f * (_e136 - 0.5f)))) * _e142);
            let _e145 = mist;
            let _e146 = blot;
            mist = max(_e145, _e146);
            let _e148 = fresh;
            let _e149 = blot;
            let _e151 = age;
            let _e155 = age;
            fresh = max(_e148, ((_e149 * (1f - _e151)) * (1f - _e155)));
            let _e159 = spray;
            let _e162 = d;
            let _e165 = age;
            let _e168 = on;
            spray = max(_e159, ((smoothstep(1.8f, 1.05f, _e162) * (1f - _e165)) * _e168));
        }
        continuing {
            let _e56 = i_1;
            i_1 = (_e56 + 1i);
        }
    }
    let _e172 = p_8;
    let _e179 = glt_hash((floor((_e172 * 140f)) + vec2(7f)));
    let _e181 = spray;
    fleck = (step(0.975f, _e179) * _e181);
    let _e184 = b0_;
    l = dot(_e184.xyz, vec3<f32>(0.299f, 0.587f, 0.114f));
    let _e192 = mist;
    let _e197 = p_8;
    let _e201 = glt_hash(floor((_e197 * 260f)));
    drops = (_e192 * (0.75f + (0.25f * smoothstep(0.3f, 0.9f, _e201))));
    let _e225 = l;
    let _e228 = drops;
    let _e232 = fresh;
    let _e237 = fleck;
    lum = (vec3<f32>(0.25f, 0.65f, 1f) * max((((0.12f + (0.8f * _e225)) * _e228) * (0.6f + (0.6f * _e232))), (0.75f * _e237)));
    let _e242 = a0_;
    let _e256 = dark;
    room = (_e242.xyz * mix(vec3(1f), vec3<f32>(0.28f, 0.33249998f, 0.4375f), vec3(_e256)));
    let _e261 = room;
    let _e264 = mist;
    let _e266 = dark;
    room = (_e261 * (1f - ((0.8f * _e264) * _e266)));
    let _e270 = room;
    let _e271 = lum;
    let _e274 = b0_;
    let _e278 = mist;
    let _e281 = dark;
    col = (_e270 + (((_e271 * 1.15f) + ((_e274.xyz * 0.15f) * _e278)) * _e281));
    let _e285 = col;
    let _e286 = b0_;
    let _e288 = lights;
    col = mix(_e285, _e286.xyz, vec3(_e288));
    let _e291 = col;
    let _e294 = min(_e291, vec3(1f));
    let _e295 = a0_;
    let _e297 = b0_;
    let _e299 = lights;
    let _e300 = mist;
    let _e301 = dark;
    return vec4<f32>(_e294.x, _e294.y, _e294.z, mix(_e295.w, _e297.w, max(_e299, (_e300 * _e301))));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
