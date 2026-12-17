// SPDX-License-Identifier: MIT
// Flutter from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_swings: f32 = 1.5f;

const glt_sway: f32 = 0.3f;

const glt_shading: f32 = 0.7f;

const glt_PI: f32 = 3.1415927f;

const glt_EYE: vec3<f32> = vec3<f32>(0f, 0f, -2f);

const glt_TILT: f32 = 1.05f;

const glt_BANK: f32 = 0.35f;

const glt_YAW: f32 = 0.45f;

const glt_BEND: f32 = 0.07f;

const glt_DEPTH: f32 = 0.65f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_rotX(a: f32) -> mat3x3<f32> {
    var a_1: f32;
    var c: f32;
    var s: f32;

    a_1 = a;
    let _e15 = a_1;
    c = cos(_e15);
    let _e18 = a_1;
    s = sin(_e18);
    let _e25 = c;
    let _e26 = s;
    let _e28 = s;
    let _e30 = c;
    return mat3x3<f32>(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, _e25, _e26), vec3<f32>(0f, -(_e28), _e30));
}

fn glt_rotY(a_2: f32) -> mat3x3<f32> {
    var a_3: f32;
    var c_1: f32;
    var s_1: f32;

    a_3 = a_2;
    let _e15 = a_3;
    c_1 = cos(_e15);
    let _e18 = a_3;
    s_1 = sin(_e18);
    let _e21 = c_1;
    let _e23 = s_1;
    let _e28 = s_1;
    let _e30 = c_1;
    return mat3x3<f32>(vec3<f32>(_e21, 0f, -(_e23)), vec3<f32>(0f, 1f, 0f), vec3<f32>(_e28, 0f, _e30));
}

fn glt_pose(env: f32, side: f32, vel: f32) -> mat3x3<f32> {
    var env_1: f32;
    var side_1: f32;
    var vel_1: f32;

    env_1 = env;
    side_1 = side;
    vel_1 = vel;
    let _e19 = vel_1;
    let _e21 = glt_rotY((glt_YAW * _e19));
    let _e22 = env_1;
    let _e24 = glt_rotX((glt_TILT * _e22));
    let _e26 = side_1;
    let _e28 = glt_rotY((glt_BANK * _e26));
    return ((_e21 * _e24) * _e28);
}

fn glt_curl(x: f32, env_2: f32) -> vec2<f32> {
    var x_1: f32;
    var env_3: f32;
    var w: f32;
    var u: f32;
    var a_4: f32;

    x_1 = x;
    env_3 = env_2;
    let _e18 = glt_ratio;
    w = (0.5f * _e18);
    let _e21 = x_1;
    let _e22 = w;
    u = clamp((_e21 / _e22), -1f, 1f);
    let _e29 = env_3;
    let _e31 = glt_ratio;
    a_4 = ((glt_BEND * _e29) * min(_e31, 1f));
    let _e36 = a_4;
    let _e37 = u;
    let _e38 = u;
    let _e46 = a_4;
    let _e48 = u;
    let _e50 = w;
    return vec2<f32>((_e36 * ((_e37 * _e38) - 0.33333334f)), (((2f * _e46) * _e48) / _e50));
}

fn glt_onSheet(o: vec3<f32>, d: vec3<f32>, C: vec3<f32>, R: mat3x3<f32>, env_4: f32) -> vec3<f32> {
    var o_1: vec3<f32>;
    var d_1: vec3<f32>;
    var C_1: vec3<f32>;
    var R_1: mat3x3<f32>;
    var env_5: f32;
    var n: vec3<f32>;
    var dn: f32;
    var local: f32;
    var q: vec3<f32> = vec3(0f);
    var i: i32 = 0i;
    var k: f32;
    var h: vec3<f32>;

    o_1 = o;
    d_1 = d;
    C_1 = C;
    R_1 = R;
    env_5 = env_4;
    let _e25 = R_1[2];
    n = _e25;
    let _e27 = d_1;
    let _e28 = n;
    dn = dot(_e27, _e28);
    let _e31 = dn;
    if (abs(_e31) < 0.0001f) {
        local = 0.0001f;
    } else {
        let _e36 = dn;
        local = _e36;
    }
    let _e38 = local;
    dn = _e38;
    loop {
        let _e44 = i;
        if !((_e44 < 3i)) {
            break;
        }
        {
            let _e51 = C_1;
            let _e52 = n;
            let _e53 = q;
            let _e55 = env_5;
            let _e56 = glt_curl(_e53.x, _e55);
            let _e60 = o_1;
            let _e62 = n;
            let _e64 = dn;
            k = (dot(((_e51 - (_e52 * _e56.x)) - _e60), _e62) / _e64);
            let _e67 = o_1;
            let _e68 = k;
            let _e69 = d_1;
            let _e72 = C_1;
            h = ((_e67 + (_e68 * _e69)) - _e72);
            let _e75 = h;
            let _e78 = R_1[0];
            let _e80 = h;
            let _e83 = R_1[1];
            let _e85 = k;
            q = vec3<f32>(dot(_e75, _e78), dot(_e80, _e83), _e85);
        }
        continuing {
            let _e48 = i;
            i = (_e48 + 1i);
        }
    }
    let _e87 = q;
    return _e87;
}

fn glt_sheetMask(q_1: vec3<f32>, aa: vec2<f32>) -> f32 {
    var q_2: vec3<f32>;
    var aa_1: vec2<f32>;
    var e: vec2<f32>;

    q_2 = q_1;
    aa_1 = aa;
    let _e17 = q_2;
    let _e21 = glt_ratio;
    e = (abs(_e17.xy) - vec2<f32>((0.5f * _e21), 0.5f));
    let _e28 = aa_1;
    let _e31 = aa_1;
    let _e33 = e;
    let _e38 = aa_1;
    let _e41 = aa_1;
    let _e43 = e;
    let _e49 = q_2;
    return (((1f - smoothstep(-(_e28.x), _e31.x, _e33.x)) * (1f - smoothstep(-(_e38.y), _e41.y, _e43.y))) * step(0f, _e49.z));
}

fn glt_sheetColor(q_3: vec3<f32>) -> vec4<f32> {
    var q_4: vec3<f32>;

    q_4 = q_3;
    let _e15 = q_4;
    let _e17 = glt_ratio;
    let _e19 = q_4;
    let _e30 = glt_getFromColor(clamp((vec2<f32>((_e15.x / _e17), _e19.y) + vec2(0.5f)), vec2(0f), vec2(1f)));
    return _e30;
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var t: f32;
    var env_6: f32;
    var ph: f32;
    var side_2: f32;
    var vel_2: f32;
    var lift: f32 = 0.105000004f;
    var focal: f32 = 2f;
    var R1_: mat3x3<f32>;
    var drop: f32 = 0f;
    var i_1: i32 = 0i;
    var local_1: f32;
    var c_2: vec2<f32>;
    var o_2: vec3<f32>;
    var C_2: vec3<f32>;
    var R_2: mat3x3<f32>;
    var p_4: vec2<f32>;
    var d_2: vec3<f32>;
    var q_5: vec3<f32>;
    var aa_2: vec2<f32>;
    var m: f32;
    var gap: f32;
    var qs: vec3<f32>;
    var sh: f32;
    var bg: vec4<f32>;
    var img: vec4<f32>;
    var N: vec3<f32>;
    var K: vec3<f32> = vec3<f32>(-0.3577709f, 0.26832816f, -0.8944272f);
    var lit: f32;
    var spec: f32;

    uv_1 = uv;
    let _e15 = glt_progress;
    t = _e15;
    let _e19 = t;
    env_6 = smoothstep(0f, 0.4f, _e19);
    let _e27 = t;
    ph = (9.424778f * _e27);
    let _e30 = ph;
    let _e32 = env_6;
    side_2 = (sin(_e30) * _e32);
    let _e35 = ph;
    let _e37 = env_6;
    vel_2 = (cos(_e35) * _e37);
    let _e63 = glt_pose(1f, -0.000000023849761f, -1f);
    R1_ = _e63;
    loop {
        let _e69 = i_1;
        if !((_e69 < 4i)) {
            break;
        }
        {
            let _e76 = i_1;
            if (_e76 < 2i) {
                let _e81 = glt_ratio;
                local_1 = (-0.5f * _e81);
            } else {
                let _e84 = glt_ratio;
                local_1 = (0.5f * _e84);
            }
            let _e87 = local_1;
            let _e88 = i_1;
            let _e89 = f32(_e88);
            c_2 = vec2<f32>(_e87, ((_e89 - (floor((_e89 / 2f)) * 2f)) - 0.5f));
            let _e99 = R1_;
            let _e100 = c_2;
            let _e108 = R1_[2];
            let _e110 = glt_ratio;
            o_2 = ((_e99 * vec3<f32>(_e100.x, _e100.y, 0f)) - ((_e108 * glt_BEND) * min(_e110, 1f)));
            let _e116 = drop;
            let _e118 = focal;
            let _e120 = o_2;
            let _e124 = focal;
            let _e126 = o_2;
            drop = max(_e116, (((0.51f * ((_e118 + glt_DEPTH) + _e120.z)) / _e124) + _e126.y));
        }
        continuing {
            let _e73 = i_1;
            i_1 = (_e73 + 1i);
        }
    }
    let _e130 = drop;
    let _e131 = lift;
    drop = (_e130 + _e131);
    let _e133 = side_2;
    let _e135 = drop;
    let _e137 = t;
    let _e139 = t;
    let _e143 = t;
    let _e147 = lift;
    let _e148 = side_2;
    let _e150 = side_2;
    let _e154 = env_6;
    let _e157 = t;
    let _e159 = t;
    C_2 = vec3<f32>((glt_sway * _e133), ((((-(_e135) * _e137) * _e139) * (0.3f + (0.7f * _e143))) + ((_e147 * _e148) * _e150)), (glt_DEPTH * ((0.45f * _e154) + ((0.55f * _e157) * _e159))));
    let _e165 = env_6;
    let _e166 = side_2;
    let _e167 = vel_2;
    let _e168 = glt_pose(_e165, _e166, _e167);
    R_2 = _e168;
    let _e170 = uv_1;
    let _e174 = glt_ratio;
    let _e176 = uv_1;
    p_4 = vec2<f32>(((_e170.x - 0.5f) * _e174), (_e176.y - 0.5f));
    let _e182 = p_4;
    let _e183 = focal;
    d_2 = vec3<f32>(_e182.x, _e182.y, _e183);
    let _e188 = d_2;
    let _e189 = C_2;
    let _e190 = R_2;
    let _e191 = env_6;
    let _e192 = glt_onSheet(glt_EYE, _e188, _e189, _e190, _e191);
    q_5 = _e192;
    let _e196 = env_6;
    let _e199 = C_2;
    let _e201 = focal;
    let _e208 = env_6;
    aa_2 = ((0.0001f + ((0.0025f * _e196) * (1f + (_e199.z / _e201)))) * vec2<f32>(1f, (1f / cos((glt_TILT * _e208)))));
    let _e215 = q_5;
    let _e216 = aa_2;
    let _e217 = glt_sheetMask(_e215, _e216);
    m = _e217;
    let _e221 = t;
    gap = (1f - (0.7f * _e221));
    let _e225 = p_4;
    let _e230 = gap;
    let _e232 = env_6;
    let _e234 = (_e225 - ((vec2<f32>(0.07f, -0.14f) * _e230) * _e232));
    let _e235 = focal;
    let _e239 = C_2;
    let _e240 = R_2;
    let _e241 = env_6;
    let _e242 = glt_onSheet(glt_EYE, vec3<f32>(_e234.x, _e234.y, _e235), _e239, _e240, _e241);
    qs = _e242;
    let _e244 = qs;
    let _e247 = gap;
    let _e251 = glt_sheetMask(_e244, vec2((0.01f + (0.1f * _e247))));
    let _e252 = qs;
    let _e253 = glt_sheetColor(_e252);
    let _e256 = env_6;
    sh = ((_e251 * _e253.w) * _e256);
    let _e259 = uv_1;
    let _e260 = glt_getToColor(_e259);
    bg = _e260;
    let _e262 = bg;
    let _e264 = bg;
    let _e270 = sh;
    let _e273 = (_e264.xyz * (1f - (0.525f * _e270)));
    bg.x = _e273.x;
    bg.y = _e273.y;
    bg.z = _e273.z;
    let _e280 = q_5;
    let _e281 = glt_sheetColor(_e280);
    img = _e281;
    let _e283 = R_2;
    let _e284 = q_5;
    let _e286 = env_6;
    let _e287 = glt_curl(_e284.x, _e286);
    N = normalize((_e283 * vec3<f32>(-(_e287.y), 0f, -1f)));
    let _e309 = N;
    let _e310 = K;
    let _e314 = K;
    lit = min((max(dot(_e309, _e310), 0f) / -(_e314.z)), 1f);
    let _e321 = N;
    let _e322 = K;
    let _e323 = d_2;
    spec = pow(max(dot(_e321, normalize((_e322 + normalize(-(_e323))))), 0f), 30f);
    let _e334 = img;
    let _e336 = img;
    let _e339 = lit;
    let _e340 = env_6;
    let _e347 = env_6;
    let _e349 = spec;
    let _e355 = min(((_e336.xyz * mix(1f, _e339, (glt_shading * _e340))) + vec3(((0.21000001f * _e347) * _e349))), vec3(1f));
    img.x = _e355.x;
    img.y = _e355.y;
    img.z = _e355.z;
    let _e362 = bg;
    let _e363 = img;
    let _e364 = m;
    return mix(_e362, _e363, vec4(_e364));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
