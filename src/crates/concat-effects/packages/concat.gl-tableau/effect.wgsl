// SPDX-License-Identifier: MIT
// Tableau from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_folds: f32 = 6f;

const glt_shading: f32 = 0.7f;

const glt_hitch: f32 = 0.6f;

const glt_PI: f32 = 3.1415927f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_edgeX(y: f32, c: vec2<f32>, k: f32, q: f32) -> f32 {
    var y_1: f32;
    var c_1: vec2<f32>;
    var k_1: f32;
    var q_1: f32;
    var t: f32;
    var r: f32;
    var local: f32;

    y_1 = y;
    c_1 = c;
    k_1 = k;
    q_1 = q;
    let _e15 = y_1;
    let _e16 = c_1;
    if (_e15 >= _e16.y) {
        {
            let _e20 = y_1;
            let _e23 = c_1;
            t = clamp(((1f - _e20) / max((1f - _e23.y), 0.0001f)), 0f, 1f);
            let _e35 = c_1;
            let _e40 = t;
            let _e42 = q_1;
            let _e48 = q_1;
            return (0.5f - ((0.5f - _e35.x) * pow(max((1f - pow((1f - _e40), _e42)), 0f), (1f / _e48))));
        }
    }
    let _e53 = y_1;
    let _e54 = c_1;
    let _e59 = k_1;
    let _e62 = k_1;
    r = (((_e53 / max(_e54.y, 0.0001f)) - _e59) / (1f - _e62));
    let _e66 = c_1;
    let _e68 = r;
    if (_e68 >= 0f) {
        let _e71 = r;
        local = sqrt(_e71);
    } else {
        let _e73 = r;
        local = -(sqrt(-(_e73)));
    }
    let _e78 = local;
    return (_e66.x * _e78);
}

fn glt_edgeY(x: f32, c_2: vec2<f32>, k_2: f32, q_2: f32) -> f32 {
    var x_1: f32;
    var c_3: vec2<f32>;
    var k_3: f32;
    var q_3: f32;
    var b: f32;
    var r_1: f32;

    x_1 = x;
    c_3 = c_2;
    k_3 = k_2;
    q_3 = q_2;
    let _e15 = x_1;
    let _e16 = c_3;
    if (_e15 >= _e16.x) {
        {
            let _e20 = x_1;
            let _e23 = c_3;
            b = clamp(((0.5f - _e20) / max((0.5f - _e23.x), 0.0001f)), 0f, 1f);
            let _e35 = c_3;
            let _e40 = b;
            let _e41 = q_3;
            let _e47 = q_3;
            return (1f - ((1f - _e35.y) * (1f - pow(max((1f - pow(_e40, _e41)), 0f), (1f / _e47)))));
        }
    }
    let _e53 = x_1;
    let _e54 = c_3;
    r_1 = (_e53 / _e54.x);
    let _e58 = c_3;
    let _e60 = k_3;
    let _e62 = k_3;
    let _e64 = r_1;
    let _e66 = r_1;
    return (_e58.y * (_e60 + (((1f - _e62) * _e64) * _e66)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var p_4: f32;
    var G: f32;
    var f: f32;
    var fly: f32;
    var k_4: f32;
    var lift: f32;
    var bunch: f32;
    var c_4: vec2<f32>;
    var q_4: f32;
    var right: f32;
    var x_2: f32;
    var y_2: f32;
    var e: f32;
    var dx: f32;
    var dy: f32;
    var d: f32;
    var w: f32;
    var inside: f32;
    var span: f32;
    var u: f32;
    var hem: f32;
    var v: f32;
    var n: f32;
    var a: f32;
    var squeeze: f32;
    var amp: f32;
    var su: f32;
    var from_: vec4<f32>;
    var slope: f32;
    var tilt: f32;
    var nrm: vec3<f32>;
    var L: vec3<f32> = vec3<f32>(-0.28745553f, 0.49278095f, 0.8213015f);
    var diffuse: f32;
    var sheen: f32;
    var crease: f32;
    var edge: f32;
    var light: f32;
    var to: vec4<f32>;
    var shadow: f32;

    uv_1 = uv;
    let _e9 = glt_progress;
    p_4 = _e9;
    let _e13 = p_4;
    G = smoothstep(0f, 0.62f, _e13);
    let _e16 = p_4;
    f = clamp(((_e16 - 0.42f) / 0.58f), 0f, 1f);
    let _e25 = f;
    let _e26 = f;
    let _e30 = f;
    fly = ((_e25 * _e26) * (3f - (2f * _e30)));
    let _e36 = fly;
    k_4 = (0.7f * _e36);
    let _e40 = k_4;
    let _e43 = f;
    let _e45 = f;
    lift = (((1.08f - (_e40 * glt_hitch)) * _e43) * _e45);
    let _e49 = glt_ratio;
    bunch = clamp((0.2f / _e49), 0.1f, 0.18f);
    let _e57 = bunch;
    let _e59 = G;
    let _e64 = G;
    c_4 = vec2<f32>((0.5f - ((0.5f - _e57) * _e59)), (glt_hitch * smoothstep(0f, 0.8f, _e64)));
    let _e73 = G;
    q_4 = mix(0.6f, 2f, smoothstep(0f, 0.7f, _e73));
    let _e78 = uv_1;
    right = step(0.5f, _e78.x);
    let _e82 = uv_1;
    let _e85 = uv_1;
    let _e88 = right;
    x_2 = mix(_e82.x, (1f - _e85.x), _e88);
    let _e91 = uv_1;
    let _e93 = lift;
    y_2 = (_e91.y - _e93);
    let _e96 = y_2;
    let _e97 = c_4;
    let _e98 = k_4;
    let _e99 = q_4;
    let _e100 = glt_edgeX(_e96, _e97, _e98, _e99);
    e = _e100;
    let _e102 = e;
    let _e103 = x_2;
    let _e105 = glt_ratio;
    dx = ((_e102 - _e103) * _e105);
    let _e108 = y_2;
    let _e109 = x_2;
    let _e110 = c_4;
    let _e111 = k_4;
    let _e112 = q_4;
    let _e113 = glt_edgeY(_e109, _e110, _e111, _e112);
    dy = (_e108 - _e113);
    let _e116 = dx;
    let _e117 = dy;
    let _e120 = dx;
    let _e121 = dy;
    d = ((_e116 * abs(_e117)) / max(length(vec2<f32>(_e120, _e121)), 0.000001f));
    let _e129 = G;
    w = ((0.002f * _e129) + 0.0001f);
    let _e135 = d;
    let _e136 = w;
    inside = clamp((1f + (_e135 / _e136)), 0f, 1f);
    let _e143 = c_4;
    let _e145 = e;
    let _e146 = c_4;
    let _e148 = y_2;
    span = mix(_e143.x, _e145, step(_e146.y, _e148));
    let _e152 = x_2;
    let _e153 = span;
    u = clamp((_e152 / max(_e153, 0.0001f)), 0f, 1f);
    let _e161 = c_4;
    let _e163 = u;
    let _e164 = u;
    let _e167 = k_4;
    hem = (_e161.y * mix((_e163 * _e164), 1f, _e167));
    let _e172 = y_2;
    let _e175 = hem;
    v = clamp(((1f - _e172) / max((1f - _e175), 0.0001f)), 0f, 1f);
    let _e185 = glt_ratio;
    n = max(2f, floor(((glt_folds * min(_e185, 1f)) + 0.5f)));
    let _e197 = n;
    let _e199 = u;
    let _e202 = n;
    let _e204 = u;
    a = (((6.2831855f * _e197) * _e199) + (0.7f * sin(((((glt_PI * _e202) * _e204) * 0.73f) + 1.3f))));
    let _e216 = span;
    squeeze = (1f - (2f * _e216));
    let _e220 = G;
    let _e223 = squeeze;
    let _e228 = n;
    let _e230 = u;
    amp = ((_e220 * mix(0.3f, 0.95f, _e223)) * (0.8f + (0.2f * sin(((((glt_PI * _e228) * _e230) * 0.41f) + 0.4f)))));
    let _e241 = u;
    let _e242 = amp;
    let _e243 = a;
    let _e249 = n;
    su = clamp((_e241 + ((_e242 * sin(_e243)) / (6.2831855f * _e249))), 0f, 1f);
    let _e258 = su;
    let _e262 = su;
    let _e265 = right;
    let _e268 = v;
    let _e271 = glt_getFromColor(vec2<f32>(mix((0.5f * _e258), (1f - (0.5f * _e262)), _e265), (1f - _e268)));
    from_ = _e271;
    let _e274 = amp;
    let _e276 = a;
    slope = ((2.2f * _e274) * cos(_e276));
    let _e281 = G;
    let _e283 = v;
    let _e285 = v;
    let _e289 = u;
    tilt = ((((1.1f * _e281) * _e283) * _e285) * (0.3f + (0.7f * _e289)));
    let _e294 = slope;
    let _e296 = tilt;
    nrm = normalize(vec3<f32>(-(_e294), -(_e296), 1f));
    let _e313 = nrm;
    let _e314 = L;
    let _e318 = L;
    diffuse = (max(dot(_e313, _e314), 0f) / _e318.z);
    let _e322 = nrm;
    let _e323 = L;
    sheen = pow(max(dot(_e322, normalize((_e323 + vec3<f32>(0f, 0f, 1f)))), 0f), 10f);
    let _e338 = a;
    crease = (0.5f + (0.5f * sin(_e338)));
    let _e343 = d;
    edge = exp((-(max(_e343, 0f)) * 70f));
    let _e351 = diffuse;
    let _e354 = crease;
    let _e356 = crease;
    let _e358 = amp;
    let _e364 = squeeze;
    let _e366 = v;
    let _e368 = G;
    let _e374 = edge;
    let _e379 = sheen;
    let _e381 = amp;
    light = ((((_e351 * (1f - (((0.5f * _e354) * _e356) * _e358))) * (1f - (((0.3f * _e364) * _e366) * _e368))) * (1f - (0.3f * _e374))) + ((0.22f * _e379) * _e381));
    let _e385 = from_;
    let _e387 = from_;
    let _e390 = light;
    let _e393 = G;
    let _e397 = (_e387.xyz * mix(1f, _e390, (glt_shading * smoothstep(0f, 0.25f, _e393))));
    from_.x = _e397.x;
    from_.y = _e397.y;
    from_.z = _e397.z;
    let _e404 = uv_1;
    let _e405 = glt_getToColor(_e404);
    to = _e405;
    let _e410 = d;
    let _e419 = G;
    let _e422 = fly;
    shadow = (((0.35f * exp((max(-(_e410), 0f) * -30f))) * _e419) * (1f - _e422));
    let _e426 = to;
    let _e428 = to;
    let _e431 = shadow;
    let _e433 = (_e428.xyz * (1f - _e431));
    to.x = _e433.x;
    to.y = _e433.y;
    to.z = _e433.z;
    let _e440 = to;
    let _e441 = from_;
    let _e442 = inside;
    return mix(_e440, _e441, vec4(_e442));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
