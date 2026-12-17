// SPDX-License-Identifier: MIT
// PetalGust from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_density: f32 = 0.7f;

const glt_flutter: f32 = 0.6f;

const glt_petalColor: vec4<f32> = vec4<f32>(1f, 0.76f, 0.84f, 1f);

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_pgHash(p_4: vec2<f32>) -> f32 {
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

fn glt_pgNoise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e8 = p_7;
    i = floor(_e8);
    let _e11 = p_7;
    let _e12 = i;
    f = (_e11 - _e12);
    let _e15 = f;
    let _e16 = f;
    let _e20 = f;
    f = ((_e15 * _e16) * (vec2(3f) - (2f * _e20)));
    let _e25 = i;
    let _e26 = glt_pgHash(_e25);
    let _e27 = i;
    let _e32 = glt_pgHash((_e27 + vec2<f32>(1f, 0f)));
    let _e33 = f;
    let _e36 = i;
    let _e41 = glt_pgHash((_e36 + vec2<f32>(0f, 1f)));
    let _e42 = i;
    let _e47 = glt_pgHash((_e42 + vec2<f32>(1f, 1f)));
    let _e48 = f;
    let _e51 = f;
    return mix(mix(_e26, _e32, _e33.x), mix(_e41, _e47, _e48.x), _e51.y);
}

fn glt_pgFront(t: f32) -> f32 {
    var t_1: f32;

    t_1 = t;
    let _e11 = t_1;
    let _e12 = t_1;
    let _e13 = t_1;
    let _e17 = t_1;
    return (-0.42f + (1.74f * mix(_e11, ((_e12 * _e13) * (3f - (2f * _e17))), 0.25f)));
}

fn glt_pgGust(x: f32, y: f32, t_2: f32) -> f32 {
    var x_1: f32;
    var y_1: f32;
    var t_3: f32;
    var d: f32;
    var env: f32;

    x_1 = x;
    y_1 = y;
    t_3 = t_2;
    let _e12 = x_1;
    let _e13 = t_3;
    let _e14 = glt_pgFront(_e13);
    let _e19 = y_1;
    let _e22 = t_3;
    d = (((_e12 - _e14) - 0.04f) - (0.06f * sin(((_e19 * 4f) + (_e22 * 5f)))));
    let _e32 = t_3;
    let _e37 = t_3;
    env = (smoothstep(0f, 0.1f, _e32) * (1f - smoothstep(0.9f, 1f, _e37)));
    let _e42 = env;
    let _e48 = d;
    let _e51 = d;
    return (_e42 * (1f - smoothstep(0.1f, mix(0.28f, 0.4f, step(0f, _e48)), abs(_e51))));
}

fn glt_pgPetal(d_1: vec2<f32>, flip: f32, soft: f32) -> f32 {
    var d_2: vec2<f32>;
    var flip_1: f32;
    var soft_1: f32;
    var e: f32;
    var notch: f32;

    d_2 = d_1;
    flip_1 = flip;
    soft_1 = soft;
    let _e13 = d_2;
    let _e15 = flip_1;
    d_2.y = (_e13.y / max(abs(_e15), 0.3f));
    let _e20 = d_2;
    e = (length((_e20 * vec2<f32>(1f, 1.75f))) - 1f);
    let _e29 = d_2;
    notch = (length((_e29 - vec2<f32>(1.12f, 0f))) - 0.3f);
    let _e39 = soft_1;
    let _e41 = soft_1;
    let _e42 = e;
    let _e43 = notch;
    return (1f - smoothstep(-(_e39), _e41, max(_e42, -(_e43))));
}

fn glt_pgLayer(q: vec2<f32>, t_4: f32, cell: f32, speed: f32, soft_2: f32, tilt: f32, seed: f32) -> vec3<f32> {
    var q_1: vec2<f32>;
    var t_5: f32;
    var cell_1: f32;
    var speed_1: f32;
    var soft_3: f32;
    var tilt_1: f32;
    var seed_1: f32;
    var drift: vec2<f32>;
    var lat: mat2x2<f32>;
    var inv: mat2x2<f32>;
    var g: vec2<f32>;
    var id0_: vec2<f32>;
    var best: vec3<f32> = vec3(0f);
    var j: i32 = 0i;
    var i_1: i32;
    var id: vec2<f32>;
    var hid: vec2<f32>;
    var h: f32;
    var h2_: f32;
    var h3_: f32;
    var k: vec2<f32>;
    var cp: vec2<f32>;
    var s: f32;
    var ph: f32;
    var c: vec2<f32>;
    var a: f32;
    var rot: mat2x2<f32>;
    var flip_2: f32;
    var r: f32;
    var l: vec2<f32>;
    var dk: vec2<f32>;
    var win: f32;
    var cov: f32;
    var sh: f32;
    var shade: f32;

    q_1 = q;
    t_5 = t_4;
    cell_1 = cell;
    speed_1 = speed;
    soft_3 = soft_2;
    tilt_1 = tilt;
    seed_1 = seed;
    let _e20 = t_5;
    let _e21 = speed_1;
    let _e23 = glt_ratio;
    let _e27 = t_5;
    let _e29 = speed_1;
    drift = vec2<f32>(((_e20 * _e21) * _e23), ((-0.1f * _e27) * _e29));
    let _e33 = tilt_1;
    let _e35 = tilt_1;
    let _e37 = tilt_1;
    let _e40 = tilt_1;
    lat = mat2x2<f32>(vec2<f32>(cos(_e33), sin(_e35)), vec2<f32>(-(sin(_e37)), cos(_e40)));
    let _e46 = tilt_1;
    let _e48 = tilt_1;
    let _e51 = tilt_1;
    let _e53 = tilt_1;
    inv = mat2x2<f32>(vec2<f32>(cos(_e46), -(sin(_e48))), vec2<f32>(sin(_e51), cos(_e53)));
    let _e59 = lat;
    let _e60 = q_1;
    let _e61 = drift;
    let _e64 = cell_1;
    g = ((_e59 * (_e60 - _e61)) / vec2(_e64));
    let _e69 = g;
    let _e72 = g;
    let _e76 = t_5;
    let _e80 = seed_1;
    g.y = (_e69.y + (0.35f * sin((((_e72.x * 0.3f) + (_e76 * 6f)) + _e80))));
    let _e85 = g;
    id0_ = floor((_e85 - vec2(0.5f)));
    loop {
        let _e96 = j;
        if !((_e96 <= 1i)) {
            break;
        }
        {
            i_1 = 0i;
            loop {
                let _e105 = i_1;
                if !((_e105 <= 1i)) {
                    break;
                }
                {
                    let _e112 = id0_;
                    let _e113 = i_1;
                    let _e115 = j;
                    id = (_e112 + vec2<f32>(f32(_e113), f32(_e115)));
                    let _e120 = id;
                    let _e122 = vec2(289f);
                    let _e127 = seed_1;
                    hid = ((_e120 - (floor((_e120 / _e122)) * _e122)) + vec2(_e127));
                    let _e131 = hid;
                    let _e132 = glt_pgHash(_e131);
                    h = _e132;
                    let _e134 = hid;
                    let _e138 = glt_pgHash((_e134 + vec2(4.7f)));
                    h2_ = _e138;
                    let _e140 = hid;
                    let _e144 = glt_pgHash((_e140 + vec2(9.1f)));
                    h3_ = _e144;
                    let _e146 = id;
                    k = (_e146 + vec2(0.5f));
                    let _e151 = inv;
                    let _e152 = k;
                    let _e154 = k;
                    let _e157 = k;
                    let _e161 = t_5;
                    let _e165 = seed_1;
                    let _e172 = cell_1;
                    let _e174 = drift;
                    cp = (((_e151 * vec2<f32>(_e152.x, (_e154.y - (0.35f * sin((((_e157.x * 0.3f) + (_e161 * 6f)) + _e165)))))) * _e172) + _e174);
                    let _e178 = h3_;
                    let _e181 = h3_;
                    let _e188 = cp;
                    let _e190 = glt_ratio;
                    let _e192 = cp;
                    let _e194 = t_5;
                    let _e195 = glt_pgGust((_e188.x / _e190), _e192.y, _e194);
                    s = smoothstep((0.8f * _e178), ((0.8f * _e181) + 0.25f), (0.875f * _e195));
                    let _e199 = s;
                    if (_e199 <= 0f) {
                        continue;
                    }
                    let _e202 = h;
                    let _e205 = t_5;
                    let _e208 = h2_;
                    ph = ((_e202 * 6.283f) + ((_e205 * (10f + (14f * _e208))) * 1f));
                    let _e218 = k;
                    let _e219 = h2_;
                    let _e222 = h;
                    let _e230 = ph;
                    let _e236 = ph;
                    c = ((_e218 + (vec2<f32>((_e219 - 0.5f), (_e222 - 0.5f)) * 0.14f)) + (glt_flutter * vec2<f32>((0.03f * sin((_e230 * 0.7f))), (0.05f * sin(_e236)))));
                    let _e243 = h2_;
                    let _e246 = ph;
                    a = ((_e243 * 6.283f) + ((_e246 * 0.5f) * glt_flutter));
                    let _e252 = a;
                    let _e254 = a;
                    let _e256 = a;
                    let _e259 = a;
                    rot = mat2x2<f32>(vec2<f32>(cos(_e252), sin(_e254)), vec2<f32>(-(sin(_e256)), cos(_e259)));
                    let _e266 = ph;
                    let _e269 = h;
                    flip_2 = mix(1f, cos(((_e266 * 0.8f) + (_e269 * 3f))), glt_flutter);
                    let _e277 = s;
                    r = (0.4f * _e277);
                    let _e280 = rot;
                    let _e281 = g;
                    let _e282 = c;
                    let _e285 = r;
                    l = ((_e280 * (_e281 - _e282)) / vec2(_e285));
                    let _e289 = g;
                    let _e290 = k;
                    dk = abs((_e289 - _e290));
                    let _e297 = dk;
                    let _e299 = dk;
                    win = (1f - smoothstep(0.4f, 0.5f, max(_e297.x, _e299.y)));
                    let _e305 = win;
                    let _e306 = l;
                    let _e307 = flip_2;
                    let _e308 = soft_3;
                    let _e309 = glt_pgPetal(_e306, _e307, _e308);
                    cov = (_e305 * _e309);
                    let _e312 = win;
                    let _e313 = rot;
                    let _e314 = g;
                    let _e315 = c;
                    let _e323 = r;
                    let _e326 = flip_2;
                    let _e328 = glt_pgPetal(((_e313 * ((_e314 - _e315) - vec2<f32>(0.1f, -0.15f))) / vec2(_e323)), _e326, 0.5f);
                    sh = (_e312 * _e328);
                    let _e333 = h3_;
                    let _e339 = flip_2;
                    let _e343 = l;
                    let _e354 = l;
                    shade = ((((0.9f + (0.1f * (_e333 - 0.5f))) + (0.08f * _e339)) - (0.2f * clamp((-(_e343.x) - 0.1f), 0f, 1f))) + (0.06f * clamp(_e354.x, 0f, 1f)));
                    let _e362 = cov;
                    let _e363 = best;
                    if (_e362 > _e363.x) {
                        let _e366 = best;
                        let _e368 = cov;
                        let _e369 = shade;
                        let _e370 = vec2<f32>(_e368, _e369);
                        best.x = _e370.x;
                        best.y = _e370.y;
                    }
                    let _e376 = best;
                    let _e378 = sh;
                    best.z = max(_e376.z, _e378);
                }
                continuing {
                    let _e109 = i_1;
                    i_1 = (_e109 + 1i);
                }
            }
        }
        continuing {
            let _e100 = j;
            j = (_e100 + 1i);
        }
    }
    let _e380 = best;
    return _e380;
}

fn glt_pgTint(shade_1: f32) -> vec3<f32> {
    var shade_2: f32;
    var pc: vec3<f32> = vec3<f32>(1f, 0.76f, 0.84f);

    shade_2 = shade_1;
    let _e15 = pc;
    let _e16 = shade_2;
    let _e20 = pc;
    let _e23 = shade_2;
    return clamp(((_e15 * _e16) * mix(vec3(1f), _e20, vec3(clamp((2f * (1f - _e23)), 0f, 1f)))), vec3(0f), vec3(1f));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var q_2: vec2<f32>;
    var t_6: f32;
    var sc: f32;
    var edge: f32;
    var m: f32;
    var base: vec4<f32>;
    var far: vec3<f32>;
    var mid: vec3<f32>;
    var near: vec3<f32>;
    var pm: vec3<f32>;
    var a_1: f32;
    var fa: f32;
    var ma: f32;
    var na: f32;

    uv_1 = uv;
    let _e8 = uv_1;
    let _e10 = glt_ratio;
    let _e12 = uv_1;
    q_2 = vec2<f32>((_e8.x * _e10), _e12.y);
    let _e16 = glt_progress;
    t_6 = _e16;
    let _e18 = glt_ratio;
    sc = sqrt(min(_e18, 1f));
    let _e23 = uv_1;
    let _e26 = q_2;
    let _e34 = glt_pgNoise(((_e26 * vec2<f32>(1.2f, 4f)) + vec2(3f)));
    let _e40 = q_2;
    let _e45 = glt_pgNoise((_e40 * vec2<f32>(5f, 14f)));
    let _e51 = uv_1;
    let _e55 = t_6;
    edge = (((_e23.x + (0.16f * (_e34 - 0.5f))) + (0.05f * (_e45 - 0.5f))) + (0.06f * sin(((_e51.y * 4f) + (_e55 * 5f)))));
    let _e67 = edge;
    let _e68 = t_6;
    let _e69 = glt_pgFront(_e68);
    m = (1f - smoothstep(-0.01f, 0.01f, (_e67 - _e69)));
    let _e74 = uv_1;
    let _e75 = glt_getFromColor(_e74);
    let _e76 = uv_1;
    let _e77 = glt_getToColor(_e76);
    let _e78 = m;
    base = mix(_e75, _e77, vec4(_e78));
    let _e82 = q_2;
    let _e83 = t_6;
    let _e85 = sc;
    let _e91 = glt_pgLayer(_e82, _e83, (0.035f * _e85), 1.7f, 0.18f, 0.5f, 1f);
    far = _e91;
    let _e93 = q_2;
    let _e94 = t_6;
    let _e96 = sc;
    let _e103 = glt_pgLayer(_e93, _e94, (0.065f * _e96), 2.3f, 0.1f, -0.35f, 21f);
    mid = _e103;
    let _e105 = q_2;
    let _e106 = t_6;
    let _e108 = sc;
    let _e114 = glt_pgLayer(_e105, _e106, (0.12f * _e108), 3.1f, 0.22f, 0.2f, 47f);
    near = _e114;
    let _e116 = base;
    let _e118 = base;
    let _e124 = uv_1;
    let _e126 = uv_1;
    let _e128 = t_6;
    let _e129 = glt_pgGust(_e124.x, _e126.y, _e128);
    let _e133 = mid;
    let _e135 = near;
    let _e140 = (_e118.xyz * ((1f - (0.084f * _e129)) - (0.18f * max(_e133.z, _e135.z))));
    base.x = _e140.x;
    base.y = _e140.y;
    base.z = _e140.z;
    let _e147 = base;
    let _e149 = base;
    pm = (_e147.xyz * _e149.w);
    let _e153 = base;
    a_1 = _e153.w;
    let _e156 = far;
    fa = ((_e156.x * 0.85f) * 1f);
    let _e167 = pm;
    let _e168 = far;
    let _e172 = glt_pgTint((_e168.y * 0.9f));
    let _e173 = fa;
    pm = mix(_e167, _e172, vec3(_e173));
    let _e176 = fa;
    let _e177 = a_1;
    let _e179 = fa;
    a_1 = (_e176 + (_e177 * (1f - _e179)));
    let _e183 = mid;
    ma = (_e183.x * 1f);
    let _e192 = pm;
    let _e193 = mid;
    let _e195 = glt_pgTint(_e193.y);
    let _e196 = ma;
    pm = mix(_e192, _e195, vec3(_e196));
    let _e199 = ma;
    let _e200 = a_1;
    let _e202 = ma;
    a_1 = (_e199 + (_e200 * (1f - _e202)));
    let _e206 = near;
    na = (_e206.x * 1f);
    let _e215 = pm;
    let _e216 = near;
    let _e220 = glt_pgTint((_e216.y * 1.03f));
    let _e221 = na;
    pm = mix(_e215, _e220, vec3(_e221));
    let _e224 = na;
    let _e225 = a_1;
    let _e227 = na;
    a_1 = (_e224 + (_e225 * (1f - _e227)));
    let _e231 = pm;
    let _e232 = a_1;
    let _e236 = (_e231 / vec3(max(_e232, 0.0001f)));
    let _e237 = a_1;
    return vec4<f32>(_e236.x, _e236.y, _e236.z, _e237);
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
