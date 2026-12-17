// SPDX-License-Identifier: MIT
// Physarum from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_originX: f32 = 0.18f;

const glt_originY: f32 = 0.25f;

const glt_density: f32 = 4f;

const glt_moldColor: vec4<f32> = vec4<f32>(1f, 0.84f, 0.22f, 1f);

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
    let _e9 = p_5;
    p3_ = fract((vec3<f32>(_e9.xyx) * 0.1031f));
    let _e16 = p3_;
    let _e17 = p3_;
    let _e18 = p3_;
    p3_ = (_e16 + vec3(dot(_e17, (_e18.yzx + vec3(33.33f)))));
    let _e26 = p3_;
    let _e28 = p3_;
    let _e31 = p3_;
    return fract(((_e26.x + _e28.y) * _e31.z));
}

fn glt_noise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;

    p_7 = p_6;
    let _e9 = p_7;
    i = floor(_e9);
    let _e12 = p_7;
    let _e13 = i;
    f = (_e12 - _e13);
    let _e16 = f;
    let _e17 = f;
    let _e21 = f;
    f = ((_e16 * _e17) * (vec2(3f) - (2f * _e21)));
    let _e26 = i;
    let _e27 = glt_hash(_e26);
    let _e28 = i;
    let _e33 = glt_hash((_e28 + vec2<f32>(1f, 0f)));
    let _e34 = f;
    let _e37 = i;
    let _e42 = glt_hash((_e37 + vec2<f32>(0f, 1f)));
    let _e43 = i;
    let _e48 = glt_hash((_e43 + vec2<f32>(1f, 1f)));
    let _e49 = f;
    let _e52 = f;
    return mix(mix(_e27, _e33, _e34.x), mix(_e42, _e48, _e49.x), _e52.y);
}

fn glt_hash2_(p_8: vec2<f32>) -> vec2<f32> {
    var p_9: vec2<f32>;
    var p3_1: vec3<f32>;

    p_9 = p_8;
    let _e9 = p_9;
    p3_1 = fract((vec3<f32>(_e9.xyx) * vec3<f32>(0.1031f, 0.103f, 0.0973f)));
    let _e19 = p3_1;
    let _e20 = p3_1;
    let _e21 = p3_1;
    p3_1 = (_e19 + vec3(dot(_e20, (_e21.yzx + vec3(33.33f)))));
    let _e29 = p3_1;
    let _e31 = p3_1;
    let _e34 = p3_1;
    return fract(((_e29.xx + _e31.yz) * _e34.zy));
}

fn glt_cellWall(p_10: vec2<f32>) -> vec2<f32> {
    var p_11: vec2<f32>;
    var c: vec2<f32>;
    var v1_: vec2<f32> = vec2(9f);
    var v2_: vec2<f32> = vec2(9f);
    var j: i32 = -1i;
    var i_1: i32;
    var id: vec2<f32>;
    var v: vec2<f32>;

    p_11 = p_10;
    let _e9 = p_11;
    c = floor(_e9);
    loop {
        let _e21 = j;
        if !((_e21 <= 1i)) {
            break;
        }
        i_1 = -1i;
        loop {
            let _e31 = i_1;
            if !((_e31 <= 1i)) {
                break;
            }
            {
                let _e38 = c;
                let _e39 = i_1;
                let _e41 = j;
                id = (_e38 + vec2<f32>(f32(_e39), f32(_e41)));
                let _e46 = id;
                let _e51 = id;
                let _e52 = glt_hash2_(_e51);
                let _e55 = p_11;
                v = (((_e46 + vec2(0.1f)) + (0.8f * _e52)) - _e55);
                let _e58 = v;
                let _e59 = v;
                let _e61 = v1_;
                let _e62 = v1_;
                if (dot(_e58, _e59) < dot(_e61, _e62)) {
                    {
                        let _e65 = v1_;
                        v2_ = _e65;
                        let _e66 = v;
                        v1_ = _e66;
                    }
                } else {
                    let _e67 = v;
                    let _e68 = v;
                    let _e70 = v2_;
                    let _e71 = v2_;
                    if (dot(_e67, _e68) < dot(_e70, _e71)) {
                        {
                            let _e74 = v;
                            v2_ = _e74;
                        }
                    }
                }
            }
            continuing {
                let _e35 = i_1;
                i_1 = (_e35 + 1i);
            }
        }
        continuing {
            let _e25 = j;
            j = (_e25 + 1i);
        }
    }
    let _e76 = v1_;
    let _e77 = v2_;
    let _e80 = v2_;
    let _e81 = v1_;
    let _e85 = v1_;
    return vec2<f32>(dot((0.5f * (_e76 + _e77)), normalize((_e80 - _e81))), length(_e85));
}

fn glt_tubes(q: vec2<f32>, scale: f32, o: vec2<f32>, w: f32, core: f32, hole: f32) -> vec2<f32> {
    var q_1: vec2<f32>;
    var scale_1: f32;
    var o_1: vec2<f32>;
    var w_1: f32;
    var core_1: f32;
    var hole_1: f32;
    var p_12: vec2<f32>;
    var c_1: vec2<f32>;

    q_1 = q;
    scale_1 = scale;
    o_1 = o;
    w_1 = w;
    core_1 = core;
    hole_1 = hole;
    let _e19 = q_1;
    let _e20 = scale_1;
    let _e22 = o_1;
    p_12 = ((_e19 * _e20) + _e22);
    let _e25 = p_12;
    let _e27 = p_12;
    let _e33 = glt_noise(((_e27 * 0.8f) + vec2(3.1f)));
    let _e34 = p_12;
    let _e40 = glt_noise(((_e34 * 0.8f) + vec2(8.4f)));
    p_12 = (_e25 + ((0.9f * vec2<f32>(_e33, _e40)) - vec2(0.45f)));
    let _e47 = p_12;
    let _e48 = glt_cellWall(_e47);
    let _e49 = scale_1;
    c_1 = (_e48 / vec2(_e49));
    let _e53 = c_1;
    let _e55 = w_1;
    let _e57 = hole_1;
    let _e58 = scale_1;
    let _e62 = c_1;
    let _e66 = c_1;
    let _e68 = core_1;
    let _e69 = w_1;
    return vec2<f32>(min((_e53.x - _e55), (((_e57 / _e58) - 0.01f) - _e62.y)), (_e66.x - min(_e68, _e69)));
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var q_2: vec2<f32>;
    var r: f32;
    var dir: vec2<f32>;
    var c0_: vec2<f32>;
    var rmax: f32;
    var lobe: f32;
    var tf: f32;
    var ahead: f32;
    var age: f32;
    var a: f32;
    var aa: f32 = 0.0015f;
    var young: f32;
    var hole_2: f32;
    var wf: f32;
    var tm: vec2<f32>;
    var tn: vec2<f32>;
    var d: f32;
    var born: f32;
    var m: f32;
    var from_: vec4<f32>;
    var to: vec4<f32>;
    var mold: vec3<f32> = vec3<f32>(1f, 0.84f, 0.22f);
    var envelope: f32;
    var core_2: f32;
    var tube: vec3<f32>;
    var halo: f32;
    var sheet: f32;
    var margin: f32;
    var glow: f32;
    var old: vec3<f32>;

    uv_1 = uv;
    let _e9 = uv_1;
    let _e14 = glt_ratio;
    q_2 = ((_e9 - vec2<f32>(0.18f, 0.25f)) * vec2<f32>(_e14, 1f));
    let _e19 = q_2;
    r = length(_e19);
    let _e22 = q_2;
    let _e23 = r;
    dir = (_e22 / vec2(max(_e23, 0.0001f)));
    let _e29 = glt_ratio;
    let _e34 = glt_ratio;
    c0_ = ((vec2<f32>(_e29, 1f) * 0.5f) - vec2<f32>((glt_originX * _e34), glt_originY));
    let _e39 = c0_;
    let _e41 = glt_ratio;
    rmax = length((abs(_e39) + (vec2<f32>(_e41, 1f) * 0.5f)));
    let _e49 = dir;
    let _e55 = glt_noise(((_e49 * 3f) + vec2(4f)));
    let _e57 = dir;
    let _e63 = glt_noise(((_e57 * 9f) + vec2(1f)));
    lobe = (_e55 + (0.5f * _e63));
    let _e68 = r;
    let _e71 = lobe;
    let _e76 = rmax;
    tf = (0.8f * min(((_e68 * (0.85f + (0.35f * _e71))) / (1.375f * _e76)), 1f));
    let _e83 = glt_progress;
    let _e84 = tf;
    ahead = (_e83 - _e84);
    let _e87 = ahead;
    let _e89 = tf;
    age = clamp((_e87 / (1f - _e89)), -1f, 1f);
    let _e97 = age;
    a = max(_e97, 0f);
    let _e101 = a;
    let _e102 = a;
    a = (_e101 * sqrt(_e102));
    let _e110 = a;
    young = (1f - smoothstep(0.05f, 0.75f, _e110));
    let _e118 = a;
    hole_2 = (1.2f * (1f - smoothstep(0.3f, 0.9f, _e118)));
    let _e123 = aa;
    let _e126 = a;
    let _e128 = a;
    wf = (-(_e123) + ((0.05f * _e126) * _e128));
    let _e132 = q_2;
    let _e137 = a;
    let _e141 = young;
    let _e143 = hole_2;
    let _e144 = glt_tubes(_e132, glt_density, vec2(0f), (0.004f + (0.04f * _e137)), (0.0045f * _e141), _e143);
    tm = _e144;
    let _e146 = q_2;
    let _e153 = wf;
    let _e155 = young;
    let _e157 = hole_2;
    let _e158 = glt_tubes(_e146, 10.4f, vec2<f32>(5.2f, 1.3f), _e153, (0.0025f * _e155), _e157);
    tn = _e158;
    let _e160 = tm;
    let _e162 = tn;
    d = min(_e160.x, _e162.x);
    let _e168 = ahead;
    born = smoothstep(0f, 0.01f, _e168);
    let _e172 = aa;
    let _e174 = aa;
    let _e175 = d;
    let _e180 = a;
    let _e183 = born;
    m = (max((1f - smoothstep(-(_e172), _e174, _e175)), smoothstep(0.55f, 0.95f, _e180)) * _e183);
    let _e186 = uv_1;
    let _e187 = glt_getFromColor(_e186);
    from_ = _e187;
    let _e189 = uv_1;
    let _e190 = glt_getToColor(_e189);
    to = _e190;
    let _e199 = glt_progress;
    envelope = min((_e199 * 12f), 1f);
    let _e206 = aa;
    let _e208 = aa;
    let _e209 = tm;
    let _e211 = tn;
    let _e218 = young;
    core_2 = ((1f - smoothstep(-(_e206), _e208, min(_e209.y, _e211.y))) * smoothstep(0.2f, 0.5f, _e218));
    let _e222 = to;
    let _e224 = mold;
    let _e230 = core_2;
    let _e237 = to;
    tube = mix(_e222.xyz, mix(_e224, vec3(1f), vec3(0.15f)), vec3(((_e230 * 1f) * _e237.w)));
    let _e243 = d;
    let _e250 = young;
    let _e252 = born;
    halo = ((exp((-(max(_e243, 0f)) / 0.005f)) * _e250) * _e252);
    let _e258 = ahead;
    let _e263 = ahead;
    sheet = (smoothstep(-0.01f, 0f, _e258) * (1f - smoothstep(0f, 0.04f, _e263)));
    let _e268 = ahead;
    margin = exp((-(abs(_e268)) / 0.008f));
    let _e276 = halo;
    let _e279 = sheet;
    let _e283 = margin;
    let _e289 = envelope;
    let _e297 = from_;
    glow = (((clamp((((0.5f * _e276) + (0.6f * _e279)) + (0.5f * _e283)), 0f, 1f) * _e289) * 1f) * _e297.w);
    let _e303 = from_;
    let _e308 = mold;
    let _e309 = glow;
    old = (vec3(1f) - ((vec3(1f) - _e303.xyz) * (vec3(1f) - (_e308 * _e309))));
    let _e317 = old;
    let _e318 = mold;
    let _e320 = margin;
    let _e322 = envelope;
    let _e330 = from_;
    old = mix(_e317, _e318, vec3(((((0.35f * _e320) * _e322) * 1f) * _e330.w)));
    let _e335 = old;
    let _e336 = from_;
    let _e342 = tube;
    let _e343 = to;
    let _e349 = m;
    return mix(vec4<f32>(_e335.x, _e335.y, _e335.z, _e336.w), vec4<f32>(_e342.x, _e342.y, _e342.z, _e343.w), vec4(_e349));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
