// SPDX-License-Identifier: MIT
// Disintegrate from gl-transitions (https://github.com/gl-transitions/gl-transitions),
// by gre; license: MIT. Translated from GLSL to WGSL for Concat.

const glt_particleSize: f32 = 0.008f;

const glt_direction: vec2<f32> = vec2<f32>(1f, -0.15f);

const glt_spread: f32 = 0.75f;

const glt_NEAR: i32 = 17i;

const glt_CANDIDATES: i32 = 35i;

const glt_LIFE: f32 = 0.45f;

var<private> glt_progress: f32;

var<private> glt_ratio: f32;

fn glt_getFromColor(p: vec2<f32>) -> vec4<f32> {
    return from_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_getToColor(p: vec2<f32>) -> vec4<f32> {
    return to_at(vec2<f32>(p.x, 1.0 - p.y));
}

fn glt_hash12_(p_4: vec2<f32>) -> f32 {
    var p_5: vec2<f32>;
    var p3_: vec3<f32>;

    p_5 = p_4;
    let _e11 = p_5;
    p3_ = fract((vec3<f32>(_e11.xyx) * 0.1031f));
    let _e18 = p3_;
    let _e19 = p3_;
    let _e20 = p3_;
    p3_ = (_e18 + vec3(dot(_e19, (_e20.yzx + vec3(33.33f)))));
    let _e28 = p3_;
    let _e30 = p3_;
    let _e33 = p3_;
    return fract(((_e28.x + _e30.y) * _e33.z));
}

fn glt_noise(p_6: vec2<f32>) -> f32 {
    var p_7: vec2<f32>;
    var i: vec2<f32>;
    var f: vec2<f32>;
    var a: f32;
    var b: f32;
    var c: f32;
    var d: f32;

    p_7 = p_6;
    let _e11 = p_7;
    i = floor(_e11);
    let _e14 = p_7;
    f = fract(_e14);
    let _e17 = f;
    let _e18 = f;
    let _e22 = f;
    f = ((_e17 * _e18) * (vec2(3f) - (2f * _e22)));
    let _e27 = i;
    let _e28 = glt_hash12_(_e27);
    a = _e28;
    let _e30 = i;
    let _e35 = glt_hash12_((_e30 + vec2<f32>(1f, 0f)));
    b = _e35;
    let _e37 = i;
    let _e42 = glt_hash12_((_e37 + vec2<f32>(0f, 1f)));
    c = _e42;
    let _e44 = i;
    let _e49 = glt_hash12_((_e44 + vec2<f32>(1f, 1f)));
    d = _e49;
    let _e52 = a;
    let _e53 = b;
    let _e54 = f;
    let _e57 = c;
    let _e58 = d;
    let _e59 = f;
    let _e62 = f;
    return ((2f * mix(mix(_e52, _e53, _e54.x), mix(_e57, _e58, _e59.x), _e62.y)) - 1f);
}

fn glt_gust(x: f32) -> f32 {
    var x_1: f32;
    var i_1: f32;
    var f_1: f32;

    x_1 = x;
    let _e11 = x_1;
    i_1 = floor(_e11);
    let _e14 = x_1;
    f_1 = fract(_e14);
    let _e17 = f_1;
    let _e18 = f_1;
    let _e22 = f_1;
    f_1 = ((_e17 * _e18) * (3f - (2f * _e22)));
    let _e27 = i_1;
    let _e30 = glt_hash12_(vec2<f32>(_e27, 7f));
    let _e31 = i_1;
    let _e36 = glt_hash12_(vec2<f32>((_e31 + 1f), 7f));
    let _e37 = f_1;
    return ((2f * mix(_e30, _e36, _e37)) - 1f);
}

fn glt_release(center: vec2<f32>, h: f32, halfLength: f32, s: f32) -> f32 {
    var center_1: vec2<f32>;
    var h_1: f32;
    var halfLength_1: f32;
    var s_1: f32;
    var front: f32;

    center_1 = center;
    h_1 = h;
    halfLength_1 = halfLength;
    s_1 = s;
    let _e18 = center_1;
    let _e20 = halfLength_1;
    let _e23 = halfLength_1;
    let _e28 = center_1;
    let _e29 = s_1;
    let _e33 = glt_noise(((_e28 * _e29) * 6f));
    let _e37 = h_1;
    front = (((1f - ((_e18.x + _e20) / (2f * _e23))) + (0.14f * _e33)) + (0.08f * (_e37 - 0.5f)));
    let _e43 = front;
    return (clamp(((_e43 + 0.12f) / 1.24f), 0f, 1f) * 0.55f);
}

fn glt_transition(uv: vec2<f32>) -> vec4<f32> {
    var uv_1: vec2<f32>;
    var local: vec2<f32>;
    var d_1: vec2<f32>;
    var n: vec2<f32>;
    var fp: vec2<f32>;
    var s_2: f32 = glt_particleSize;
    var g: vec2<f32>;
    var halfLength_2: f32;
    var reach: f32;
    var px: f32;
    var own: vec2<f32>;
    var local_1: vec4<f32>;
    var under: vec4<f32>;
    var grainUV: vec2<f32> = vec2(0.5f);
    var cover: f32 = 0f;
    var i_2: i32 = 0i;
    var fi: f32;
    var cx: f32;
    var local_2: f32;
    var local_3: f32;
    var visible: f32;
    var drift: f32;
    var cell: vec2<f32>;
    var center_2: vec2<f32>;
    var cuv: vec2<f32>;
    var h_2: f32;
    var t: f32;
    var r2_: f32;
    var travel: f32;
    var crumble: f32;
    var pos: vec2<f32>;
    var local_4: vec2<f32>;
    var size: f32;
    var feather: f32;
    var a_1: f32;

    uv_1 = uv;
    if true {
        local = vec2<f32>(0.98893636f, -0.14834046f);
    } else {
        local = vec2<f32>(1f, 0f);
    }
    let _e29 = local;
    d_1 = _e29;
    let _e31 = d_1;
    let _e34 = d_1;
    n = vec2<f32>(-(_e31.y), _e34.x);
    let _e38 = uv_1;
    let _e42 = glt_ratio;
    fp = ((_e38 - vec2(0.5f)) * vec2<f32>(_e42, 1f));
    let _e48 = fp;
    let _e49 = d_1;
    let _e51 = fp;
    let _e52 = n;
    let _e55 = s_2;
    g = (vec2<f32>(dot(_e48, _e49), dot(_e51, _e52)) / vec2(_e55));
    let _e60 = glt_ratio;
    let _e61 = d_1;
    let _e65 = d_1;
    let _e70 = s_2;
    halfLength_2 = ((0.5f * ((_e60 * abs(_e61.x)) + abs(_e65.y))) / _e70);
    let _e76 = s_2;
    reach = min((0.33749998f / _e76), 60f);
    let _e81 = g;
    px = floor(_e81.x);
    let _e85 = g;
    own = floor(_e85);
    let _e88 = glt_progress;
    let _e89 = own;
    let _e93 = own;
    let _e94 = glt_hash12_(_e93);
    let _e95 = halfLength_2;
    let _e96 = s_2;
    let _e97 = glt_release((_e89 + vec2(0.5f)), _e94, _e95, _e96);
    if (_e88 > _e97) {
        let _e99 = uv_1;
        let _e100 = glt_getToColor(_e99);
        local_1 = _e100;
    } else {
        let _e101 = uv_1;
        let _e102 = glt_getFromColor(_e101);
        local_1 = _e102;
    }
    let _e104 = local_1;
    under = _e104;
    loop {
        let _e113 = i_2;
        if !((_e113 < glt_CANDIDATES)) {
            break;
        }
        {
            let _e119 = i_2;
            fi = f32(_e119);
            let _e122 = px;
            let _e123 = fi;
            cx = (_e122 - _e123);
            let _e126 = i_2;
            if (_e126 >= 26i) {
                {
                    let _e131 = px;
                    let _e138 = fi;
                    cx = ((floor((_e131 / 4f)) * 4f) - (4f * ((_e138 - 26f) + 8f)));
                }
            } else {
                let _e148 = i_2;
                if (_e148 >= glt_NEAR) {
                    {
                        let _e150 = px;
                        let _e157 = fi;
                        cx = ((floor((_e150 / 2f)) * 2f) - (2f * ((_e157 - 17f) + 8f)));
                    }
                }
            }
            let _e165 = cx;
            if ((_e165 - (floor((_e165 / 4f)) * 4f)) < 0.5f) {
                local_3 = 63f;
            } else {
                let _e174 = cx;
                if ((_e174 - (floor((_e174 / 2f)) * 2f)) < 0.5f) {
                    local_2 = 31f;
                } else {
                    local_2 = 15f;
                }
                let _e185 = local_2;
                local_3 = _e185;
            }
            let _e187 = local_3;
            visible = _e187;
            let _e190 = cx;
            let _e191 = s_2;
            let _e195 = glt_gust(((_e190 * _e191) * 4f));
            drift = (0.3f * _e195);
            let _e198 = cx;
            let _e199 = g;
            let _e201 = drift;
            let _e202 = g;
            let _e204 = cx;
            cell = vec2<f32>(_e198, floor((_e199.y - (_e201 * ((_e202.x - _e204) - 0.5f)))));
            let _e213 = cell;
            center_2 = (_e213 + vec2(0.5f));
            let _e218 = center_2;
            let _e220 = d_1;
            let _e222 = center_2;
            let _e224 = n;
            let _e227 = s_2;
            let _e229 = glt_ratio;
            cuv = (((((_e218.x * _e220) + (_e222.y * _e224)) * _e227) / vec2<f32>(_e229, 1f)) + vec2(0.5f));
            let _e237 = cuv;
            let _e241 = cuv;
            let _e246 = cuv;
            let _e251 = cuv;
            if ((((_e237.x < 0f) || (_e241.x > 1f)) || (_e246.y < 0f)) || (_e251.y > 1f)) {
                continue;
            }
            let _e256 = cell;
            let _e257 = glt_hash12_(_e256);
            h_2 = _e257;
            let _e259 = glt_progress;
            let _e260 = center_2;
            let _e261 = h_2;
            let _e262 = halfLength_2;
            let _e263 = s_2;
            let _e264 = glt_release(_e260, _e261, _e262, _e263);
            t = ((_e259 - _e264) / glt_LIFE);
            let _e268 = t;
            let _e271 = t;
            if ((_e268 <= 0f) || (_e271 >= 1f)) {
                continue;
            }
            let _e275 = h_2;
            r2_ = fract((_e275 * 13.7f));
            let _e280 = reach;
            let _e283 = r2_;
            let _e287 = t;
            let _e291 = t;
            travel = (((_e280 * (0.4f + (0.6f * _e283))) * _e287) * (0.2f + (0.8f * _e291)));
            let _e298 = t;
            crumble = smoothstep(0f, 0.25f, _e298);
            let _e301 = center_2;
            let _e302 = travel;
            let _e303 = h_2;
            let _e311 = crumble;
            let _e314 = drift;
            let _e315 = travel;
            pos = (_e301 + vec2<f32>((_e302 + (((fract((_e303 * 71.1f)) - 0.5f) * 0.3f) * _e311)), (_e314 * _e315)));
            let _e320 = g;
            let _e321 = pos;
            local_4 = abs((_e320 - _e321));
            let _e329 = t;
            let _e335 = h_2;
            let _e339 = crumble;
            size = mix(0.5f, ((0.3f * (1f - (0.5f * _e329))) * (0.6f + (0.4f * _e335))), _e339);
            let _e344 = crumble;
            feather = (0.001f + (0.12f * _e344));
            let _e349 = size;
            let _e350 = feather;
            let _e352 = size;
            let _e353 = local_4;
            let _e355 = local_4;
            let _e363 = t;
            let _e369 = visible;
            let _e371 = visible;
            let _e372 = travel;
            a_1 = (((1f - smoothstep((_e349 - _e350), _e352, max(_e353.x, _e355.y))) * (1f - smoothstep(0.15f, 1f, _e363))) * (1f - smoothstep((0.6f * _e369), _e371, _e372)));
            let _e377 = a_1;
            let _e378 = cover;
            if (_e377 > _e378) {
                {
                    let _e380 = a_1;
                    cover = _e380;
                    let _e381 = cuv;
                    grainUV = _e381;
                }
            }
        }
        continuing {
            let _e116 = i_2;
            i_2 = (_e116 + 1i);
        }
    }
    let _e382 = under;
    let _e383 = grainUV;
    let _e384 = glt_getFromColor(_e383);
    let _e385 = cover;
    return mix(_e382, _e384, vec4(_e385));
}

fn transition(uv: vec2<f32>, progress: f32) -> vec4<f32> {
    glt_progress = clamp(progress, 0.0, 1.0);
    glt_ratio = frame.size.x / frame.size.y;
    return glt_transition(vec2<f32>(uv.x, 1.0 - uv.y));
}
