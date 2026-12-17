// SPDX-License-Identifier: MIT
// ImpactFrames from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_ink: vec4<f32> = vec4<f32>(0.04f, 0.03f, 0.07f, 1f);

const glt_paper: vec4<f32> = vec4<f32>(0.98f, 0.97f, 0.94f, 1f);

const glt_accent: vec4<f32> = vec4<f32>(0.95f, 0.1f, 0.16f, 1f);

const glt_threshold: f32 = 0.5f;

const glt_scratches: f32 = 1f;

const glt_zoom: f32 = 0.28f;

const glt_TAU: f32 = 6.2831855f;

const glt_TAPS: i32 = 12i;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash(n: f32) -> f32 {
    var n_1: f32;

    n_1 = n;
    let _e13 = n_1;
    n_1 = fract((_e13 * 0.1031f));
    let _e17 = n_1;
    let _e18 = n_1;
    n_1 = (_e17 * (_e18 + 33.33f));
    let _e22 = n_1;
    let _e23 = n_1;
    let _e24 = n_1;
    n_1 = (_e22 * (_e23 + _e24));
    let _e27 = n_1;
    return fract(_e27);
}

fn glt_lum(c: vec3<f32>) -> f32 {
    var c_1: vec3<f32>;

    c_1 = c;
    let _e13 = c_1;
    return dot(_e13, vec3<f32>(0.299f, 0.587f, 0.114f));
}

fn glt_mirror(v: vec2<f32>) -> vec2<f32> {
    var v_1: vec2<f32>;

    v_1 = v;
    let _e15 = v_1;
    let _e17 = vec2(2f);
    return (vec2(1f) - abs((vec2(1f) - (_e15 - (floor((_e15 / _e17)) * _e17)))));
}

fn glt_strand(a: f32, n_2: f32, seed: f32) -> f32 {
    var a_1: f32;
    var n_3: f32;
    var seed_1: f32;
    var x: f32;
    var i: f32;
    var lo: f32;
    var hi: f32;

    a_1 = a;
    n_3 = n_2;
    seed_1 = seed;
    let _e17 = a_1;
    let _e19 = n_3;
    x = (fract(_e17) * _e19);
    let _e22 = x;
    i = floor(_e22);
    let _e25 = i;
    let _e26 = n_3;
    let _e31 = seed_1;
    let _e33 = glt_hash(((_e25 - (floor((_e25 / _e26)) * _e26)) + _e31));
    lo = _e33;
    let _e35 = i;
    let _e37 = (_e35 + 1f);
    let _e38 = n_3;
    let _e43 = seed_1;
    let _e45 = glt_hash(((_e37 - (floor((_e37 / _e38)) * _e38)) + _e43));
    hi = _e45;
    let _e47 = lo;
    let _e48 = hi;
    let _e51 = x;
    let _e52 = i;
    return mix(_e47, _e48, smoothstep(0.3f, 0.7f, (_e51 - _e52)));
}

fn glt_fine(r: f32, n_4: f32) -> f32 {
    var r_1: f32;
    var n_5: f32;

    r_1 = r;
    n_5 = n_4;
    let _e17 = r_1;
    let _e19 = n_5;
    return smoothstep(0.004f, 0.016f, ((glt_TAU * _e17) / _e19));
}

fn glt_jag(a_2: f32, r_2: f32) -> f32 {
    var a_3: f32;
    var r_3: f32;
    var spike: f32;

    a_3 = a_2;
    r_3 = r_2;
    let _e15 = a_3;
    let _e18 = glt_strand(_e15, 23f, 23f);
    spike = _e18;
    let _e22 = spike;
    let _e24 = spike;
    let _e29 = a_3;
    let _e32 = glt_strand(_e29, 53f, 5f);
    let _e34 = r_3;
    let _e36 = glt_fine(_e34, 53f);
    let _e41 = a_3;
    let _e44 = glt_strand(_e41, 190f, 11f);
    let _e46 = r_3;
    let _e48 = glt_fine(_e46, 190f);
    return (((0.75f + ((0.6f * _e22) * _e24)) + mix(0.15f, (0.35f * _e32), _e36)) + mix(0.12f, (0.3f * _e44), _e48));
}

fn glt_star(r_4: f32, R: f32, j: f32, slope: f32) -> f32 {
    var r_5: f32;
    var R_1: f32;
    var j_1: f32;
    var slope_1: f32;
    var d: f32;

    r_5 = r_4;
    R_1 = R;
    j_1 = j;
    slope_1 = slope;
    let _e19 = R_1;
    let _e20 = j_1;
    let _e22 = r_5;
    let _e25 = R_1;
    let _e26 = R_1;
    let _e28 = slope_1;
    let _e30 = slope_1;
    d = (((_e19 * _e20) - _e22) / sqrt((1f + (((_e25 * _e26) * _e28) * _e30))));
    let _e39 = d;
    let _e43 = R_1;
    return (smoothstep(-0.0015f, 0.0015f, _e39) * smoothstep(0f, 0.004f, _e43));
}

fn glt_localLum(q: vec2<f32>, k: vec2<f32>, incoming: bool) -> f32 {
    var q_1: vec2<f32>;
    var k_1: vec2<f32>;
    var incoming_1: bool;
    var s: vec2<f32> = vec2(0f);
    var i_1: i32 = 0i;
    var t: f32;
    var o: vec2<f32>;
    var st: vec2<f32>;
    var local: vec4<f32>;
    var c_2: vec4<f32>;

    q_1 = q;
    k_1 = k;
    incoming_1 = incoming;
    loop {
        let _e22 = i_1;
        if !((_e22 < glt_TAPS)) {
            break;
        }
        {
            let _e29 = i_1;
            t = (2.39996f * f32(_e29));
            let _e34 = i_1;
            let _e43 = t;
            let _e45 = t;
            o = ((0.16f * sqrt(((f32(_e34) + 0.5f) / 12f))) * vec2<f32>(cos(_e43), sin(_e45)));
            let _e50 = q_1;
            let _e51 = o;
            let _e53 = k_1;
            let _e58 = glt_mirror((((_e50 + _e51) / _e53) + vec2(0.5f)));
            st = _e58;
            let _e60 = incoming_1;
            if _e60 {
                let _e61 = st;
                let _e62 = glt_getToColor(_e61);
                local = _e62;
            } else {
                let _e63 = st;
                let _e64 = glt_getFromColor(_e63);
                local = _e64;
            }
            let _e66 = local;
            c_2 = _e66;
            let _e68 = s;
            let _e69 = c_2;
            let _e71 = glt_lum(_e69.xyz);
            let _e74 = c_2;
            s = (_e68 + (vec2<f32>(_e71, 1f) * _e74.w));
        }
        continuing {
            let _e25 = i_1;
            i_1 = (_e25 + 1i);
        }
    }
    let _e78 = s;
    let _e80 = s;
    return (_e78.x / max(_e80.y, 0.0001f));
}

fn glt_drawing(c_3: vec4<f32>, around: f32, rough: f32, dark: vec4<f32>, light: vec4<f32>) -> vec4<f32> {
    var c_4: vec4<f32>;
    var around_1: f32;
    var rough_1: f32;
    var dark_1: vec4<f32>;
    var light_1: vec4<f32>;
    var t_1: f32;
    var x_1: f32;

    c_4 = c_3;
    around_1 = around;
    rough_1 = rough;
    dark_1 = dark;
    light_1 = light;
    let _e21 = around_1;
    t_1 = mix(glt_threshold, _e21, 0.35f);
    let _e25 = t_1;
    let _e28 = t_1;
    let _e31 = c_4;
    let _e33 = glt_lum(_e31.xyz);
    let _e35 = rough_1;
    x_1 = smoothstep((_e25 - 0.02f), (_e28 + 0.02f), (_e33 + (0.8f * _e35)));
    let _e40 = c_4;
    let _e42 = dark_1;
    let _e44 = dark_1;
    let _e48 = c_4;
    let _e50 = light_1;
    let _e52 = light_1;
    let _e56 = x_1;
    let _e58 = mix(mix(_e40.xyz, _e42.xyz, vec3(_e44.w)), mix(_e48.xyz, _e50.xyz, vec3(_e52.w)), vec3(_e56));
    let _e59 = c_4;
    return vec4<f32>(_e58.x, _e58.y, _e58.z, _e59.w);
}

fn glt_scratch(a_4: f32, r_6: f32) -> f32 {
    var a_5: f32;
    var r_7: f32;
    var seed_2: f32;
    var ray: f32;

    a_5 = a_4;
    r_7 = r_6;
    let _e16 = glt_progress;
    seed_2 = (257f * floor(((_e16 * 12f) + 0.5f)));
    let _e25 = a_5;
    let _e27 = seed_2;
    let _e28 = glt_strand(_e25, 240f, _e27);
    let _e31 = a_5;
    let _e33 = seed_2;
    let _e36 = glt_strand(_e31, 97f, (_e33 + 7f));
    let _e40 = a_5;
    let _e42 = seed_2;
    let _e45 = glt_strand(_e40, 31f, (_e42 + 3f));
    ray = (((0.45f * _e28) + (0.35f * _e36)) + (0.2f * _e45));
    let _e49 = ray;
    let _e55 = r_7;
    return ((glt_scratches * (_e49 - 0.5f)) * smoothstep(0.1f, 0.7f, _e55));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var k_2: vec2<f32>;
    var p_4: vec2<f32>;
    var R_2: f32;
    var r_8: f32;
    var a_6: f32;
    var reach: f32;
    var j_2: f32;
    var da: f32;
    var slope_2: f32;
    var inked: f32;
    var swap: f32;
    var color: f32;
    var local_1: f32;
    var rough_2: f32;
    var A: vec4<f32> = vec4(0f);
    var B: vec4<f32> = vec4(0f);
    var q_2: vec2<f32>;
    var q_3: vec2<f32>;
    var col: vec4<f32>;
    var local_2: vec4<f32>;

    uv_1 = uv;
    let _e13 = glt_ratio;
    k_2 = vec2<f32>(_e13, 1f);
    let _e17 = uv_1;
    let _e21 = k_2;
    p_4 = ((_e17 - vec2(0.5f)) * _e21);
    let _e25 = k_2;
    R_2 = (0.5f * length(_e25));
    let _e29 = p_4;
    r_8 = length(_e29);
    let _e32 = p_4;
    let _e34 = p_4;
    a_6 = (atan2(_e32.y, (_e34.x + 0.000001f)) / glt_TAU);
    let _e42 = R_2;
    reach = (1.5f * _e42);
    let _e45 = a_6;
    let _e46 = r_8;
    let _e47 = glt_jag(_e45, _e46);
    j_2 = _e47;
    let _e50 = r_8;
    da = (0.0006f / (_e50 + 0.01f));
    let _e55 = a_6;
    let _e56 = da;
    let _e58 = r_8;
    let _e59 = glt_jag((_e55 + _e56), _e58);
    let _e60 = j_2;
    slope_2 = ((_e59 - _e60) / 0.0037699114f);
    let _e68 = r_8;
    let _e69 = reach;
    let _e73 = glt_progress;
    let _e77 = j_2;
    let _e78 = slope_2;
    let _e79 = glt_star(_e68, (_e69 * (1f - smoothstep(0f, 0.28f, _e73))), _e77, _e78);
    inked = (1f - _e79);
    let _e82 = r_8;
    let _e83 = reach;
    let _e86 = glt_progress;
    let _e89 = j_2;
    let _e90 = slope_2;
    let _e91 = glt_star(_e82, (_e83 * smoothstep(0.41f, 0.6f, _e86)), _e89, _e90);
    swap = _e91;
    let _e93 = r_8;
    let _e94 = reach;
    let _e97 = glt_progress;
    let _e100 = j_2;
    let _e101 = slope_2;
    let _e102 = glt_star(_e93, (_e94 * smoothstep(0.62f, 0.95f, _e97)), _e100, _e101);
    color = _e102;
    let _e104 = inked;
    let _e107 = swap;
    let _e111 = swap;
    let _e114 = color;
    if (((_e104 > 0f) && (_e107 < 1f)) || ((_e111 > 0f) && (_e114 < 1f))) {
        let _e119 = a_6;
        let _e120 = r_8;
        let _e121 = R_2;
        let _e123 = glt_scratch(_e119, (_e120 / _e121));
        local_1 = _e123;
    } else {
        local_1 = 0f;
    }
    let _e126 = local_1;
    rough_2 = _e126;
    let _e134 = swap;
    if (_e134 < 1f) {
        {
            let _e137 = p_4;
            let _e141 = glt_progress;
            q_2 = (_e137 * (1f - (glt_zoom * smoothstep(0f, 0.5f, _e141))));
            let _e147 = q_2;
            let _e148 = k_2;
            let _e153 = glt_mirror(((_e147 / _e148) + vec2(0.5f)));
            let _e154 = glt_getFromColor(_e153);
            A = _e154;
            let _e155 = inked;
            if (_e155 > 0f) {
                let _e158 = A;
                let _e159 = A;
                let _e160 = q_2;
                let _e161 = k_2;
                let _e163 = glt_localLum(_e160, _e161, false);
                let _e164 = rough_2;
                let _e165 = glt_drawing(_e159, _e163, _e164, glt_ink, glt_paper);
                let _e166 = inked;
                A = mix(_e158, _e165, vec4(_e166));
            }
        }
    }
    let _e169 = swap;
    if (_e169 > 0f) {
        {
            let _e172 = p_4;
            let _e177 = glt_progress;
            q_3 = (_e172 * (1f - (glt_zoom * (1f - smoothstep(0.4f, 1f, _e177)))));
            let _e184 = q_3;
            let _e185 = k_2;
            let _e190 = glt_mirror(((_e184 / _e185) + vec2(0.5f)));
            let _e191 = glt_getToColor(_e190);
            B = _e191;
            let _e192 = color;
            if (_e192 < 1f) {
                let _e195 = B;
                let _e196 = q_3;
                let _e197 = k_2;
                let _e199 = glt_localLum(_e196, _e197, true);
                let _e200 = rough_2;
                let _e201 = glt_drawing(_e195, _e199, _e200, glt_accent, glt_paper);
                let _e202 = B;
                let _e203 = color;
                B = mix(_e201, _e202, vec4(_e203));
            }
        }
    }
    let _e206 = A;
    let _e208 = A;
    let _e210 = (_e206.xyz * _e208.w);
    let _e211 = A;
    let _e217 = B;
    let _e219 = B;
    let _e221 = (_e217.xyz * _e219.w);
    let _e222 = B;
    let _e228 = swap;
    col = mix(vec4<f32>(_e210.x, _e210.y, _e210.z, _e211.w), vec4<f32>(_e221.x, _e221.y, _e221.z, _e222.w), vec4(_e228));
    let _e232 = col;
    if (_e232.w > 0f) {
        let _e236 = col;
        let _e238 = col;
        let _e241 = (_e236.xyz / vec3(_e238.w));
        let _e242 = col;
        local_2 = vec4<f32>(_e241.x, _e241.y, _e241.z, _e242.w);
    } else {
        local_2 = vec4(0f);
    }
    let _e251 = local_2;
    return _e251;
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
